#!/usr/bin/env python3
"""Workshop-casussen vanaf nul opbouwen: zes buurten rond onderstation Leiden Noord.

    python3 herbouw.py bronnen                 # alle openbare bronnen ophalen (één keer)
    python3 herbouw.py weer                    # straling en temperatuur van het profieljaar (KNMI Voorschoten, Open-Meteo)
    python3 herbouw.py kabels                  # ligging laag- en middenspanningskabels (Liander Open Data Elektra, ArcGIS); na bronnen
    python3 herbouw.py casus "Noorderkwartier" # net, simulatie, ESDL, CGMES, controle, plaatjes voor één buurt
    python3 herbouw.py esdl                    # alleen de ESDL-bestanden opnieuw schrijven
    python3 herbouw.py overzicht               # zes casussen samen op het onderstation
    python3 verdeel.py                         # daarna: verbruik per trafo verdelen over woningen en niet-woningen (CBS, woonvorm), gas alleen voor aardgaswoningen

Nodig: pip install duckdb pandas numpy matplotlib shapely pyproj pypowsybl pyESDL power-grid-model
De landelijke gebiedsprofielen (twee parquetbestanden, 2,7 GB) moeten lokaal staan; map via GEBIEDSPROFIELEN_DIR.

ECHT (open data):   trafo's met capaciteit en gemeten piek (Liander), woningen (BAG), buurtgrenzen (CBS),
                    buurtprofielen (gebiedsprofielen netbeheerders), zon (gemeten straling KNMI van het profieljaar zelf), plek onderstation (OpenStreetMap).
GECONSTRUEERD:      welke trafo's samen een ring vormen en de netopening (de route en de koppeling woning-trafo volgen de echte kabeltracés van Liander), kabeltype en impedanties,
                    trafo's in het onderstation, verdeling van de trafobelasting over woningen.
"""
import io, json, lzma, math, os, re, sqlite3, sys, time, urllib.parse, urllib.request, zipfile
import numpy as np
import pandas as pd

HIER = os.path.dirname(os.path.abspath(__file__))
BRON = os.path.join(HIER, "bronnen")
GP_DIR = os.environ.get("GEBIEDSPROFIELEN_DIR", os.path.dirname(HIER))
GEMEENTE = "Leiden"
BUURTEN = ["Noorderkwartier", "Groenoord", "Slaaghwijk", "Marewijk", "De Camp", "Stationskwartier"]
OS = dict(naam="OS Leiden Noord", lat=52.1675465, lon=4.4931732, hs_kv=50.0, ms_kv=10.5, trafos=2, mva=20.0, uk=0.10,
          bron="OpenStreetMap, power=substation, name '50/10kV Leiden Noord'")
KABEL = dict(type="3x240 Al XLPE 10 kV (aanname)", r_ohm_km=0.125, x_ohm_km=0.10, c_uf_km=0.40, i_max_a=400.0, omweg=1.3)
TRAFO = dict(uk=0.04, pk=0.01, ls_kv=0.4, ms_kv=10.5)
PANEEL_KWP = 0.445                      # EDR-catalogus GOED: Jinko Tiger Neo 445 Wp
KWH_PER_M3, KETEL, COP = 8.79, 0.90, 2.5
# zonnig: de week met de hoogste zonopbrengst van het profieljaar (gemeten straling KNMI Voorschoten)
WEKEN = {"winter": ("2026-01-05", "2026-01-11 23:45"), "zonnig": ("2026-04-20", "2026-04-26 23:45")}      # winter: de week met het koudste uur van het profieljaar (hoogste gasvraag)
WEEKNAAM = {"winter": "Winterweek 5-11 januari 2026", "zonnig": "Zonnigste week 20-26 april 2026"}
SCEN = {"nu": dict(panelen=0, wp=0), "1 paneel per woning": dict(panelen=1, wp=0),
        "10 panelen per woning": dict(panelen=10, wp=0), "warmtepomp in elke woning": dict(panelen=0, wp=1)}
URL = dict(
    liander="https://www.liander.nl/-/media/files/open-data/netbewust-publiek-laden/netbewust-publiek-laden-liander---dataset-knelpunt-2026-01.csv",
    buurten="https://raw.githubusercontent.com/Zenmo/gebiedsprofielen/main/bron/cbs_wijkenbuurten/2025/buurten.gpkg.xz",
    pvgis="https://re.jrc.ec.europa.eu/api/v5_3/seriescalc?lat=52.168&lon=4.497&startyear=2023&endyear=2023&pvcalculation=1&peakpower=1&loss=14&angle=35&aspect=0&outputformat=json",
    bag="https://service.pdok.nl/lv/bag/wfs/v2_0?",
    overpass="https://overpass-api.de/api/interpreter?")
UA = {"User-Agent": "workshop-herbouw/1.0 (TNO, energiesysteem-workshop)"}
slug = lambda s: re.sub(r"[^a-z0-9]+", "_", s.lower()).strip("_")
km = lambda a, b: math.hypot((a[0] - b[0]) * 111.2, (a[1] - b[1]) * 68.2)          # (lat, lon), rond 52 graden noord


def haal(url, pad, binair=True, t=120):
    if os.path.exists(pad) and os.path.getsize(pad) > 0:
        return pad
    data = urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=t).read()
    open(pad, "wb").write(data)
    return pad


# ============================================================ 1. BRONNEN
def gpkg_geom(b):
    import shapely.wkb
    n = {0: 0, 1: 32, 2: 48, 3: 48, 4: 64}[(b[3] >> 1) & 7]
    return shapely.wkb.loads(bytes(b[8 + n:]))


def bronnen():
    import duckdb
    from pyproj import Transformer
    from shapely.ops import transform
    import shapely
    os.makedirs(BRON, exist_ok=True)
    log = []
    haal(URL["liander"], f"{BRON}/liander_trafos.csv"); haal(URL["pvgis"], f"{BRON}/pvgis_leiden_2023.json")
    xz = haal(URL["buurten"], f"{BRON}/buurten.gpkg.xz")
    if not os.path.exists(f"{BRON}/buurten.gpkg"):
        open(f"{BRON}/buurten.gpkg", "wb").write(lzma.open(xz).read())
    # ---- plek van het onderstation controleren tegen OpenStreetMap
    try:
        q = '[out:json][timeout:25];nwr["power"="substation"]["name"~"Leiden Noord"](52.10,4.40,52.25,4.60);out center;'
        d = json.load(urllib.request.urlopen(urllib.request.Request(URL["overpass"] + urllib.parse.urlencode({"data": q}), headers=UA), timeout=40))
        e = d["elements"][0]; c = e.get("center", e)
        afw = km((c["lat"], c["lon"]), (OS["lat"], OS["lon"])) * 1000
        log.append(f"onderstation in OSM: {e['tags'].get('name')} ({c['lat']:.5f}, {c['lon']:.5f}), spanning {e['tags'].get('voltage')}; afwijking van configuratie {afw:.0f} m")
    except Exception as ex:
        log.append(f"onderstation niet tegen OSM gecontroleerd ({type(ex).__name__}); configuratie gebruikt")
    # ---- buurtgrenzen (RD -> WGS84) en CBS-buurtcode
    con = sqlite3.connect(f"{BRON}/buurten.gpkg")
    B = pd.read_sql("select buurtcode, buurtnaam, wijkcode, gemeentenaam, geom from buurten where gemeentenaam = ?", con, params=(GEMEENTE,))
    tf = Transformer.from_crs(28992, 4326, always_xy=True).transform
    feats = []
    for _, r in B.iterrows():
        g = transform(tf, gpkg_geom(r.geom).simplify(3))
        feats.append({"type": "Feature", "properties": {"buurtcode": r.buurtcode, "buurtnaam": r.buurtnaam, "wijkcode": r.wijkcode},
                      "geometry": json.loads(shapely.to_geojson(g))})
    json.dump({"type": "FeatureCollection", "features": feats}, open(f"{BRON}/buurten_{slug(GEMEENTE)}.geojson", "w"))
    code = {f["properties"]["buurtnaam"]: f["properties"]["buurtcode"] for f in feats}
    dubbel = [b for b in BUURTEN if sum(f["properties"]["buurtnaam"] == b for f in feats) != 1]
    assert not dubbel, f"buurtnaam niet uniek of niet gevonden in CBS-kaart: {dubbel}"
    # ---- buurtprofielen uit de landelijke parquetbestanden
    E = os.path.join(GP_DIR, "RPT_ELK_BUURT_GEBIEDSPROFIELEN.snappy.parquet"); G = os.path.join(GP_DIR, "RPT_GAS_BUURT_GEBIEDSPROFIELEN.snappy.parquet")
    for b in BUURTEN:
        f1, f2 = f"{BRON}/profiel_elk_{slug(b)}.csv", f"{BRON}/profiel_gas_{slug(b)}.csv"
        if not os.path.exists(f1):
            duckdb.sql(f"""copy (select Datumtijd tijd, Wijk wijk, "Verbruik afname (KWH)" afname_kwh, "Verbruik invoeding (KWH)" invoeding_kwh,
                "Aantal aansluitingen => 10 afname" vlag_aansl_afname, "Aantal aansluitingen => 10 invoeding" vlag_aansl_invoeding,
                "SJV Afname outlier" vlag_outlier_afname, "SJV Invoeding outlier" vlag_outlier_invoeding
                from '{E}' where Gemeente = '{GEMEENTE}' and Buurt = '{b}' order by 1) to '{f1}' (header)""")
            duckdb.sql(f"""copy (select Datumtijd tijd, Wijk wijk, "Verbruik afname (M3)" gas_m3 from '{G}'
                where Gemeente = '{GEMEENTE}' and Buurt = '{b}' order by 1) to '{f2}' (header)""")
        e = pd.read_csv(f1); log.append(f"{b}: {len(e)} kwartieren stroom, {e.wijk.nunique()} wijk(en), buurtcode {code[b]}")
    # ---- woningen uit de BAG (PDOK WFS, doorbladeren tot de server niets meer geeft)
    from shapely.geometry import shape
    for b in BUURTEN:
        f = f"{BRON}/bag_{slug(b)}.json"
        if os.path.exists(f):
            continue
        poly = shape(next(x for x in feats if x["properties"]["buurtnaam"] == b)["geometry"]); x0, y0, x1, y1 = poly.bounds
        bbox = f"{x0},{y0},{x1},{y1},urn:ogc:def:crs:OGC:1.3:CRS84"
        par = dict(service="WFS", version="2.0.0", request="GetFeature", typeName="bag:verblijfsobject", bbox=bbox)
        hits = urllib.request.urlopen(urllib.request.Request(URL["bag"] + urllib.parse.urlencode({**par, "resultType": "hits"}), headers=UA), timeout=90).read().decode()
        verwacht = int(re.search(r'numberMatched="(\d+)"', hits).group(1)); rijen, start = [], 0
        while True:
            d = json.load(urllib.request.urlopen(urllib.request.Request(URL["bag"] + urllib.parse.urlencode(
                {**par, "count": 1000, "startIndex": start, "outputFormat": "json", "srsName": "EPSG:4326", "sortBy": "identificatie"}), headers=UA), timeout=120))["features"]
            if not d:
                break
            rijen += d; start += len(d)
        assert len(rijen) == verwacht, f"BAG {b}: {len(rijen)} rijen opgehaald, server meldt {verwacht}"
        uniek = {r["properties"]["identificatie"]: r for r in rijen}
        json.dump(dict(opgehaald=time.strftime("%Y-%m-%d"), rijen_server=verwacht, features=list(uniek.values())), open(f, "w"))
        log.append(f"BAG {b}: {verwacht} rijen in de omhullende, {len(uniek)} unieke verblijfsobjecten")
    open(f"{BRON}/bronnen_log.txt", "w").write("\n".join(log) + "\n"); print("\n".join(log))


LIGGING = dict(url="https://services1.arcgis.com/v6W5HAVrpgSg3vts/arcgis/rest/services/Liander_Open_Data_Elektra/FeatureServer",
               lagen={"ls_kabel": 112, "ms_kabel": 424, "ms_station": 642, "ls_station": 643, "hs_station": 641})


WEER = dict(station=215, naam="KNMI Voorschoten", pr=0.838)      # pr: zo gekozen dat dezelfde rekenwijze op 2023 de jaaropbrengst van PVGIS geeft (1.057 kWh/kWp)


def weer():
    """Weer van het profieljaar zelf: gemeten globale straling en temperatuur per uur (KNMI Voorschoten, 5 km van Leiden)
    en de verhouding schuin vlak / horizontaal uit Open-Meteo (ERA5) om de meting om te rekenen naar een paneel op 35 graden zuid."""
    body = urllib.parse.urlencode(dict(start="2025100101", end="2026093024", vars="Q:T", stns=str(WEER["station"]), fmt="json")).encode()
    k = json.load(urllib.request.urlopen(urllib.request.Request("https://www.daggegevens.knmi.nl/klimatologie/uurgegevens", data=body, headers={"User-Agent": "Mozilla/5.0"}), timeout=120))
    json.dump(k, open(f"{BRON}/weer_knmi_voorschoten.json", "w"))
    u = f"https://archive-api.open-meteo.com/v1/archive?latitude={OS['lat']:.3f}&longitude={OS['lon']:.3f}&start_date=2025-10-01&end_date=2026-09-30&hourly=shortwave_radiation,global_tilted_irradiance&tilt=35&azimuth=0&timezone=UTC"
    o = json.load(urllib.request.urlopen(urllib.request.Request(u, headers={"User-Agent": "Mozilla/5.0"}), timeout=120)); json.dump(o, open(f"{BRON}/weer_openmeteo.json", "w"))
    print(f"KNMI {WEER['naam']}: {len(k)} uren; Open-Meteo: {len(o['hourly']['time'])} uren")


def zon_uit_weer():
    """kW per kWp per kwartier in kloktijd, uit het weer van het profieljaar. None als de weerbestanden er niet zijn."""
    if not (os.path.exists(f"{BRON}/weer_knmi_voorschoten.json") and os.path.exists(f"{BRON}/weer_openmeteo.json")):
        return None
    k = json.load(open(f"{BRON}/weer_knmi_voorschoten.json")); t = pd.to_datetime([x["date"][:10] for x in k]) + pd.to_timedelta([x["hour"] - 1 for x in k], unit="h")       # uur H = het uur dat om H UTC eindigt
    K = pd.DataFrame(dict(ghi=[(x["Q"] or 0) * 10000 / 3600 for x in k], t=[np.nan if x["T"] is None else x["T"] / 10 for x in k]), index=t); K["t"] = K.t.interpolate().bfill()
    o = json.load(open(f"{BRON}/weer_openmeteo.json"))["hourly"]; O = pd.DataFrame(dict(g=o["shortwave_radiation"], s=o["global_tilted_irradiance"]), index=pd.to_datetime(o["time"]) - pd.Timedelta(hours=1)).astype(float)
    J = K.join(O, how="inner"); f = np.where(J.g > 20, (J.s / J.g).clip(0, 3), 1.0); gti = J.ghi * f; cel = J.t + gti / 800 * 25
    pv = (gti / 1000 * (1 - 0.004 * (cel - 25)) * WEER["pr"]).clip(lower=0)
    pv.index = pv.index.tz_localize("UTC").tz_convert("Europe/Amsterdam").tz_localize(None); pv = pv[~pv.index.duplicated()].resample("15min").interpolate()
    return pv, K.t


def kabels():
    """Ligging van laag- en middenspanningskabels en stations: 'Liander Open Data Elektra' (ArcGIS, CC-BY 4.0), in RD-meters, voor het gebied van de zes buurten plus het onderstation."""
    from shapely.geometry import shape
    from pyproj import Transformer
    gj = json.load(open(f"{BRON}/buurten_{slug(GEMEENTE)}.geojson")); bb = [shape(f["geometry"]).bounds for f in gj["features"] if f["properties"]["buurtnaam"] in BUURTEN]
    x0, y0, x1, y1 = min(b[0] for b in bb), min(b[1] for b in bb), max(b[2] for b in bb), max(b[3] for b in bb)
    x0, x1 = min(x0, OS["lon"]) - 0.003, max(x1, OS["lon"]) + 0.003; y0, y1 = min(y0, OS["lat"]) - 0.002, max(y1, OS["lat"]) + 0.002; log = []
    meta = json.load(urllib.request.urlopen(urllib.request.Request(LIGGING["url"] + "?f=json", headers={"User-Agent": "Mozilla/5.0"}), timeout=60))
    for naam, lid in LIGGING["lagen"].items():
        feats, off = [], 0
        while True:
            q = urllib.parse.urlencode(dict(f="geojson", where="1=1", geometry=f"{x0},{y0},{x1},{y1}", geometryType="esriGeometryEnvelope", inSR=4326, spatialRel="esriSpatialRelIntersects",
                                            outFields="*", outSR=28992, orderByFields="OBJECTID", resultOffset=off, resultRecordCount=2000))
            d = json.load(urllib.request.urlopen(urllib.request.Request(f"{LIGGING['url']}/{lid}/query?{q}", headers={"User-Agent": "Mozilla/5.0"}), timeout=120)); f = d.get("features", [])
            feats += f; off += len(f)
            if not f or not d.get("properties", {}).get("exceededTransferLimit", len(f) == 2000):
                break
        ids = [f["properties"]["OBJECTID"] for f in feats]; assert len(ids) == len(set(ids)), f"{naam}: dubbele objecten bij het bladeren"
        json.dump({"type": "FeatureCollection", "crs_epsg": 28992, "bbox_wgs84": [x0, y0, x1, y1], "features": feats}, open(f"{BRON}/liander_ligging_{naam}.geojson", "w"))
        log.append(f"{naam}: {len(feats)} objecten (laag {lid})"); print(log[-1])
    open(f"{BRON}/liander_ligging_log.txt", "w").write(f"Bron: {LIGGING['url']}\n{meta.get('serviceDescription', '')}\nLicentie volgens ArcGIS-item: CC-BY 4.0, eigenaar data_Alliander\nOpgehaald: {time.strftime('%Y-%m-%d %H:%M')}\n" + "\n".join(log) + "\n")


# ============================================================ 2. INVOER LEZEN
def lees(b):
    from shapely.geometry import shape, Point
    gj = json.load(open(f"{BRON}/buurten_{slug(GEMEENTE)}.geojson"))
    feat = next(f for f in gj["features"] if f["properties"]["buurtnaam"] == b); code = feat["properties"]["buurtcode"]; poly = shape(feat["geometry"])
    T = pd.read_csv(f"{BRON}/liander_trafos.csv", sep=";", decimal=",", encoding="utf-8-sig")
    T = T[(T.STREETDETAIL_CODE == code) & T.COORDINATESYSTEM_NAME.str.contains("4326", na=False)].reset_index(drop=True)
    assert (T.ANALOG_UNITMULTIPLIER == "k").all() and (T.ANALOG_UNITSYMBOL == "W").all() and (T.ACTIVEPOWERLIMIT_UNITMULTIPLIER == "k").all(), "onverwachte eenheid in Liander-bestand"
    e = pd.read_csv(f"{BRON}/profiel_elk_{slug(b)}.csv", parse_dates=["tijd"]); g = pd.read_csv(f"{BRON}/profiel_gas_{slug(b)}.csv", parse_dates=["tijd"])
    assert e.wijk.nunique() == 1, f"{b}: buurtnaam komt in meerdere wijken voor"
    dub = int(e.tijd.duplicated().sum()); e = e.drop_duplicates("tijd").set_index("tijd").sort_index(); g = g.drop_duplicates("tijd").set_index("tijd").sort_index()
    e["afname_kw"] = e.afname_kwh.fillna(0) * 4; e["invoeding_kw"] = e.invoeding_kwh.fillna(0) * 4
    bag = json.load(open(f"{BRON}/bag_{slug(b)}.json"))["features"]; won, ander = [], 0
    for f in bag:
        p = f["properties"]; x, y = f["geometry"]["coordinates"]
        if not poly.contains(Point(x, y)) or "in gebruik" not in p["status"]:
            continue
        if p["gebruiksdoel"] != "woonfunctie":
            ander += 1; continue
        won.append(dict(bag_id=p["identificatie"], adres=f"{p['openbare_ruimte']} {p['huisnummer']}{p['huisletter'] or ''}{('-' + p['toevoeging']) if p['toevoeging'] else ''}",
                        lat=round(y, 6), lon=round(x, 6), m2=p["oppervlakte"], bouwjaar=p["bouwjaar"]))
    pv = pd.DataFrame(json.load(open(f"{BRON}/pvgis_leiden_2023.json"))["outputs"]["hourly"])
    pv["utc"] = pd.to_datetime(pv.time.str[:11] + "00", format="%Y%m%d:%H%M"); pv = pv.set_index("utc").P / 1000.0     # kW per kWp
    pv.index = pv.index.tz_localize("UTC").tz_convert("Europe/Amsterdam").tz_localize(None); pv = pv[~pv.index.duplicated()].resample("15min").interpolate()
    zw = zon_uit_weer(); pvjaar = 2023; pvbron = "PVGIS 5.3, weerjaar 2023"
    if zw is not None:
        pv, _ = zw; pvjaar = None; pvbron = f"gemeten straling {WEER['naam']} in het profieljaar zelf, omgerekend naar 35 graden zuid"
    return dict(code=code, poly=poly, T=T, e=e, g=g, won=pd.DataFrame(won), ander=ander, pv=pv, pvjaar=pvjaar, pvbron=pvbron, dubbele_kwartieren=dub)


# ============================================================ 3. NET
def kabelgraaf(naam, tol=0.5):
    """Graaf van de kabels uit de liggingsdata (RD-meters). Hoekpunten binnen `tol` meter gelden als één knoop: zo sluiten kabelstukken op elkaar aan.
    Dat is een aanname: moffen en schakelstanden staan niet in de open data, dus het net wordt hier als volledig doorverbonden gezien."""
    from scipy.spatial import cKDTree
    from scipy.sparse import coo_matrix
    from scipy.sparse.csgraph import connected_components
    L = []
    for f in json.load(open(f"{BRON}/liander_ligging_{naam}.geojson"))["features"]:
        g = f["geometry"]
        if g:
            L += [np.asarray(p, float)[:, :2] for p in ([g["coordinates"]] if g["type"] == "LineString" else g["coordinates"]) if len(p) > 1]
    V = np.vstack(L); pr = cKDTree(V).query_pairs(tol, output_type="ndarray"); n = len(V)
    lab = connected_components(coo_matrix((np.ones(len(pr)), (pr[:, 0], pr[:, 1])), shape=(n, n)), directed=False)[1]
    a, b_, w, eind, i0 = [], [], [], [], 0
    for p in L:
        k = len(p); a += list(lab[i0:i0 + k - 1]); b_ += list(lab[i0 + 1:i0 + k]); w += list(np.maximum(np.hypot(*(p[1:] - p[:-1]).T), 1e-3)); eind += [i0, i0 + k - 1]; i0 += k
    m = int(lab.max()) + 1; XY = np.zeros((m, 2)); XY[lab] = V
    return dict(V=V, lab=lab, a=np.array(a), b=np.array(b_), w=np.array(w), m=m, XY=XY, eind=np.array(eind), km=float(np.sum(w)) / 1000, lijnen=L)


def met_bronnen(K, punten, straal):
    """Hangt elk punt (station) als extra knoop aan de graaf: aan alle kabeleinden binnen `straal` meter, en anders aan het dichtstbijzijnde hoekpunt."""
    from scipy.spatial import cKDTree
    from scipy.sparse import coo_matrix
    te = cKDTree(K["V"][K["eind"]]); tv = cKDTree(K["V"]); a, b_, w, snap = list(K["a"]), list(K["b"]), list(K["w"]), []
    for q, (p, r) in enumerate(zip(punten, straal)):
        ix = [K["eind"][t] for t in te.query_ball_point(p, r)]; d0, i0 = tv.query(p)
        if not ix:
            ix = [i0]
        for t in set(int(K["lab"][t_]) for t_ in ix):
            a.append(K["m"] + q); b_.append(t); w.append(max(float(np.hypot(*(K["XY"][t] - p))), 0.01))
        snap.append(float(d0))
    n = K["m"] + len(punten); G = coo_matrix((w, (a, b_)), shape=(n, n)).tocsr(); G = G.maximum(G.T)
    return G, list(range(K["m"], n)), snap, np.vstack([K["XY"], np.asarray(punten, float)])


def maak_net(b, I):
    """Ring en koppeling woning-trafo. Met de liggingsdata van Liander: ringvolgorde en kabellengtes over de echte middenspanningstracés,
    en elke woning aan de trafo waar de laagspanningskabel voor haar deur het kortst naartoe loopt. Zonder die data: rechte lijnen (x1,3) en de dichtstbijzijnde trafo."""
    from pyproj import Transformer
    from scipy.sparse.csgraph import dijkstra
    from scipy.spatial import cKDTree
    T = I["T"]; pts = list(zip(T.POSITIONPOINT_YPOSITION, T.POSITIONPOINT_XPOSITION)); n = len(pts); alle = [(OS["lat"], OS["lon"])] + pts          # index 0 = onderstation
    rd = Transformer.from_crs(4326, 28992, always_xy=True); wgs = Transformer.from_crs(28992, 4326, always_xy=True)
    XY = np.array([rd.transform(lo, la) for la, lo in alle]); heeft = os.path.exists(f"{BRON}/liander_ligging_ms_kabel.geojson")
    Dm = np.array([[km(p, q) * KABEL["omweg"] for q in alle] for p in alle]); via = np.zeros((n + 1, n + 1), bool); lig = dict(gebruikt=bool(heeft))
    if heeft:
        K = kabelgraaf("ms_kabel"); G, vn, snap, XYg = met_bronnen(K, XY, [30.0] + [12.0] * n); dist, pred = dijkstra(G, directed=False, indices=vn, return_predecessors=True)
        for i in range(n + 1):
            for j_ in range(n + 1):
                d = min(dist[i, vn[j_]], dist[j_, vn[i]])
                if i != j_ and np.isfinite(d):
                    Dm[i, j_] = d / 1000; via[i, j_] = True
        lig.update(ms_km_in_gebied=round(K["km"], 1), ms_afstand_station_tot_kabel_m=[round(x, 1) for x in snap])
    left = list(range(1, n + 1)); cur = 0; tour = []
    while left:
        j_ = min(left, key=lambda i: Dm[cur, i]); tour.append(j_); left.remove(j_); cur = j_
    Lt = lambda tr: sum(Dm[a, c] for a, c in zip([0] + tr, tr + [0])); beter = True
    while beter:                                                   # 2-opt
        beter = False
        for i in range(len(tour) - 1):
            for j_ in range(i + 1, len(tour)):
                new = tour[:i] + tour[i:j_ + 1][::-1] + tour[j_ + 1:]
                if Lt(new) < Lt(tour) - 1e-9:
                    tour, beter = new, True
    st = [dict(id=f"S{i+1:02d}", liander_id=str(T.CONDUCTINGEQUIPMENT_NAME[j_ - 1]), lat=float(pts[j_ - 1][0]), lon=float(pts[j_ - 1][1]), kva=float(T.ACTIVEPOWERLIMIT_VALUE[j_ - 1]),
               piek_kw=float(T.ANALOGVALUE_VALUE[j_ - 1]), peildatum=str(T.ANALOGVALUE_TIMESTAMP[j_ - 1])) for i, j_ in enumerate(tour)]
    keten = [0] + tour + [0]; seg, routes, bron = [], [], []
    for a, c in zip(keten[:-1], keten[1:]):
        seg.append(max(round(float(Dm[a, c]), 3), 0.02))             # minimaal 20 m: twee trafo's op dezelfde plek geven anders een kabel zonder impedantie
        if via[a, c]:
            pad, k = [], vn[c]
            while k != vn[a] and k >= 0:
                pad.append(k); k = pred[a, k]
            pad.append(vn[a]); P = XYg[pad[::-1]]; houd = [0] + [t for t in range(1, len(P) - 1) if np.hypot(*(P[t] - P[t - 1])) > 1.0] + [len(P) - 1]; P = P[sorted(set(houd))]
            routes.append([[round(la, 6), round(lo, 6)] for lo, la in (wgs.transform(x, y) for x, y in P)]); bron.append("kabeltracé")
        else:
            routes.append([[alle[a][0], alle[a][1]], [alle[c][0], alle[c][1]]]); bron.append("rechte lijn x" + str(KABEL["omweg"]))
    cum = np.cumsum(seg); opening = int(np.argmin(abs(cum - cum[-1] / 2)))
    # ---- woning -> trafo. Bronnen: onze trafo's plus alle andere stations in het gebied waar een laagspanningskabel begint.
    W = I["won"].copy(); SXY = XY[tour]; nbuurt = len(W)
    idx = np.array([min(range(n), key=lambda k: km((r.lat, r.lon), (st[k]["lat"], st[k]["lon"]))) for r in W.itertuples()]); W["koppeling"] = "afstand"; W["kabel_m"] = np.nan
    if heeft and len(W):
        K = kabelgraaf("ls_kabel"); MS = np.array([f["geometry"]["coordinates"][:2] for f in json.load(open(f"{BRON}/liander_ligging_ms_station.geojson"))["features"]])
        Tc = pd.read_csv(f"{BRON}/liander_trafos.csv", sep=";", decimal=",", encoding="utf-8-sig"); Tc = Tc[Tc.COORDINATESYSTEM_NAME.str.contains("4326", na=False)]
        bx = json.load(open(f"{BRON}/liander_ligging_ms_station.geojson"))["bbox_wgs84"]; Tc = Tc[(Tc.POSITIONPOINT_XPOSITION > bx[0]) & (Tc.POSITIONPOINT_XPOSITION < bx[2]) & (Tc.POSITIONPOINT_YPOSITION > bx[1]) & (Tc.POSITIONPOINT_YPOSITION < bx[3])]
        CXY = np.array([rd.transform(x, y) for x, y in zip(Tc.POSITIONPOINT_XPOSITION, Tc.POSITIONPOINT_YPOSITION)]); CXY = CXY[cKDTree(MS).query(CXY)[0] > 15]   # trafo's uit het trafobestand zonder station in de liggingsdata
        ander = np.vstack([MS, CXY]); ander = ander[cKDTree(SXY).query(ander)[0] > 15]                                    # alles wat niet een van onze trafo's is
        te = cKDTree(K["V"][K["eind"]]); ander = ander[[len(te.query_ball_point(p, 12.0)) > 0 for p in ander]]             # alleen stations waar een laagspanningskabel begint
        alle_b = np.vstack([SXY, ander]); G, vn2, snap2, _ = met_bronnen(K, alle_b, [12.0] * len(alle_b)); d1, _, src = dijkstra(G, directed=False, indices=vn2, min_only=True, return_predecessors=True)
        WXY = np.array([rd.transform(lo, la) for la, lo in zip(W.lat, W.lon)]); dw, iw = cKDTree(K["V"]).query(WXY); kn = K["lab"][iw]; ok = (dw <= 40) & np.isfinite(d1[kn])
        bi = np.where(ok, src[kn] - K["m"], cKDTree(alle_b).query(WXY)[1])                                                # zonder kabel in de buurt: het dichtstbijzijnde station
        eigen = bi < n; recht = idx.copy(); idx = np.where(eigen, bi, 0); W.loc[ok, "koppeling"] = "kabel"; W.loc[ok, "kabel_m"] = np.round(d1[kn][ok] + dw[ok])
        lig.update(ls_km_in_gebied=round(K["km"], 1), woningen_in_buurt=nbuurt, woningen_in_casus=int(eigen.sum()), gevoed_vanuit_ander_station=int((~eigen).sum()), andere_stations_in_gebied=int(len(ander)),
                   woningen_via_kabel=int((ok & eigen).sum()), woningen_via_afstand=int((~ok & eigen).sum()), andere_trafo_dan_dichtstbijzijnde=int(((idx != recht) & eigen).sum()),
                   ls_afstand_station_tot_kabel_m=[round(x, 1) for x in snap2[:n]])
        W = W[eigen].reset_index(drop=True); idx = idx[eigen]
        lig.update(kabel_m_mediaan=float(np.nanmedian(W.kabel_m)) if W.kabel_m.notna().any() else None, kabel_m_p95=float(np.nanpercentile(W.kabel_m, 95)) if W.kabel_m.notna().any() else None)
    W["trafo"] = [st[k]["id"] for k in idx]; W["afstand_m"] = [round(km((r.lat, r.lon), (st[k]["lat"], st[k]["lon"])) * 1000) for r, k in zip(W.itertuples(), idx)]
    for s_ in st:
        s_["woningen"] = int((W.trafo == s_["id"]).sum())
    lig.update(ringsegmenten_via_kabeltrace=int(sum(x == "kabeltracé" for x in bron)), ringsegmenten=len(bron))
    return dict(buurt=b, gemeente=GEMEENTE, buurtcode=I["code"], onderstation=OS, kabel=KABEL, trafo=TRAFO, stations=st, kabel_km=seg, kabel_route=routes, kabel_bron=bron, ligging=lig,
                netopening_na_segment=opening, woningen=len(W), woningen_buurt=nbuurt, andere_verblijfsobjecten=I["ander"]), W


def powsybl_net(N):
    import pypowsybl.network as pn
    ST = N["stations"]; n = pn.create_empty(slug(N["buurt"]))
    n.create_substations(id=["OS"], name=[OS["naam"]], country=["NL"])
    n.create_voltage_levels(id=["OS_HS", "OS_MS"], substation_id=["OS", "OS"], topology_kind=["BUS_BREAKER"] * 2, nominal_v=[OS["hs_kv"], 10.0])
    n.create_buses(id=["OS_HS_B", "OS_MS_B"], voltage_level_id=["OS_HS", "OS_MS"])
    n.create_generators(id=["NET_HS"], voltage_level_id=["OS_HS"], bus_id=["OS_HS_B"], target_p=[0.0], min_p=[-200.0], max_p=[200.0], target_v=[OS["hs_kv"]], voltage_regulator_on=[True])
    for i in range(OS["trafos"]):
        z = OS["uk"] * OS["ms_kv"] ** 2 / OS["mva"]
        n.create_2_windings_transformers(id=[f"OS_T{i+1}"], voltage_level1_id=["OS_HS"], bus1_id=["OS_HS_B"], voltage_level2_id=["OS_MS"], bus2_id=["OS_MS_B"],
                                         rated_u1=[OS["hs_kv"]], rated_u2=[OS["ms_kv"]], rated_s=[OS["mva"]], r=[z * 0.05], x=[z], g=[0.0], b=[0.0])
    for s in ST:
        sid = s["id"]; sm = s["kva"] / 1000; z = TRAFO["uk"] * TRAFO["ls_kv"] ** 2 / sm; rr = TRAFO["pk"] * TRAFO["ls_kv"] ** 2 / sm
        n.create_substations(id=[sid], name=[f"{N['buurt']} {s['liander_id']}"], country=["NL"])
        n.create_voltage_levels(id=[sid + "_MS", sid + "_LS"], substation_id=[sid, sid], topology_kind=["BUS_BREAKER"] * 2, nominal_v=[10.0, TRAFO["ls_kv"]])
        n.create_buses(id=[sid + "_MS_B", sid + "_LS_B"], voltage_level_id=[sid + "_MS", sid + "_LS"])
        n.create_2_windings_transformers(id=[sid + "_T"], voltage_level1_id=[sid + "_MS"], bus1_id=[sid + "_MS_B"], voltage_level2_id=[sid + "_LS"], bus2_id=[sid + "_LS_B"],
                                         rated_u1=[TRAFO["ms_kv"]], rated_u2=[TRAFO["ls_kv"]], rated_s=[sm], r=[rr], x=[math.sqrt(z * z - rr * rr)], g=[0.0], b=[0.0])
        n.create_loads(id=[sid + "_L"], voltage_level_id=[sid + "_LS"], bus_id=[sid + "_LS_B"], p0=[s["piek_kw"] / 1000], q0=[s["piek_kw"] / 5000])
    nodes = [("OS_MS", "OS_MS_B")] + [(s["id"] + "_MS", s["id"] + "_MS_B") for s in ST] + [("OS_MS", "OS_MS_B")]
    for j, L in enumerate(N["kabel_km"]):
        a, c = nodes[j], nodes[j + 1]; bb = 2 * math.pi * 50 * KABEL["c_uf_km"] * 1e-6 * L / 2
        n.create_lines(id=[f"K{j+1:02d}"], voltage_level1_id=[a[0]], bus1_id=[a[1]], voltage_level2_id=[c[0]], bus2_id=[c[1]], r=[KABEL["r_ohm_km"] * L], x=[KABEL["x_ohm_km"] * L], g1=[0.0], b1=[bb], g2=[0.0], b2=[bb])
        if j == N["netopening_na_segment"]:
            n.update_lines(id=[f"K{j+1:02d}"], connected2=[False])
    return n


# ============================================================ 4. SIMULATIE
def belasting(N, I, week, sc):
    """kW per kwartier per trafo: P (netto actief) en Q (blind), plus de losse onderdelen."""
    ST = N["stations"]; e = I["e"]; a, z = WEKEN[week]; x = e.loc[a:z]; amax = e.afname_kw.max(); wsum = N.get("woningen_buurt") or sum(s["woningen"] for s in ST)   # gas en bestaande teruglevering van de hele buurt: verdelen over alle woningen in de buurt
    pv = np.array([I["pv"].get(ts.replace(year=I["pvjaar"]) if I.get("pvjaar") else ts, 0.0) for ts in x.index])
    gas = I["g"].gas_m3.reindex(x.index.floor("h")).fillna(0).values                    # m3 per uur -> gemiddeld vermogen in dat uur
    wp_buurt = gas * KWH_PER_M3 * KETEL / COP                                           # kW elektrisch, hele buurt
    basis = np.outer(x.afname_kw.values / amax, [s["piek_kw"] for s in ST])             # geschaald op de gemeten trafopiek
    aandeel = np.array([s["woningen"] / wsum if wsum else 1 / len(ST) for s in ST]); nw = np.array([s["woningen"] for s in ST])
    bestaand_zon = np.outer(x.invoeding_kw.values, aandeel)
    nieuw_zon = np.outer(pv, nw * SCEN[sc]["panelen"] * PANEEL_KWP)
    wp = np.outer(wp_buurt, aandeel) * SCEN[sc]["wp"]
    return dict(tijd=x.index, P=basis - bestaand_zon - nieuw_zon + wp, Q=basis * 0.2, basis=basis, bestaand_zon=bestaand_zon, nieuw_zon=nieuw_zon, wp=wp, pv=pv)


def simuleer(N, I, D):
    import pypowsybl.loadflow as lf
    ST = N["stations"]; ids = [s["id"] for s in ST]; n = powsybl_net(N)
    PAR = lf.Parameters(distributed_slack=False, provider_parameters={"slackBusSelectionMode": "NAME", "newtonRaphsonConvEpsPerEq": "1e-7", "slackBusesIds": "OS_HS"})
    rows, reeks, niet_conv = [], {}, 0; t0 = time.time()
    for w in WEKEN:
        for sc in SCEN:
            B = belasting(N, I, w, sc); K = len(B["tijd"]); tl = np.zeros((K, len(ST))); vls = np.zeros((K, len(ST))); kab = np.zeros(K); osp = np.zeros(K); osq = np.zeros(K)
            for k in range(K):
                n.update_loads(id=[i + "_L" for i in ids], p0=B["P"][k] / 1000, q0=B["Q"][k] / 1000)
                r = lf.run_ac(n, PAR); niet_conv += r[0].status.name != "CONVERGED"
                T = n.get_2_windings_transformers(); V = n.get_buses().v_mag; Ln = n.get_lines()
                tl[k] = [math.hypot(T.p1[i + "_T"], T.q1[i + "_T"]) / T.rated_s[i + "_T"] * 100 for i in ids]
                vls[k] = [V[i + "_LS_0"] / TRAFO["ls_kv"] for i in ids]
                kab[k] = np.nanmax(np.c_[Ln.i1.values, Ln.i2.values]) / KABEL["i_max_a"] * 100
                osp[k] = T.p1["OS_T1"] + T.p1["OS_T2"]; osq[k] = T.q1["OS_T1"] + T.q1["OS_T2"]
            reeks[(w, sc)] = dict(tijd=B["tijd"], os_mw=osp, os_mvar=osq, tl=tl, vls=vls, kab=kab, P=B["P"], Q=B["Q"])
            rows.append(dict(buurt=N["buurt"], week=w, scenario=sc, ring_max_mw=osp.max(), ring_min_mw=osp.min(), max_trafo_pct=tl.max(), trafos_boven_100=int((tl.max(axis=0) > 100).sum()),
                             max_kabel_pct=kab.max(), spanning_min_pu=vls.min(), spanning_max_pu=vls.max(), kwartieren_teruglevering=int((osp < 0).sum())))
    R = pd.DataFrame(rows).round(3); R.to_csv(f"{D}/resultaat_weken.csv", index=False)
    Bj = belasting(N, I, "zonnig", "nu"); q = np.arange(0, 60.5, 0.5)                 # panelen per woning tot de trafo vol is (teruglevering, zonnigste week, op vermogen)
    for j, s in enumerate(ST):
        exp = np.array([-(Bj["P"][:, j] - s["woningen"] * p * PANEEL_KWP * Bj["pv"]).min() for p in q])
        s["panelen_tot_vol"] = float(q[np.argmax(exp > s["kva"])]) if (exp > s["kva"]).any() else None
    pd.to_pickle(reeks, f"{D}/reeksen.pkl")
    return R, reeks, dict(loadflows=len(WEKEN) * len(SCEN) * 672, niet_geconvergeerd=int(niet_conv), seconden=round(time.time() - t0)), n, PAR


# ============================================================ 5. ESDL (pyESDL)
def maak_esdl(N, I, W, D):
    uit = {}
    for week in WEKEN:                                             # elke variant voor de winterweek en de zonnigste week
        uit.update(maak_esdl_week(N, I, W, D, week))
    return uit


def maak_esdl_week(N, I, W, D, week):
    import esdl
    from esdl.esdl_handler import EnergySystemHandler
    ST = N["stations"]; e = I["e"]; amax = e.afname_kw.max(); wk = e.loc[WEKEN[week][0]:WEKEN[week][1]]
    vorm = wk.afname_kw.values / amax; inv_kw = wk.invoeding_kw.values; wsum = N.get("woningen_buurt") or sum(s["woningen"] for s in ST)   # gas en bestaande teruglevering van de hele buurt: verdelen over alle woningen in de buurt
    pvv = np.array([I["pv"].get(ts.replace(year=I["pvjaar"]) if I.get("pvjaar") else ts, 0.0) for ts in wk.index])              # W per Wp (= kW per kWp)
    wp_w = I["g"].gas_m3.reindex(wk.index.floor("h")).fillna(0).values * KWH_PER_M3 * KETEL / COP * 1000     # W elektrisch, hele buurt (zelfde som als in belasting())
    KABEL_W = math.sqrt(3) * 10e3 * KABEL["i_max_a"]; PANEEL_W = PANEEL_KWP * 1000; uit = {}
    def bouw(soort):
        esh = EnergySystemHandler(); es = esh.create_empty_energy_system(f"{N['buurt']} {GEMEENTE} ({soort}, {WEEKNAAM[week].lower()})",
            "Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (straling KNMI, zelfde jaar). Geconstrueerd: ring, kabels, impedanties, OS-trafo's.", "Instance", GEMEENTE)
        car = esdl.ElectricityCommodity(id="elektriciteit", name="Elektriciteit"); esi = esdl.EnergySystemInformation(id="esi"); es.energySystemInformation = esi
        esi.carriers = esdl.Carriers(id="carriers"); esi.carriers.carrier.append(car); esi.profiles = esdl.Profiles(id="profielen")
        top = es.instance[0].area; a = esdl.Area(id=N["buurtcode"], name=N["buurt"], scope=esdl.AreaScopeEnum.NEIGHBOURHOOD); top.area.append(a)
        def port(asset, cls, pid):
            p = cls(id=pid, name=cls.__name__, carrier=car); asset.port.append(p); return p
        def kosten(asset, v):
            asset.costInformation = esdl.CostInformation(id=asset.id + "-kosten", marginalCosts=esdl.SingleValue(id=asset.id + "-mc", value=v))
        ess = soort.startswith("essim"); wpv = soort.endswith("_wp")
        def ts(pid, nm, w_vals):
            v = np.asarray(w_vals, float)                           # kwartierwaarden, ook voor ESSIM
            p = esdl.TimeSeriesProfile(id=pid, name=nm, startDateTime=wk.index[0].to_pydatetime(), timestep=900, values=[round(float(q), 4) for q in v])
            p.profileQuantityAndUnit = esdl.QuantityAndUnitType(id=pid + "-qau", physicalQuantity=esdl.PhysicalQuantityEnum.POWER, unit=esdl.UnitEnum.WATT); return p
        if not ess:
            pa = ts("vorm-afname", f"Vorm stroomafname {N['buurt']}, kwartier, 1 = jaarpiek", vorm); pz = ts("vorm-zon", f"Zon in W per Wp, kwartier: {I.get('pvbron', 'PVGIS 2023')}", pvv)
            esi.profiles.profile.extend([pa, pz])
            if True:                                                # altijd erbij: ook in het net-bestand kan iemand er een warmtepomp mee toevoegen
                pw_ = ts("vorm-warmtepomp", f"Stroomvraag warmtepomp per woning in W: uurgas {N['buurt']} x {KWH_PER_M3} kWh/m3 x {KETEL} / COP {COP}, gelijk verdeeld over {wsum} woningen", wp_w / max(wsum, 1)); esi.profiles.profile.append(pw_)
        imp = esdl.Import(id="NET-HS", name=f"Net {OS['hs_kv']:.0f} kV", power=OS["mva"] * OS["trafos"] * 1e6, geometry=esdl.Point(lat=OS["lat"] + .0004, lon=OS["lon"])); top.asset.append(imp); io_ = port(imp, esdl.OutPort, "NET-HS-uit")
        rail = esdl.Bus(id="OS-MS-RAIL", name=f"{OS['naam']} 10 kV-rail", voltage=OS["ms_kv"] * 1e3, geometry=esdl.Point(lat=OS["lat"], lon=OS["lon"])); top.asset.append(rail)
        ri, ro = port(rail, esdl.InPort, "OS-MS-RAIL-in"), port(rail, esdl.OutPort, "OS-MS-RAIL-uit")
        if ess:
            kosten(imp, 0.9); io_.connectedTo.append(ri)
            ex = esdl.Export(id="NET-HS-terug", name="Teruglevering naar het hogere net", power=OS["mva"] * OS["trafos"] * 1e6, geometry=esdl.Point(lat=OS["lat"] + .0004, lon=OS["lon"] + .0004)); top.asset.append(ex); kosten(ex, 0.1)
            ro.connectedTo.append(port(ex, esdl.InPort, "NET-HS-terug-in"))
        else:
            for i in range(OS["trafos"]):
                t = esdl.Transformer(id=f"OS-T{i+1}", name=f"{OS['naam']} trafo {i+1} (aanname {OS['mva']:.0f} MVA)", capacity=OS["mva"] * 1e6, voltagePrimary=OS["hs_kv"] * 1e3,
                                     voltageSecundary=OS["ms_kv"] * 1e3, geometry=esdl.Point(lat=OS["lat"] + .0002, lon=OS["lon"] + (i - .5) * .0004)); top.asset.append(t)
                io_.connectedTo.append(port(t, esdl.InPort, t.id + "-in")); port(t, esdl.OutPort, t.id + "-uit").connectedTo.append(ri)
        ms, side = {}, {}
        if not ess: side.update({f"OS-T{i+1}": dict(uk=OS["uk"], pk=OS["uk"] * 0.05) for i in range(OS["trafos"])})
        for s in ST:                                                # stations: 10 kV-rail, trafo, 400 V-rail
            pt = lambda dy=0.0, dx=0.0, s=s: esdl.Point(lat=s["lat"] + dy, lon=s["lon"] + dx)
            m = esdl.Joint(id=s["id"] + "-MS", name=f"{s['id']} 10 kV-rail", geometry=pt()); a.asset.append(m); ms[s["id"]] = (port(m, esdl.InPort, m.id + "-in"), port(m, esdl.OutPort, m.id + "-uit"))
            t = esdl.Transformer(id=s["id"], name=f"{N['buurt']} {s['id']}", capacity=s["kva"] * 1000, voltagePrimary=TRAFO["ms_kv"] * 1e3, voltageSecundary=400.0, originalIdInSource=s["liander_id"],
                                 description=f"Liander: capaciteit {s['kva']:.0f}, gemeten piek {s['piek_kw']:.0f} kW; {s['woningen']} woningen (BAG, dichtstbijzijnde trafo)", geometry=pt()); a.asset.append(t)
            ms[s["id"]][1].connectedTo.append(port(t, esdl.InPort, t.id + "-in")); l = esdl.Joint(id=s["id"] + "-LS", name=f"{s['id']} 400 V-rail", geometry=pt()); a.asset.append(l)
            li, lo = port(l, esdl.InPort, l.id + "-in"), port(l, esdl.OutPort, l.id + "-uit"); port(t, esdl.OutPort, t.id + "-uit").connectedTo.append(li); side[s["id"]] = dict(uk=TRAFO["uk"], pk=TRAFO["pk"], rated_u1_kv=TRAFO["ms_kv"], rated_u2_kv=TRAFO["ls_kv"])   # nominale trafospanning 10,5 kV: past niet in ESDL
            if soort in ("huishoudens", "huishoudens_wp", "huishoudens_kaal") and s["woningen"]:
                w_per = s["piek_kw"] * 1000 / s["woningen"]
                for h in W[W.trafo == s["id"]].itertuples():
                    d = esdl.ElectricityDemand(id="W-" + h.bag_id, name=h.adres, power=round(w_per, 2), originalIdInSource="BAG:" + h.bag_id, geometry=esdl.Point(lat=h.lat, lon=h.lon)); a.asset.append(d)
                    di = port(d, esdl.InPort, d.id + "-in"); lo.connectedTo.append(di); di.profile.append(esdl.ProfileReference(id=d.id + "-p", reference=pa, multiplier=round(w_per, 2)))
                    if wpv:
                        hp = esdl.HeatPump(id="WP-" + h.bag_id, name=f"Warmtepomp {h.adres}", power=round(wp_w.max() / max(wsum, 1) * COP, 1), COP=COP, geometry=esdl.Point(lat=h.lat, lon=h.lon)); a.asset.append(hp)
                        hi = port(hp, esdl.InPort, hp.id + "-in"); lo.connectedTo.append(hi); hi.profile.append(esdl.ProfileReference(id=hp.id + "-p", reference=pw_, multiplier=1.0)); continue
                    if soort == "huishoudens_kaal": continue             # alleen verbruik: geen paneel, geen warmtepomp
                    zp = esdl.PVInstallation(id="Z-" + h.bag_id, name=f"Zonnepaneel {h.adres}", power=PANEEL_W, originalIdInSource="EDR:pv/jinko-tigerneo-445", geometry=esdl.Point(lat=h.lat, lon=h.lon)); a.asset.append(zp)
                    zo = port(zp, esdl.OutPort, zp.id + "-uit"); zo.connectedTo.append(li); zo.profile.append(esdl.ProfileReference(id=zp.id + "-p", reference=pz, multiplier=PANEEL_W))
            else:
                d = esdl.ElectricityDemand(id=s["id"] + "-VRAAG", name=f"Bestaande vraag {s['id']} ({s['woningen']} woningen)", power=s["piek_kw"] * 1000, geometry=pt(-.00012)); a.asset.append(d)
                di = port(d, esdl.InPort, d.id + "-in"); lo.connectedTo.append(di)
                if ess:
                    di.profile.append(ts(d.id + "-p", "vraag " + s["id"], vorm * s["piek_kw"] * 1000)); kosten(d, 0.5)
                    zp = esdl.PVInstallation(id=s["id"] + "-ZON", name=f"{s['woningen']} x paneel 445 Wp + bestaande teruglevering", power=max(s["woningen"], 1) * PANEEL_W, geometry=pt(.00012)); a.asset.append(zp); kosten(zp, 0.1)
                    zo = port(zp, esdl.OutPort, zp.id + "-uit"); zo.connectedTo.append(li)
                    zo.profile.append(ts(zp.id + "-p", "zon " + s["id"], pvv * s["woningen"] * PANEEL_W + inv_kw * 1000 * (s["woningen"] / wsum if wsum else 0)))
                    if wpv and s["woningen"]:
                        wd = esdl.ElectricityDemand(id=s["id"] + "-WP", name=f"Warmtepompen {s['id']} ({s['woningen']} woningen)", power=round(float(wp_w.max()) * s["woningen"] / wsum, 1), geometry=pt(-.00024)); a.asset.append(wd); kosten(wd, 0.5)
                        wi = port(wd, esdl.InPort, wd.id + "-in"); lo.connectedTo.append(wi); wi.profile.append(ts(wd.id + "-p", "warmtepompen " + s["id"], wp_w * s["woningen"] / wsum))
                else:
                    di.profile.append(esdl.ProfileReference(id=d.id + "-p", reference=pa, multiplier=s["piek_kw"] * 1000))
        nst = len(ST); ko = N["netopening_na_segment"]
        for j, L in enumerate(N["kabel_km"]):                       # kabel j loopt van knoop j naar knoop j+1 (0 en nst+1 zijn de rail)
            A_ = (OS["lat"], OS["lon"]) if j == 0 else (ST[j - 1]["lat"], ST[j - 1]["lon"]); B_ = (OS["lat"], OS["lon"]) if j == nst else (ST[j]["lat"], ST[j]["lon"])
            side[f"K{j+1:02d}"] = dict(r_ohm=KABEL["r_ohm_km"] * L, x_ohm=KABEL["x_ohm_km"] * L, c_uf=KABEL["c_uf_km"] * L, i_max_a=KABEL["i_max_a"])
            if ess and j == ko:
                continue                                            # ESSIM-variant: netopening = kabel weglaten, twee stralen vanaf de rail
            c = esdl.ElectricityCable(id=f"K{j+1:02d}", name=f"Ringkabel {j+1}", length=L * 1000, capacity=KABEL_W, geometry=esdl.Line(point=[esdl.Point(lat=p_[0], lon=p_[1]) for p_ in (N.get("kabel_route") or {j: [A_, B_]})[j]]))
            a.asset.append(c); ci, co = port(c, esdl.InPort, c.id + "-in"), port(c, esdl.OutPort, c.id + "-uit")
            links_uit = ro if j == 0 else ms[ST[j - 1]["id"]][1]; rechts_in = ri if j == nst else ms[ST[j]["id"]][0]
            if ess and j > ko:                                      # tweede straal wordt van de andere kant gevoed: richting omdraaien
                bron_uit = ro if j == nst else ms[ST[j]["id"]][1]; doel_in = ms[ST[j - 1]["id"]][0]
                bron_uit.connectedTo.append(ci); co.connectedTo.append(doel_in)
            else:
                links_uit.connectedTo.append(ci); co.connectedTo.append(rechts_in)
                if j == ko and not ess:
                    c.state = esdl.AssetStateEnum.DISABLED; c.name += " (netopening)"
        naam = {"net": "net", "huishoudens": "huishoudens_zon", "essim": "essim", "huishoudens_wp": "huishoudens_warmtepomp", "essim_wp": "essim_warmtepomp", "huishoudens_kaal": "huishoudens_verbruik"}[soort]; pad = f"{D}/{slug(N['buurt'])}_{naam}_{week}.esdl"
        esh.save(pad); json.dump(dict(toelichting="Elektrische gegevens die niet in ESDL passen, per ESDL-id; alle waarden zijn aannames.", elementen=side), open(pad.replace(".esdl", ".electrical.json"), "w"), indent=1)
        return pad
    for soort in ("net", "huishoudens_kaal", "huishoudens", "essim", "huishoudens_wp", "essim_wp"):
        uit[f"{soort} {week}"] = bouw(soort)
    return uit


# ============================================================ 6. CONTROLE
def controle(N, I, W, R, reeks, stat, net, PAR, esdl_pad, D):
    import esdl, pypowsybl.network as pn, pypowsybl.loadflow as lf
    from esdl.esdl_handler import EnergySystemHandler
    from shapely.geometry import Point
    ST = N["stations"]; C = []
    def chk(naam, ok, detail=""):
        C.append((naam, bool(ok), detail))
    e = I["e"]
    gat = e.index.to_series().diff().dropna(); gat = gat[gat != pd.Timedelta("15min")]
    chk("Profiel: heel jaar in kloktijd (35.040 kwartieren; alleen het wintertijd-uur dubbel en het zomertijd-uur leeg)",
        len(e) + I["dubbele_kwartieren"] == 35040 and I["dubbele_kwartieren"] == 4 and len(gat) == 1 and str(gat.index[0])[:10] == "2026-03-29",
        f"{len(e) + I['dubbele_kwartieren']} rijen; 4 dubbele kwartieren op 26-10-2025 samengevoegd; gat op {gat.index[0] if len(gat) else '-'}")
    chk("Profiel: vlaggen in orde (>=10 aansluitingen, geen uitschieter)", (e[[c for c in e.columns if c.startswith("vlag")]].fillna(1) == 1).all().all(), "")
    for w, (a, z) in WEKEN.items():
        chk(f"Week {w}: 672 kwartieren", len(e.loc[a:z]) == 672, "")
    chk("Trafo's: elke Liander-trafo met deze buurtcode zit in het net", len(ST) == len(I["T"]), f"{len(ST)} trafo's, {sum(s['kva'] for s in ST):.0f} kVA, som pieken {sum(s['piek_kw'] for s in ST):.0f} kW")
    chk("Woningen in de casus: uniek, binnen de buurtgrens, elk aan één trafo", W.bag_id.is_unique and all(I["poly"].contains(Point(r.lon, r.lat)) for r in W.itertuples()) and sum(s["woningen"] for s in ST) == len(W), f"{len(W)} woningen, {N['andere_verblijfsobjecten']} andere verblijfsobjecten")
    chk("Net: ring gesloten met netopening", len(N["kabel_km"]) == len(ST) + 1 and 0 <= N["netopening_na_segment"] <= len(ST), f"{sum(N['kabel_km']):.2f} km")
    lg = N.get("ligging", {})
    if lg.get("gebruikt"):
        ver = [x for x in lg["ms_afstand_station_tot_kabel_m"][1:] if x > 15]
        chk("Ligging (Liander): elk ringsegment loopt over een echt middenspanningstracé; minstens 90% van de trafo's ligt binnen 15 m van een MS-kabel en elke trafo binnen 15 m van een LS-kabel",
            lg["ringsegmenten_via_kabeltrace"] == lg["ringsegmenten"] and len(ver) <= 0.1 * len(ST) and max(lg["ls_afstand_station_tot_kabel_m"]) <= 15,
            f"{lg['ringsegmenten_via_kabeltrace']} van {lg['ringsegmenten']} segmenten; {len(ver)} trafo('s) verder dan 15 m van een MS-kabel" + (f" (tot {max(ver):.0f} m, met een recht stuk aangesloten)" if ver else "") + f"; trafo tot LS-kabel max {max(lg['ls_afstand_station_tot_kabel_m']):.1f} m; onderstation tot MS-kabel {lg['ms_afstand_station_tot_kabel_m'][0]:.1f} m")
        chk("Ligging (Liander): minstens 90% van de woningen in de casus via een laagspanningskabel aan haar trafo gekoppeld", lg["woningen_via_kabel"] >= 0.9 * len(W),
            f"buurt {lg['woningen_in_buurt']} woningen: {lg['woningen_in_casus']} in de casus ({lg['woningen_via_kabel']} via kabel, {lg['woningen_via_afstand']} via afstand), {lg['gevoed_vanuit_ander_station']} hangen via de kabel aan een ander station en vallen buiten de casus; "
            f"{lg['andere_trafo_dan_dichtstbijzijnde']} kregen een andere trafo dan de dichtstbijzijnde; kabellengte mediaan {lg['kabel_m_mediaan']:.0f} m, 95% onder {lg['kabel_m_p95']:.0f} m")
    chk("Loadflow: alle berekeningen geconvergeerd", stat["niet_geconvergeerd"] == 0, f"{stat['loadflows']} loadflows in {stat['seconden']} s")
    r = reeks[("winter", "nu")]; k = int(np.argmax(r["os_mw"])); som = r["P"][k].sum() / 1000; verlies = r["os_mw"][k] - som
    chk("Vermogensbalans op het piekkwartier: onderstation = belasting + verlies (0-3%)", 0 <= verlies / som <= 0.03, f"{r['os_mw'][k]:.3f} MW = {som:.3f} + {verlies*1000:.1f} kW verlies ({verlies/som*100:.2f}%)")
    # --- tweede rekenkern: power-grid-model op hetzelfde kwartier
    try:
        from power_grid_model import PowerGridModel, initialize_array, LoadGenType, WindingType, BranchSide
        nst = len(ST); node = initialize_array("input", "node", 2 + 2 * nst); node["id"] = np.arange(2 + 2 * nst); node["u_rated"] = [OS["hs_kv"] * 1e3, 10e3] + [10e3] * nst + [400.0] * nst
        tr = initialize_array("input", "transformer", OS["trafos"] + nst); tid = 1000
        def zet(i, f, t, u1, u2, sn, uk, pk):
            tr["id"][i] = tid + i; tr["from_node"][i] = f; tr["to_node"][i] = t; tr["from_status"][i] = tr["to_status"][i] = 1; tr["u1"][i] = u1; tr["u2"][i] = u2; tr["sn"][i] = sn; tr["uk"][i] = uk; tr["pk"][i] = pk
            tr["i0"][i] = 0; tr["p0"][i] = 0; tr["winding_from"][i] = WindingType.wye_n; tr["winding_to"][i] = WindingType.wye_n; tr["clock"][i] = 0; tr["tap_side"][i] = BranchSide.from_side
            tr["tap_pos"][i] = tr["tap_min"][i] = tr["tap_max"][i] = tr["tap_nom"][i] = 0; tr["tap_size"][i] = 0
        for i in range(OS["trafos"]):
            zet(i, 0, 1, OS["hs_kv"] * 1e3, OS["ms_kv"] * 1e3, OS["mva"] * 1e6, OS["uk"] * math.sqrt(1 + 0.05 ** 2), OS["uk"] * 0.05 * OS["mva"] * 1e6)
        for j, s in enumerate(ST):
            zet(OS["trafos"] + j, 2 + j, 2 + nst + j, TRAFO["ms_kv"] * 1e3, 400.0, s["kva"] * 1e3, TRAFO["uk"], TRAFO["pk"] * s["kva"] * 1e3)
        seg = [(j, L) for j, L in enumerate(N["kabel_km"])]; ln = initialize_array("input", "line", len(seg)); nd = [1] + [2 + j for j in range(nst)] + [1]
        for j, L in seg:
            ln["id"][j] = 2000 + j; ln["from_node"][j] = nd[j]; ln["to_node"][j] = nd[j + 1]; ln["from_status"][j] = 1; ln["to_status"][j] = 0 if j == N["netopening_na_segment"] else 1
            ln["r1"][j] = KABEL["r_ohm_km"] * L; ln["x1"][j] = KABEL["x_ohm_km"] * L; ln["c1"][j] = KABEL["c_uf_km"] * 1e-6 * L; ln["tan1"][j] = 0; ln["i_n"][j] = KABEL["i_max_a"]
        src = initialize_array("input", "source", 1); src["id"] = [3000]; src["node"] = [0]; src["status"] = 1; src["u_ref"] = 1.0
        ld = initialize_array("input", "sym_load", nst); ld["id"] = 4000 + np.arange(nst); ld["node"] = 2 + nst + np.arange(nst); ld["status"] = 1; ld["type"] = LoadGenType.const_power
        ld["p_specified"] = r["P"][k] * 1000; ld["q_specified"] = r["Q"][k] * 1000
        out = PowerGridModel({"node": node, "transformer": tr, "line": ln, "source": src, "sym_load": ld}).calculate_power_flow(error_tolerance=1e-10)
        v_pgm = out["node"]["u"][2 + nst:] / 400.0; dv = np.abs(v_pgm - r["vls"][k]).max(); tl_pgm = out["transformer"]["loading"][OS["trafos"]:] * 100; dt_ = np.abs(tl_pgm - r["tl"][k]).max()
        chk("Tweede rekenkern (power-grid-model) geeft dezelfde spanning en trafobelasting", dv < 1e-3 and dt_ < 0.5, f"grootste verschil spanning {dv:.5f} pu, trafobelasting {dt_:.2f} procentpunt")
    except Exception as ex:
        chk("Tweede rekenkern (power-grid-model)", False, f"niet gelukt: {type(ex).__name__}: {ex}")
    # --- ESDL teruglezen met pyESDL
    for soort_week, pad in esdl_pad.items():
        soort, week_ = soort_week.split()
        es = EnergySystemHandler().load_file(pad); A = [x for x in es.eAllContents() if isinstance(x, esdl.EnergyAsset)]
        los = [p for a_ in A for p in a_.port if not p.connectedTo]; zc = [p for a_ in A for p in a_.port if p.carrier is None]
        vraag = [a_ for a_ in A if isinstance(a_, esdl.ElectricityDemand) and not a_.id.endswith("-WP")]; zon = [a_ for a_ in A if isinstance(a_, esdl.PVInstallation)]
        zp = [a_ for a_ in vraag if not any(p.profile for p in a_.port)]
        ok = not los and not zc and not zp and abs(sum(v.power for v in vraag) - sum(s["piek_kw"] for s in ST) * 1000) < 1 * len(vraag)
        det = f"{len(A)} assets, {len(vraag)} vraag ({sum(v.power for v in vraag)/1000:.0f} kW), {len(zon)} zon ({sum(z.power for z in zon)/1000:.0f} kWp)"
        if soort == "huishoudens":
            pz = next(p for p in es.energySystemInformation.profiles.profile if p.id == "vorm-zon"); mx = max(pz.values)
            leeg = sum(1 for s_ in ST if s_['woningen'] == 0)
            ok = ok and len(vraag) == len(W) + leeg and len(zon) == len(W) and 0.05 < mx < 1.05
            det += f"; zonprofiel max {mx:.2f} W per Wp; {leeg} trafo's zonder woningen houden hun eigen vraag"
            # dezelfde som uit de ESDL: trafo S met de meeste woningen, één kwartier rond het middaguur
            B = belasting(N, I, week_, "1 paneel per woning"); kk = int(np.argmax(B["pv"])); j = int(np.argmax([s["woningen"] for s in ST])); sid = ST[j]["id"]
            ls = next(a_ for a_ in A if a_.id == sid + "-LS"); pa = next(p for p in es.energySystemInformation.profiles.profile if p.id == "vorm-afname")
            vr = sum(p.profile[0].multiplier * pa.values[kk] for q in ls.port[1].connectedTo for p in [q] if p.profile) / 1000
            zn = sum(q.profile[0].multiplier * pz.values[kk] for q in ls.port[0].connectedTo if q.profile) / 1000
            ref = B["basis"][kk, j] - B["nieuw_zon"][kk, j]
            ok = ok and abs((vr - zn) - ref) < 0.05
            det += f"; {sid} om {B['tijd'][kk]}: ESDL {vr - zn:.2f} kW, simulatie {ref:.2f} kW (zonder bestaande teruglevering)"
        chk(f"ESDL {soort} ({week_}): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig", ok, det)
    # --- CGMES heen en terug
    os.makedirs(f"{D}/cgmes", exist_ok=True); B = belasting(N, I, "winter", "nu"); kk = int(np.argmax(B["P"].sum(axis=1)))
    net.update_loads(id=[s["id"] + "_L" for s in ST], p0=B["P"][kk] / 1000, q0=B["Q"][kk] / 1000); lf.run_ac(net, PAR); naam = slug(N["buurt"])
    net.save(f"{D}/cgmes/{naam}", format="CGMES", parameters={"iidm.export.cgmes.cim-version": "100"})
    with zipfile.ZipFile(f"{D}/cgmes/{naam}_CGMES3.zip", "w", zipfile.ZIP_DEFLATED) as z:
        for f in sorted(os.listdir(f"{D}/cgmes")):
            if f.endswith(".xml"):
                z.write(f"{D}/cgmes/{f}", f)
    tb = pn.load(f"{D}/cgmes/{naam}_CGMES3.zip"); rr = lf.run_ac(tb, lf.Parameters(distributed_slack=False))
    p_or = net.get_2_windings_transformers().p1[["OS_T1", "OS_T2"]].sum(); T2 = tb.get_2_windings_transformers(); p_tb = T2.sort_values("rated_s", ascending=False).p1.iloc[:2].abs().sum()
    chk("CGMES 3.0: geschreven, teruggelezen, zelfde aantallen en zelfde stroom door het onderstation", len(tb.get_lines()) == len(net.get_lines()) and len(T2) == len(net.get_2_windings_transformers()) and int((tb.get_loads().p0 > 0).sum()) == len(ST) and rr[0].status.name == "CONVERGED" and abs(p_tb - p_or) < 0.01 * abs(p_or),
        f"{len(tb.get_lines())} kabels, {len(T2)} trafo's, {int((tb.get_loads().p0 > 0).sum())} belastingen; het voedende net komt terug als injectie van {-tb.get_loads().p0.min():.3f} MW; onderstation {p_or:.3f} MW origineel, {p_tb:.3f} MW na teruglezen")
    md = [f"# Controle {N['buurt']}", "", "| Controle | Uitkomst | Toelichting |", "|---|---|---|"] + [f"| {n_} | {'goed' if ok else 'FOUT'} | {d} |" for n_, ok, d in C]
    open(f"{D}/controle.md", "w").write("\n".join(md) + "\n")
    return C


# ============================================================ 7. PLAATJES
def basiskaart(ax, lon0, lat0, lon1, lat1, zoom=16):
    """OpenStreetMap-achtergrond; valt stil terug op een witte achtergrond als de tegels niet bereikbaar zijn."""
    try:
        import matplotlib.image as mpimg
        n = 2 ** zoom; tx = lambda lon: (lon + 180) / 360 * n; ty = lambda lat: (1 - math.asinh(math.tan(math.radians(lat))) / math.pi) / 2 * n
        x0, x1, y0, y1 = int(tx(lon0)), int(tx(lon1)), int(ty(lat1)), int(ty(lat0))
        if (x1 - x0 + 1) * (y1 - y0 + 1) > 80:
            return basiskaart(ax, lon0, lat0, lon1, lat1, zoom - 1)
        os.makedirs(f"{BRON}/tegels", exist_ok=True); rijen = []
        for y in range(y0, y1 + 1):
            rij = []
            for x in range(x0, x1 + 1):
                f = haal(f"https://tile.openstreetmap.org/{zoom}/{x}/{y}.png", f"{BRON}/tegels/{zoom}_{x}_{y}.png", t=30); rij.append(mpimg.imread(f)[:, :, :3])
            rijen.append(np.hstack(rij))
        img = np.vstack(rijen); lon_ = lambda x: x / n * 360 - 180; lat_ = lambda y: math.degrees(math.atan(math.sinh(math.pi * (1 - 2 * y / n))))
        merc = lambda lat: math.degrees(math.asinh(math.tan(math.radians(lat))))
        ax.imshow(img * 0.55 + 0.45, extent=[lon_(x0), lon_(x1 + 1), merc(lat_(y1 + 1)), merc(lat_(y0))], zorder=0, aspect="auto"); return True
    except Exception:
        return False
merc = lambda lat: np.degrees(np.arcsinh(np.tan(np.radians(lat))))          # y-as in mercator, zodat de tegels passen


def plaatjes(N, W, reeks, D):
    import matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt
    ST = N["stations"]; cm = plt.get_cmap("tab20"); col = {s["id"]: cm(i % 20) for i, s in enumerate(ST)}
    lo = list(W.lon) + [OS["lon"]] + [s["lon"] for s in ST] + [p[1] for r_ in N.get("kabel_route", []) for p in r_]; la = list(W.lat) + [OS["lat"]] + [s["lat"] for s in ST] + [p[0] for r_ in N.get("kabel_route", []) for p in r_]; dx = (max(lo) - min(lo)) * .06; dy = (max(la) - min(la)) * .06
    box = (min(lo) - dx, min(la) - dy, max(lo) + dx, max(la) + dy); fig, ax = plt.subplots(figsize=(13, 10.5)); tegels = basiskaart(ax, *box)
    lig = N.get("ligging", {}).get("gebruikt")
    if lig:                                                         # echte laagspanningskabels (Liander) als dunne lijnen
        from pyproj import Transformer
        from matplotlib.collections import LineCollection
        wgs = Transformer.from_crs(28992, 4326, always_xy=True); segs = []
        for p in kabelgraaf("ls_kabel")["lijnen"]:
            lo_, la_ = wgs.transform(p[:, 0], p[:, 1])
            if lo_.max() > box[0] and lo_.min() < box[2] and la_.max() > box[1] and la_.min() < box[3]: segs.append(np.column_stack([lo_, merc(la_)]))
        ax.add_collection(LineCollection(segs, colors="#555", linewidths=.5, alpha=.55, zorder=1.5))
    ax.scatter(W.lon, merc(W.lat), s=7, c=[col[t] for t in W.trafo], alpha=.9, zorder=2, linewidths=0)
    xs = [OS["lon"]] + [s["lon"] for s in ST] + [OS["lon"]]; ys = [OS["lat"]] + [s["lat"] for s in ST] + [OS["lat"]]
    for j in range(len(xs) - 1):
        o = j == N["netopening_na_segment"]; R_ = np.array(N["kabel_route"][j]) if N.get("kabel_route") else np.array([[ys[j], xs[j]], [ys[j + 1], xs[j + 1]]])
        ax.plot(R_[:, 1], merc(R_[:, 0]), color="#b9770e", lw=1.6 if o else 3.2, ls=":" if o else "-", zorder=3)
    for s in ST:
        ax.scatter(s["lon"], merc(s["lat"]), s=max(s["kva"] / 1.4, 120), color=col[s["id"]], ec="k", lw=1.6, zorder=4)
        ax.annotate(f"{s['id']}\n{s['kva']:.0f} kVA", (s["lon"], merc(s["lat"])), fontsize=7.5, ha="center", va="center", zorder=5, fontweight="bold")
    ax.scatter(OS["lon"], merc(OS["lat"]), marker="s", s=330, color="k", zorder=6)
    ax.annotate(OS["naam"] + "\n50/10 kV", (OS["lon"], merc(OS["lat"])), xytext=(0, 16), textcoords="offset points", ha="center", fontsize=11, fontweight="bold", bbox=dict(fc="white", ec="k", boxstyle="round,pad=0.25"), zorder=7)
    ax.set_xlim(box[0], box[2]); ax.set_ylim(merc(box[1]), merc(box[3])); ax.set_aspect(1.0); ax.axis("off")
    ax.set_title(f"{N['buurt']}, {GEMEENTE}: {len(ST)} trafo's op één 10 kV-ring, {len(W)} woningen", fontsize=16, fontweight="bold", loc="left")
    fig.text(0.02, 0.02, ("Stip = woning (BAG), gekleurd naar de trafo waar de laagspanningskabel (grijs, Liander) het kortst naartoe loopt. Oranje: ring over echte middenspanningstracés.\nAanname: welke trafo's samen een ring vormen, de netopening (stippellijn) en dat alle kabels doorverbonden zijn."
              if lig else "Stip = woning (BAG), gekleurd naar dichtstbijzijnde trafo. Trafo's: Liander open data. Geconstrueerd: ringroute, netopening (stippellijn), koppeling woning-trafo.")
             + ("  Kaart © OpenStreetMap" if tegels else ""), fontsize=9.5, color="#333")
    fig.savefig(f"{D}/kaart.png", dpi=110, bbox_inches="tight"); plt.close(fig)
    KL = {"nu": "#34495e", "1 paneel per woning": "#27ae60", "10 panelen per woning": "#c0392b", "warmtepomp in elke woning": "#8e44ad"}
    fig, ax = plt.subplots(2, 3, figsize=(20, 10.5), gridspec_kw={"width_ratios": [1.5, 1, 1]})
    for i, w in enumerate(WEKEN):
        for sc, c in KL.items():
            r = reeks[(w, sc)]; ax[i, 0].plot(r["tijd"], r["os_mw"], color=c, lw=1.4, label=sc)
        ax[i, 0].axhline(0, color="k", lw=.6); ax[i, 0].set_ylabel("MW op de ring (onder nul = terug naar het onderstation)"); ax[i, 0].set_title(f"{WEEKNAAM[w]}: vermogen over de ring per kwartier"); ax[i, 0].legend(loc="best", fontsize=9)
        x = np.arange(len(ST))
        for k, (sc, c) in enumerate(KL.items()):
            ax[i, 1].bar(x + (k - 1.5) * .21, reeks[(w, sc)]["tl"].max(axis=0), .21, color=c)
        ax[i, 1].axhline(100, ls="--", color="k"); ax[i, 1].set_xticks(x); ax[i, 1].set_xticklabels([s["id"] for s in ST], rotation=90, fontsize=8); ax[i, 1].set_ylabel("hoogste trafobelasting in de week (% van kVA)"); ax[i, 1].set_title("Per trafo")
        for sc, c in KL.items():
            r = reeks[(w, sc)]; ax[i, 2].fill_between(r["tijd"], r["vls"].min(axis=1), r["vls"].max(axis=1), color=c, alpha=.4, label=sc)
        ax[i, 2].set_ylabel("spanning op de 400 V-rail van de trafo's (pu)"); ax[i, 2].set_title("Spanning: band over alle trafo's")
        ax[i, 0].tick_params(axis="x", rotation=30); ax[i, 2].tick_params(axis="x", rotation=30)
    fig.suptitle(f"{N['buurt']}: wat kan het net aan? Kwartiersimulatie met AC-loadflow", fontsize=17, fontweight="bold"); fig.tight_layout(); fig.savefig(f"{D}/resultaat_weken.png", dpi=95); plt.close(fig)


# ============================================================ 8. STURING
def casus(b):
    D = os.path.join(HIER, "casus", slug(b)); os.makedirs(D, exist_ok=True); t0 = time.time()
    I = lees(b); N, W = maak_net(b, I); W.to_csv(f"{D}/woningen_bag.csv", index=False)
    R, reeks, stat, net, PAR = simuleer(N, I, D); json.dump(N, open(f"{D}/net.json", "w"), indent=1)
    net.save(f"{D}/{slug(b)}.xiidm", format="XIIDM")
    pad = maak_esdl(N, I, W, D); C = controle(N, I, W, R, reeks, stat, net, PAR, pad, D); plaatjes(N, W, reeks, D)
    pd.set_option("display.width", 250); print(R.drop(columns="buurt").to_string(index=False))
    print(f"\n{b}: {len(N['stations'])} trafo's, {len(W)} woningen, {stat['loadflows']} loadflows, {time.time()-t0:.0f} s")
    for n_, ok, d in C:
        print(("  goed  " if ok else "  FOUT  ") + n_ + (f"  [{d}]" if d else ""))
    return all(ok for _, ok, _ in C)


def overzicht():
    import matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt
    gj = json.load(open(f"{BRON}/buurten_{slug(GEMEENTE)}.geojson")); KL = ["#1f77b4", "#d35400", "#27ae60", "#8e44ad", "#c0392b", "#16a085"]
    Ns = [json.load(open(f"{HIER}/casus/{slug(b)}/net.json")) for b in BUURTEN]; Rk = [pd.read_pickle(f"{HIER}/casus/{slug(b)}/reeksen.pkl") for b in BUURTEN]
    Ws = [pd.read_csv(f"{HIER}/casus/{slug(b)}/woningen_bag.csv") for b in BUURTEN]; R = pd.concat([pd.read_csv(f"{HIER}/casus/{slug(b)}/resultaat_weken.csv") for b in BUURTEN])
    R.to_csv(f"{HIER}/overzicht_resultaten.csv", index=False)
    lo = [s["lon"] for N in Ns for s in N["stations"]] + [OS["lon"]]; la = [s["lat"] for N in Ns for s in N["stations"]] + [OS["lat"]]
    box = (min(lo) - .012, min(la) - .004, max(lo) + .012, max(la) + .004); fig, ax = plt.subplots(figsize=(14.5, 10.5)); tegels = basiskaart(ax, *box, zoom=15)
    code = {N["buurtcode"]: i for i, N in enumerate(Ns)}
    for f in gj["features"]:
        i = code.get(f["properties"]["buurtcode"]); g = f["geometry"]
        if i is None:
            continue
        for poly in ([g["coordinates"]] if g["type"] == "Polygon" else g["coordinates"]):
            xy = np.array(poly[0]); ax.fill(xy[:, 0], merc(xy[:, 1]), fc=KL[i], alpha=.16, ec=KL[i], lw=1.5, zorder=1)
    for i, (N, W) in enumerate(zip(Ns, Ws)):
        st = N["stations"]; ax.scatter(W.lon, merc(W.lat), s=2.5, color=KL[i], alpha=.55, zorder=2, linewidths=0)
        xs = [OS["lon"]] + [s["lon"] for s in st] + [OS["lon"]]; ys = [OS["lat"]] + [s["lat"] for s in st] + [OS["lat"]]
        for j in range(len(xs) - 1):
            o = j == N["netopening_na_segment"]; R_ = np.array(N["kabel_route"][j]) if N.get("kabel_route") else np.array([[ys[j], xs[j]], [ys[j + 1], xs[j + 1]]])
            ax.plot(R_[:, 1], merc(R_[:, 0]), color=KL[i], lw=1.2 if o else 2.6, ls=":" if o else "-", zorder=3)
        ax.scatter([s["lon"] for s in st], merc(np.array([s["lat"] for s in st])), s=[max(s["kva"] / 5, 30) for s in st], color=KL[i], ec="white", lw=1, zorder=4)
        cx = np.mean([s["lon"] for s in st]); cy = np.mean([s["lat"] for s in st]); vx, vy = (cx - OS["lon"]) * 0.61, cy - OS["lat"]; vn = math.hypot(vx, vy) or 1
        cx += vx / vn * 0.0052 / 0.61; cy += vy / vn * 0.0052                                # label naar buiten schuiven, weg van het onderstation
        ax.annotate(f"{i+1}  {N['buurt']}\n{len(st)} trafo's · {N['woningen']} woningen", (cx, merc(cy)), ha="center", va="center", fontsize=10.5, color=KL[i], fontweight="bold", bbox=dict(fc="white", ec=KL[i], boxstyle="round,pad=0.3", alpha=.93), zorder=6)
    ax.scatter(OS["lon"], merc(OS["lat"]), marker="s", s=380, color="k", zorder=7)
    ax.annotate(OS["naam"] + "  50/10 kV", (OS["lon"], merc(OS["lat"])), xytext=(0, -26), textcoords="offset points", ha="center", fontsize=11, fontweight="bold", bbox=dict(fc="white", ec="k", boxstyle="round,pad=0.3"), zorder=5)
    ax.set_xlim(box[0], box[2]); ax.set_ylim(merc(box[1]), merc(box[3])); ax.set_aspect(1.0); ax.axis("off")
    ax.set_title("Zes buurten in Leiden, elk op een eigen 10 kV-ring vanaf onderstation Leiden Noord", fontsize=17, fontweight="bold", loc="left")
    fig.text(0.02, 0.02, "Echt: trafo's en kabeltracés (Liander), woningen (BAG), buurtgrenzen (CBS), onderstation (OpenStreetMap). Aanname: welke trafo's samen een ring vormen en waar de netopening zit (stippellijn)." + ("  Kaart © OpenStreetMap" if tegels else ""), fontsize=10, color="#333")
    fig.savefig(f"{HIER}/overzicht_kaart.png", dpi=110, bbox_inches="tight"); plt.close(fig)
    KS = {"nu": "#34495e", "1 paneel per woning": "#27ae60", "10 panelen per woning": "#c0392b", "warmtepomp in elke woning": "#8e44ad"}
    fig, ax = plt.subplots(1, 3, figsize=(21, 6.5), gridspec_kw={"width_ratios": [1.25, 1.25, 1]})
    for a_, w in zip(ax[:2], WEKEN):
        for sc, c in KS.items():
            a_.plot(Rk[0][(w, sc)]["tijd"], sum(r[(w, sc)]["os_mw"] for r in Rk), color=c, lw=1.5, label=sc)
        a_.axhline(0, color="k", lw=.6); a_.axhline(OS["mva"] * OS["trafos"], ls="--", color="k"); a_.axhline(-OS["mva"] * OS["trafos"], ls="--", color="k")
        a_.set_title(f"Onderstation, zes ringen samen: {WEEKNAAM[w].lower()}"); a_.set_ylabel("MW (stippellijn = 2 x 20 MVA, aanname)"); a_.legend(fontsize=9); a_.tick_params(axis="x", rotation=30)
    x = np.arange(len(BUURTEN)); sel = [("zonnig", "10 panelen per woning", "#c0392b"), ("winter", "warmtepomp in elke woning", "#8e44ad"), ("zonnig", "1 paneel per woning", "#27ae60")]
    for k, (w, sc, c) in enumerate(sel):
        v = [int(R[(R.buurt == b) & (R.week == w) & (R.scenario == sc)].trafos_boven_100.iloc[0]) for b in BUURTEN]; ax[2].bar(x + (k - 1) * .27, v, .27, color=c, label=f"{sc} ({w})")
    ax[2].plot(x, [len(N["stations"]) for N in Ns], "k_", ms=22, label="aantal trafo's"); ax[2].set_xticks(x); ax[2].set_xticklabels(BUURTEN, rotation=20); ax[2].set_ylabel("trafo's boven 100%"); ax[2].set_title("Per buurt"); ax[2].legend(fontsize=9)
    fig.tight_layout(); fig.savefig(f"{HIER}/overzicht_onderstation.png", dpi=100); plt.close(fig)
    T = pd.DataFrame([dict(buurt=N["buurt"], buurtcode=N["buurtcode"], trafos=len(N["stations"]), kva=sum(s["kva"] for s in N["stations"]), som_pieken_kw=sum(s["piek_kw"] for s in N["stations"]),
                           woningen=N["woningen"], ring_km=round(sum(N["kabel_km"]), 2)) for N in Ns]); T.to_csv(f"{HIER}/overzicht_casussen.csv", index=False); print(T.to_string(index=False))
    md = ["# Controle alle casussen", ""] + [open(f"{HIER}/casus/{slug(b)}/controle.md").read() for b in BUURTEN]; open(f"{HIER}/controle_alles.md", "w").write("\n".join(md))


if __name__ == "__main__":
    stap = sys.argv[1] if len(sys.argv) > 1 else ""
    if stap == "bronnen":
        bronnen()
    elif stap == "casus":
        sys.exit(0 if casus(sys.argv[2]) else 1)
    elif stap == "weer":
        os.makedirs(BRON, exist_ok=True); weer()
    elif stap == "kabels":
        kabels()
    elif stap == "esdl":                                            # alleen de ESDL-bestanden opnieuw schrijven (net.json en woningen_bag.csv bestaan al)
        for b in (sys.argv[2:] or BUURTEN):
            D = os.path.join(HIER, "casus", slug(b)); N = json.load(open(f"{D}/net.json")); W = pd.read_csv(f"{D}/woningen_bag.csv", dtype={"bag_id": str})
            print(b, [os.path.basename(p) for p in maak_esdl(N, lees(b), W, D).values()])
    elif stap == "overzicht":
        overzicht()
    else:
        print(__doc__)

#!/usr/bin/env python3
"""Verdeel het verbruik per trafo over woningen en niet-woningen, vertrekkend vanuit het buurtprofiel (EDSN).

    python3 opbouw/verdeel.py                  # alle zes buurten: rekent, schrijft verdeling.csv en past de ESDL-bestanden in casussen/ aan
    python3 opbouw/verdeel.py Marewijk         # één buurt
    python3 opbouw/verdeel.py --alleen-rekenen # alleen verdeling.csv en de cijfers, de ESDL-bestanden blijven staan

Stap na herbouw.py en gereedschap/voor_mapeditor.py. Wat het doet, per trafo:

1. Woningen. Elke woning (BAG) krijgt het gemiddelde jaarverbruik per woning van de buurt (CBS-kerncijfers), verdeeld naar vloeroppervlak,
   met de vorm van het buurtprofiel van drie Leidse woonbuurten (bronnen/woonvorm_leiden.csv: Kloosterhof, Professorenwijk-West, Tuinstadwijk).
2. Niet-woningen. Wat er van het buurtprofiel overblijft na aftrek van alle woningen in de buurt is de vraag van de niet-woningen
   (winkels, kantoren, scholen, grote aansluitingen). Die is over de stations verdeeld naar het vloeroppervlak van de niet-woningen (BAG)
   die het dichtst bij elk station liggen. Stations buiten de casus krijgen hun deel ook; dat deel zit niet in de bestanden.
   Van een trafo gebruiken we alleen de plek en de capaciteit. De trafopiek van Liander is geen invoer maar een toets: verdeling.csv
   zet de piek van deze verdeling naast die van Liander. Waar ze ver uiteen liggen is meer data nodig.
3. Gas en stadsverwarming. Alleen het aandeel aardgaswoningen (CBS) heeft een gasprofiel en kan een warmtepomp krijgen.
   Het gas van de woningen is het CBS-gemiddelde per woning maal het aantal woningen, met de vorm van het buurtprofiel gas.

Aannames: welke woning stadsverwarming heeft is onbekend (gelijk verdeeld over de trafo's); verbruik schaalt met vloeroppervlak;
alle niet-woningen in een buurt hebben dezelfde vorm en hetzelfde verbruik per m2; een niet-woning hangt aan het dichtstbijzijnde station.
Bestanden met profielen per buurt (profiel_elk_<buurt>.csv, profiel_gas_<buurt>.csv) maakt herbouw.py bronnen; map via PROFIELEN_DIR."""
import csv, json, os, re, sys, warnings; warnings.filterwarnings("ignore")
import numpy as np, pandas as pd

HIER = os.path.dirname(os.path.abspath(__file__)); REPO = os.path.dirname(HIER); BRON = os.path.join(HIER, "bronnen"); PROF = os.environ.get("PROFIELEN_DIR", BRON)
BUURTEN = ["Noorderkwartier", "Groenoord", "Slaaghwijk", "Marewijk", "De Camp", "Stationskwartier"]
WEKEN = {"winter": ("2026-01-05", "2026-01-11 23:45"), "zonnig": ("2026-04-20", "2026-04-26 23:45")}
KWH_PER_M3, KETEL, COP = 8.79, 0.90, 2.5
M2_NW = (10, 20000)                            # idem voor niet-woningen
M2 = (25, 250)                                   # vloeroppervlak per woning begrensd, zodat een enkele uitschieter in de BAG niet alles bepaalt
slug = lambda s: re.sub(r"[^a-z0-9]+", "_", s.lower()).strip("_")


def bereken(buurt):
    """Verdeling voor één buurt. Geeft een dict met per trafo de jaarreeksen (kW per kwartier) en de kengetallen."""
    from shapely.geometry import shape, Point
    s = slug(buurt); N = json.load(open(f"{REPO}/casussen/{s}/net.json")); ST = N["stations"]; cbs = json.load(open(f"{BRON}/cbs_kerncijfers_2024.json"))["buurten"][N["buurtcode"]]
    e = pd.read_csv(f"{PROF}/profiel_elk_{s}.csv", parse_dates=["tijd"]).drop_duplicates("tijd").set_index("tijd").sort_index(); buurt_kw = e.afname_kwh.fillna(0) * 4
    g = pd.read_csv(f"{PROF}/profiel_gas_{s}.csv", parse_dates=["tijd"]).drop_duplicates("tijd").set_index("tijd").sort_index().gas_m3.fillna(0)
    r = pd.read_csv(f"{BRON}/woonvorm_leiden.csv", parse_dates=["tijd"]).set_index("tijd").deel_van_jaarverbruik.reindex(e.index).fillna(0); r = r / r.sum()
    poly = shape(next(f for f in json.load(open(f"{BRON}/buurten_leiden.geojson"))["features"] if f["properties"]["buurtnaam"] == buurt)["geometry"])
    vbo = [f for f in json.load(open(f"{BRON}/bag_{s}.json"))["features"] if "in gebruik" in f["properties"]["status"] and poly.contains(Point(*f["geometry"]["coordinates"][:2]))]
    m2 = [f["properties"]["oppervlakte"] or 0 for f in vbo if f["properties"]["gebruiksdoel"] == "woonfunctie"]
    nw = [(f["geometry"]["coordinates"][0], f["geometry"]["coordinates"][1], float(np.clip(f["properties"]["oppervlakte"] or 0, *M2_NW))) for f in vbo if f["properties"]["gebruiksdoel"] != "woonfunctie"]
    nj = niet_woningen_per_station(ST, nw)
    nb = len(m2); gem = float(np.mean(np.clip(m2, *M2))); W = pd.read_csv(f"{REPO}/casussen/{s}/woningen.csv", dtype={"bag_id": str})
    W["kwh_jaar"] = (cbs["kwh_per_woning"] * W.m2.clip(*M2) / gem).round(0)
    won_buurt_kw = nb * cbs["kwh_per_woning"] * r * 4; rest = (buurt_kw - won_buurt_kw).clip(lower=0)                 # vorm van de niet-woningen, kW voor de hele buurt
    aandeel_gas = cbs["pct_aardgaswoningen"] / 100; ngas_buurt = max(nb * aandeel_gas, 1)
    deel_won_gas = min(1.0, nb * cbs["gas_m3_per_woning"] / max(g.sum(), 1)); gas_per_gaswoning = g * deel_won_gas / ngas_buurt            # m3 per uur per aardgaswoning
    T = []
    for t in ST:
        wkw = W.kwh_jaar[W.trafo == t["id"]].sum() * r * 4; k = float(nj[len(T)]); n = int((W.trafo == t["id"]).sum()); ngas = int(round(n * aandeel_gas))
        T.append(dict(id=t["id"], kva=t["kva"], liander_piek_kw=t["piek_kw"], woningen=n, woningen_gas=ngas, woningen_stadsverwarming=int(round(n * cbs["pct_stadsverwarming"] / 100)),
                      won_kw=wkw, overig_kw=k * rest, k=k, gas_m3=gas_per_gaswoning * ngas))
    return dict(buurt=buurt, slug=s, N=N, cbs=cbs, tijd=e.index, buurt_kw=buurt_kw, rest=rest, r=r, W=W, T=T, woningen_buurt=nb, gem_m2=gem, gas_per_gaswoning=gas_per_gaswoning,
                deel_won_gas=deel_won_gas, aandeel_gas=aandeel_gas, gas=g)


def niet_woningen_per_station(ST, nw):
    """Deel van het vloeroppervlak aan niet-woningen in de buurt dat het dichtst bij elke casustrafo ligt (rechte lijn, alle stations in het gebied doen mee)."""
    from pyproj import Transformer
    from scipy.spatial import cKDTree
    rd = Transformer.from_crs("EPSG:4326", "EPSG:28992", always_xy=True); S = np.array([rd.transform(t["lon"], t["lat"]) for t in ST])
    MSg = json.load(open(f"{BRON}/liander_ligging_ms_station.geojson")); MS = np.array([f["geometry"]["coordinates"][:2] for f in MSg["features"]]); bx = MSg["bbox_wgs84"]
    C = pd.read_csv(f"{BRON}/liander_trafos.csv", sep=";", decimal=",", encoding="utf-8-sig"); C = C[C.COORDINATESYSTEM_NAME.str.contains("4326", na=False)]
    C = C[(C.POSITIONPOINT_XPOSITION > bx[0]) & (C.POSITIONPOINT_XPOSITION < bx[2]) & (C.POSITIONPOINT_YPOSITION > bx[1]) & (C.POSITIONPOINT_YPOSITION < bx[3])]
    CX = np.array([rd.transform(x, y) for x, y in zip(C.POSITIONPOINT_XPOSITION, C.POSITIONPOINT_YPOSITION)]); alle = np.vstack([MS, CX[cKDTree(MS).query(CX)[0] > 15]])
    alle = np.vstack([S, alle[cKDTree(S).query(alle)[0] > 15]])
    if not nw: return np.zeros(len(ST))
    i = cKDTree(alle).query(np.array([rd.transform(x, y) for x, y, _ in nw]))[1]; g = np.array([m for _, _, m in nw])
    return np.array([g[i == j].sum() for j in range(len(ST))]) / g.sum()


def week(reeks, wk, uur=False):
    a, z = WEKEN[wk]; x = reeks.loc[a:z]
    return x.values


def tabel(V):
    rij = []
    for t in V["T"]:
        tot = t["won_kw"] + t["overig_kw"]; w = {wk: (t["won_kw"] + t["overig_kw"]).loc[WEKEN[wk][0]:WEKEN[wk][1]].max() for wk in WEKEN}
        rij.append(dict(buurt=V["buurt"], trafo=t["id"], kva=int(t["kva"]), toets_liander_piek_kw=t["liander_piek_kw"], woningen=t["woningen"], woningen_gas=t["woningen_gas"], woningen_stadsverwarming=t["woningen_stadsverwarming"],
                        woningen_piek_kw=round(t["won_kw"].max(), 1), woningen_mwh_jaar=round(t["won_kw"].sum() / 4000, 1), niet_woningen_piek_kw=round(t["overig_kw"].max(), 1), niet_woningen_mwh_jaar=round(t["overig_kw"].sum() / 4000, 1),
                        jaarpiek_kw=round(tot.max(), 1), jaarpiek_moment=str(tot.idxmax())[:16], piek_winterweek_kw=round(w["winter"], 1), piek_zonnige_week_kw=round(w["zonnig"], 1),
                        verhouding_tot_liander=round(float(tot.max() / t["liander_piek_kw"]), 2) if t["liander_piek_kw"] else "", gas_m3_jaar=round(t["gas_m3"].sum())))
    return rij


def pas_esdl_aan(V, pad, wk):
    """Zet de nieuwe verdeling in een bestaand casusbestand (net of huishoudens_verbruik). Opnieuw draaien mag."""
    import esdl
    from esdl.esdl_handler import EnergySystemHandler
    esh = EnergySystemHandler(); es = esh.load_file(pad); esi = es.energySystemInformation; A = {a.id: a for a in es.eAllContents() if isinstance(a, esdl.EnergyAsset)}; P = {p.id: p for p in esi.profiles.profile}
    start, stap = P["vorm-afname"].startDateTime, P["vorm-afname"].timestep; el = next(c for c in esi.carriers.carrier if isinstance(c, esdl.ElectricityCommodity))
    watt = next(q for q in esi.quantityAndUnits.quantityAndUnit if q.id == "vermogen-watt"); a0, z0 = WEKEN[wk]; cbs = V["cbs"]
    def zet(pr, waarden, naam=None):
        pr.values.clear(); pr.values.extend([float(round(x, 1)) for x in waarden])
        if naam: pr.name = naam
    def nieuw(pid, naam, waarden):
        p = esdl.TimeSeriesProfile(id=pid, name=naam, startDateTime=start, timestep=stap, values=[float(round(x, 1)) for x in waarden]); p.profileQuantityAndUnit = esdl.QuantityAndUnitReference(reference=watt); return p
    r_w = V["r"].loc[a0:z0].values * 4000                                                                    # W per kWh jaarverbruik
    gas_w = V["gas_per_gaswoning"].loc[a0:z0].values.repeat(4) * KWH_PER_M3 * 1000                            # W gas per aardgaswoning, kwartierstappen
    wp_w = gas_w * KETEL / COP
    if "vorm-woning" not in P:
        esi.profiles.profile.append(nieuw("vorm-woning", "", r_w)); P["vorm-woning"] = esi.profiles.profile[-1]
    zet(P["vorm-woning"], r_w * cbs["kwh_per_woning"], f"Stroomvraag van een gemiddelde woning in W: {cbs['kwh_per_woning']} kWh per jaar (CBS) met de vorm van Leidse woonbuurten (gebiedsprofielen)")
    zet(P["vorm-warmtepomp"], wp_w, f"Stroomvraag warmtepomp per aardgaswoning in W: gas per aardgaswoning x {KWH_PER_M3} kWh/m3 x {KETEL} / COP {COP}; {cbs['pct_aardgaswoningen']}% van de woningen heeft aardgas, {cbs['pct_stadsverwarming']}% stadsverwarming (CBS)")
    es.description = ("Echt: trafo's en trafopiek (Liander), woningen (BAG), buurtprofielen (gebiedsprofielen netbeheerders), verbruik per woning en aandeel aardgas en stadsverwarming (CBS). "
                      "Verdeeld: woningen krijgen het CBS-verbruik met de vorm van woonbuurten; de rest van het buurtprofiel is niet-woningen, verdeeld naar vloeroppervlak bij de dichtstbijzijnde trafo. Van de trafo's zijn alleen plek en capaciteit gebruikt; de trafopiek van Liander is een toets. Geconstrueerd: ring, kabels, impedanties, OS-trafo's.")
    huis = any(i.startswith("W-") for i in A)
    for t in V["T"]:
        tid = t["id"]; tr = A[tid]; rail = A[tid + "-LS"]; lo = next(p for p in rail.port if isinstance(p, esdl.OutPort)); won = t["won_kw"].loc[a0:z0].values * 1000; ov = t["overig_kw"].loc[a0:z0].values * 1000
        tr.description = f"Liander: plek en capaciteit {t['kva']:.0f} kVA. De trafopiek van Liander ({t['liander_piek_kw']:.0f} kW) is niet gebruikt, alleen als toets. {t['woningen']} woningen (BAG), waarvan {t['woningen_gas']} op aardgas en {t['woningen_stadsverwarming']} met stadsverwarming (aandeel volgens CBS)."
        if huis:
            for h in V["W"][V["W"].trafo == tid].itertuples():
                d = A.get("W-" + h.bag_id)
                if d is None: continue
                pr = d.port[0].profile[0]; w = r_w * h.kwh_jaar; zet(pr, w, f"{h.adres}: {h.kwh_jaar:.0f} kWh per jaar (CBS-gemiddelde naar vloeroppervlak, {h.m2} m2), vorm van woonbuurten"); d.power = float(round(w.max(), 1))
        else:
            d = A.get(tid + "-VRAAG")
            if d is not None:
                d.name = f"Woningen bij {tid} ({t['woningen']} woningen)"; d.power = float(round(won.max(), 1))
                zet(d.port[0].profile[0], won, f"Woningen bij {tid}: {t['woningen']} woningen, samen {t['won_kw'].sum() / 4000:.0f} MWh per jaar (CBS naar vloeroppervlak), vorm van woonbuurten")
        o = A.get(tid + "-OVERIG")
        if o is not None and ov.max() <= 0:
            for p in list(o.port): lo.connectedTo.remove(p)
            o.delete(); A.pop(o.id); o = None
        if o is None and ov.max() > 0:
            o = esdl.ElectricityDemand(id=tid + "-OVERIG", geometry=esdl.Point(lat=tr.geometry.lat - 0.00012, lon=tr.geometry.lon + 0.0002)); tr.eContainer().asset.append(o); A[o.id] = o
            p = esdl.InPort(id=o.id + "-in", name="InPort", carrier=el); o.port.append(p); lo.connectedTo.append(p); p.profile.append(nieuw(o.id + "-p", "", ov))
        if o is not None:
            o.name = f"Niet-woningen bij {tid}"; o.power = float(round(ov.max(), 1))
            zet(o.port[0].profile[0], ov, f"Niet-woningen bij {tid}: {t['k'] * 100:.1f}% van de niet-woningvraag van de buurt (buurtprofiel min de woningen), naar het vloeroppervlak van de niet-woningen die het dichtst bij deze trafo liggen")
        gd = A.get(tid + "-GAS")
        if gd is not None:
            gd.name = f"Gasverbruik bij {tid} ({t['woningen']} woningen, {t['woningen_gas']} nog op gas)"; w = gas_w * t["woningen_gas"]; gd.power = float(round(w.max(), 1))
            zet(gd.port[0].profile[0], w, f"Gas bij {tid}: {t['woningen_gas']} aardgaswoningen, gas per woning volgens CBS met de vorm van het buurtprofiel gas")
    esh.save(filename=pad); assert '"//@' not in open(pad).read()


def main():
    o = sys.argv[1:]; kies = [b for b in BUURTEN if b in o] or BUURTEN; rijen = []
    for b in kies:
        V = bereken(b); s = V["slug"]; R = tabel(V); rijen += R; c = V["cbs"]; T = V["T"]
        with open(f"{REPO}/casussen/{s}/verdeling.csv", "w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=list(R[0])); w.writeheader(); w.writerows(R)
        V["W"].to_csv(f"{REPO}/casussen/{s}/woningen.csv", index=False)
        N = V["N"]; won = {t["id"]: t for t in T}
        for st in N["stations"]:
            st["woningen_gas"] = won[st["id"]]["woningen_gas"]; st["woningen_stadsverwarming"] = won[st["id"]]["woningen_stadsverwarming"]; st["aandeel_niet_woningen_buurt"] = round(float(won[st["id"]]["k"]), 4)
        som = sum((t["won_kw"] + t["overig_kw"]) for t in T)
        binnen = sum(1 for x in R if x["verhouding_tot_liander"] != "" and 0.7 <= x["verhouding_tot_liander"] <= 1.3)
        N["verdeling"] = dict(methode="woningen: CBS-verbruik per woning naar vloeroppervlak, vorm van Leidse woonbuurten; niet-woningen: rest van het buurtprofiel, naar vloeroppervlak bij het dichtstbijzijnde station. Trafo: alleen plek en capaciteit; de trafopiek van Liander is een toets",
                              toets=dict(som_trafopieken_liander_kw=round(sum(t["liander_piek_kw"] for t in T), 1), som_trafopieken_verdeling_kw=round(float(sum((t["won_kw"] + t["overig_kw"]).max() for t in T)), 1), trafos_binnen_30_procent=binnen, trafos=len(T)),
                              kwh_per_woning=c["kwh_per_woning"], gas_m3_per_woning=c["gas_m3_per_woning"], pct_aardgaswoningen=c["pct_aardgaswoningen"], pct_stadsverwarming=c["pct_stadsverwarming"],
                              woningen_buurt=V["woningen_buurt"], aandeel_woningen_in_buurtverbruik=round(float(V["woningen_buurt"] * c["kwh_per_woning"] / (V["buurt_kw"].sum() / 4)), 3),
                              som_aandeel_niet_woningen=round(float(sum(t["k"] for t in T)), 3), deel_buurtgas_bij_woningen=round(float(V["deel_won_gas"]), 3),
                              gelijktijdige_piek_kw={wk: round(float(som.loc[WEKEN[wk][0]:WEKEN[wk][1]].max()), 1) for wk in WEKEN}, gelijktijdige_jaarpiek_kw=round(float(som.max()), 1))
        json.dump(N, open(f"{REPO}/casussen/{s}/net.json", "w"), indent=1, ensure_ascii=False)
        print(f"{b}: {sum(t['woningen'] for t in T)} woningen ({sum(t['woningen_gas'] for t in T)} op gas), woningen {sum(t['won_kw'].max() for t in T):.0f} kW piek, {sum(t['k'] for t in T) * 100:.0f}% van de niet-woningvraag van de buurt achter deze trafo's, "
              f"gelijktijdig winter {N['verdeling']['gelijktijdige_piek_kw']['winter']:.0f} kW; toets: {binnen} van {len(T)} trafo's binnen 30% van de piek van Liander")
        if "--alleen-rekenen" in o: continue
        for soort in ("net", "huishoudens_verbruik"):
            for wk in WEKEN:
                pad = f"{REPO}/casussen/{s}/esdl/{s}_{soort}_{wk}.esdl"
                if os.path.exists(pad): pas_esdl_aan(V, pad, wk)
    return rijen


if __name__ == "__main__":
    main()

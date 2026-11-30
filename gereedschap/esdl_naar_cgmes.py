#!/usr/bin/env python3
"""ESDL -> CGMES. Leest een ESDL-bestand (pyESDL), bouwt er een elektrisch netmodel van (PowSyBl),
rekent een loadflow en schrijft CGMES 3.0 (EQ, SSH, TP, SV).

    python3 esdl_naar_cgmes.py buurt.esdl [uitmap] [--tijdstip piek|2025-12-03T18:00] [--per-asset] [--tanphi 0.2]

De vertaling volgt de poorten in het ESDL-bestand, niet de namen of id's. Wat ESDL niet bevat
(impedanties, blindvermogen, nominale trafospanning) komt uit <bestand>.electrical.json als dat er is,
anders uit standaardwaarden. Elke aanname en elk gat komt in het rapport (json) te staan.
"""
import sys, os, json, math, re, zipfile, datetime as dt
import numpy as np

STD = dict(kabel=dict(r_ohm_km=0.125, x_ohm_km=0.10, c_uf_km=0.40), trafo_klein=dict(uk=0.04, pk=0.01), trafo_groot=dict(uk=0.10, pk=0.005), grens_mva=5.0)
MULT = {"NONE": 1, "KILO": 1e3, "MEGA": 1e6, "GIGA": 1e9, "MILLI": 1e-3}


class Fout(Exception):
    pass


def vertaal(pad, uitmap=None, tijdstip="piek", per_asset=False, tanphi=0.2, zijbestand="auto", schrijf=True, week=False):
    import esdl, pypowsybl.network as pn, pypowsybl.loadflow as lf
    from esdl.esdl_handler import EnergySystemHandler
    R = dict(bron=os.path.basename(pad), aannames=[], waarschuwingen=[], fouten=[], overgeslagen=[])
    waarsch = R["waarschuwingen"].append; aanname = R["aannames"].append
    try:
        es = EnergySystemHandler().load_file(pad)
    except Exception as ex:
        raise Fout(f"ESDL niet leesbaar volgens het schema: {type(ex).__name__}: {str(ex)[:200]}")
    side = {}
    zb = pad.replace(".esdl", ".electrical.json") if zijbestand == "auto" else zijbestand
    if zb and os.path.exists(zb):
        side = json.load(open(zb)).get("elementen", {}); R["zijbestand"] = os.path.basename(zb)
    else:
        R["zijbestand"] = None; aanname("geen zijbestand met elektrische gegevens: standaardimpedanties voor alle kabels en trafo's")

    A = [a for a in es.eAllContents() if isinstance(a, esdl.EnergyAsset)]
    R["systeem"] = es.name or ""
    if len({a.id for a in A}) != len(A):
        raise Fout("dubbele id's in het ESDL-bestand")
    elek = lambda p: p.carrier is None or isinstance(p.carrier, esdl.ElectricityCommodity)
    # ---- 1. knopen: poorten die aan elkaar hangen zijn één knoop; alle poorten van een Bus of Joint ook
    ouder = {}
    def vind(x):
        while ouder.setdefault(x, x) != x:
            ouder[x] = ouder[ouder[x]]; x = ouder[x]
        return x
    def voeg(x, y):
        ouder[vind(x)] = vind(y)
    P = {}
    for a in A:
        for p in a.port:
            if not elek(p):
                continue
            P[p.id] = (a, p); vind(p.id)
            if isinstance(p, esdl.OutPort):
                for q in p.connectedTo:
                    voeg(p.id, q.id)
        if isinstance(a, (esdl.Bus, esdl.Joint)) and a.port:
            for p in a.port[1:]:
                voeg(a.port[0].id, p.id)
    knoop_naam, knoop_kv = {}, {}
    for a in A:
        if isinstance(a, (esdl.Bus, esdl.Joint)) and a.port:
            k = vind(a.port[0].id); knoop_naam.setdefault(k, a.id)
            if isinstance(a, esdl.Bus) and a.voltage:
                knoop_kv[k] = a.voltage / 1000
    schoon = lambda s: re.sub(r"[^A-Za-z0-9_]", "_", s)
    def knoop(p):
        k = vind(p.id); knoop_naam.setdefault(k, "N_" + p.id); return k
    def poorten(a):
        i = [p for p in a.port if isinstance(p, esdl.InPort) and elek(p)]; o = [p for p in a.port if isinstance(p, esdl.OutPort) and elek(p)]; return i, o
    def hangt(p):
        return bool(p.connectedTo)

    # ---- 2. takken en hun spanning
    kabels, trafos, bronnen, lasten, opwek = [], [], [], [], []
    for a in A:
        i, o = poorten(a)
        if isinstance(a, (esdl.Bus, esdl.Joint)):
            continue
        if a.port and not i and not o:                              # hangt alleen aan een andere energiedrager (gas, warmte): geen deel van het elektriciteitsnet
            R["overgeslagen"].append(f"{a.id}: {type(a).__name__} op een andere energiedrager dan elektriciteit"); continue
        if isinstance(a, (esdl.ElectricityCable, esdl.Transformer)):
            if len(i) != 1 or len(o) != 1 or not hangt(i[0]) or not hangt(o[0]):
                R["fouten"].append(f"{a.id}: {type(a).__name__} hangt niet aan twee kanten vast"); continue
            (kabels if isinstance(a, esdl.ElectricityCable) else trafos).append((a, knoop(i[0]), knoop(o[0])))
        elif isinstance(a, esdl.Import):
            if o and hangt(o[0]): bronnen.append((a, knoop(o[0])))
        elif isinstance(a, esdl.Export):
            R["overgeslagen"].append(f"{a.id}: Export (teruglevering loopt in CGMES via de netvoeding)")
        elif isinstance(a, esdl.Producer):
            if o and hangt(o[0]): opwek.append((a, knoop(o[0]), o[0]))
            else: R["fouten"].append(f"{a.id}: {type(a).__name__} hangt nergens aan")
        elif isinstance(a, (esdl.Consumer, esdl.Conversion, esdl.Storage)):
            if i and hangt(i[0]):
                lasten.append((a, knoop(i[0]), i[0]))
                if isinstance(a, esdl.Storage): aanname(f"{a.id}: opslag als belasting op het gekozen tijdstip (profiel of 0)")
            else: R["fouten"].append(f"{a.id}: {type(a).__name__} hangt nergens aan")
        else:
            R["overgeslagen"].append(f"{a.id}: {type(a).__name__} heeft geen vertaling")
    if not bronnen:
        raise Fout("geen Import gevonden: het net heeft geen voeding, dus geen referentieknoop voor de loadflow")
    for a, k1, k2 in trafos:
        if not a.voltagePrimary or not a.voltageSecundary:
            raise Fout(f"{a.id}: trafo zonder voltagePrimary/voltageSecundary; de spanningsniveaus zijn dan niet te bepalen")
        knoop_kv.setdefault(k1, a.voltagePrimary / 1000); knoop_kv.setdefault(k2, a.voltageSecundary / 1000)
    klaar = False
    while not klaar:                                               # spanning loopt door over kabels
        klaar = True
        for a, k1, k2 in kabels:
            for x, y in ((k1, k2), (k2, k1)):
                if x in knoop_kv and y not in knoop_kv:
                    knoop_kv[y] = knoop_kv[x]; klaar = False
    alle = {k for _, k1, k2 in kabels + trafos for k in (k1, k2)} | {k for _, k in bronnen} | {t[1] for t in lasten + opwek}
    zonder = [knoop_naam[k] for k in alle if k not in knoop_kv]
    if zonder:
        raise Fout(f"spanning onbekend voor {len(zonder)} knopen (bv. {zonder[:3]}): geen Bus.voltage en geen trafo in de buurt")
    for a, k1, k2 in kabels:
        if abs(knoop_kv[k1] - knoop_kv[k2]) > 0.01 * knoop_kv[k1]:
            R["fouten"].append(f"{a.id}: kabel tussen {knoop_kv[k1]} en {knoop_kv[k2]} kV")

    # ---- 3. eilanden: wat hangt niet aan een voeding?
    o2 = {}
    def v2(x):
        while o2.setdefault(x, x) != x:
            o2[x] = o2[o2[x]]; x = o2[x]
        return x
    aan = lambda a: a.state != esdl.AssetStateEnum.DISABLED
    for a, k1, k2 in kabels + trafos:
        if aan(a): o2[v2(k1)] = v2(k2)
    gevoed = {v2(k) for _, k in bronnen}
    eiland = sorted(knoop_naam[k] for k in alle if v2(k) not in gevoed)
    if eiland:
        R["fouten"].append(f"{len(eiland)} knopen hangen niet aan de voeding (eiland): {eiland[:6]}")
    R["eilandknopen"] = len(eiland)

    # ---- 4. vermogen op het tijdstip
    def reeks(poort, a):
        """W per tijdstap, of None."""
        for pr in poort.profile:
            m = 1.0
            if isinstance(pr, esdl.ProfileReference):
                m = pr.multiplier if pr.multiplier is not None else 1.0; pr = pr.reference
            if isinstance(pr, esdl.TimeSeriesProfile) and len(pr.values):
                q = pr.profileQuantityAndUnit
                if isinstance(q, esdl.QuantityAndUnitReference): q = q.reference
                if q is None:
                    aanname(f"profiel {pr.id}: geen eenheid, watt aangenomen") if len(R["aannames"]) < 40 else None; f = 1.0
                else:
                    if q.unit != esdl.UnitEnum.WATT:
                        raise Fout(f"profiel {pr.id}: eenheid {q.unit} is geen vermogen in watt")
                    f = MULT.get(str(q.multiplier), None)
                    if f is None: raise Fout(f"profiel {pr.id}: onbekende vermenigvuldiger {q.multiplier}")
                return np.asarray(pr.values, float) * m * f, pr.startDateTime, pr.timestep
        return None
    cache = {}
    def waarde(a, poort):
        r = reeks(poort, a)
        if r is None:
            return None
        v, start, stap = r; cache.setdefault("as", (start, stap, len(v)))
        if (start, stap, len(v)) != cache["as"]:
            raise Fout(f"{a.id}: profiel heeft een andere tijdas dan de rest")
        return v
    def opgesteld(a):
        for n in ("power", "maxChargeRate"):
            if getattr(a, n, None): return float(getattr(a, n))
        return 0.0
    Lw = [(a, k, waarde(a, p)) for a, k, p in lasten]; Ow = [(a, k, waarde(a, p)) for a, k, p in opwek]
    zp = [a.id for a, _, v in Lw + Ow if v is None]
    if zp:
        aanname(f"{len(zp)} assets zonder profiel: opgesteld vermogen genomen (bv. {zp[:3]})")
    if "as" in cache:
        start, stap, n = cache["as"]; netto = np.zeros(n)
        for a, _, v in Lw: netto += v if v is not None else opgesteld(a)
        for a, _, v in Ow: netto -= v if v is not None else opgesteld(a)
        if tijdstip == "piek":
            t = int(np.argmax(netto))
        else:
            t = int(round((dt.datetime.fromisoformat(tijdstip) - start.replace(tzinfo=None)).total_seconds() / stap))
            if not 0 <= t < n: raise Fout(f"tijdstip {tijdstip} valt buiten het profiel")
        R["tijdstip"] = (start + dt.timedelta(seconds=stap * t)).isoformat(); R["tijdstap_s"] = stap
    else:
        t = None; R["tijdstip"] = None; aanname("geen profielen: opgesteld vermogen van elk asset")
    pw = lambda a, v: float(v[t]) if v is not None else opgesteld(a)
    aanname(f"blindvermogen van belasting = {tanphi} x werkelijk vermogen (staat niet in ESDL)")

    # ---- 5. PowSyBl-net
    net = pn.create_empty(schoon(es.name or "esdl")); kid = {k: schoon(knoop_naam[k]) for k in alle}
    o3 = {}
    def v3(x):
        while o3.setdefault(x, x) != x:
            o3[x] = o3[o3[x]]; x = o3[x]
        return x
    for a, k1, k2 in trafos: o3[v3(k1)] = v3(k2)
    subs = sorted({v3(k) for k in alle}, key=lambda k: kid[k])
    net.create_substations(id=["SS_" + kid[s] for s in subs], country=["NL"] * len(subs))
    ks = sorted(alle, key=lambda k: kid[k])
    net.create_voltage_levels(id=["VL_" + kid[k] for k in ks], substation_id=["SS_" + kid[v3(k)] for k in ks], topology_kind=["BUS_BREAKER"] * len(ks), nominal_v=[knoop_kv[k] for k in ks])
    net.create_buses(id=[kid[k] for k in ks], voltage_level_id=["VL_" + kid[k] for k in ks])
    vl = lambda k: "VL_" + kid[k]
    for a, k in bronnen:
        net.create_generators(id=[schoon(a.id)], voltage_level_id=[vl(k)], bus_id=[kid[k]], target_p=[0.0], min_p=[-1e4], max_p=[1e4], target_v=[knoop_kv[k]], voltage_regulator_on=[True])
    nstd = 0
    for a, k1, k2 in kabels:
        e = side.get(a.id); L = (a.length or 0) / 1000
        if e: r, x, c = e["r_ohm"], e["x_ohm"], e.get("c_uf", 0.0)
        else:
            if not L: raise Fout(f"{a.id}: kabel zonder lengte en zonder impedantie")
            r, x, c = STD["kabel"]["r_ohm_km"] * L, STD["kabel"]["x_ohm_km"] * L, STD["kabel"]["c_uf_km"] * L; nstd += 1
        if r <= 0 and x <= 0: raise Fout(f"{a.id}: kabel met impedantie nul")
        b = 2 * math.pi * 50 * c * 1e-6 / 2
        net.create_lines(id=[schoon(a.id)], name=[a.name or a.id], voltage_level1_id=[vl(k1)], bus1_id=[kid[k1]], voltage_level2_id=[vl(k2)], bus2_id=[kid[k2]], r=[r], x=[x], g1=[0.0], b1=[b], g2=[0.0], b2=[b])
        if not aan(a): net.update_lines(id=[schoon(a.id)], connected2=[False])
    for a, k1, k2 in trafos:
        if not a.capacity: raise Fout(f"{a.id}: trafo zonder capacity")
        s = a.capacity / 1e6; e = side.get(a.id)
        if not e:
            e = STD["trafo_groot"] if s >= STD["grens_mva"] else STD["trafo_klein"]; nstd += 1
        u1 = e.get("rated_u1_kv", a.voltagePrimary / 1000); u2 = e.get("rated_u2_kv", a.voltageSecundary / 1000)
        z = e["uk"] * u2 ** 2 / s; rr = e.get("pk", 0.05 * e["uk"]) * u2 ** 2 / s
        net.create_2_windings_transformers(id=[schoon(a.id)], name=[a.name or a.id], voltage_level1_id=[vl(k1)], bus1_id=[kid[k1]], voltage_level2_id=[vl(k2)], bus2_id=[kid[k2]],
                                           rated_u1=[u1], rated_u2=[u2], rated_s=[s], r=[rr], x=[math.sqrt(max(z * z - rr * rr, 1e-12))], g=[0.0], b=[0.0])
        if not aan(a): net.update_2_windings_transformers(id=[schoon(a.id)], connected1=[False], connected2=[False])
    if nstd and side: aanname(f"{nstd} kabels/trafo's staan niet in het zijbestand: standaardwaarden")
    if per_asset:
        for a, k, v in Lw:
            p = pw(a, v) / 1e6; net.create_loads(id=[schoon(a.id)], name=[(a.name or a.id)[:60]], voltage_level_id=[vl(k)], bus_id=[kid[k]], p0=[p], q0=[p * tanphi])
        for a, k, v in Ow:
            net.create_generators(id=[schoon(a.id)], voltage_level_id=[vl(k)], bus_id=[kid[k]], target_p=[pw(a, v) / 1e6], target_q=[0.0], min_p=[0.0], max_p=[max(opgesteld(a) / 1e6, pw(a, v) / 1e6, 1e-6)], target_v=[knoop_kv[k]], voltage_regulator_on=[False])
    else:
        sl, so, mo = {}, {}, {}
        for a, k, v in Lw: sl[k] = sl.get(k, 0) + pw(a, v) / 1e6
        for a, k, v in Ow: so[k] = so.get(k, 0) + pw(a, v) / 1e6; mo[k] = mo.get(k, 0) + opgesteld(a) / 1e6
        for k, p in sl.items():
            net.create_loads(id=[kid[k] + "_VRAAG"], voltage_level_id=[vl(k)], bus_id=[kid[k]], p0=[p], q0=[p * tanphi])
        for k, p in so.items():
            net.create_generators(id=[kid[k] + "_OPWEK"], voltage_level_id=[vl(k)], bus_id=[kid[k]], target_p=[p], target_q=[0.0], min_p=[0.0], max_p=[1e3], target_v=[knoop_kv[k]], voltage_regulator_on=[False])
        if len(Lw) + len(Ow) > len(sl) + len(so): aanname(f"{len(Lw)} verbruikers en {len(Ow)} opwekkers samengevoegd per knoop ({len(sl)} belastingen, {len(so)} opwek)")

    # ---- 6. loadflow, CGMES schrijven, teruglezen
    bron_vl = vl(bronnen[0][1])
    par = lf.Parameters(distributed_slack=False, provider_parameters={"slackBusSelectionMode": "NAME", "newtonRaphsonConvEpsPerEq": "1e-7", "slackBusesIds": bron_vl})
    res = lf.run_ac(net, par); R["loadflow"] = str(res[0].status).split(".")[-1]
    g = net.get_generators(); bid = schoon(bronnen[0][0].id); mis = sum(x.active_power_mismatch for x in res[0].slack_bus_results)
    R["voeding_mw"] = round(float(-g.loc[bid, "p"] + mis), 5); R["voeding_mvar"] = round(float(-g.loc[bid, "q"]), 5)
    if R["loadflow"] != "CONVERGED": R["fouten"].append("loadflow convergeert niet: het model is elektrisch niet plausibel")
    R["vraag_mw"] = round(sum(pw(a, v) for a, _, v in Lw) / 1e6, 5); R["opwek_mw"] = round(sum(pw(a, v) for a, _, v in Ow) / 1e6, 5)
    tr = net.get_2_windings_transformers(); R["trafo_pct"] = {i: round(float(math.hypot(r.p1, r.q1) / r.rated_s * 100), 2) for i, r in tr.iterrows() if not math.isnan(r.p1)}
    b = net.get_bus_breaker_view_buses(); R["v_pu"] = {i: round(float(r.v_mag / net.get_voltage_levels().loc[r.voltage_level_id, "nominal_v"]), 5) for i, r in b.iterrows() if not math.isnan(r.v_mag)}
    gek = {i: p for i, p in R["trafo_pct"].items() if p > 300}
    if gek: waarsch(f"{len(gek)} trafo's boven 300% belast (bv. {list(gek.items())[:2]}): controleer eenheden en profielen")
    R["aantallen"] = dict(esdl_assets=len(A), knopen=len(ks), stations=len(subs), kabels=len(kabels), trafos=len(trafos), verbruikers=len(Lw), opwekkers=len(Ow), cgmes_belastingen=len(net.get_loads()), cgmes_generatoren=len(g))
    if schrijf:
        uitmap = uitmap or os.path.join(os.path.dirname(pad), "esdl_naar_cgmes"); os.makedirs(uitmap, exist_ok=True); naam = os.path.basename(pad).replace(".esdl", "")
        net.save(os.path.join(uitmap, naam), format="CGMES", parameters={"iidm.export.cgmes.cim-version": "100", "iidm.export.cgmes.naming-strategy": "cgmes"})
        zp_ = os.path.join(uitmap, naam + "_CGMES3.zip")
        with zipfile.ZipFile(zp_, "w", zipfile.ZIP_DEFLATED) as z:
            for f in sorted(os.listdir(uitmap)):
                if f.startswith(naam + "_") and f.endswith(".xml"): z.write(os.path.join(uitmap, f), f)
        tb = pn.load(zp_); r2 = lf.run_ac(tb, lf.Parameters(distributed_slack=False))
        lt = tb.get_loads(); inj = float(-lt[lt.p0 < 0].p0.sum()) if len(lt) else 0.0
        R["cgmes"] = dict(zip=os.path.basename(zp_), teruggelezen=dict(lijnen=len(tb.get_lines()), trafos=len(tb.get_2_windings_transformers()), belastingen=int((lt.p0 > 0).sum()), loadflow=str(r2[0].status).split(".")[-1]),
                          som_belasting_mw=round(float(lt[lt.p0 > 0].p0.sum()), 5))
        eq = open([os.path.join(uitmap, f) for f in os.listdir(uitmap) if f.startswith(naam) and f.endswith("_EQ.xml")][0]).read()
        ids = re.findall(r'rdf:ID="_?([^"]+)"', eq); uu = re.compile(r"^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$")
        R["cgmes"]["mrid_uuid"] = f"{sum(bool(uu.match(i)) for i in ids)} van {len(ids)}"
        json.dump(R, open(os.path.join(uitmap, naam + "_rapport.json"), "w"), indent=1, ensure_ascii=False)
    if week and "as" in cache and not per_asset:                   # hele profielperiode doorrekenen: een loadflow per tijdstap
        start, stap, n = cache["as"]; SL = {k: np.zeros(n) for k in sl}; SO = {k: np.zeros(n) for k in so}
        for a, k, v in Lw: SL[k] += (v if v is not None else opgesteld(a)) / 1e6
        for a, k, v in Ow: SO[k] += (v if v is not None else opgesteld(a)) / 1e6
        lid = [kid[k] + "_VRAAG" for k in SL]; gid = [kid[k] + "_OPWEK" for k in SO]; tid = list(tr.index); nom = net.get_voltage_levels().nominal_v
        TS, TP, VO, VMIN, VMAX, mis_n = np.zeros((n, len(tid))), np.zeros((n, len(tid))), np.zeros(n), np.zeros(n), np.zeros(n), 0
        for t_ in range(n):
            if lid: net.update_loads(id=lid, p0=[float(SL[k][t_]) for k in SL], q0=[float(SL[k][t_]) * tanphi for k in SL])
            if gid: net.update_generators(id=gid, target_p=[float(SO[k][t_]) for k in SO])
            r_ = lf.run_ac(net, par); ok_ = str(r_[0].status).endswith("CONVERGED"); mis_n += not ok_
            T_ = net.get_2_windings_transformers(); TS[t_] = np.hypot(T_.p1, T_.q1) / T_.rated_s * 100; TP[t_] = T_.p1 * 1000
            VO[t_] = float(-net.get_generators().loc[bid, "p"] + sum(x.active_power_mismatch for x in r_[0].slack_bus_results)) if ok_ else np.nan
            bb = net.get_bus_breaker_view_buses(); pu = (bb.v_mag / bb.voltage_level_id.map(nom)).dropna(); VMIN[t_], VMAX[t_] = (pu.min(), pu.max()) if len(pu) else (np.nan, np.nan)
        TS = np.nan_to_num(TS); uur = stap / 3600
        gas_m3 = 0.0                                                 # gas dat nog in het bestand staat (GasDemand met een profiel in watt)
        for a in A:
            if isinstance(a, esdl.GasDemand):
                for q in a.port:
                    try: r_ = reeks(q, a)
                    except Fout: r_ = None
                    if r_ is not None: gas_m3 += float(np.sum(r_[0])) / 1000 * (r_[2] / 3600) / 8.79
        wp_el = wp_warmte = 0.0                                      # warmtepompen: elektriciteit in de periode, en het gas dat een cv-ketel voor dezelfde warmte had verstookt
        for a, k, v in Lw:
            if isinstance(a, esdl.HeatPump):
                e_ = float(np.sum(v if v is not None else np.full(n, opgesteld(a)))) / 1000 * uur; wp_el += e_; wp_warmte += e_ * (a.COP or 2.5)
        R["week"] = dict(start=start.isoformat(), tijdstap_s=stap, stappen=n, niet_geconvergeerd=int(mis_n), voeding_max_mw=round(float(np.nanmax(VO)), 4), voeding_min_mw=round(float(np.nanmin(VO)), 4),
                         spanning_min_pu=round(float(np.nanmin(VMIN)), 4), spanning_max_pu=round(float(np.nanmax(VMAX)), 4), trafos_boven_100=int((TS.max(axis=0) > 100).sum()), trafos=len(tid), trafo_mva={i: float(tr.rated_s[i]) for i in tid},
                         trafo_max_pct={i: round(float(TS[:, j].max()), 1) for j, i in enumerate(tid)}, trafo_uren_boven_100={i: round(float((TS[:, j] > 100).sum() * uur), 2) for j, i in enumerate(tid)},
                         warmtepomp_kwh_el=round(wp_el, 1), gas_vermeden_m3=round(wp_warmte / (0.9 * 8.79), 1), gas_m3=round(gas_m3, 1), voeding_mw=[round(float(x), 4) for x in VO], trafo_p_kw={i: [round(float(x), 1) for x in np.nan_to_num(TP[:, j])] for j, i in enumerate(tid)})
    return R, net


if __name__ == "__main__":
    a = [x for x in sys.argv[1:] if not x.startswith("--")]; o = sys.argv[1:]
    kw = dict(per_asset="--per-asset" in o)
    if "--tijdstip" in o: kw["tijdstip"] = o[o.index("--tijdstip") + 1]; a.remove(kw["tijdstip"])
    if "--tanphi" in o: kw["tanphi"] = float(o[o.index("--tanphi") + 1]); a.remove(o[o.index("--tanphi") + 1])
    try:
        R, _ = vertaal(a[0], a[1] if len(a) > 1 else None, **kw)
    except Fout as ex:
        print("GEWEIGERD:", ex); sys.exit(2)
    print(json.dumps({k: v for k, v in R.items() if k not in ("trafo_pct", "v_pu")}, indent=1, ensure_ascii=False))

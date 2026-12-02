#!/usr/bin/env python3
"""PyPSA: wat is de goedkoopste manier om een buurt helemaal van het gas te halen, binnen de grenzen van de wijktrafo's?

    python3 voorbeelden/pypsa_gasvrij.py noorderkwartier

Alle warmte die nu uit gas komt, moet uit een warmtepomp komen. PyPSA kiest per wijktrafo de goedkoopste mix van:
lucht- of bodemwarmtepomp, warmtenet, trafo verzwaren, batterij, buffervat. Zes scenario's: vijf met een beperkte keuze en één vrij.
Kosten per jaar = investering als annuiteit + stroom. De twee weken tellen samen als een jaar (gewogen op het gasverbruik).
Alle kosten staan in voorbeelden/kosten.csv en zijn aannames. Rekent per uur en duurt dan ongeveer een minuut; met --kwartier per kwartier (enkele minuten).

    python3 voorbeelden/pypsa_gasvrij.py noorderkwartier --alleen 1,5        # alleen scenario 1 en 5: seconden"""
import sys, os, json, csv, warnings, logging; warnings.filterwarnings("ignore"); logging.disable(logging.WARNING)
HIER = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(HIER, "..", "gereedschap"))
import numpy as np, pandas as pd, pypsa
import esdl_naar_cgmes as E, voeg_toe as V

K = {r["post"]: (float(r["waarde"]), float(r["levensduur_jaar"] or 0)) for r in csv.DictReader(open(os.path.join(HIER, "kosten.csv")))}
k = lambda p: K[p][0]
ann = lambda p: k(p) * (k("rente") / (1 - (1 + k("rente")) ** -K[p][1]))          # euro per jaar per eenheid
KETEL, KWH_M3, BUFFER_MAX = 0.9, 8.79, 10.0                                        # zoals in opbouw/herbouw.py; kWh warmte per woning

def weekdata(b, week):
    pad = f"{HIER}/../casussen/{b}/esdl/{b}_net_{week}.esdl"; net = json.load(open(f"{HIER}/../casussen/{b}/net.json")); won = {s["id"]: s.get("woningen_gas", s["woningen"]) for s in net["stations"]}      # alleen aardgaswoningen moeten van het gas af; de rest heeft stadsverwarming of is al gasloos
    os.makedirs(f"{HIER}/../werk", exist_ok=True); tmp = f"{HIER}/../werk/_gasvrij_{week}.esdl"; V.voeg_toe(pad, tmp, ["alle"], warmtepompen=sum(won.values()))
    W0 = E.vertaal(pad, schrijf=False, week=True)[0]["week"]; W1 = E.vertaal(tmp, schrijf=False, week=True)[0]["week"]
    for f in (tmp, tmp.replace(".esdl", ".electrical.json")):
        if os.path.exists(f): os.remove(f)
    T = [t for t, m in W0["trafo_mva"].items() if m < 5]
    basis = {t: np.array(W0["trafo_p_kw"][t]) / 1000 for t in T}                                          # MW, zonder warmtepomp
    warmte = {t: (np.array(W1["trafo_p_kw"][t]) - np.array(W0["trafo_p_kw"][t])) / 1000 * k("cop_lucht") for t in T}   # MW warmte: de warmtepompstroom keer de COP waarmee hij gemaakt is
    dt = W0["tijdstap_s"] / 3600
    if "--kwartier" not in sys.argv and dt < 1:                                                           # per uur: het gemiddelde van de kwartieren. Scheelt een factor tien in rekentijd; gas is toch al per uur
        m = int(round(1 / dt)); uur = lambda a: a[: len(a) // m * m].reshape(-1, m).mean(axis=1); basis = {t: uur(basis[t]) for t in T}; warmte = {t: uur(warmte[t]) for t in T}; dt = 1.0
    return T, {t: W0["trafo_mva"][t] for t in T}, won, basis, warmte, dt

def los_op(D, opties):
    T, mva, won, basis, warmte, dt, gewicht = D; n = pypsa.Network(); N = len(gewicht); n.set_snapshots(pd.RangeIndex(N)); n.snapshot_weightings = pd.DataFrame(dict(objective=gewicht * dt, generators=gewicht * dt, stores=np.full(N, dt)), index=n.snapshots)
    piek_w = max(sum(warmte[t][i] for t in T) for i in range(N)) / sum(won.values())                       # MW warmte per woning op het zwaarste kwartier
    n.add("Bus", "ring"); n.add("Generator", "net", bus="ring", p_nom=1e3, p_min_pu=-1, marginal_cost=k("stroom") * 1000)
    for t in T:
        n.add("Bus", "e " + t); n.add("Bus", "w " + t)
        n.add("Link", "trafo " + t, bus0="ring", bus1="e " + t, p_nom=mva[t] / 1.02, p_min_pu=-1)       # 1,02: ruimte voor blindvermogen, zoals in reken.py
        if "verzwaren" in opties: n.add("Link", "verzwaring " + t, bus0="ring", bus1="e " + t, p_nom_extendable=True, p_min_pu=-1, capital_cost=ann("trafo_verzwaren") * 1e3 * 1.02)
        n.add("Load", "stroom " + t, bus="e " + t, p_set=basis[t]); n.add("Load", "warmte " + t, bus="w " + t, p_set=warmte[t])
        for soort in ("lucht", "bodem"):
            if soort in opties: n.add("Link", f"wp {soort} {t}", bus0="e " + t, bus1="w " + t, efficiency=k("cop_" + soort), p_nom_extendable=True, capital_cost=ann("warmtepomp_" + soort) / piek_w * k("cop_" + soort))
        if "warmtenet" in opties: n.add("Generator", "warmtenet " + t, bus="w " + t, p_nom_extendable=True, marginal_cost=k("warmtenet_warmte") / 0.27778, capital_cost=(ann("warmtenet_aansluiting") + k("warmtenet_vast")) / piek_w)
        if "batterij" in opties: n.add("StorageUnit", "batterij " + t, bus="e " + t, p_nom_extendable=True, max_hours=4, efficiency_store=0.95, efficiency_dispatch=0.95, cyclic_state_of_charge=True, capital_cost=ann("batterij") * 4e3)
        if "buffer" in opties and won[t]: n.add("Store", "buffer " + t, bus="w " + t, e_nom_extendable=True, e_nom_max=won[t] * BUFFER_MAX / 1000, e_cyclic=True, standing_loss=0.0025, capital_cost=ann("buffervat") * 1e3)
    piek_t = {t: float(warmte[t].max()) for t in T}
    def elke_woning_een_warmtepomp(n, snapshots):                      # samen moeten de warmtepompen de hoogste warmtevraag kunnen leveren: een buffervat of batterij maakt de warmtepomp niet kleiner of goedkoper
        v = n.model.variables["Link-p_nom"] if opties & {"lucht", "bodem"} else None; g = n.model.variables["Generator-p_nom"] if "warmtenet" in opties else None
        for t in T:
            n.model.add_constraints(sum(v.loc[f"wp {so} {t}"] * k("cop_" + so) for so in ("lucht", "bodem") if so in opties) + (g.loc["warmtenet " + t] if g is not None else 0) >= piek_t[t], name=f"warmte_minimaal_{t}")
    try: st = n.optimize(solver_name="highs", solver_options=dict(solver="ipm", run_crossover="off"), extra_functionality=elke_woning_een_warmtepomp, log_to_console=False, progress=False)
    except Exception as ex: return dict(status=f"mislukt: {type(ex).__name__}")
    if st[1] != "optimal": return dict(status=st[1])
    L = n.links.p_nom_opt; cap = lambda pre: {i[len(pre):]: float(v) for i, v in L.items() if i.startswith(pre)}
    vz = cap("verzwaring "); wl = cap("wp lucht "); wb = cap("wp bodem "); bat = {i[9:]: float(v) for i, v in n.storage_units.p_nom_opt.items()} if len(n.storage_units) else {}; buf = {i[7:]: float(v) for i, v in n.stores.e_nom_opt.items()} if len(n.stores) else {}
    wn = {i[10:]: float(v) for i, v in n.generators.p_nom_opt.items() if i.startswith("warmtenet ")}; nw = sum(won.values())
    th = sum(wl.values()) * k("cop_lucht") + sum(wb.values()) * k("cop_bodem") + sum(wn.values()); aandeel_bodem = sum(wb.values()) * k("cop_bodem") / th; aandeel_net = sum(wn.values()) / th; aandeel_lucht = 1 - aandeel_bodem - aandeel_net
    warmtenet_mwh = float(sum((n.generators_t.p["warmtenet " + t] * gewicht).sum() for t in wn) * dt) if wn else 0.0
    stroom_mwh = float((n.generators_t.p["net"] * gewicht).sum() * dt); basis_mwh = float(sum((basis[t] * gewicht).sum() for t in T) * dt)
    inv = dict(warmtepompen=aandeel_lucht * nw * ann("warmtepomp_lucht") + aandeel_bodem * nw * ann("warmtepomp_bodem"), warmtenet_vast_en_aansluiting=aandeel_net * nw * (ann("warmtenet_aansluiting") + k("warmtenet_vast")), warmtenet_warmte=warmtenet_mwh * k("warmtenet_warmte") / 0.27778, verzwaren=sum(vz.values()) * 1.02e3 * ann("trafo_verzwaren"),
               batterij=sum(bat.values()) * 4e3 * ann("batterij"), buffervat=sum(buf.values()) * 1e3 * ann("buffervat"))
    return dict(status="optimaal", kosten_per_jaar=dict(**{a: round(v) for a, v in inv.items()}, extra_stroom=round((stroom_mwh - basis_mwh) * 1000 * k("stroom"))), totaal_per_jaar=round(sum(inv.values()) + (stroom_mwh - basis_mwh) * 1000 * k("stroom")),
                extra_stroom_mwh=round(stroom_mwh - basis_mwh), woningen_bodem=round(aandeel_bodem * nw), woningen_lucht=round(aandeel_lucht * nw), woningen_warmtenet=round(aandeel_net * nw),
                verzwaard_kva={t: round(v * 1020) for t, v in vz.items() if v > 0.005}, batterij_kw={t: round(v * 1000) for t, v in bat.items() if v > 0.001}, buffer_kwh={t: round(v * 1000) for t, v in buf.items() if v > 0.001},
                piek_trafos_mw=round(float(n.generators_t.p["net"].max()), 2))

if __name__ == "__main__":
    b = (sys.argv[1] if len(sys.argv) > 1 else "noorderkwartier").lower().replace(" ", "_"); D = {w: weekdata(b, w) for w in ("winter", "zonnig")}
    T, mva, won, _, _, dt = D["winter"]; gw = sum(D["winter"][4][t].sum() for t in T); gz = sum(D["zonnig"][4][t].sum() for t in T)
    jaar = float(sys.argv[sys.argv.index("--warmte-mwh") + 1]) if "--warmte-mwh" in sys.argv else None                                              # MWh warmte per jaar; zonder opgave: schatting uit de twee weken
    if jaar is None: w1, w2 = 7.5, 44.5                                                                   # zo telt het gas van Noorderkwartier op tot het jaar; voor een andere buurt: geef --warmte-mwh
    else: w1 = (jaar / dt - 52 * gz) / (gw - gz); w2 = 52 - w1
    n1 = len(D["winter"][3][T[0]]); gewicht = np.r_[np.full(n1, w1), np.full(len(D["zonnig"][3][T[0]]), w2)]
    alles = (T, mva, won, {t: np.r_[D["winter"][3][t], D["zonnig"][3][t]] for t in T}, {t: np.r_[D["winter"][4][t], D["zonnig"][4][t]] for t in T}, dt, gewicht)
    warmte_jaar = sum((alles[4][t] * gewicht).sum() for t in T) * dt; gas_m3 = warmte_jaar * 1000 / (KETEL * KWH_M3)
    print(f"{b}: {sum(won.values())} aardgaswoningen, {len(T)} wijktrafo's. Winterweek telt {w1:.1f} keer, zonnigste week {w2:.1f} keer.")
    print(f"Nu: {gas_m3:,.0f} m3 gas per jaar = {gas_m3 * k('gas'):,.0f} euro per jaar aan gas (bij {k('gas')} euro per m3).".replace(",", "."))
    S = {"1 lucht-WP, trafo's verzwaren": {"lucht", "verzwaren"}, "2 lucht-WP, batterijen in plaats van verzwaren": {"lucht", "batterij"}, "3 lucht-WP, buffervaten en verzwaren": {"lucht", "buffer", "verzwaren"},
         "4 bodem-WP, trafo's verzwaren": {"bodem", "verzwaren"}, "5 warmtenet voor alle woningen": {"warmtenet"}, "6 vrije keuze uit alles": {"lucht", "bodem", "warmtenet", "verzwaren", "batterij", "buffer"}}
    if "--alleen" in sys.argv: kies = sys.argv[sys.argv.index("--alleen") + 1].split(","); S = {a: o for a, o in S.items() if a[0] in kies}
    R = {naam: los_op(alles, o) for naam, o in S.items()}; uit = dict(buurt=b, woningen=sum(won.values()), gas_m3_per_jaar=round(gas_m3), gaskosten_per_jaar=round(gas_m3 * k("gas")), weging=dict(winter=w1, zonnig=w2), kosten={p: v[0] for p, v in K.items()}, scenarios=R)
    for naam, r in R.items():
        if r["status"] != "optimaal": print(f"\n{naam}: {r['status']}"); continue
        eu = lambda v: f"{v:,.0f}".replace(",", ".")
        print(f"\n{naam}: {eu(r['totaal_per_jaar'])} euro per jaar ({eu(r['totaal_per_jaar'] / sum(won.values()))} per woning)")
        print("   ", ", ".join(f"{a} {eu(v)}" for a, v in r["kosten_per_jaar"].items() if v))
        print(f"    lucht {r['woningen_lucht']} woningen, bodem {r['woningen_bodem']} woningen, warmtenet {r['woningen_warmtenet']} woningen; verzwaard {sum(r['verzwaard_kva'].values())} kVA op {len(r['verzwaard_kva'])} trafo's; batterij {sum(r['batterij_kw'].values())} kW; buffer {sum(r['buffer_kwh'].values())} kWh; extra stroom {r['extra_stroom_mwh']} MWh per jaar")
    os.makedirs(f"{HIER}/../resultaten", exist_ok=True); json.dump(uit, open(f"{HIER}/../resultaten/gasvrij_{b}.json", "w"), indent=1); print(f"\nbewaard: resultaten/gasvrij_{b}.json")

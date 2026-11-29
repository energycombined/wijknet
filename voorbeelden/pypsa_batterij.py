#!/usr/bin/env python3
"""PyPSA: hoe groot moet een batterij per trafo zijn om in de winterweek met een warmtepomp in elke woning geen trafo boven 100% te krijgen?
Lineaire optimalisatie op de resultaten van reken.py; duurt ongeveer 10 seconden.

    python3 voorbeelden/pypsa_batterij.py casussen/noorderkwartier/esdl/noorderkwartier_net_winter.esdl [uren batterij, standaard 2]"""
import sys, os, json, warnings, logging; warnings.filterwarnings("ignore"); logging.disable(logging.WARNING)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "gereedschap"))
import numpy as np, pandas as pd, pypsa
import esdl_naar_cgmes as E, voeg_toe as V

if __name__ == "__main__":
    pad = sys.argv[1]; uren = float(sys.argv[2]) if len(sys.argv) > 2 else 2.0; os.makedirs("werk", exist_ok=True); tmp = "werk/_pypsa_wp.esdl"
    net = json.load(open(os.path.join(os.path.dirname(pad), "..", "net.json"))); nwon = sum(s["woningen"] for s in net["stations"])
    V.voeg_toe(pad, tmp, ["alle"], warmtepompen=nwon)                # elke woning een warmtepomp
    R, _ = E.vertaal(tmp, schrijf=False, week=True); W = R["week"]; wijk = [k for k, m in W["trafo_mva"].items() if m < 5]
    idx = pd.date_range(W["start"][:19], periods=W["stappen"], freq=f"{W['tijdstap_s']}s"); n = pypsa.Network(); n.set_snapshots(idx); n.add("Bus", "ring")
    n.add("Generator", "net", bus="ring", p_nom=1e3, marginal_cost=0.01)
    for t in wijk:
        n.add("Bus", t); n.add("Link", "trafo " + t, bus0="ring", bus1=t, p_nom=W["trafo_mva"][t], p_min_pu=-1)
        n.add("Load", "vraag " + t, bus=t, p_set=pd.Series(np.array(W["trafo_p_kw"][t]) / 1000, idx))
        n.add("StorageUnit", "batterij " + t, bus=t, p_nom_extendable=True, max_hours=uren, capital_cost=1.0, cyclic_state_of_charge=True)
    status = n.optimize(solver_name="highs"); b = n.storage_units.p_nom_opt * 1000
    print(f"Oplossing: {status[1]}. Batterij van {uren:.0f} uur per trafo (kW), alleen waar nodig:")
    print({k.replace("batterij ", ""): round(v) for k, v in b.items() if v > 1} or "geen batterij nodig")
    print(f"Samen {b.sum():.0f} kW / {b.sum() * uren:.0f} kWh. Let op: alleen werkelijk vermogen, geen blindvermogen of verliezen; prijzen zijn niet meegenomen.")

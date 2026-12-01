#!/usr/bin/env python3
"""Reken jullie eindplan door voor beide weken en zet alles klaar om in te leveren.

    python3 gereedschap/lever_in.py --naam tafel3 werk/plan_winter.esdl werk/plan_zonnig.esdl

Geef de twee ESDL-bestanden van jullie eindplan: hetzelfde plan voor de winterweek en voor de zonnigste week.
Het script rekent beide door en zet in inleveren/<naam>/:

    <naam>_winter.json, <naam>_zonnig.json     de uitkomst: de doorgerekende winterweek en zonnigste week (hiermee kom je op het bord)
    <naam>_winter.esdl, <naam>_zonnig.esdl     jullie plan zelf, met zijbestand (hiermee kom je op de kaart en in de kosten)
    de twee plaatjes en werk/advies.md, als die er zijn

Daarna opent het die map en de uploadpagina. Sleep ALLE bestanden uit de map naar de uploadpagina; het bord op het scherm werkt zichzelf bij.
Met --niet-openen opent het niets (voor een assistent zonder scherm)."""
import sys, os, shutil, subprocess, webbrowser

HIER = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LINK = os.environ.get("WIJKNET_UPLOADLINK", "https://www.dropbox.com/request/lz881xb6euoa3cwgdela")

def main():
    o = sys.argv[1:]; naam = o[o.index("--naam") + 1] if "--naam" in o and o.index("--naam") + 1 < len(o) else None
    paden = [x for i, x in enumerate(o) if not x.startswith("--") and (i == 0 or o[i - 1] != "--naam")]
    if not naam or len(paden) != 2:
        print(__doc__); sys.exit("\nGeef --naam <tafelnaam> en precies twee ESDL-bestanden: jullie plan voor de winterweek en voor de zonnigste week.")
    for p in paden:
        if not os.path.exists(p): sys.exit(f"Bestand niet gevonden: {p}")
    sys.path.insert(0, os.path.join(HIER, "gereedschap")); import reken
    R = {}
    for p in paden:
        u, doel = reken.reken(p, naam, uitmap=os.path.join(HIER, "resultaten"), plaatje=True)
        if u["week"] in R: sys.exit(f"Beide bestanden zijn van de {u['week']}-week. Geef één bestand voor de winterweek en één voor de zonnigste week.\nTip: pas dezelfde wijziging toe op het andere weekbestand van jullie buurt (..._winter.esdl en ..._zonnig.esdl).")
        R[u["week"]] = (u, doel + ".json", p)
    if R["winter"][0].get("systeem", "").split(":")[0][:8] != R["zonnig"][0].get("systeem", "").split(":")[0][:8]:
        print("Let op: de twee bestanden lijken van verschillende buurten te zijn:", R["winter"][0].get("systeem"), "/", R["zonnig"][0].get("systeem"))
    doelmap = os.path.join(HIER, "inleveren", naam); os.makedirs(doelmap, exist_ok=True); klaar = []
    for w in ("winter", "zonnig"):
        d = os.path.join(doelmap, os.path.basename(R[w][1])); shutil.copyfile(R[w][1], d); klaar.append(d)
        shutil.copyfile(R[w][2], d[:-5] + ".esdl")                                  # het plan zelf gaat mee: het bord voegt de zes buurten samen tot één ESDL
        if os.path.exists(R[w][2][:-5] + ".electrical.json"): shutil.copyfile(R[w][2][:-5] + ".electrical.json", d[:-5] + ".electrical.json")
        if os.path.exists(R[w][1][:-5] + ".png"): shutil.copyfile(R[w][1][:-5] + ".png", d[:-5] + ".png")
    adv = os.path.join(HIER, "werk", "advies.md")
    if os.path.exists(adv): shutil.copyfile(adv, os.path.join(doelmap, f"{naam}_advies.md"))
    print("\nKLAAR OM IN TE LEVEREN")
    for w, d in zip(("winter", "zonnig"), klaar):
        u = R[w][0]; gas = format(u.get('gas_vermeden_m3', 0), ',.0f').replace(',', '.'); wijk = [k for k, m in u["trafo_mva"].items() if m < 5]; vol = sum(u["trafo_max_pct"][k] > 100 for k in wijk)
        print(f"  {d}\n      {w}: voeding {u['voeding_min_mw']:.2f} tot {u['voeding_max_mw']:.2f} MW, {vol} van {len(wijk)} wijktrafo's boven 100%, vermeden gas {gas} m3")
    print(f"\nIn {doelmap} staan nu de twee resultaatbestanden (.json) en jullie plan (.esdl met zijbestand).\nUpload ALLE bestanden uit die map op: {LINK}\nBinnen een minuut staan ze op het bord.")
    if "--niet-openen" not in o:
        try:
            webbrowser.open(LINK)
            if sys.platform == "darwin": subprocess.run(["open", doelmap])
            elif os.name == "nt": os.startfile(doelmap)
            else: subprocess.run(["xdg-open", doelmap], stderr=subprocess.DEVNULL)
        except Exception: pass

if __name__ == "__main__": main()

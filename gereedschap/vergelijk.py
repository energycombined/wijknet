#!/usr/bin/env python3
"""Zet de uitkomsten van alle tafels naast elkaar en tel ze op bij het onderstation.

    python3 vergelijk.py [resultaten]      # leest resultaten/*.json (gemaakt door reken.py), schrijft resultaten/vergelijking.md en .png"""
import sys, os, json, glob
import numpy as np

def vergelijk(m="resultaten", os_mva=40.0):
    R = [json.load(open(f)) for f in sorted(glob.glob(os.path.join(m, "*.json")))]; R = [r for r in R if "voeding_mw" in r]
    if not R: raise SystemExit(f"Geen resultaten in {m}/. Draai eerst reken.py.")
    regels = ["| naam | week | hoogste afname MW | laagste MW | wijktrafo's boven 100% | hoogste trafo % | spanning pu |", "|---|---|---|---|---|---|---|"]
    for r in R:
        wijk = [k for k, mva in r["trafo_mva"].items() if mva < 5]; vol = sum(r["trafo_max_pct"][k] > 100 for k in wijk)
        regels.append(f"| {r['naam']} | {r['week']} | {r['voeding_max_mw']:.2f} | {r['voeding_min_mw']:.2f} | {vol} van {len(wijk)} | {max(r['trafo_max_pct'][k] for k in wijk):.0f} | {r['spanning_min_pu']:.3f} tot {r['spanning_max_pu']:.3f} |")
    som = {}
    for w in sorted({r["week"] for r in R}):
        S = [np.array(r["voeding_mw"]) for r in R if r["week"] == w]
        buurt = [(r.get("systeem") or r.get("bestand") or r["naam"]).split(" (")[0].split(":")[0] for r in R if r["week"] == w]
        if len({len(x) for x in S}) == 1 and len(set(buurt)) == len(buurt) and len(S) > 1:      # alleen optellen als elke run een andere buurt is; varianten van dezelfde buurt staan naast elkaar
            t = np.sum(S, axis=0); som[w] = t; regels.append(f"| **samen ({len(S)} runs opgeteld)** | {w} | **{np.nanmax(t):.2f}** | **{np.nanmin(t):.2f}** | | | |")
    tekst = "# Vergelijking op het onderstation\n\n" + "\n".join(regels) + f"\n\nOnderstation: 2 x 20 MVA is een aanname. Min = teruglevering naar het hoogspanningsnet.\n"
    open(os.path.join(m, "vergelijking.md"), "w").write(tekst); print(tekst)
    import matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt
    fig, ax = plt.subplots(1, max(len(som), 1), figsize=(7 * max(len(som), 1), 4.2), squeeze=False)
    for a, (w, t) in zip(ax[0], som.items()):
        for r in R:
            if r["week"] == w: a.plot(np.arange(len(t)) / 96, r["voeding_mw"], lw=.8, label=r["naam"])
        a.plot(np.arange(len(t)) / 96, t, color="k", lw=1.6, label="samen"); a.axhline(os_mva, color="k", ls="--", lw=.7); a.axhline(-os_mva, color="k", ls="--", lw=.7); a.axhline(0, color="k", lw=.5)
        a.set_title(f"Onderstation, {w}"); a.set_xlabel("dag in de week"); a.set_ylabel("MW"); a.legend(fontsize=7)
    fig.tight_layout(); fig.savefig(os.path.join(m, "vergelijking.png"), dpi=110); plt.close(fig)

if __name__ == "__main__":
    vergelijk(sys.argv[1] if len(sys.argv) > 1 else "resultaten")

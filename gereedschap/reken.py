#!/usr/bin/env python3
"""Reken een ESDL-bestand door: een loadflow per kwartier over de hele week in het bestand.

    python3 reken.py casussen/noorderkwartier/esdl/noorderkwartier_net_winter.esdl --naam tafel1

Schrijft resultaten/<naam>_<week>.json (samenvatting en reeksen), een plaatje en het net als CGMES 3.0.
Het ESDL-bestand mag zijn aangevuld met eigen assets, zolang ze via poorten aan het net hangen en een profiel in watt hebben."""
import sys, os, json, re, warnings; warnings.filterwarnings("ignore")
import numpy as np
import esdl_naar_cgmes as E

def reken(pad, naam=None, uitmap="resultaten", plaatje=True):
    os.makedirs(uitmap, exist_ok=True); stam = os.path.basename(pad).replace(".esdl", ""); naam = naam or stam
    R, _ = E.vertaal(pad, uitmap=os.path.join(uitmap, "cgmes"), week=True); W = R.get("week")
    if not W: raise SystemExit("Geen profielen in het bestand: er valt geen week door te rekenen.")
    week = "winter" if int(W["start"][5:7]) in (10, 11, 12, 1, 2) else "zonnig"; doel = os.path.join(uitmap, f"{re.sub(r'[^A-Za-z0-9_-]', '_', naam)}_{week}")
    uit = dict(naam=naam, bestand=os.path.basename(pad), systeem=R.get("systeem", ""), week=week, **{k: W[k] for k in W if k not in ("voeding_mw", "trafo_p_kw")}, aannames=R["aannames"], waarschuwingen=R["waarschuwingen"], fouten=R["fouten"],
               aantallen=R["aantallen"], voeding_mw=W["voeding_mw"])
    json.dump(uit, open(doel + ".json", "w"), indent=1, ensure_ascii=False)
    if plaatje:
        import matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt
        fig, ax = plt.subplots(1, 2, figsize=(13, 4.2), gridspec_kw=dict(width_ratios=[1.6, 1])); t = np.arange(W["stappen"]) * W["tijdstap_s"] / 86400
        ax[0].plot(t, W["voeding_mw"], color="#1b7f8c"); ax[0].axhline(0, color="k", lw=.6); ax[0].set_xlabel("dag in de week"); ax[0].set_ylabel("MW vanuit het onderstation (min = teruglevering)"); ax[0].set_title(f"{naam}: vermogen over de ring, {week}")
        ids = list(W["trafo_max_pct"]); v = [W["trafo_max_pct"][i] for i in ids]; ax[1].bar(range(len(ids)), v, color=["#c0392b" if x > 100 else "#2e8b57" for x in v]); ax[1].axhline(100, color="k", ls="--", lw=.8)
        ax[1].set_xticks(range(len(ids))); ax[1].set_xticklabels(ids, rotation=90, fontsize=7); ax[1].set_ylabel("hoogste belasting in de week (%)"); ax[1].set_title("Per trafo"); fig.tight_layout(); fig.savefig(doel + ".png", dpi=110); plt.close(fig)
    return uit, doel

if __name__ == "__main__":
    a = [x for x in sys.argv[1:] if not x.startswith("--")]; o = sys.argv[1:]; naam = o[o.index("--naam") + 1] if "--naam" in o else None
    if naam in a: a.remove(naam)
    try:
        U, doel = reken(a[0], naam)
    except E.Fout as ex:
        raise SystemExit(f"GEWEIGERD: {ex}")
    wijk = [k for k, m in U["trafo_mva"].items() if m < 5]; vol = {k: U["trafo_max_pct"][k] for k in wijk if U["trafo_max_pct"][k] > 100}
    print(f"{U['naam']} ({U['week']}): {U['stappen']} kwartieren, {U['niet_geconvergeerd']} niet geconvergeerd")
    print(f"  ring: hoogste afname {U['voeding_max_mw']:.2f} MW, laagste {U['voeding_min_mw']:.2f} MW (min = teruglevering)")
    print(f"  wijktrafo's boven 100%: {len(vol)} van {len(wijk)}" + (f"  -> {vol}" if vol else ""))
    top = sorted(wijk, key=lambda k: -U["trafo_max_pct"][k])[:3]
    print("  zwaarst belast: " + ", ".join(f"{k} {U['trafo_max_pct'][k]:.0f}% van {U['trafo_mva'][k] * 1000:.0f} kVA" for k in top) + "  (alle trafo's: trafo_max_pct in het .json)")
    print(f"  spanning: {U['spanning_min_pu']:.3f} tot {U['spanning_max_pu']:.3f} pu")
    for k in ("fouten", "waarschuwingen", "aannames"):
        for x in U[k]: print(f"  {k[:-2] if k != 'aannames' else 'aanname'}: {x}")
    print(f"  bewaard: {doel}.json, {doel}.png")

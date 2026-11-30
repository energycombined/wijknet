#!/usr/bin/env python3
"""Zet de uitkomsten van herbouw.py in de mappen van de repo (casussen/, onderstation/, gereedschap/, opbouw/) en schrijft per buurt een README.

    python3 maak_repo.py [doelmap]        # standaard ../wijknet; daarnaast ../wijken/<Buurt>/ met alle bestanden per wijk
In de repo komt per buurt alleen wat nodig is om te rekenen (net en huishoudens met alleen verbruik). De scenariobestanden (zon, warmtepomp, ESSIM) staan in ../wijken/.
De vaste teksten (README.md, AGENTS.md, docs/, ...) staan al in de repo en worden niet overschreven."""
import os, sys, json, shutil, glob
import pandas as pd
import herbouw as H

def kop(p):
    os.makedirs(p, exist_ok=True); return p

def nl(x, d=0):
    return f"{x:,.{d}f}".replace(",", "X").replace(".", ",").replace("X", ".")

def main(doel):
    doel = os.path.abspath(doel); C = kop(f"{doel}/casussen"); R = pd.read_csv(f"{H.HIER}/overzicht_resultaten.csv"); rijen = []
    for nr, b in enumerate(H.BUURTEN, 1):
        sl = H.slug(b); src = f"{H.HIER}/casus/{sl}"; d = kop(f"{C}/{sl}"); e = kop(f"{d}/esdl"); N = json.load(open(f"{src}/net.json")); lg = N.get("ligging", {}); ST = N["stations"]
        Wk = kop(f"{os.path.dirname(doel)}/wijken/{b}"); We = kop(f"{Wk}/esdl"); kop(f"{Wk}/cgmes")           # Dropbox: alles per wijk
        for f in glob.glob(f"{src}/*.esdl") + glob.glob(f"{src}/*.electrical.json"):
            shutil.copy(f, We)
            if "_net_" in f or "_huishoudens_verbruik_" in f: shutil.copy(f, e)
        for f in ("net.json", "kaart.png", "resultaat_weken.png", "resultaat_weken.csv", "controle.md", f"{sl}.xiidm"): shutil.copy(f"{src}/{f}", Wk)
        shutil.copy(f"{src}/woningen_bag.csv", f"{Wk}/woningen.csv")
        for f in glob.glob(f"{src}/cgmes/*.zip"): shutil.copy(f, f"{Wk}/cgmes")
        for f in ("net.json", "kaart.png", "resultaat_weken.png", "resultaat_weken.csv", "controle.md"): shutil.copy(f"{src}/{f}", d)
        shutil.copy(f"{src}/woningen_bag.csv", f"{d}/woningen.csv"); kop(f"{d}/cgmes")
        for f in glob.glob(f"{src}/cgmes/*.zip"): shutil.copy(f, f"{d}/cgmes")
        r = R[R.buurt == b].set_index(["week", "scenario"]); g = lambda w, s, k: r.loc[(w, s), k]
        rijen.append(f"| {nr} | [{b}]({sl}/README.md) | {len(ST)} | {nl(sum(s['kva'] for s in ST))} | {nl(N['woningen'])} | {nl(N.get('woningen_buurt', N['woningen']))} | {nl(sum(N['kabel_km']), 1)} | "
                     f"{g('winter', 'nu', 'max_trafo_pct'):.0f}% | {int(g('winter', 'warmtepomp in elke woning', 'trafos_boven_100'))} | {int(g('zonnig', '10 panelen per woning', 'trafos_boven_100'))} |")
        t = [f"# {b}", "", f"Buurt {N['buurtcode']} in {N['gemeente']}. Casus {nr} van {len(H.BUURTEN)} aan {H.OS['naam']}.", "", f"![Kaart van {b}](kaart.png)", "",
             "## In het kort", "", "| | |", "|---|---|", f"| Wijktrafo's | {len(ST)}, samen {nl(sum(s['kva'] for s in ST))} kVA |", f"| Gemeten pieken samen | {nl(sum(s['piek_kw'] for s in ST))} kW |",
             f"| Ring | {nl(sum(N['kabel_km']), 1)} km, {len(N['kabel_km'])} kabelstukken, netopening na stuk {N['netopening_na_segment'] + 1} |",
             f"| Woningen in de casus | {nl(N['woningen'])} van de {nl(N.get('woningen_buurt', N['woningen']))} in de buurt |"]
        if lg.get("gebruikt"):
            t += [f"| Buiten de casus | {nl(lg['gevoed_vanuit_ander_station'])} woningen hangen via de kabel aan een station zonder open meetdata |",
                  f"| Kabel van woning tot trafo | mediaan {lg['kabel_m_mediaan']:.0f} m, 95% onder {lg['kabel_m_p95']:.0f} m |"]
        t += ["", "## Uitkomst zoals de buurt nu is, en drie scenario's", "", "Loadflow per kwartier. Winterweek 5 tot en met 11 januari 2026 en de zonnigste week van het profieljaar, 20 tot en met 26 april 2026.", "",
              "| Week | Scenario | Ring hoogste MW | Ring laagste MW | Hoogste trafo | Trafo's boven 100% | Spanning pu |", "|---|---|---|---|---|---|---|"]
        for (w, s), x in r.iterrows():
            t.append(f"| {w} | {s} | {x.ring_max_mw:.2f} | {x.ring_min_mw:.2f} | {x.max_trafo_pct:.0f}% | {int(x.trafos_boven_100)} van {len(ST)} | {x.spanning_min_pu:.3f} tot {x.spanning_max_pu:.3f} |")
        t += ["", "Een negatieve waarde voor de ring is teruglevering naar het onderstation.", "", "![Uitkomst per week](resultaat_weken.png)", "", "## Trafo's", "",
              "| Id | Capaciteit kVA | Gemeten piek kW | Piek als % | Woningen | Datum van de piek |", "|---|---|---|---|---|---|"]
        t += [f"| {s['id']} | {s['kva']:.0f} | {s['piek_kw']:.0f} | {s['piek_kw'] / s['kva'] * 100:.0f}% | {s['woningen']} | {s['peildatum'][:10]} |" for s in ST]
        t += ["", "## Bestanden", "", "| Bestand | Wat |", "|---|---|", f"| `esdl/{sl}_net_winter.esdl`, `_net_zonnig.esdl` | het net met per trafo één vraag. **Begin hier.** |",
              f"| `esdl/{sl}_huishoudens_verbruik_winter.esdl`, `_zonnig.esdl` | elke woning apart, alleen verbruik: geen zon, geen warmtepomp |", "@EXTRA@", "| `esdl/*.electrical.json` | impedanties en nominale spanning die niet in ESDL passen |",
              "| `cgmes/` | het net als CGMES 3.0 op het piekkwartier van de winterweek |", "| `net.json` | stations, kabellengtes en routes als JSON |", "| `woningen.csv` | BAG-woningen met oppervlak, bouwjaar en hun trafo |",
              "| `controle.md` | de 23 controles op deze casus |", "", "## Rekenen", "", "```bash", f"python3 gereedschap/reken.py casussen/{sl}/esdl/{sl}_net_winter.esdl --naam mijn_tafel",
              f"python3 gereedschap/reken.py casussen/{sl}/esdl/{sl}_net_zonnig.esdl --naam mijn_tafel", f"python3 gereedschap/voeg_toe.py casussen/{sl}/esdl/{sl}_net_zonnig.esdl werk/{sl}_zon.esdl --trafo alle --zon-kwp 1000",
              f"python3 gereedschap/reken.py werk/{sl}_zon.esdl --naam mijn_tafel_zon", "```", "", "Wat gemeten, berekend of aangenomen is: [docs/data.md](../../docs/data.md).", ""]
        extra = [f"| `esdl/{sl}_huishoudens_zon_*.esdl` | elke woning apart, elk met één paneel |", f"| `esdl/{sl}_huishoudens_warmtepomp_*.esdl` | elke woning apart, elk met een warmtepomp |",
                 f"| `esdl/{sl}_essim_*.esdl`, `_essim_warmtepomp_*.esdl` | voor ESSIM (per trafo, met één paneel per woning; de tweede ook met warmtepompen) |", f"| `{sl}.xiidm` | het net in het eigen formaat van PowSyBl |"]
        i = t.index("@EXTRA@"); open(f"{d}/README.md", "w").write("\n".join(t[:i] + ["| scenario's met zon, warmtepomp of voor ESSIM | niet in de repo: maak ze met `gereedschap/voeg_toe.py` |"] + t[i + 1:]))
        tw = [x.replace("../../docs/data.md", "https://github.com/energycombined/wijknet/blob/main/docs/data.md") for x in t[:i] + extra + t[i + 1:]]
        k = tw.index("## Rekenen"); open(f"{Wk}/README.md", "w").write("\n".join(tw[:k] + ["## Rekenen", "", "Het gereedschap staat in de repo: https://github.com/energycombined/wijknet (map `gereedschap/`).", ""]))
    open(f"{C}/overzicht.md", "w").write("\n".join(["# De zes casussen", "", f"Alle zes hangen aan {H.OS['naam']} (50/10 kV, aanname 2 x 20 MVA).", "", "![Kaart](overzicht_kaart.png)", "",
        "| Nr | Buurt | Trafo's | kVA | Woningen in casus | Woningen in buurt | Ring km | Hoogste trafo nu (winter) | Trafo's vol: warmtepomp overal (winter) | Trafo's vol: 10 panelen per woning (zonnigste week) |", "|---|---|---|---|---|---|---|---|---|---|"] + rijen +
        ["", "![Onderstation](../onderstation/overzicht_onderstation.png)", ""]))
    shutil.copy(f"{H.HIER}/overzicht_kaart.png", C); O = kop(f"{doel}/onderstation")
    for f in ("overzicht_onderstation.png", "overzicht_resultaten.csv", "overzicht_casussen.csv"): shutil.copy(f"{H.HIER}/{f}", O)
    for f in glob.glob(f"{H.HIER}/esdl_klaar/os_leiden_noord_zes_ringen_*"):
        if "_net_" in f and os.path.isfile(f): shutil.copy(f, O)                  # de huishoudensversies (12 MB per stuk) maak je met opbouw/maak_esdl_onderstation.py --huishoudens
    open(f"{O}/README.md", "w").write("# Onderstation: de zes ringen samen\n\nDezelfde zes buurten in één ESDL-bestand per week, voor wie op het niveau van het onderstation wil rekenen.\n\n"
        "```bash\npython3 gereedschap/reken.py onderstation/os_leiden_noord_zes_ringen_net_winter.esdl --naam onderstation\n```\n\n![Onderstation](overzicht_onderstation.png)\n\n"
        "Alleen de net-versie staat in de repo. De versies voor ESSIM en met elke woning apart maak je met `opbouw/maak_esdl_onderstation.py`.\n")
    G = kop(f"{doel}/gereedschap")
    for f in ("reken.py", "voeg_toe.py", "vergelijk.py", "esdl_naar_cgmes.py"): shutil.copy(f"{H.HIER}/{f}", G)
    P = kop(f"{doel}/opbouw"); B = kop(f"{P}/bronnen")
    for f in ("herbouw.py", "maak_esdl_onderstation.py", "test_esdl_naar_cgmes.py", "maak_repo.py", "controle_alles.md"): shutil.copy(f"{H.HIER}/{f}", P)
    for f in os.listdir(H.BRON):
        if os.path.isfile(f"{H.BRON}/{f}") and not f.startswith("buurten.gpkg") and not f.startswith("profiel_"): shutil.copy(f"{H.BRON}/{f}", B)   # gebiedsprofielen: licentie voor herverspreiding onbekend, dus niet in de repo
    for m in ("werk", "resultaten", "presentatie"): kop(f"{doel}/{m}")
    open(f"{doel}/werk/.gitkeep", "w").write(""); open(f"{doel}/.gitignore", "w").write("werk/*\n!werk/.gitkeep\nresultaten/cgmes/\n__pycache__/\n*.pyc\nopbouw/casus/\nopbouw/esdl_klaar/\nopbouw/bronnen/tegels/\nopbouw/bronnen/buurten.gpkg*\n.DS_Store\n")
    n = sum(len(f) for _, _, f in os.walk(doel)); mb = sum(os.path.getsize(os.path.join(a, x)) for a, _, f in os.walk(doel) for x in f) / 1e6; print(f"{doel}: {n} bestanden, {mb:.0f} MB")

if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else os.path.join(H.HIER, "..", "wijknet"))

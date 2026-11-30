#!/usr/bin/env python3
"""Zoek ESDL-klassen, attributen, eenheden en enum-waarden op in het geïnstalleerde pyESDL. Niet gokken, opzoeken.

    python3 gereedschap/schema.py PVInstallation HeatPump Battery
    python3 gereedschap/schema.py storage --subklassen
    python3 gereedschap/schema.py Transformer --json

Een zoekterm is een (deel van een) klassenaam, hoofdletters maken niet uit.
Naar het voorbeeld van esdl_schema_lookup uit de Energy Agent Harness van TNO (zie skills/README.md)."""
import sys, json

def zoek(termen, attributen=True, subklassen=False, maximum=20):
    from esdl.ecore_documentation import EcoreDocumentation
    doc = EcoreDocumentation(); K = list(getattr(doc.esdl_model, "eClassifiers", ())); uit = []
    for q in [t.strip().lower() for t in termen if t.strip()]:
        res = []
        for k in [k for k in K if hasattr(k, "eAllStructuralFeatures") and q in k.name.lower()][:maximum]:
            r = dict(naam=k.name, abstract=k.abstract, erft_van=[p.name for p in k.eAllSuperTypes()])
            if attributen:
                r["kenmerken"] = []
                for f in k.eAllStructuralFeatures():
                    e = dict(naam=f.name, soort=type(f).__name__, type=f.eType.name, meerdere=f.upper == -1 or f.upper > 1)
                    if e["soort"] == "EAttribute":
                        e["eenheid"] = doc.get_unit(k.name, f.name); e["uitleg"] = doc.get_doc(k.name, f.name)
                        if hasattr(f.eType, "eLiterals"): e["waarden"] = [l.name for l in f.eType.eLiterals]
                    r["kenmerken"].append(e)
            if subklassen:
                r["concrete_subklassen"] = [c.name for c in K if getattr(c, "abstract", True) is False and k in c.eAllSuperTypes()]
            res.append(r)
        uit.append(dict(zoekterm=q, resultaten=res))
    return uit

if __name__ == "__main__":
    a = [x for x in sys.argv[1:] if not x.startswith("--")]
    if not a: print(__doc__); sys.exit(1)
    U = zoek(a, subklassen="--subklassen" in sys.argv)
    if "--json" in sys.argv: print(json.dumps(U, indent=1, ensure_ascii=False)); sys.exit()
    for u in U:
        if not u["resultaten"]: print(f"geen klasse gevonden voor '{u['zoekterm']}'")
        for r in u["resultaten"]:
            print(f"\n{r['naam']}{' (abstract)' if r['abstract'] else ''}  <  {', '.join(r['erft_van'][:6])}")
            for e in r.get("kenmerken", []):
                extra = " ".join(x for x in [f"[{e['eenheid']}]" if e.get("eenheid") else "", "{" + ", ".join(e["waarden"]) + "}" if e.get("waarden") else "", (e.get("uitleg") or "")[:90]] if x)
                print(f"  {e['naam']:32s} {e['type']:24s}{'*' if e['meerdere'] else ' '} {extra}")
            if r.get("concrete_subklassen"): print("  subklassen:", ", ".join(r["concrete_subklassen"]))

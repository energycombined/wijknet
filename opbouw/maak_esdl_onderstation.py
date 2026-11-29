#!/usr/bin/env python3
"""Voegt de zes buurt-ESDL's samen tot één ESDL op onderstationsniveau en zet alle ESDL-bestanden in één map (esdl_klaar/).
    python3 maak_esdl_onderstation.py"""
import os, json, shutil
import herbouw as H, esdl
from esdl.esdl_handler import EnergySystemHandler

def samen(soort="net", week="winter"):
    basis = None; side = {}; n_assets = 0
    for nr, b in enumerate(H.BUURTEN, 1):
        sl = H.slug(b); pad = f"{H.HIER}/casus/{sl}/{sl}_{soort}_{week}.esdl"; pre = f"B{nr}-"
        esh = EnergySystemHandler(); es = esh.load_file(pad); top = es.instance[0].area; ar = top.area[0]
        for k, v in json.load(open(pad.replace(".esdl", ".electrical.json")))["elementen"].items(): side[pre + k] = v
        for a in list(ar.asset):                                   # id's uniek maken over de buurten heen
            a.id = pre + a.id
            for p in a.port:
                p.id = pre + p.id
                for pr in p.profile: pr.id = pre + pr.id
        profs = list(es.energySystemInformation.profiles.profile)
        for p in profs:
            p.id = pre + p.id; p.name = f"{p.name} ({b})"
            if p.profileQuantityAndUnit is not None: p.profileQuantityAndUnit.id = pre + p.profileQuantityAndUnit.id
        if basis is None:
            basis = (esh, es); es.name = f"{H.OS['naam']}: zes buurten op zes 10 kV-ringen ({soort}, {H.WEEKNAAM[week].lower()})"; n_assets += len(ar.asset); continue
        bes = basis[1]; btop = bes.instance[0].area; car = bes.energySystemInformation.carriers.carrier[0]
        brail = next(a for a in btop.asset if a.id == "OS-MS-RAIL"); bri = next(p for p in brail.port if isinstance(p, esdl.InPort)); bro = next(p for p in brail.port if isinstance(p, esdl.OutPort))
        rail = next(a for a in top.asset if a.id == "OS-MS-RAIL"); ri = next(p for p in rail.port if isinstance(p, esdl.InPort)); ro = next(p for p in rail.port if isinstance(p, esdl.OutPort))
        for a in ar.asset:                                         # ringkabels omhangen naar de gezamenlijke rail
            for p in a.port:
                p.carrier = car
                if isinstance(p, esdl.InPort) and ro in p.connectedTo: p.connectedTo.remove(ro); bro.connectedTo.append(p)
                if isinstance(p, esdl.OutPort) and ri in p.connectedTo: p.connectedTo.remove(ri); p.connectedTo.append(bri)
        for p in profs: bes.energySystemInformation.profiles.profile.append(p)
        btop.area.append(ar); n_assets += len(ar.asset)
    uit = f"{H.HIER}/esdl_klaar"; os.makedirs(uit, exist_ok=True); naam = f"os_leiden_noord_zes_ringen_{soort}_{week}"
    pad = f"{uit}/{naam}.esdl"; basis[0].save(pad)
    json.dump(dict(toelichting="Elektrische gegevens die niet in ESDL passen, per ESDL-id; alle waarden zijn aannames.", elementen=side), open(pad.replace(".esdl", ".electrical.json"), "w"), indent=1)
    es = EnergySystemHandler().load_file(pad); A = [a for a in es.eAllContents() if isinstance(a, esdl.EnergyAsset)]   # teruglezen
    los = [p.id for a in A for p in a.port if not p.connectedTo]; zg = [a.id for a in A if a.geometry is None]
    print(f"{naam}.esdl: {len(A)} assets, {len({a.id for a in A})} unieke id's, {len(los)} losse poorten, {len(zg)} zonder ligging, {os.path.getsize(pad)/1e6:.1f} MB")
    return pad

if __name__ == "__main__":
    import sys
    weken = [w for w in H.WEKEN if w in sys.argv] or list(H.WEKEN)
    for week in weken:
        for soort in ("huishoudens_zon", "huishoudens_warmtepomp") if "--huishoudens" in sys.argv else ("net", "essim", "essim_warmtepomp"): samen(soort, week)
    uit = f"{H.HIER}/esdl_klaar"
    for b in H.BUURTEN:
        sl = H.slug(b)
        for s in ("net", "huishoudens_verbruik", "huishoudens_zon", "huishoudens_warmtepomp", "essim", "essim_warmtepomp"):
            for week in H.WEKEN:
                for ext in (".esdl", ".electrical.json"): shutil.copy(f"{H.HIER}/casus/{sl}/{sl}_{s}_{week}{ext}", uit)
    print(len([f for f in os.listdir(uit) if f.endswith(".esdl")]), "ESDL-bestanden in esdl_klaar")

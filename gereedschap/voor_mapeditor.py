#!/usr/bin/env python3
"""Maak van een ESDL-bestand uit deze repo een variant om in de ESDL MapEditor te bekijken.

    python3 gereedschap/voor_mapeditor.py casussen/noorderkwartier/esdl/noorderkwartier_net_winter.esdl werk/noorderkwartier_mapeditor_winter.esdl

Wat het doet:
1. Elk profiel komt bij zijn eigen poort te staan. In de bestanden van deze repo delen alle poorten drie vormprofielen via een
   verwijzing (ProfileReference) met een vermenigvuldiger; de MapEditor kan die verwijzing niet openen in het profielvenster.
2. Het gasverbruik komt erbij: per wijktrafo een GasDemand met het uurprofiel van de woningen erachter, aan één gasnet.
   Er is geen ligging van gasleidingen in de data; de lijnen naar het gasnet zijn dus geen echte leidingen.
Het bestand is bedoeld om te bekijken. Reken door met het oorspronkelijke bestand."""
import sys, os, re, uuid, json
import numpy as np
from esdl import esdl
from esdl.esdl_handler import EnergySystemHandler

COP, KETEL = 2.5, 0.9            # zoals in opbouw/herbouw.py: warmtepompstroom = gas x 8,79 x 0,9 / 2,5

def voor_mapeditor(inpad, uitpad, gas=True, naam_suffix=" (voor MapEditor)"):
    esh = EnergySystemHandler(); es = esh.load_file(inpad); es.id = str(uuid.uuid4()); esi = es.energySystemInformation
    if any(a.id == "GASNET" for a in es.eAllContents() if isinstance(a, esdl.EnergyAsset)): gas = False        # al gedaan
    if naam_suffix: es.name = (es.name or "") + naam_suffix
    if esi.quantityAndUnits is None: esi.quantityAndUnits = esdl.QuantityAndUnits(id=str(uuid.uuid4()))
    qau = next((q for q in esi.quantityAndUnits.quantityAndUnit if q.id == "vermogen-watt"), None)
    if qau is None: qau = esdl.QuantityAndUnitType(id="vermogen-watt", description="Vermogen in W", physicalQuantity=esdl.PhysicalQuantityEnum.POWER, unit=esdl.UnitEnum.WATT); esi.quantityAndUnits.quantityAndUnit.append(qau)
    def eigen(naam, start, stap, waarden, pid):
        p = esdl.TimeSeriesProfile(id=pid, name=naam, startDateTime=start, timestep=stap, values=[float(round(v, 1)) for v in waarden]); p.profileQuantityAndUnit = esdl.QuantityAndUnitReference(reference=qau); return p
    n = 0; vormen = {p.id: p for p in esi.profiles.profile} if esi.profiles else {}
    for a in list(es.eAllContents()):
        if not isinstance(a, esdl.EnergyAsset): continue
        for port in a.port:
            for pr in list(port.profile):
                if isinstance(pr, esdl.ProfileReference) and pr.reference is not None:
                    b = pr.reference; m = pr.multiplier or 1.0; port.profile.remove(pr)
                    port.profile.append(eigen(f"{a.name}: {b.name}", b.startDateTime, b.timestep, np.array(b.values) * m, pr.id or str(uuid.uuid4()))); n += 1
    g = 0; wp = next((p for i, p in vormen.items() if "warmtepomp" in i), None)
    if gas and wp is not None:
        gebied = es.instance[0].area; buurt = gebied.area[0] if gebied.area else gebied
        dr = esdl.GasCommodity(id="aardgas", name="Aardgas"); esi.carriers.carrier.append(dr)
        T = [a for a in buurt.asset if isinstance(a, esdl.Transformer) and isinstance(a.geometry, esdl.Point)]
        net = esdl.GasNetwork(id="GASNET", name="Gasnet (ligging van de leidingen zit niet in de data)"); net.geometry = esdl.Point(lat=float(np.mean([t.geometry.lat for t in T])), lon=float(np.mean([t.geometry.lon for t in T])))
        uit = esdl.OutPort(id="GASNET-uit", name="OutPort", carrier=dr); net.port.append(uit); buurt.asset.append(net)
        per_woning = np.array(wp.values) * COP / KETEL                                        # W gas per woning
        for t in T:
            m = re.search(r"(\d+) woningen", (t.description or "") + " " + " ".join(x.name or "" for x in buurt.asset if x.id == t.id + "-VRAAG")); won = int(m.group(1)) if m else sum(1 for x in buurt.asset if isinstance(x, esdl.ElectricityDemand) and x.id.startswith("W-") and any(getattr(c.eContainer(), "id", "") == t.id + "-LS" for q_ in x.port for c in q_.connectedTo))   # huishoudensbestand: tel de woningen aan de laagspanningsrail
            if not won: continue
            d = esdl.GasDemand(id=t.id + "-GAS", name=f"Gasverbruik bij {t.id} ({won} woningen)", power=float(per_woning.max() * won)); d.geometry = esdl.Point(lat=t.geometry.lat - 0.00018, lon=t.geometry.lon - 0.0002)
            i = esdl.InPort(id=t.id + "-GAS-in", name="InPort", carrier=dr); i.connectedTo.append(uit); i.profile.append(eigen(f"Gas bij {t.id}: gebiedsprofiel per uur, verdeeld naar aantal woningen", wp.startDateTime, wp.timestep, per_woning * won, t.id + "-GAS-p")); d.port.append(i); buurt.asset.append(d); g += 1
    for o in es.eAllContents():
        if hasattr(o, "id") and not o.id: o.id = str(uuid.uuid4())
    esh.save(filename=uitpad); assert '"//@' not in open(uitpad).read()
    return dict(profielen=n, gasvragen=g, mb=round(os.path.getsize(uitpad) / 1e6, 2))

if __name__ == "__main__":
    a = [x for x in sys.argv[1:] if not x.startswith("--")]
    if len(a) != 2: print(__doc__); sys.exit(1)
    print(voor_mapeditor(a[0], a[1], gas="--geen-gas" not in sys.argv))

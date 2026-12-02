#!/usr/bin/env python3
"""Voeg assets toe aan een buurt-ESDL, achter een of meer trafo's. Schrijft een nieuw ESDL-bestand (het origineel blijft staan).

    python3 voeg_toe.py in.esdl uit.esdl --trafo S05 --zon-kwp 200
    python3 voeg_toe.py in.esdl uit.esdl --trafo S05,S07 --warmtepompen 80
    python3 voeg_toe.py in.esdl uit.esdl --trafo alle --laadpalen 10 --laadpaal-kw 11
    python3 voeg_toe.py in.esdl uit.esdl --trafo S05 --batterij-kw 250 --batterij-kwh 500 --grens 80
    python3 voeg_toe.py in.esdl uit.esdl --trafo S05 --vraag-csv mijn_profiel.csv --naam "Supermarkt"

De aantallen en kWp zijn totalen. --trafo alle verdeelt ze over alle trafo's naar het aantal woningen; een eigen lijst (S03,S05) verdeelt ze gelijk.
Een batterij of een eigen profiel komt bij elke genoemde trafo.
Profielen: zon en warmtepomp gebruiken de profielen die al in het bestand staan (vorm-zon in W per Wp, vorm-warmtepomp in W per aardgaswoning).
Warmtepompen komen alleen bij woningen die nog op gas staan: woningen met stadsverwarming hebben er geen nodig. Vraag je er meer, dan plaatst het script het aantal dat kan en meldt dat.
Laadpalen zijn een eigen, grove aanname (zie LAADVORM). De batterij krijgt een vast schema dat de trafo onder --grens procent van zijn vermogen houdt."""
import sys, os, json, shutil, warnings; warnings.filterwarnings("ignore")
import numpy as np, esdl
from esdl.esdl_handler import EnergySystemHandler

LAADVORM = {17: .25, 18: .45, 19: .55, 20: .5, 21: .4, 22: .3, 23: .2, 0: .1}      # aanname: gemiddeld deel van het vermogen per uur van de dag, voor een groep palen

def _opt(o, naam, std=None, soort=float):
    return soort(o[o.index(naam) + 1]) if naam in o else std

def voeg_toe(inpad, uitpad, trafos, zon_kwp=0, warmtepompen=0, laadpalen=0, laadpaal_kw=11.0, batterij_kw=0, batterij_kwh=0, grens=80.0, vraag_csv=None, naam=None):
    esh = EnergySystemHandler(); es = esh.load_file(inpad); A = {a.id: a for a in es.eAllContents() if isinstance(a, esdl.EnergyAsset)}
    P = {p.id: p for p in es.energySystemInformation.profiles.profile}; basis = P.get("vorm-afname") or next(iter(P.values())); n = len(basis.values); stap = basis.timestep; start = basis.startDateTime
    car = es.energySystemInformation.carriers.carrier[0]; alle = sorted(i for i in A if isinstance(A[i], esdl.Transformer) and i + "-LS" in A)
    alle_gekozen = trafos == ["alle"]
    if alle_gekozen: trafos = alle
    for t in trafos:
        if t not in alle: raise SystemExit(f"Trafo {t} staat niet in het bestand. Kies uit: {', '.join(alle)}")
    won = {t: sum(1 for a in A.values() if isinstance(a, esdl.ElectricityDemand) and a.id.startswith("W-") and any(q.eContainer().id == t + "-LS" for p in a.port for q in p.connectedTo)) for t in trafos}
    if not any(won.values()):                                      # net-bestand: aantal woningen staat in de naam van de vraag per trafo
        import re
        won = {t: int((re.search(r"(\d+) woningen", A[t + "-VRAAG"].name or "") or [0, 1])[1]) if t + "-VRAAG" in A else 1 for t in trafos}
    naar_woningen = alle_gekozen and sum(won.values()) > 0             # 'alle': verdelen naar woningen; een eigen lijst trafo's: gelijk verdelen
    deel = {t: (won[t] / sum(won.values()) if naar_woningen else 1 / len(trafos)) for t in trafos}; log = []; nr = sum(1 for i in A if i.startswith("NIEUW-"))
    def rail(t):
        l = A[t + "-LS"]; return next(p for p in l.port if isinstance(p, esdl.InPort)), next(p for p in l.port if isinstance(p, esdl.OutPort))
    esi = es.energySystemInformation; watt = next((q for q in (esi.quantityAndUnits.quantityAndUnit if esi.quantityAndUnits else []) if q.id == "vermogen-watt"), None)
    def reeks(pid, waarden, naam_=None):
        """Een eigen profiel bij de poort, in watt: zo is het in de MapEditor te openen."""
        p = esdl.TimeSeriesProfile(id=pid, name=naam_, startDateTime=start, timestep=stap, values=[float(round(x, 1)) for x in waarden])
        p.profileQuantityAndUnit = esdl.QuantityAndUnitReference(reference=watt) if watt is not None else esdl.QuantityAndUnitType(id=pid + "-qau", physicalQuantity=esdl.PhysicalQuantityEnum.POWER, unit=esdl.UnitEnum.WATT); return p
    def minder_gas(t, k):
        """k woningen bij trafo t gaan van het gas af: het gasprofiel bij die trafo wordt naar rato kleiner."""
        g = A.get(t + "-GAS")
        if g is None or not g.port or not g.port[0].profile: return
        import re as _re
        m = _re.search(r"(\d+) woningen", g.name or ""); tot = int(m.group(1)) if m else 0; m2 = _re.search(r"(\d+) nog op gas", g.name or ""); op = int(m2.group(1)) if m2 else tot
        if op <= 0: return
        nieuw_ = max(op - k, 0.0); f = nieuw_ / op; pr = g.port[0].profile[0]; w = [x * f for x in pr.values]; pr.values.clear(); pr.values.extend([float(round(x, 1)) for x in w]); g.power = (g.power or 0) * f
        g.name = f"Gasverbruik bij {t} ({tot} woningen, {nieuw_:.0f} nog op gas)"
    def op_gas(t):
        """Aantal woningen bij trafo t dat nog op gas staat, of None als het bestand dat niet zegt."""
        import re as _re
        g = A.get(t + "-GAS"); m = _re.search(r"(\d+) nog op gas", (g.name or "") if g is not None else "")
        if m: return float(m.group(1))
        return 0.0 if (g is None and any(i.endswith("-GAS") for i in A)) else None
    def plaats(t, asset, uit=False):
        nonlocal nr
        nr += 1; asset.id = f"NIEUW-{nr:03d}-{t}"; g = A[t].geometry; asset.geometry = esdl.Point(lat=g.lat + 0.00012 * (nr % 5 - 2), lon=g.lon + 0.0002); A[t].eContainer().asset.append(asset); li, lo = rail(t)
        if uit:
            p = esdl.OutPort(id=asset.id + "-uit", carrier=car); asset.port.append(p); p.connectedTo.append(li)
        else:
            p = esdl.InPort(id=asset.id + "-in", carrier=car); asset.port.append(p); lo.connectedTo.append(p)
        return p
    for t in trafos:
        if zon_kwp:
            kwp = zon_kwp * deel[t]; p = plaats(t, esdl.PVInstallation(name=naam or f"Zon {kwp:.0f} kWp bij {t}", power=kwp * 1000), uit=True)
            p.profile.append(reeks(p.id + "-p", np.array(P["vorm-zon"].values) * kwp * 1000, f"Zon {kwp:.0f} kWp bij {t}")); log.append(f"{t}: zon {kwp:.0f} kWp")
        if warmtepompen:
            k = warmtepompen * deel[t]; top = max(P["vorm-warmtepomp"].values); op = op_gas(t)
            if op is not None and k > op:                               # alleen aardgaswoningen kunnen van het gas af; de rest heeft stadsverwarming of is al gasloos
                log.append(f"{t}: {k:.0f} warmtepompen gevraagd, maar er staan nog {op:.0f} woningen op gas: {op:.0f} geplaatst"); k = op
            if k <= 0: continue
            p = plaats(t, esdl.HeatPump(name=naam or f"{k:.0f} warmtepompen bij {t}", power=top * k * 2.5, COP=2.5))
            p.profile.append(reeks(p.id + "-p", np.array(P["vorm-warmtepomp"].values) * float(k), f"{k:.0f} warmtepompen bij {t}")); minder_gas(t, k); log.append(f"{t}: {k:.0f} warmtepompen (piek {top * k / 1000:.0f} kW elektrisch)")
        if laadpalen:
            k = laadpalen * deel[t]; uur = [(start.hour + (start.minute * 60 + i * stap) // 3600) % 24 for i in range(n)]; w = [LAADVORM.get(h, 0.05) * laadpaal_kw * 1000 * k for h in uur]
            p = plaats(t, esdl.EVChargingStation(name=naam or f"{k:.0f} laadpalen van {laadpaal_kw:.0f} kW bij {t}", power=laadpaal_kw * 1000 * k)); p.profile.append(reeks(p.id + "-p", w)); log.append(f"{t}: {k:.0f} laadpalen (aanname laadvorm, piek {max(w) / 1000:.0f} kW)")
        if vraag_csv:
            w = np.loadtxt(vraag_csv, delimiter=",", usecols=-1, skiprows=1 if not open(vraag_csv).readline().replace(".", "").replace(",", "").strip().lstrip("-").isdigit() else 0)
            if len(w) != n: raise SystemExit(f"{vraag_csv}: {len(w)} waarden, het bestand rekent met {n} stappen van {stap} s (watt per stap)")
            p = plaats(t, esdl.ElectricityDemand(name=naam or f"Eigen vraag bij {t}", power=float(max(w)))); p.profile.append(reeks(p.id + "-p", w)); log.append(f"{t}: eigen profiel, piek {max(w) / 1000:.0f} kW")
    if batterij_kw:
        import esdl_naar_cgmes as E
        tmp = uitpad + ".tmp.esdl"; esh.save(tmp); z = inpad.replace(".esdl", ".electrical.json")
        if os.path.exists(z): shutil.copy(z, tmp.replace(".esdl", ".electrical.json"))
        R, _ = E.vertaal(tmp, schrijf=False, week=True); W = R["week"]; kwh = batterij_kwh or 2 * batterij_kw; dt = stap / 3600
        for f in (tmp, tmp.replace(".esdl", ".electrical.json")):
            if os.path.exists(f): os.remove(f)
        for t in trafos:
            Pk = np.array(W["trafo_p_kw"][t]); lim = grens / 100 * W["trafo_mva"][t] * 1000; soc = kwh / 2; b = np.zeros(n)   # + = laden, - = ontladen
            for i in range(n):
                if Pk[i] > lim: b[i] = -min(Pk[i] - lim, batterij_kw, soc / dt)
                elif Pk[i] < -lim: b[i] = min(-lim - Pk[i], batterij_kw, (kwh - soc) / dt)
                elif abs(Pk[i]) < 0.6 * lim: b[i] = np.clip((kwh / 2 - soc) / dt, -batterij_kw, batterij_kw) * 0.25; b[i] = np.clip(b[i], -0.6 * lim - Pk[i], 0.6 * lim - Pk[i]) if abs(b[i]) > 0 else 0
                soc += b[i] * dt
            p = plaats(t, esdl.Battery(name=naam or f"Batterij {batterij_kw:.0f} kW / {kwh:.0f} kWh bij {t}", capacity=float(kwh * 3.6e6), maxChargeRate=float(batterij_kw * 1000), maxDischargeRate=float(batterij_kw * 1000))); p.profile.append(reeks(p.id + "-p", b * 1000))
            log.append(f"{t}: batterij {batterij_kw:.0f} kW / {kwh:.0f} kWh, houdt de trafo onder {grens:.0f}% waar dat lukt (piek was {abs(Pk).max():.0f} kW, wordt {abs(Pk + b).max():.0f} kW; geen verliezen meegerekend)")
    esh.save(uitpad); z = inpad.replace(".esdl", ".electrical.json")
    if os.path.exists(z) and os.path.abspath(inpad) != os.path.abspath(uitpad): shutil.copy(z, uitpad.replace(".esdl", ".electrical.json"))
    return log

if __name__ == "__main__":
    o = sys.argv[1:]
    if len(o) < 4 or "--trafo" not in o: raise SystemExit(__doc__)
    log = voeg_toe(o[0], o[1], _opt(o, "--trafo", soort=str).split(","), _opt(o, "--zon-kwp", 0), _opt(o, "--warmtepompen", 0), _opt(o, "--laadpalen", 0), _opt(o, "--laadpaal-kw", 11.0),
                   _opt(o, "--batterij-kw", 0), _opt(o, "--batterij-kwh", 0), _opt(o, "--grens", 80.0), _opt(o, "--vraag-csv", None, str), _opt(o, "--naam", None, str))
    print("\n".join(log)); print("bewaard:", o[1], "| reken het door met: python3 gereedschap/reken.py", o[1])

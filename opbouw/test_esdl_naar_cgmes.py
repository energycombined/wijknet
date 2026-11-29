#!/usr/bin/env python3
"""Toetst esdl_naar_cgmes.py: (1) tegen het referentienet uit herbouw.py, (2) op verminkte en aangevulde ESDL-bestanden.
    python3 test_esdl_naar_cgmes.py "Noorderkwartier" [meer buurten]"""
import sys, os, json, uuid, shutil, tempfile, time, warnings; warnings.filterwarnings("ignore")
import numpy as np
import herbouw as H, esdl_naar_cgmes as E
import esdl, pypowsybl.loadflow as lf
from esdl.esdl_handler import EnergySystemHandler

def referentie(b, sc="nu", k=None):
    N = json.load(open(f"{H.HIER}/casus/{H.slug(b)}/net.json")); I = H.lees(b); B = H.belasting(N, I, "winter", sc)
    k = int(np.argmax(B["P"].sum(axis=1))) if k is None else k; net = H.powsybl_net(N); ids = [s["id"] for s in N["stations"]]
    net.update_loads(id=[i + "_L" for i in ids], p0=list(B["P"][k] / 1000), q0=list(B["Q"][k] / 1000))
    lf.run_ac(net, lf.Parameters(distributed_slack=False, provider_parameters={"slackBusSelectionMode": "NAME", "newtonRaphsonConvEpsPerEq": "1e-7", "slackBusesIds": "OS_HS"}))
    T = net.get_2_windings_transformers(); bus = net.get_bus_breaker_view_buses(); vl = net.get_voltage_levels()
    return dict(tijd=B["tijd"][k], k=k, os_mw=float(T.p1["OS_T1"] + T.p1["OS_T2"]), trafo={i: float(np.hypot(T.p1[i + "_T"], T.q1[i + "_T"]) / T.rated_s[i + "_T"] * 100) for i in ids},
                v={i: float(bus.v_mag[i + "_LS_B"] / 0.4) for i in ids}, basis=float(B["basis"][k].sum() / 1000), nieuw_zon=float(B["nieuw_zon"][k].sum() / 1000), bestaand_zon=float(B["bestaand_zon"][k].sum() / 1000), B=B)

def verschil(R, ref, ids):
    return dict(d_os_kw=round((R["voeding_mw"] - ref["os_mw"]) * 1000, 3), d_trafo_pctpt=round(max(abs(R["trafo_pct"][i] - ref["trafo"][i]) for i in ids), 3), d_v_pu=round(max(abs(R["v_pu"][i + "_LS"] - ref["v"][i]) for i in ids), 5))

def muteer(pad, tmp, naam, fn, tekst=None):
    doel = os.path.join(tmp, naam + ".esdl")
    if tekst:
        open(doel, "w").write(tekst(open(pad).read()))
    else:
        esh = EnergySystemHandler(); es = esh.load_file(pad); fn(es, {a.id: a for a in es.eAllContents() if isinstance(a, esdl.EnergyAsset)}); esh.save(doel)
    return doel

def probeer(pad, **kw):
    try:
        R, _ = E.vertaal(pad, schrijf=False, **kw); return R
    except E.Fout as ex:
        return dict(geweigerd=str(ex))
    except Exception as ex:
        return dict(crash=f"{type(ex).__name__}: {str(ex)[:160]}")

def kort(R):
    if "geweigerd" in R: return "GEWEIGERD: " + R["geweigerd"][:150]
    if "crash" in R: return "CRASH: " + R["crash"]
    s = f"{R['loadflow']}, voeding {R['voeding_mw']*1000:.1f} kW, max trafo {max(R['trafo_pct'].values(), default=float('nan')):.0f}%"
    if R["fouten"]: s += " | FOUT: " + "; ".join(R["fouten"])[:170]
    if R["waarschuwingen"]: s += " | LET OP: " + "; ".join(R["waarschuwingen"])[:120]
    return s

def buurt(b, uit):
    D = f"{H.HIER}/casus/{H.slug(b)}"; sl = H.slug(b); pad = f"{D}/{sl}_net_winter.esdl"; tmp = tempfile.mkdtemp(); out = {}
    ref = referentie(b); ids = list(ref["trafo"]); t0 = time.time()
    R, _ = E.vertaal(pad, f"{D}/esdl_naar_cgmes"); out["A net.esdl + zijbestand"] = dict(tijdstip_gelijk=R["tijdstip"][:16] == str(ref["tijd"])[:16].replace(" ", "T"), **verschil(R, ref, ids), cgmes=R["cgmes"], s=round(time.time() - t0, 1))
    side = json.load(open(pad.replace(".esdl", ".electrical.json")))
    for i in ids: side["elementen"][i]["rated_u1_kv"] = H.TRAFO["ms_kv"]
    for i in range(H.OS["trafos"]): side["elementen"][f"OS-T{i+1}"] = dict(uk=H.OS["uk"], pk=H.OS["uk"] * 0.05)
    zb = os.path.join(tmp, "aangevuld.json"); json.dump(side, open(zb, "w"))
    R2, _ = E.vertaal(pad, schrijf=False, zijbestand=zb); out["B idem, zijbestand aangevuld met nominale trafospanning"] = verschil(R2, ref, ids)
    R3, _ = E.vertaal(pad, schrijf=False, zijbestand=None); out["C zonder zijbestand (standaardwaarden)"] = verschil(R3, ref, ids)
    # huishoudens + zon, midden op de dag
    B1 = H.belasting(json.load(open(f"{D}/net.json")), H.lees(b), "winter", "1 paneel per woning"); km = int(np.argmax(B1["nieuw_zon"].sum(axis=1))); tm = str(B1["tijd"][km]).replace(" ", "T")
    hp = f"{D}/{sl}_huishoudens_zon_winter.esdl"; t0 = time.time(); Rh, _ = E.vertaal(hp, f"{D}/esdl_naar_cgmes", tijdstip=tm)
    out["D huishoudens_zon.esdl, samengevoegd per knoop"] = dict(tijdstip=tm, assets=Rh["aantallen"]["esdl_assets"], d_vraag_kw=round((Rh["vraag_mw"] - B1["basis"][km].sum() / 1000) * 1000, 3), d_zon_kw=round((Rh["opwek_mw"] - B1["nieuw_zon"][km].sum() / 1000) * 1000, 3),
                                                         bestaande_teruglevering_niet_in_esdl_kw=round(float(B1["bestaand_zon"][km].sum()), 1), loadflow=Rh["loadflow"], s=round(time.time() - t0, 1))
    t0 = time.time(); Rp = probeer(hp, tijdstip=tm, per_asset=True); out["E idem, elk huishouden apart"] = dict(uitkomst=kort(Rp), d_voeding_kw=round((Rp["voeding_mw"] - Rh["voeding_mw"]) * 1000, 3) if "voeding_mw" in Rp else None, s=round(time.time() - t0, 1))
    out["F essim-variant (geen OS-trafo, Export)"] = kort(probeer(f"{D}/{sl}_essim_winter.esdl"))
    # ---- verminkingen en aanvullingen
    s5 = ids[min(4, len(ids) - 1)]
    def m_ids(es, A):
        for a in A.values():
            a.id = str(uuid.uuid4())
            for p in a.port: p.id = str(uuid.uuid4())
    def m_los(es, A):
        p = A[s5 + "-MS"].port[1]; [p.connectedTo.remove(q) for q in list(p.connectedTo) if q.eContainer().id == s5]
    def m_volt(es, A): A[s5].voltagePrimary = 0.0
    def m_kilo(es, A): es.energySystemInformation.profiles.profile[0].profileQuantityAndUnit.multiplier = esdl.MultiplierEnum.KILO
    def m_joule(es, A): es.energySystemInformation.profiles.profile[0].profileQuantityAndUnit.unit = esdl.UnitEnum.JOULE
    def m_dicht(es, A):
        for a in A.values():
            if a.state == esdl.AssetStateEnum.DISABLED: a.state = esdl.AssetStateEnum.ENABLED
    def m_bron(es, A): es.instance[0].area.asset.remove(A["NET-HS"])
    def m_wp(es, A):
        car = es.energySystemInformation.carriers.carrier[0]; ls = A[s5 + "-LS"]; ar = ls.eContainer()
        hp_ = esdl.HeatPump(id="WP-nieuw", name="Collectieve warmtepomp", power=150000.0, COP=3.0); i = esdl.InPort(id="WP-nieuw-in", carrier=car); hp_.port.append(i); ar.asset.append(hp_); ls.port[1].connectedTo.append(i)
        bt = esdl.Battery(id="BAT-nieuw", name="Buurtbatterij", capacity=3.6e9, maxChargeRate=250000.0, maxDischargeRate=250000.0); j = esdl.InPort(id="BAT-nieuw-in", carrier=car); bt.port.append(j); ar.asset.append(bt); ls.port[1].connectedTo.append(j)
        pv = esdl.PVInstallation(id="PV-nieuw", name="Zonnedak school", power=200000.0); o = esdl.OutPort(id="PV-nieuw-uit", carrier=car); pv.port.append(o); ar.asset.append(pv); o.connectedTo.append(ls.port[0])
    def m_kabel0(es, A): A["K02"].length = 0.0
    T = [("G1 alle id's vervangen door willekeurige uuid's", m_ids, None, {}), ("G2 netopening gesloten (ring dicht)", m_dicht, None, {}), ("G3 warmtepomp, batterij en zonnedak toegevoegd zonder profiel", m_wp, None, {}),
         ("H1 trafo losgekoppeld van de ring", m_los, None, {}), ("H2 trafo zonder primaire spanning", m_volt, None, {}), ("H3 profiel in kW i.p.v. W (waarden gelijk)", m_kilo, None, {}), ("H4 profiel in joule", m_joule, None, {}),
         ("H5 netvoeding (Import) verwijderd", m_bron, None, {}), ("H6 kabel met lengte 0, zonder zijbestand", m_kabel0, None, dict(zijbestand=None)),
         ("H7 attribuut verkeerd gespeld in de xml (capaciteit=)", None, lambda x: x.replace('capacity="', 'capaciteit="', 3), {}), ("H8 onbekend asset-type in de xml (esdl:Trafo)", None, lambda x: x.replace('xsi:type="esdl:Transformer"', 'xsi:type="esdl:Trafo"', 1), {}),
         ("H9 xml afgebroken halverwege", None, lambda x: x[: len(x) // 2], {})]
    for naam, fn, tekst, kw in T:
        try:
            p = muteer(pad, tmp, naam[:2], fn, tekst); r = probeer(p, **kw); extra = ""
            if naam.startswith("G1"): extra = f" | verschil met A: {abs(r['voeding_mw'] - R['voeding_mw']) * 1000:.3f} kW"
            out[naam] = kort(r) + extra
        except Exception as ex:
            out[naam] = f"MUTATIE MISLUKT: {type(ex).__name__}: {str(ex)[:120]}"
    shutil.rmtree(tmp, ignore_errors=True); json.dump(out, open(f"{uit}/test_{sl}.json", "w"), indent=1, ensure_ascii=False); return out

if __name__ == "__main__":
    uit = f"{H.HIER}/esdl_naar_cgmes_test"; os.makedirs(uit, exist_ok=True)
    for b in sys.argv[1:]:
        o = buurt(b, uit); print("\n=== " + b)
        for k, v in o.items(): print(f"{k}\n    {v}")

#!/usr/bin/env python3
"""Live bord voor de workshop: de zes buurten samen op het onderstation, bijgewerkt zodra een tafel een resultaat inlevert.

    python3 gereedschap/bord.py --basis                      # één keer: reken de uitgangssituatie door (staat al in bord/basis/)
    python3 gereedschap/bord.py --inzendingen ../inzendingen # start het bord; open bord/bord.html in de browser (ververst zelf)

Inleveren = een resultaatbestand van reken.py (resultaten/<naam>_winter.json of _zonnig.json) in de map met inzendingen zetten.
Een .esdl-bestand inleveren mag ook: dat rekent het bord zelf door (ongeveer 5 seconden per bestand).
Per buurt en per week telt de laatst ingeleverde. Buurten zonder inzending tellen mee zoals ze nu zijn."""
import sys, os, json, glob, time, base64, io, html, re, datetime as dt
import numpy as np

HIER = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BUURTEN = ["Noorderkwartier", "Groenoord", "Slaaghwijk", "Marewijk", "De Camp", "Stationskwartier"]
KLEUR = ["#1f77b4", "#d35400", "#27ae60", "#8e44ad", "#c0392b", "#d4a017"]
WEKEN = {"winter": "Winterweek 5-11 januari 2026", "zonnig": "Zonnigste week 20-26 april 2026"}
OS_MVA = 40.0
LINK = os.environ.get("WIJKNET_UPLOADLINK", "dropbox.com/request/lz881xb6euoa3cwgdela")
slug = lambda b: b.lower().replace(" ", "_")

def buurt_van(r):
    t = (r.get("systeem", "") + " " + r.get("bestand", "") + " " + r.get("naam", "")).lower().replace("_", " ")
    for b in BUURTEN:
        if b.lower() in t: return b
    return None

def lees(pad):
    try:
        r = json.load(open(pad))
        if not isinstance(r, dict) or "voeding_mw" not in r or r.get("week") not in WEKEN: return None
        r["_buurt"] = buurt_van(r); r["_pad"] = pad; r["_tijd"] = os.path.getmtime(pad); return r if r["_buurt"] else None
    except Exception:
        return None

def wijk(r): return [k for k, m in r["trafo_mva"].items() if m < 5]
def vol(r): return sum(r["trafo_max_pct"][k] > 100 for k in wijk(r))

def maak_basis():
    sys.path.insert(0, os.path.join(HIER, "gereedschap")); import reken
    for sc, deel in (("nu", "net"), ("alles", "net_warmtepomp_5panelen")):
        for b in BUURTEN:
            for w in WEKEN:
                pad = f"{HIER}/casussen/{slug(b)}/esdl/{slug(b)}_{deel}_{w}.esdl"
                if os.path.exists(pad):
                    u, doel = reken.reken(pad, f"{slug(b)}_{sc}", uitmap=f"{HIER}/bord/basis", plaatje=False); print(sc, b, w, round(u["voeding_max_mw"], 2), round(u["voeding_min_mw"], 2))

def verzamel(inz):
    basis = {(sc, r["_buurt"], r["week"]): r for sc in ("nu", "alles") for f in glob.glob(f"{HIER}/bord/basis/*_{sc}_*.json") for r in [lees(f)] if r}
    alle = sorted((r for f in glob.glob(os.path.join(inz, "**", "*.json"), recursive=True) for r in [lees(f)] if r), key=lambda r: r["_tijd"])
    laatste = {}
    for r in alle: laatste[(r["_buurt"], r["week"])] = r
    return basis, alle, laatste

_ESDL = {}                                                             # (pad, mtime) -> (buurt, week): een bestand maar één keer openen
def esdl_info(pad):
    k = (pad, os.path.getmtime(pad))
    if k not in _ESDL:
        try:
            from esdl.esdl_handler import EnergySystemHandler
            es = EnergySystemHandler().load_file(pad); b = buurt_van(dict(systeem=es.name or "", bestand=os.path.basename(pad)))
            st = [q.startDateTime for q in es.energySystemInformation.profiles.profile if getattr(q, "startDateTime", None)]
            _ESDL[k] = (b, ("winter" if st[0].month in (10, 11, 12, 1, 2) else "zonnig") if st else None)
        except Exception as ex:
            _ESDL[k] = (None, None)
    return _ESDL[k]

def laatste_esdl(inz):
    """Per (buurt, week) het laatst ingeleverde ESDL-bestand."""
    L = {}
    for f in sorted(glob.glob(os.path.join(inz, "**", "*.esdl"), recursive=True), key=os.path.getmtime):
        b, w = esdl_info(f)
        if b and w: L[(b, w)] = f
    return L

def voeg_samen(inz, week, uit):
    """Eén ESDL voor het hele onderstation: per buurt het ingeleverde bestand, anders de buurt zoals hij nu is."""
    import esdl; from esdl.esdl_handler import EnergySystemHandler
    L = laatste_esdl(inz); basis = None; side = {}; info = []
    for nr, b in enumerate(BUURTEN, 1):
        std = f"{HIER}/casussen/{slug(b)}/esdl/{slug(b)}_net_{week}.esdl"; nu_ids = {a.id for a in EnergySystemHandler().load_file(std).eAllContents() if isinstance(a, esdl.EnergyAsset)}
        for pad in ([L[(b, week)]] if (b, week) in L else []) + [std]:
            try:
                esh = EnergySystemHandler(); es = esh.load_file(pad); top = es.instance[0].area; ar = top.area[0]; pre = f"B{nr}-"
                rail = next(a for a in top.asset if a.id == "OS-MS-RAIL"); ri = next(q for q in rail.port if isinstance(q, esdl.InPort)); ro = next(q for q in rail.port if isinstance(q, esdl.OutPort))
                break
            except Exception as ex:
                print(f"ESDL van {b} niet samen te voegen ({os.path.basename(pad)}): {type(ex).__name__} {ex}")
        zij = pad.replace(".esdl", ".electrical.json"); zij = zij if os.path.exists(zij) else std.replace(".esdl", ".electrical.json")
        for k, v in json.load(open(zij)).get("elementen", {}).items(): side[pre + k] = v
        nieuw = []
        for a in list(ar.asset):
            g = a.geometry
            if a.id not in nu_ids and isinstance(g, esdl.Point): nieuw.append(dict(soort=type(a).__name__, naam=a.name or "", kwh=(getattr(a, "capacity", 0) or 0) / 3.6e6 if isinstance(a, esdl.Battery) else 0, lat=g.lat, lon=g.lon, kw=(getattr(a, "power", 0) or getattr(a, "maxChargeRate", 0) or 0) / 1000))
            a.id = pre + a.id
            for q in a.port:
                q.id = pre + (q.id or ""); 
                for pr in q.profile: pr.id = pre + (pr.id or "")
        profs = list(es.energySystemInformation.profiles.profile)
        for q in profs:
            q.id = pre + q.id; q.name = f"{q.name} ({b})"
            if q.profileQuantityAndUnit is not None and getattr(q.profileQuantityAndUnit, "id", None): q.profileQuantityAndUnit.id = pre + q.profileQuantityAndUnit.id
        kabels = [[(pt.lat, pt.lon) for pt in a.geometry.point] for a in ar.asset if isinstance(a, esdl.ElectricityCable) and isinstance(a.geometry, esdl.Line)]
        trafos = [dict(id=a.id[len(pre):], lat=a.geometry.lat, lon=a.geometry.lon) for a in ar.asset if isinstance(a, esdl.Transformer) and isinstance(a.geometry, esdl.Point)]
        info.append(dict(buurt=b, ingeleverd=pad != std, bestand=os.path.basename(pad), kabels=kabels, trafos=trafos, nieuw=nieuw))
        if basis is None:
            basis = (esh, es); es.name = f"OS Leiden Noord: zes buurten met de ingeleverde plannen ({WEKEN[week].lower()})"; continue
        bes = basis[1]; btop = bes.instance[0].area; car = bes.energySystemInformation.carriers.carrier[0]
        brail = next(a for a in btop.asset if a.id == "OS-MS-RAIL"); bri = next(q for q in brail.port if isinstance(q, esdl.InPort)); bro = next(q for q in brail.port if isinstance(q, esdl.OutPort))
        for a in ar.asset:
            for q in a.port:
                if q.carrier is not None and q.carrier.eContainer() is not bes.energySystemInformation.carriers:      # dezelfde drager (stroom, gas) maar één keer in het samengevoegde bestand
                    zelfde = next((c for c in bes.energySystemInformation.carriers.carrier if c.id == q.carrier.id), None)
                    if zelfde is None: zelfde = q.carrier; bes.energySystemInformation.carriers.carrier.append(zelfde)
                    q.carrier = zelfde
                if isinstance(q, esdl.InPort) and ro in q.connectedTo: q.connectedTo.remove(ro); bro.connectedTo.append(q)
                if isinstance(q, esdl.OutPort) and ri in q.connectedTo: q.connectedTo.remove(ri); q.connectedTo.append(bri)
        for q in profs: bes.energySystemInformation.profiles.profile.append(q)
        for pp in [pr for a in ar.asset for q in a.port for pr in q.profile]:                                     # eenheden: wijs naar die van het eerste bestand
            r_ = pp.profileQuantityAndUnit
            if isinstance(r_, esdl.QuantityAndUnitReference) and r_.reference is not None and bes.energySystemInformation.quantityAndUnits is not None:
                z = next((c for c in bes.energySystemInformation.quantityAndUnits.quantityAndUnit if c.id == r_.reference.id), None)
                if z is not None: r_.reference = z
        btop.area.append(ar)
    doel = os.path.join(uit, f"ingeleverd_{week}.esdl"); basis[0].save(doel)
    json.dump(dict(toelichting="Elektrische gegevens die niet in ESDL passen, per ESDL-id; alle waarden zijn aannames.", elementen=side), open(doel.replace(".esdl", ".electrical.json"), "w"), indent=1)
    return doel, info

SOORT = {"PVInstallation": ("zon", "#f2a900", "o"), "HeatPump": ("warmtepomp", "#c0392b", "^"), "EVChargingStation": ("laadpalen", "#1e8e5a", "s"), "Battery": ("batterij", "#8e44ad", "D")}

def kaart(info, kpi_w, kpi_z=None):
    """De zes ringen op de kaart: woningen als achtergrond, kabels, wijktrafo's gekleurd naar hun hoogste belasting in de twee weken, en wat de tafels hebben toegevoegd."""
    import matplotlib.pyplot as plt, matplotlib.patheffects as pe, csv
    from matplotlib.lines import Line2D
    fig, ax = plt.subplots(figsize=(12.4, 8.6)); k = np.cos(np.radians(52.165)); lijst = []; wit = [pe.withStroke(linewidth=3, foreground="white")]
    for i, d in enumerate(info):
        try:                                                              # woningen als lichte achtergrond: zo zie je de buurt
            W_ = list(csv.DictReader(open(f"{HIER}/casussen/{slug(d['buurt'])}/woningen.csv")))
            ax.scatter([float(r["lon"]) * k for r in W_], [float(r["lat"]) for r in W_], s=3.5, color=KLEUR[i], alpha=.32, lw=0, zorder=1)
        except Exception: pass
        for lijn in d["kabels"]:
            ax.plot([q[1] * k for q in lijn], [q[0] for q in lijn], color="white", lw=4.2, zorder=2, solid_capstyle="round"); ax.plot([q[1] * k for q in lijn], [q[0] for q in lijn], color=KLEUR[i], lw=2.2, zorder=3, solid_capstyle="round")
        pct = dict(kpi_w["pct"][i])
        if kpi_z is not None:
            for t_, v_ in kpi_z["pct"][i].items(): pct[t_] = max(pct.get(t_, 0), v_)
        for t in d["trafos"]:
            v = pct.get(t["id"], 0); kl = "#c0392b" if v > 100 else ("#f57118" if v > 80 else ("#f6d55c" if v > 50 else "#ffffff"))
            ax.scatter(t["lon"] * k, t["lat"], s=150 if v > 100 else 105, marker="s", color=kl, edgecolor="#00030a", lw=1.3, zorder=5)
            if v > 100: ax.annotate(f"{t['id']} {v:.0f}%", (t["lon"] * k, t["lat"]), xytext=(7, 6), textcoords="offset points", fontsize=8.5, fontweight="bold", color="#c0392b", zorder=7, path_effects=wit)
        for a in d["nieuw"]:
            naam, kl, m = SOORT.get(a["soort"], (a["soort"], "#5b6475", "P")); ax.scatter((a["lon"] + 0.00042 * (list(SOORT).index(a["soort"]) - 1.5 if a["soort"] in SOORT else 2)) * k, a["lat"] - 0.00032, s=26 + 2.2 * np.sqrt(max(a["kw"], 0)), marker=m, color=kl, alpha=.9, edgecolor="white", lw=.7, zorder=6)
        if d["trafos"]:
            ax.text(np.mean([t["lon"] for t in d["trafos"]]) * k, max(t["lat"] for t in d["trafos"]) + 0.0007, f"{i+1} {d['buurt']}" + ("" if d["ingeleverd"] else " (nu)"), color=KLEUR[i], fontsize=12, fontweight="bold", ha="center", zorder=8, path_effects=wit)
        som = {}
        for a in d["nieuw"]: som[SOORT.get(a["soort"], (a["soort"],))[0]] = som.get(SOORT.get(a["soort"], (a["soort"],))[0], 0) + a["kw"]
        lijst.append((d, som))
    ax.scatter(4.4931732 * k, 52.1675465, s=330, marker="*", color="#123eb7", edgecolor="white", lw=1.2, zorder=9); ax.annotate("onderstation\nLeiden Noord", (4.4931732 * k, 52.1675465), xytext=(10, -4), textcoords="offset points", fontsize=9, fontweight="bold", color="#123eb7", zorder=9, path_effects=wit)
    H = [Line2D([], [], marker="s", ls="", color="w", markeredgecolor="#00030a", markerfacecolor=c, markersize=10, label=l) for c, l in (("#ffffff", "wijktrafo tot 50%"), ("#f6d55c", "50 tot 80%"), ("#f57118", "80 tot 100%"), ("#c0392b", "boven 100%"))]
    H += [Line2D([], [], marker=m, ls="", color=c, markersize=9, markeredgecolor="white", label=f"toegevoegd: {n}") for n, c, m in SOORT.values()] + [Line2D([], [], color="#5b6475", lw=2.2, label="10 kV-ring (kleur = buurt)"), Line2D([], [], marker="o", ls="", color="#9aa3ad", markersize=3, label="woningen")]
    ax.legend(handles=H, loc="lower right", fontsize=8.5, frameon=True, framealpha=.95, title="hoogste belasting in de twee weken", title_fontsize=8.5); ax.set_aspect("equal"); ax.axis("off"); fig.tight_layout(pad=.3)
    return png(fig), lijst

def kosten():
    K = dict(warmtepomp_lucht=12000, zonnepanelen=1100, laadpaal=2000, batterij=400, trafo_verzwaren=150, stroom=0.25, gas=1.30)
    try:
        import csv
        for r in csv.DictReader(open(os.path.join(HIER, "voorbeelden", "kosten.csv"))): K[r["post"]] = float(r["waarde"])
    except Exception: pass
    return K
JAAR = dict(winter=7.5, zonnig=44.5)          # zo vaak telt elke week mee in een jaar (gewogen op het gasverbruik; aanname)

def plannen(basis, laatste, info):
    """Per buurt met een inzending: de twee weken voor en na, wat er is veranderd en wat het ongeveer kost."""
    import matplotlib.pyplot as plt
    K = kosten(); eu = lambda v: "€ " + f"{v:,.0f}".replace(",", "."); blokken = ""
    for i, b in enumerate(BUURTEN):
        sub = {w: laatste.get((b, w)) for w in WEKEN}
        if not any(sub.values()): continue
        fig, axs = plt.subplots(1, 2, figsize=(9.2, 2.7), sharey=True); regels = []; inv = []; jaar = []; verz = {}
        for ax, (w, titel) in zip(axs, WEKEN.items()):
            nu = basis[("nu", b, w)]; pl = sub[w]; t = np.arange(len(nu["voeding_mw"])) / 96
            ax.plot(t, nu["voeding_mw"], color="#9aa3ad", lw=1.3, label="nu"); ax.axhline(0, color="k", lw=.5)
            if pl is not None and len(pl["voeding_mw"]) == len(nu["voeding_mw"]): ax.plot(t, pl["voeding_mw"], color=KLEUR[i], lw=1.8, label="met het plan")
            ax.set_title(titel.split(" 2")[0].split(" 5")[0] + ("" if pl else " (niet ingeleverd)"), fontsize=10, loc="left"); ax.set_xlim(0, 7); ax.set_xticks([d + .5 for d in range(7)]); ax.set_xticklabels(["ma", "di", "wo", "do", "vr", "za", "zo"]); ax.tick_params(axis="x", length=0); ax.spines[["top", "right"]].set_visible(False)
            if pl is None: continue
            vn, vp = vol(nu), vol(pl); regels.append(f"{w}: piek {nu['voeding_max_mw']:.2f} → <b>{pl['voeding_max_mw']:.2f} MW</b>, laagste {nu['voeding_min_mw']:.2f} → {pl['voeding_min_mw']:.2f} MW, wijktrafo's boven 100%: {vn} → <b>{vp}</b>")
            for k_ in wijk(pl): verz[k_] = max(verz.get(k_, 0), (pl["trafo_max_pct"][k_] - 100) / 100 * pl["trafo_mva"][k_] * 1000)
            jaar.append(("stroom", (sum(pl["voeding_mw"]) - sum(nu["voeding_mw"])) * 0.25 * 1000 * JAAR[w] * K["stroom"])); jaar.append(("gas", -float(pl.get("gas_vermeden_m3", 0)) * JAAR[w] * K["gas"]))
        axs[0].set_ylabel("MW op de voeding"); h_, l_ = axs[0].get_legend_handles_labels(); h2, l2 = axs[1].get_legend_handles_labels(); H_ = dict(zip(l_ + l2, h_ + h2))
        fig.legend(H_.values(), H_.keys(), fontsize=8, frameon=False, loc="upper right", ncol=2); fig.tight_layout(rect=(0, 0, 1, 0.93)); beeld = png(fig)
        d = next((x for x in info if x["buurt"] == b), None) if info else None; nieuw = d["nieuw"] if d and d["ingeleverd"] else None
        gnu = float(basis[("alles", b, "winter")].get("gas_vermeden_m3", 0)) if ("alles", b, "winter") in basis else 0; won = sum(1 for _ in [0])  # plaatshouder
        try: won = sum(st["woningen"] for st in json.load(open(f"{HIER}/casussen/{slug(b)}/net.json"))["stations"])
        except Exception: won = 0
        gv = float(sub["winter"].get("gas_vermeden_m3", 0)) if sub["winter"] else 0; nwp = round(gv / gnu * won) if gnu else 0; wat = []
        if nwp: wat.append(f"{nwp} van de {won} woningen een warmtepomp ({gv / gnu * 100:.0f}% van het gas weg)"); inv.append(("warmtepompen", nwp * K["warmtepomp_lucht"]))
        if nieuw is not None:
            kwp = sum(a["kw"] for a in nieuw if a["soort"] == "PVInstallation"); lp = sum(int(m.group(1)) if (m := re.match(r"(\d+) laadpalen", a["naam"])) else round(a["kw"] / 11) for a in nieuw if a["soort"] == "EVChargingStation")
            bk = sum(a["kwh"] for a in nieuw if a["soort"] == "Battery"); bkw = sum(a["kw"] for a in nieuw if a["soort"] == "Battery"); ov = [a for a in nieuw if a["soort"] not in ("PVInstallation", "EVChargingStation", "Battery", "HeatPump")]
            if kwp: wat.append(f"{kwp:,.0f} kWp zon".replace(",", ".")); inv.append(("zonnepanelen", kwp * K["zonnepanelen"]))
            if lp: wat.append(f"{lp} laadpalen"); inv.append(("laadpalen", lp * K["laadpaal"]))
            if bk: wat.append(f"batterijen: {bkw:,.0f} kW / {bk:,.0f} kWh".replace(",", ".")); inv.append(("batterijen", bk * K["batterij"]))
            if ov: wat.append(f"{len(ov)} andere assets ({', '.join(sorted({a['soort'] for a in ov}))}): niet in de kosten")
            if not wat: wat.append("niets toegevoegd ten opzichte van nu")
        else: wat.append("<span style='color:#9aa3ad'>het .esdl-bestand is niet mee ingeleverd: zon, laadpalen en batterijen zijn niet te zien en zitten niet in de kosten</span>")
        nodig = sum(v for v in verz.values() if v > 0)
        if nodig > 0: inv.append((f"verzwaren van {sum(v > 0 for v in verz.values())} wijktrafo's die nog boven 100% zitten ({nodig:,.0f} kVA)".replace(",", "."), nodig * K["trafo_verzwaren"]))
        js = {}
        for n_, v in jaar: js[n_] = js.get(n_, 0) + v
        rijen = "".join(f"<tr><td>{html.escape(n_)}</td><td style='text-align:right'>{eu(v)}</td></tr>" for n_, v in inv) + f"<tr><td><b>investering samen</b></td><td style='text-align:right'><b>{eu(sum(v for _, v in inv))}</b></td></tr>"
        rijen += f"<tr><td>stroom per jaar ({'meer' if js.get('stroom', 0) >= 0 else 'minder'})</td><td style='text-align:right'>{eu(abs(js.get('stroom', 0)))}</td></tr><tr><td>gas per jaar (minder)</td><td style='text-align:right'>{eu(abs(js.get('gas', 0)))}</td></tr>"
        wie = (sub["winter"] or sub["zonnig"])["naam"]
        blokken += f'<div class="plan" style="border-left:8px solid {KLEUR[i]}"><div><h3>{i+1} {b} <span>{html.escape(str(wie))}</span></h3><p><b>Wat is veranderd</b><br>{"<br>".join(wat)}</p><p style="font-size:13px">{"<br>".join(regels)}</p></div><div><table>{rijen}</table><p class="klein">Kosten zijn aannames uit voorbeelden/kosten.csv. Jaarbedragen: de twee weken gewogen tot een jaar.</p></div><div><img src="{beeld}"></div></div>'
    return blokken or '<div class="onder"><div class="kaart" style="padding:16px">Nog geen plannen ingeleverd.</div></div>'

def png(fig):
    import matplotlib.pyplot as plt
    b = io.BytesIO(); fig.savefig(b, format="png", dpi=110, facecolor="white"); plt.close(fig); return "data:image/png;base64," + base64.b64encode(b.getvalue()).decode()

def bouw(inz, uit, vast=False):
    import matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt
    basis, alle, laatste = verzamel(inz); os.makedirs(uit, exist_ok=True); beelden = {}; kpi = {}
    for w, titel in WEKEN.items():
        nu = [basis.get(("nu", b, w)) for b in BUURTEN]
        if any(x is None for x in nu): raise SystemExit("bord/basis/ is niet compleet: draai eerst  python3 gereedschap/bord.py --basis")
        act = [laatste.get((b, w)) or nu[i] for i, b in enumerate(BUURTEN)]; n = len(nu[0]["voeding_mw"]); t = np.arange(n) / 96
        act = [a if len(a["voeding_mw"]) == n else nu[i] for i, a in enumerate(act)]
        Snu = np.sum([x["voeding_mw"] for x in nu], axis=0); Sact = np.sum([x["voeding_mw"] for x in act], axis=0)
        al = [basis.get(("alles", b, w)) for b in BUURTEN]; Sal = np.sum([x["voeding_mw"] for x in al], axis=0) if all(al) else None
        fig, ax = plt.subplots(figsize=(8.6, 4.3)); ax.axhspan(-OS_MVA / 2, OS_MVA / 2, color="#eef4ee", zorder=0)
        for y in (OS_MVA / 2, -OS_MVA / 2): ax.axhline(y, color="#2e8b57", lw=.8, ls="--")
        for y in (OS_MVA, -OS_MVA): ax.axhline(y, color="#c0392b", lw=1, ls="--")
        ax.text(6.97, OS_MVA / 2 + .4, "1 trafo van het onderstation (20 MVA)", ha="right", va="bottom", fontsize=8, color="#2e8b57")
        P_ = [np.clip(np.array(a["voeding_mw"]), 0, None) for a in act]; N_ = [np.clip(np.array(a["voeding_mw"]), None, 0) for a in act]      # de zes buurten gestapeld: zo zie je hoe ze optellen
        lab = [f"{i+1} {b}" + (" ✓" if (b, w) in laatste else "") for i, b in enumerate(BUURTEN)]
        ax.stackplot(t, *P_, colors=KLEUR, alpha=.55, labels=lab, linewidth=0); ax.stackplot(t, *N_, colors=KLEUR, alpha=.55, linewidth=0)
        if Sal is not None: ax.plot(t, Sal, color="#8e44ad", lw=1, ls=":", label="iedereen warmtepomp + 5 panelen")
        ax.plot(t, Snu, color="#5b6475", lw=1.3, ls="--", label="som nu"); ax.plot(t, Sact, color="#00030a", lw=1.8, label="som met de inzendingen"); ax.axhline(0, color="k", lw=.6)
        dag = ["ma", "di", "wo", "do", "vr", "za", "zo"]; im = int(np.argmax(Sact)); ax.plot(t[im], Sact[im], "o", color="#c0392b", ms=6, zorder=6)
        ax.annotate(f"hoogste: {Sact[im]:.1f} MW ({dag[min(int(t[im]), 6)]} {int(t[im] % 1 * 24):02d}:{int(round(t[im] % 1 * 24 % 1 * 60)):02d})", (t[im], Sact[im]), xytext=(6, 8), textcoords="offset points", fontsize=9, fontweight="bold", color="#c0392b")
        il = int(np.argmin(Sact))
        if Sact[il] < -0.05:
            ax.plot(t[il], Sact[il], "o", color="#c0392b", ms=6, zorder=6); ax.annotate(f"meeste teruglevering: {-Sact[il]:.1f} MW ({dag[min(int(t[il]), 6)]} {int(t[il] % 1 * 24):02d}:{int(round(t[il] % 1 * 24 % 1 * 60)):02d})", (t[il], Sact[il]), xytext=(6, -14), textcoords="offset points", fontsize=9, fontweight="bold", color="#c0392b")
        R = [Snu, Sact] + ([Sal] if Sal is not None else []); lo = min(min(r.min() for r in R), 0); hi = max(max(r.max() for r in R), OS_MVA / 2); ax.set_ylim(lo * 1.1 - 2, hi * 1.08 + 4); ax.set_xlim(0, 7)
        ax.set_xticks([i + .5 for i in range(7)]); ax.set_xticklabels(["ma", "di", "wo", "do", "vr", "za", "zo"]); ax.tick_params(axis="x", length=0); [ax.axvline(i, color="#dde2ea", lw=.6, zorder=0) for i in range(1, 7)]; ax.set_ylabel("MW (onder nul = teruglevering)"); ax.set_title(titel, fontsize=13, fontweight="bold", loc="left")
        ax.legend(loc="upper center", bbox_to_anchor=(0.5, -0.07), fontsize=7.5, ncol=5, frameon=False, columnspacing=1.0, handlelength=1.4); ax.spines[["top", "right"]].set_visible(False); fig.tight_layout(); beelden[w] = png(fig)
        gnu = [float(x.get("gas_vermeden_m3", 0)) if x else 0.0 for x in al]          # gas nu = wat het geval 'iedereen een warmtepomp' aan gas vermijdt
        gact = [max(g - (float(laatste[(b, w)].get("gas_vermeden_m3", 0)) if (b, w) in laatste else 0.0), 0.0) for g, b in zip(gnu, BUURTEN)]
        kpi[w] = dict(gas_nu=gnu, gas_act=gact, nu_max=float(Snu.max()), nu_min=float(Snu.min()), act_max=float(Sact.max()), act_min=float(Sact.min()), vol_nu=[vol(x) for x in nu], vol_act=[vol(x) for x in act], n=[len(wijk(x)) for x in nu],
                      pct=[x["trafo_max_pct"] for x in act], top=[max(x["trafo_max_pct"][k] for k in wijk(x)) for x in act], wie=[(laatste[(b, w)]["naam"] if (b, w) in laatste else None) for b in BUURTEN])
    fig, axs = plt.subplots(1, 3, figsize=(11.5, 2.9), gridspec_kw=dict(width_ratios=[1, 1, 1.1])); x = np.arange(len(BUURTEN))
    for ax, (w, titel) in zip(axs, WEKEN.items()):
        ax.bar(x - .2, kpi[w]["vol_nu"], .4, color="#c9d0d8", label="nu"); ax.bar(x + .2, kpi[w]["vol_act"], .4, color=KLEUR, label="met inzending")
        for i, nn in enumerate(kpi[w]["n"]): ax.plot([i - .42, i + .42], [nn, nn], color="k", lw=1)
        ax.set_xticks(x); ax.set_xticklabels([f"{i+1} {b}" for i, b in enumerate(BUURTEN)], rotation=20, ha="right", fontsize=8); ax.set_title(f"Wijktrafo's boven 100%: {titel.split(' 2')[0].split(' 5')[0]}", fontsize=10, loc="left"); ax.spines[["top", "right"]].set_visible(False)
    axs[0].set_ylabel("aantal (streep = alle trafo's)"); axs[1].sharey(axs[0]); ax = axs[2]; W_ = kpi["winter"]
    ax.bar(x - .2, [g / 1000 for g in W_["gas_nu"]], .4, color="#c9d0d8"); ax.bar(x + .2, [g / 1000 for g in W_["gas_act"]], .4, color=KLEUR)
    ax.set_xticks(x); ax.set_xticklabels([f"{i+1} {b}" for i, b in enumerate(BUURTEN)], rotation=20, ha="right", fontsize=8); ax.set_title("Gas winterweek: nu (grijs) en met plannen", fontsize=10, loc="left"); ax.set_ylabel("duizend m³"); ax.spines[["top", "right"]].set_visible(False)
    fig.tight_layout(); beelden["trafo"] = png(fig)
    tegel = ""
    for i, b in enumerate(BUURTEN):
        w1, w2 = kpi["winter"], kpi["zonnig"]; klaar = bool(w1["wie"][i] or w2["wie"][i]); wie = w1["wie"][i] or w2["wie"][i] or "wacht op inzending"
        tegel += f'<div class="tegel" style="border-top:6px solid {KLEUR[i]}"><div class="nr">{i+1}</div><div class="b">{b}</div><div class="wie {"ok" if klaar else ""}">{html.escape(str(wie))}</div>' \
                 f'<div class="r">gas winterweek: <b>{w1["gas_act"][i] / 1000:.1f}</b> van {w1["gas_nu"][i] / 1000:.1f} duizend m³</div>' \
                 f'<div class="r">winter: <b>{w1["vol_act"][i]}</b> van {w1["n"][i]} vol, hoogste {w1["top"][i]:.0f}%{" ✓" if w1["wie"][i] else ""}</div><div class="r">zonnig: <b>{w2["vol_act"][i]}</b> van {w2["n"][i]} vol, hoogste {w2["top"][i]:.0f}%{" ✓" if w2["wie"][i] else ""}</div></div>'
    telt = lambda r: "<b style=color:#1e8e5a>telt mee</b>" if laatste.get((r["_buurt"], r["week"])) is r else "<span style=color:#9aa3ad>vervangen</span>"
    rijen = "".join(f"<tr><td>{dt.datetime.fromtimestamp(r['_tijd']).strftime('%H:%M:%S')}</td><td>{html.escape(r['naam'])}</td><td>{r['_buurt']}</td><td>{r['week']}</td><td>{r['voeding_max_mw']:.2f}</td><td>{r['voeding_min_mw']:.2f}</td><td>{vol(r)} van {len(wijk(r))}</td><td>{telt(r)}</td></tr>" for r in alle[::-1][:14])
    W, Z = kpi["winter"], kpi["zonnig"]; d = lambda a, b: "" if abs(a - b) < 0.05 else (f'<span class="was">was {b}</span>' if isinstance(b, int) else f'<span class="was">was {b:.1f}</span>')
    try:
        doel_w, info = voeg_samen(inz, "winter", uit); doel_z, _ = voeg_samen(inz, "zonnig", uit); kaartbeeld, lijst = kaart(info, W, Z)
        rij2 = "".join(f"<tr><td><b style='color:{KLEUR[i]}'>{i+1} {d['buurt']}</b></td><td>{html.escape(d['bestand']) if d['ingeleverd'] else '<span style=color:#9aa3ad>nog niets ingeleverd: de buurt zoals hij nu is</span>'}</td><td>{', '.join(f'{n} {v:,.0f} kW'.replace(',', '.') for n, v in som.items()) or '-'}</td></tr>" for i, (d, som) in enumerate(lijst))
        tab2 = f'<div class="onder" style="grid-template-columns:1.5fr 1fr"><div class="kaart"><img src="{kaartbeeld}"></div><div class="kaart"><h3 style="margin:8px 8px 4px">Eén ESDL voor het hele onderstation</h3><p style="margin:0 8px 10px;font-size:14px">De zes buurten zijn samengevoegd tot één energiesysteem, met per buurt het laatst ingeleverde plan. Te openen in de ESDL MapEditor:<br><code>{html.escape(os.path.basename(doel_w) if vast else os.path.abspath(doel_w))}</code><br><code>{html.escape(os.path.basename(doel_z) if vast else os.path.abspath(doel_z))}</code></p><table><tr><th>buurt</th><th>ingeleverd bestand</th><th>toegevoegd</th></tr>{rij2}</table></div></div>'
    except Exception as ex:
        hulp = " Installeer het ontbrekende pakket in de terminal waarin het bord draait: <code>pip3 install -r requirements.txt</code> en start het bord opnieuw." if isinstance(ex, ModuleNotFoundError) else ""
        info = None; tab2 = f'<div class="onder"><div class="kaart" style="padding:16px">De kaart kon niet worden gemaakt: {html.escape(type(ex).__name__ + ": " + str(ex))}.{hulp}</div></div>'
    try: tab3 = plannen(basis, laatste, info)
    except Exception as ex: tab3 = f'<div class="onder"><div class="kaart" style="padding:16px">De plannen konden niet worden getoond: {html.escape(type(ex).__name__ + ": " + str(ex))}</div></div>'
    GN, GA = sum(W["gas_nu"]), sum(W["gas_act"]); gasd = "" if GN - GA < 1 else f'<span class="was">{(GN - GA) / GN * 100:.0f}% minder</span>'
    pagina = f"""<!doctype html><html lang="nl"><head><meta charset="utf-8"><title>Onderstation Leiden Noord: live</title><style>
body{{font-family:Calibri,Arial,sans-serif;margin:0;background:#f0f3fa;color:#00030a}} header{{background:#123eb7;color:#fff;padding:14px 28px;display:flex;justify-content:space-between;align-items:baseline}} h1{{margin:0;font-size:28px}}
.kpis{{display:grid;grid-template-columns:repeat(5,1fr);gap:14px;padding:14px 28px 0}} .kpi{{background:#fff;border-radius:10px;padding:12px 16px}} .kpi .g{{font-size:32px;font-weight:700;color:#123eb7}} .kpi .l{{font-size:14px;color:#5b6475}} .was{{font-size:15px;color:#f57118;margin-left:8px;font-weight:400}}
.rij{{display:grid;grid-template-columns:1fr 1fr;gap:14px;padding:14px 28px 0}} .kaart{{background:#fff;border-radius:10px;padding:8px}} .kaart img{{width:100%}}
.tegels{{display:grid;grid-template-columns:repeat(6,1fr);gap:10px;padding:14px 28px 0}} .tegel{{background:#fff;border-radius:10px;padding:10px 12px;position:relative}} .nr{{position:absolute;right:12px;top:6px;font-size:26px;font-weight:700;color:#c9d0d8}} .b{{font-weight:700;font-size:17px}} .wie{{font-size:13px;color:#9aa3ad;margin:2px 0 6px}} .wie.ok{{color:#1e8e5a;font-weight:700}} .r{{font-size:13px}}
.plannen{{padding:14px 28px 20px}} .plan{{background:#fff;border-radius:10px;padding:10px 16px;margin-bottom:12px;display:grid;grid-template-columns:1.15fr .95fr 1.5fr;gap:18px;align-items:start}} .plan h3{{margin:4px 0 6px;font-size:20px}} .plan h3 span{{font-size:13px;color:#1e8e5a;margin-left:8px}} .plan p{{margin:6px 0;font-size:14px}} .plan img{{width:100%}} .klein{{font-size:11px!important;color:#5b6475}}
nav{{padding:10px 28px 0}} nav a{{display:inline-block;padding:7px 18px;margin-right:6px;border-radius:8px 8px 0 0;background:#dfe6f6;color:#123eb7;text-decoration:none;font-weight:700}} nav a.aan{{background:#123eb7;color:#fff}} code{{font-size:12px;word-break:break-all}}
table{{width:100%;border-collapse:collapse;font-size:13px}} td,th{{padding:4px 8px;text-align:left;border-bottom:1px solid #e3e8f2}} th{{color:#5b6475}} .onder{{display:grid;grid-template-columns:1.25fr 1fr;gap:14px;padding:14px 28px 20px}}
</style></head><body><div style="background:#f57118;color:#fff;font-weight:700;padding:6px 14px;font-size:14px">Met AI gegenereerd experiment voor een AI-workshop. Bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen.</div><header><h1>Onderstation Leiden Noord: zes buurten samen</h1><div style="text-align:right">{len(alle)} inzendingen · bijgewerkt {dt.datetime.now().strftime('%H:%M:%S')}<br><span style="font-size:13px;opacity:.85">{"stand van " + dt.datetime.now().strftime("%d-%m-%Y %H:%M") + " · dit is een momentopname" if vast else "inleveren: " + html.escape(LINK) + " · map: " + html.escape(os.path.abspath(inz))}</span></div></header>
<nav><a href="#bord" id="t1">Onderstation</a><a href="#kaart" id="t2">Kaart en ESDL</a><a href="#plannen" id="t3">Plannen per buurt</a></nav>
<section id="bord"><div class="kpis"><div class="kpi"><div class="g">{W['act_max']:.1f} MW{d(W['act_max'], W['nu_max'])}</div><div class="l">hoogste afname in de winterweek</div></div>
<div class="kpi"><div class="g">{-min(Z['act_min'], 0):.1f} MW{d(-min(Z['act_min'], 0), -min(Z['nu_min'], 0))}</div><div class="l">hoogste teruglevering in de zonnigste week</div></div>
<div class="kpi"><div class="g">{sum(W['vol_act'])} van {sum(W['n'])}{d(sum(W['vol_act']), sum(W['vol_nu']))}</div><div class="l">wijktrafo's boven 100%, winterweek</div></div>
<div class="kpi"><div class="g">{sum(Z['vol_act'])} van {sum(Z['n'])}{d(sum(Z['vol_act']), sum(Z['vol_nu']))}</div><div class="l">wijktrafo's boven 100%, zonnigste week</div></div>
<div class="kpi"><div class="g">{f"{GA:,.0f}".replace(",", ".")} m³{gasd}</div><div class="l">gas in de winterweek, zes buurten</div></div></div>
<div class="rij"><div class="kaart"><img src="{beelden['winter']}"></div><div class="kaart"><img src="{beelden['zonnig']}"></div></div>
<div class="tegels">{tegel}</div>
<div class="onder"><div class="kaart"><img src="{beelden['trafo']}"></div><div class="kaart"><table><tr><th>tijd</th><th>tafel</th><th>buurt</th><th>week</th><th>max MW</th><th>min MW</th><th>trafo's vol</th><th></th></tr>{rijen or '<tr><td colspan=8>Nog geen inzendingen. Het bord toont de situatie nu.</td></tr>'}</table></div></div>
</section><section id="kaart">{tab2}</section><section id="plannen"><div class="plannen">{tab3}</div></section>
<script>function tab(){{try{{if(location.hash)sessionStorage.setItem("tab",location.hash);else if(sessionStorage.getItem("tab"))history.replaceState(null,"",sessionStorage.getItem("tab"));}}catch(e){{}}}}
function k(){{tab();var h=["#kaart","#plannen"].indexOf(location.hash)>=0?location.hash.slice(1):"bord";["bord","kaart","plannen"].forEach(function(x,i){{document.getElementById(x).style.display=x==h?"block":"none";document.getElementById("t"+(i+1)).className=x==h?"aan":"";}});}}window.addEventListener("hashchange",k);k();{"" if vast else "setTimeout(function(){location.reload();},5000);"}</script>
</body></html>"""
    naam_ = "bord_momentopname.html" if vast else "bord.html"
    tmp = os.path.join(uit, naam_ + ".tmp"); open(tmp, "w", encoding="utf-8").write(pagina); os.replace(tmp, os.path.join(uit, naam_)); return len(alle)

def reken_esdl(inz):
    """Een ingeleverd .esdl-bestand rekent het bord zelf door; het resultaat komt in <inzendingen>/_berekend/."""
    uit = os.path.join(inz, "_berekend"); n = 0
    for f in glob.glob(os.path.join(inz, "**", "*.esdl"), recursive=True):
        stam = re.sub(r"[^A-Za-z0-9_-]+", "_", os.path.splitext(os.path.basename(f))[0]); klaar = glob.glob(os.path.join(uit, stam + "_*.json")) + glob.glob(os.path.join(uit, stam + ".fout.txt"))
        if os.path.exists(os.path.splitext(f)[0] + ".json") or "_berekend" in f: continue          # het resultaat is al mee ingeleverd
        if klaar and max(os.path.getmtime(k) for k in klaar) >= os.path.getmtime(f): continue
        os.makedirs(uit, exist_ok=True)
        try:
            sys.path.insert(0, os.path.join(HIER, "gereedschap")); import reken
            reken.reken(f, stam, uitmap=uit, plaatje=False); print("doorgerekend:", os.path.basename(f)); n += 1
        except BaseException as ex:
            if isinstance(ex, KeyboardInterrupt): raise
            open(os.path.join(uit, stam + ".fout.txt"), "w").write(f"{type(ex).__name__}: {ex}"); print("niet door te rekenen:", os.path.basename(f), "-", ex)
    return n

REPO = os.environ.get("WIJKNET_REPO", "energycombined/wijknet"); _GH = dict(tijd=0.0, gezien={})
PATROON = r"^inleveren/[A-Za-z0-9_-]+/[A-Za-z0-9_.-]+\.(json|esdl)$"
def haal_github(inz, elke=180):
    """Haal inleveringen op die via GitHub binnenkomen: de map inleveren/<tafelnaam>/ op main en in open pull requests.
    Alleen lezen: het bord voegt niets samen en voert niets uit de pull request uit. Bestanden komen in <inzendingen>/_github/."""
    if time.time() - _GH["tijd"] < elke: return
    _GH["tijd"] = time.time()
    import urllib.request, urllib.parse
    def api(pad): return json.load(urllib.request.urlopen(urllib.request.Request(f"https://api.github.com/repos/{REPO}/{pad}", headers={"User-Agent": "wijknet-bord"}), timeout=15))
    def bewaar(url, pad, sleutel, versie):
        if _GH["gezien"].get(sleutel) == versie: return
        data = urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "wijknet-bord"}), timeout=30).read(25_000_000)
        doel = os.path.join(inz, "_github", *pad.split("/")[1:]); os.makedirs(os.path.dirname(doel), exist_ok=True); open(doel, "wb").write(data); _GH["gezien"][sleutel] = versie; print("van GitHub:", pad)
    try:
        for b in api("git/trees/main?recursive=1").get("tree", []):
            if b["type"] == "blob" and re.match(PATROON, b["path"]): bewaar(f"https://raw.githubusercontent.com/{REPO}/main/" + urllib.parse.quote(b["path"]), b["path"], "main:" + b["path"], b["sha"])
        for pr in api("pulls?state=open&per_page=30"):
            kop = pr["head"]["sha"]
            if _GH["gezien"].get(("pr", pr["number"])) == kop: continue
            for f in api(f"pulls/{pr['number']}/files?per_page=60"):
                if f["status"] != "removed" and re.match(PATROON, f["filename"]): bewaar(f["raw_url"], f["filename"], f"pr{pr['number']}:" + f["filename"], f["sha"])
            _GH["gezien"][("pr", pr["number"])] = kop
    except Exception as ex:
        print("GitHub niet bereikt:", type(ex).__name__, str(ex)[:80])

if __name__ == "__main__":
    o = sys.argv[1:]
    if "--basis" in o: maak_basis(); sys.exit()
    buur = os.path.join(os.path.dirname(HIER), "inzendingen")          # de map naast de repo, als die er is (zo staat het in de Dropbox van de workshop)
    inz = o[o.index("--inzendingen") + 1] if "--inzendingen" in o else (buur if os.path.isdir(buur) else os.path.join(HIER, "inzendingen")); uit = os.path.join(HIER, "bord"); os.makedirs(inz, exist_ok=True); vorige = None
    if "--momentopname" in o:                                          # één los bestand om te versturen: alle grafieken zitten erin, het ververst niet
        if "--geen-github" not in o: haal_github(inz)
        reken_esdl(inz); n = bouw(inz, uit, vast=True); print(f"Momentopname met {n} inzendingen: {os.path.join(uit, 'bord_momentopname.html')}"); sys.exit()
    print(f"Bord: {os.path.join(uit, 'bord.html')}  ·  inzendingen uit: {os.path.abspath(inz)}" + ("" if "--eenmalig" in o else "  ·  stoppen met Ctrl-C"))
    while True:
        if "--geen-github" not in o: haal_github(inz)
        reken_esdl(inz)
        sig = sorted((f, os.path.getmtime(f), os.path.getsize(f)) for e in ("*.json", "*.esdl") for f in glob.glob(os.path.join(inz, "**", e), recursive=True))
        if sig != vorige:
            try:
                n = bouw(inz, uit); print(dt.datetime.now().strftime("%H:%M:%S"), f"bord bijgewerkt, {n} inzendingen")
            except SystemExit: raise
            except Exception as ex: print("bord niet bijgewerkt:", type(ex).__name__, ex)
            vorige = sig
        if "--eenmalig" in o: break
        time.sleep(3)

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
KLEUR = ["#1f77b4", "#d35400", "#27ae60", "#8e44ad", "#c0392b", "#16a085"]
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

def png(fig):
    import matplotlib.pyplot as plt
    b = io.BytesIO(); fig.savefig(b, format="png", dpi=110, facecolor="white"); plt.close(fig); return "data:image/png;base64," + base64.b64encode(b.getvalue()).decode()

def bouw(inz, uit):
    import matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt
    basis, alle, laatste = verzamel(inz); os.makedirs(uit, exist_ok=True); beelden = {}; kpi = {}
    for w, titel in WEKEN.items():
        nu = [basis.get(("nu", b, w)) for b in BUURTEN]
        if any(x is None for x in nu): raise SystemExit("bord/basis/ is niet compleet: draai eerst  python3 gereedschap/bord.py --basis")
        act = [laatste.get((b, w)) or nu[i] for i, b in enumerate(BUURTEN)]; n = len(nu[0]["voeding_mw"]); t = np.arange(n) / 96
        act = [a if len(a["voeding_mw"]) == n else nu[i] for i, a in enumerate(act)]
        Snu = np.sum([x["voeding_mw"] for x in nu], axis=0); Sact = np.sum([x["voeding_mw"] for x in act], axis=0)
        al = [basis.get(("alles", b, w)) for b in BUURTEN]; Sal = np.sum([x["voeding_mw"] for x in al], axis=0) if all(al) else None
        fig, ax = plt.subplots(figsize=(8.6, 3.7)); ax.axhspan(-OS_MVA / 2, OS_MVA / 2, color="#eef4ee", zorder=0)
        for y in (OS_MVA / 2, -OS_MVA / 2): ax.axhline(y, color="#2e8b57", lw=.8, ls="--")
        for y in (OS_MVA, -OS_MVA): ax.axhline(y, color="#c0392b", lw=1, ls="--")
        ax.text(6.97, OS_MVA / 2 + .4, "1 trafo van het onderstation (20 MVA)", ha="right", va="bottom", fontsize=8, color="#2e8b57")
        if Sal is not None: ax.plot(t, Sal, color="#8e44ad", lw=1, ls=":", label="iedereen warmtepomp + 5 panelen")
        ax.plot(t, Snu, color="#9aa3ad", lw=1.4, label="nu"); ax.plot(t, Sact, color="#123eb7", lw=2.2, label="met de inzendingen"); ax.axhline(0, color="k", lw=.6)
        R = [Snu, Sact] + ([Sal] if Sal is not None else []); lo = min(min(r.min() for r in R), 0); hi = max(max(r.max() for r in R), OS_MVA / 2); ax.set_ylim(lo * 1.1 - 2, hi * 1.08 + 4); ax.set_xlim(0, 7)
        ax.set_xticks([i + .5 for i in range(7)]); ax.set_xticklabels(["ma", "di", "wo", "do", "vr", "za", "zo"]); ax.tick_params(axis="x", length=0); [ax.axvline(i, color="#dde2ea", lw=.6, zorder=0) for i in range(1, 7)]; ax.set_ylabel("MW (onder nul = teruglevering)"); ax.set_title(titel, fontsize=13, fontweight="bold", loc="left")
        ax.legend(loc="lower right", bbox_to_anchor=(1, 1.0), fontsize=8, ncol=3, frameon=False); ax.spines[["top", "right"]].set_visible(False); fig.tight_layout(); beelden[w] = png(fig)
        gnu = [float(x.get("gas_vermeden_m3", 0)) if x else 0.0 for x in al]          # gas nu = wat het geval 'iedereen een warmtepomp' aan gas vermijdt
        gact = [max(g - (float(laatste[(b, w)].get("gas_vermeden_m3", 0)) if (b, w) in laatste else 0.0), 0.0) for g, b in zip(gnu, BUURTEN)]
        kpi[w] = dict(gas_nu=gnu, gas_act=gact, nu_max=float(Snu.max()), nu_min=float(Snu.min()), act_max=float(Sact.max()), act_min=float(Sact.min()), vol_nu=[vol(x) for x in nu], vol_act=[vol(x) for x in act], n=[len(wijk(x)) for x in nu],
                      top=[max(x["trafo_max_pct"][k] for k in wijk(x)) for x in act], wie=[(laatste[(b, w)]["naam"] if (b, w) in laatste else None) for b in BUURTEN])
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
    rijen = "".join(f"<tr><td>{dt.datetime.fromtimestamp(r['_tijd']).strftime('%H:%M:%S')}</td><td>{html.escape(r['naam'])}</td><td>{r['_buurt']}</td><td>{r['week']}</td><td>{r['voeding_max_mw']:.2f}</td><td>{r['voeding_min_mw']:.2f}</td><td>{vol(r)} van {len(wijk(r))}</td></tr>" for r in alle[::-1][:12])
    W, Z = kpi["winter"], kpi["zonnig"]; d = lambda a, b: "" if abs(a - b) < 0.05 else (f'<span class="was">was {b}</span>' if isinstance(b, int) else f'<span class="was">was {b:.1f}</span>')
    GN, GA = sum(W["gas_nu"]), sum(W["gas_act"]); gasd = "" if GN - GA < 1 else f'<span class="was">{(GN - GA) / GN * 100:.0f}% minder</span>'
    pagina = f"""<!doctype html><html lang="nl"><head><meta charset="utf-8"><meta http-equiv="refresh" content="5"><title>Onderstation Leiden Noord: live</title><style>
body{{font-family:Calibri,Arial,sans-serif;margin:0;background:#f0f3fa;color:#00030a}} header{{background:#123eb7;color:#fff;padding:14px 28px;display:flex;justify-content:space-between;align-items:baseline}} h1{{margin:0;font-size:28px}}
.kpis{{display:grid;grid-template-columns:repeat(5,1fr);gap:14px;padding:14px 28px 0}} .kpi{{background:#fff;border-radius:10px;padding:12px 16px}} .kpi .g{{font-size:32px;font-weight:700;color:#123eb7}} .kpi .l{{font-size:14px;color:#5b6475}} .was{{font-size:15px;color:#f57118;margin-left:8px;font-weight:400}}
.rij{{display:grid;grid-template-columns:1fr 1fr;gap:14px;padding:14px 28px 0}} .kaart{{background:#fff;border-radius:10px;padding:8px}} .kaart img{{width:100%}}
.tegels{{display:grid;grid-template-columns:repeat(6,1fr);gap:10px;padding:14px 28px 0}} .tegel{{background:#fff;border-radius:10px;padding:10px 12px;position:relative}} .nr{{position:absolute;right:12px;top:6px;font-size:26px;font-weight:700;color:#c9d0d8}} .b{{font-weight:700;font-size:17px}} .wie{{font-size:13px;color:#9aa3ad;margin:2px 0 6px}} .wie.ok{{color:#1e8e5a;font-weight:700}} .r{{font-size:13px}}
table{{width:100%;border-collapse:collapse;font-size:13px}} td,th{{padding:4px 8px;text-align:left;border-bottom:1px solid #e3e8f2}} th{{color:#5b6475}} .onder{{display:grid;grid-template-columns:1.25fr 1fr;gap:14px;padding:14px 28px 20px}}
</style></head><body><header><h1>Onderstation Leiden Noord: zes buurten samen</h1><div style="text-align:right">{len(alle)} inzendingen · bijgewerkt {dt.datetime.now().strftime('%H:%M:%S')}<br><span style="font-size:13px;opacity:.85">inleveren: {html.escape(LINK)} · map: {html.escape(os.path.abspath(inz))}</span></div></header>
<div class="kpis"><div class="kpi"><div class="g">{W['act_max']:.1f} MW{d(W['act_max'], W['nu_max'])}</div><div class="l">hoogste afname in de winterweek</div></div>
<div class="kpi"><div class="g">{-min(Z['act_min'], 0):.1f} MW{d(-min(Z['act_min'], 0), -min(Z['nu_min'], 0))}</div><div class="l">hoogste teruglevering in de zonnigste week</div></div>
<div class="kpi"><div class="g">{sum(W['vol_act'])} van {sum(W['n'])}{d(sum(W['vol_act']), sum(W['vol_nu']))}</div><div class="l">wijktrafo's boven 100%, winterweek</div></div>
<div class="kpi"><div class="g">{sum(Z['vol_act'])} van {sum(Z['n'])}{d(sum(Z['vol_act']), sum(Z['vol_nu']))}</div><div class="l">wijktrafo's boven 100%, zonnigste week</div></div>
<div class="kpi"><div class="g">{f"{GA:,.0f}".replace(",", ".")} m³{gasd}</div><div class="l">gas in de winterweek, zes buurten</div></div></div>
<div class="rij"><div class="kaart"><img src="{beelden['winter']}"></div><div class="kaart"><img src="{beelden['zonnig']}"></div></div>
<div class="tegels">{tegel}</div>
<div class="onder"><div class="kaart"><img src="{beelden['trafo']}"></div><div class="kaart"><table><tr><th>tijd</th><th>tafel</th><th>buurt</th><th>week</th><th>max MW</th><th>min MW</th><th>trafo's vol</th></tr>{rijen or '<tr><td colspan=7>Nog geen inzendingen. Het bord toont de situatie nu.</td></tr>'}</table></div></div>
</body></html>"""
    tmp = os.path.join(uit, "bord.html.tmp"); open(tmp, "w", encoding="utf-8").write(pagina); os.replace(tmp, os.path.join(uit, "bord.html")); return len(alle)

def reken_esdl(inz):
    """Een ingeleverd .esdl-bestand rekent het bord zelf door; het resultaat komt in <inzendingen>/_berekend/."""
    uit = os.path.join(inz, "_berekend"); n = 0
    for f in glob.glob(os.path.join(inz, "**", "*.esdl"), recursive=True):
        stam = re.sub(r"[^A-Za-z0-9_-]+", "_", os.path.splitext(os.path.basename(f))[0]); klaar = glob.glob(os.path.join(uit, stam + "_*.json")) + glob.glob(os.path.join(uit, stam + ".fout.txt"))
        if klaar and max(os.path.getmtime(k) for k in klaar) >= os.path.getmtime(f): continue
        os.makedirs(uit, exist_ok=True)
        try:
            sys.path.insert(0, os.path.join(HIER, "gereedschap")); import reken
            reken.reken(f, stam, uitmap=uit, plaatje=False); print("doorgerekend:", os.path.basename(f)); n += 1
        except BaseException as ex:
            if isinstance(ex, KeyboardInterrupt): raise
            open(os.path.join(uit, stam + ".fout.txt"), "w").write(f"{type(ex).__name__}: {ex}"); print("niet door te rekenen:", os.path.basename(f), "-", ex)
    return n

if __name__ == "__main__":
    o = sys.argv[1:]
    if "--basis" in o: maak_basis(); sys.exit()
    buur = os.path.join(os.path.dirname(HIER), "inzendingen")          # de map naast de repo, als die er is (zo staat het in de Dropbox van de workshop)
    inz = o[o.index("--inzendingen") + 1] if "--inzendingen" in o else (buur if os.path.isdir(buur) else os.path.join(HIER, "inzendingen")); uit = os.path.join(HIER, "bord"); os.makedirs(inz, exist_ok=True); vorige = None
    print(f"Bord: {os.path.join(uit, 'bord.html')}  ·  inzendingen uit: {os.path.abspath(inz)}  ·  stoppen met Ctrl-C")
    while True:
        reken_esdl(inz)
        sig = sorted((f, os.path.getmtime(f), os.path.getsize(f)) for f in glob.glob(os.path.join(inz, "**", "*.json"), recursive=True))
        if sig != vorige:
            try:
                n = bouw(inz, uit); print(dt.datetime.now().strftime("%H:%M:%S"), f"bord bijgewerkt, {n} inzendingen")
            except SystemExit: raise
            except Exception as ex: print("bord niet bijgewerkt:", type(ex).__name__, ex)
            vorige = sig
        if "--eenmalig" in o: break
        time.sleep(3)

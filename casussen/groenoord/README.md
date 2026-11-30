# Groenoord

Buurt BU05460300 in Leiden. Casus 2 van 6 aan OS Leiden Noord.

![Kaart van Groenoord](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 5, samen 2.390 kVA |
| Gemeten pieken samen | 880 kW |
| Ring | 4,6 km, 6 kabelstukken, netopening na stuk 3 |
| Woningen in de casus | 463 van de 1.492 in de buurt |
| Buiten de casus | 1.029 woningen hangen via de kabel aan een station zonder open meetdata |
| Kabel van woning tot trafo | mediaan 258 m, 95% onder 386 m |

## Uitkomst zoals de buurt nu is, en drie scenario's

Loadflow per kwartier. Winterweek 5 tot en met 11 januari 2026 en de zonnigste week van het profieljaar, 20 tot en met 26 april 2026.

| Week | Scenario | Ring hoogste MW | Ring laagste MW | Hoogste trafo | Trafo's boven 100% | Spanning pu |
|---|---|---|---|---|---|---|
| winter | nu | 0.88 | 0.30 | 49% | 0 van 5 | 0.990 tot 0.998 |
| winter | 1 paneel per woning | 0.88 | 0.30 | 49% | 0 van 5 | 0.990 tot 0.998 |
| winter | 10 panelen per woning | 0.88 | -0.44 | 72% | 0 van 5 | 0.990 tot 1.005 |
| winter | warmtepomp in elke woning | 1.22 | 0.40 | 82% | 0 van 5 | 0.986 tot 0.998 |
| zonnig | nu | 0.51 | 0.11 | 28% | 0 van 5 | 0.995 tot 0.999 |
| zonnig | 1 paneel per woning | 0.51 | -0.05 | 28% | 0 van 5 | 0.995 tot 1.001 |
| zonnig | 10 panelen per woning | 0.51 | -1.52 | 166% | 2 van 5 | 0.995 tot 1.014 |
| zonnig | warmtepomp in elke woning | 0.57 | 0.14 | 35% | 0 van 5 | 0.994 tot 0.999 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

![Uitkomst per week](resultaat_weken.png)

## Trafo's

| Id | Capaciteit kVA | Gemeten piek kW | Piek als % | Woningen | Datum van de piek |
|---|---|---|---|---|---|
| S01 | 630 | 162 | 26% | 100 | 30-6-2025 |
| S02 | 250 | 120 | 48% | 116 | 30-6-2025 |
| S03 | 630 | 241 | 38% | 8 | 30-6-2025 |
| S04 | 250 | 96 | 38% | 111 | 30-6-2025 |
| S05 | 630 | 261 | 41% | 128 | 30-6-2025 |

## Bestanden

| Bestand | Wat |
|---|---|
| `esdl/groenoord_net_winter.esdl`, `_net_zonnig.esdl` | het net met per trafo één vraag. **Begin hier.** Met per wijktrafo het gasverbruik en een eigen profiel per poort (te openen in de MapEditor) |
| `esdl/groenoord_huishoudens_verbruik_winter.esdl`, `_zonnig.esdl` | elke woning apart, alleen verbruik: geen zon, geen warmtepomp |
| `esdl/groenoord_net_warmtepomp_5panelen_winter.esdl`, `_zonnig.esdl` | vergelijkingsgeval: elke woning een warmtepomp en 5 zonnepanelen (gemaakt met `voeg_toe.py`) |
| scenario's met zon, warmtepomp of voor ESSIM | niet in de repo: maak ze met `gereedschap/voeg_toe.py` |
| `esdl/*.electrical.json` | impedanties en nominale spanning die niet in ESDL passen |
| `cgmes/` | het net als CGMES 3.0 op het piekkwartier van de winterweek |
| `net.json` | stations, kabellengtes en routes als JSON |
| `woningen.csv` | BAG-woningen met oppervlak, bouwjaar en hun trafo |
| `controle.md` | de 23 controles op deze casus |

## Rekenen

```bash
python3 gereedschap/reken.py casussen/groenoord/esdl/groenoord_net_winter.esdl --naam mijn_tafel
python3 gereedschap/reken.py casussen/groenoord/esdl/groenoord_net_zonnig.esdl --naam mijn_tafel
python3 gereedschap/voeg_toe.py casussen/groenoord/esdl/groenoord_net_zonnig.esdl werk/groenoord_zon.esdl --trafo alle --zon-kwp 1000
python3 gereedschap/reken.py werk/groenoord_zon.esdl --naam mijn_tafel_zon
```

Wat gemeten, berekend of aangenomen is: [docs/data.md](../../docs/data.md).

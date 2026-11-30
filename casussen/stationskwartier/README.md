# Stationskwartier

Buurt BU05460200 in Leiden. Casus 6 van 6 aan OS Leiden Noord.

![Kaart van Stationskwartier](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 24, samen 10.490 kVA |
| Gemeten pieken samen | 3.991 kW |
| Ring | 12,1 km, 25 kabelstukken, netopening na stuk 11 |
| Woningen in de casus | 1.604 van de 1.912 in de buurt |
| Buiten de casus | 308 woningen hangen via de kabel aan een station zonder open meetdata |
| Kabel van woning tot trafo | mediaan 126 m, 95% onder 375 m |

## Uitkomst zoals de buurt nu is, en drie scenario's

Loadflow per kwartier. Winterweek 5 tot en met 11 januari 2026 en de zonnigste week van het profieljaar, 20 tot en met 26 april 2026.

| Week | Scenario | Ring hoogste MW | Ring laagste MW | Hoogste trafo | Trafo's boven 100% | Spanning pu |
|---|---|---|---|---|---|---|
| winter | nu | 3.96 | 1.71 | 117% | 1 van 24 | 0.968 tot 0.996 |
| winter | 1 paneel per woning | 3.91 | 1.71 | 117% | 1 van 24 | 0.969 tot 0.996 |
| winter | 10 panelen per woning | 3.81 | 0.08 | 146% | 2 van 24 | 0.969 tot 1.010 |
| winter | warmtepomp in elke woning | 5.00 | 2.12 | 125% | 2 van 24 | 0.965 tot 0.996 |
| zonnig | nu | 2.98 | 1.36 | 89% | 0 van 24 | 0.976 tot 0.997 |
| zonnig | 1 paneel per woning | 2.81 | 0.88 | 87% | 0 van 24 | 0.977 tot 0.999 |
| zonnig | 10 panelen per woning | 2.13 | -4.19 | 300% | 3 van 24 | 0.981 tot 1.031 |
| zonnig | warmtepomp in elke woning | 3.25 | 1.43 | 91% | 0 van 24 | 0.976 tot 0.997 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

![Uitkomst per week](resultaat_weken.png)

## Trafo's

| Id | Capaciteit kVA | Gemeten piek kW | Piek als % | Woningen | Datum van de piek |
|---|---|---|---|---|---|
| S01 | 250 | 122 | 49% | 0 | 30-6-2025 |
| S02 | 400 | 291 | 73% | 86 | 30-6-2025 |
| S03 | 400 | 170 | 42% | 0 | 30-6-2025 |
| S04 | 250 | 286 | 114% | 33 | 30-6-2025 |
| S05 | 250 | 152 | 61% | 113 | 30-6-2025 |
| S06 | 400 | 225 | 56% | 91 | 30-6-2025 |
| S07 | 630 | 147 | 23% | 48 | 30-6-2025 |
| S08 | 630 | 233 | 37% | 243 | 30-6-2025 |
| S09 | 630 | 228 | 36% | 119 | 30-6-2025 |
| S10 | 250 | 76 | 30% | 24 | 30-6-2025 |
| S11 | 630 | 286 | 45% | 191 | 30-6-2025 |
| S12 | 250 | 118 | 47% | 219 | 30-6-2025 |
| S13 | 200 | 82 | 41% | 0 | 30-6-2025 |
| S14 | 630 | 95 | 15% | 170 | 30-6-2025 |
| S15 | 400 | 71 | 18% | 3 | 30-6-2025 |
| S16 | 400 | 88 | 22% | 0 | 30-6-2025 |
| S17 | 400 | 88 | 22% | 0 | 30-6-2025 |
| S18 | 630 | 228 | 36% | 0 | 29-3-2025 |
| S19 | 630 | 228 | 36% | 127 | 29-3-2025 |
| S20 | 630 | 200 | 32% | 65 | 30-6-2025 |
| S21 | 400 | 147 | 37% | 6 | 30-6-2025 |
| S22 | 400 | 147 | 37% | 35 | 30-6-2025 |
| S23 | 400 | 168 | 42% | 22 | 30-6-2025 |
| S24 | 400 | 115 | 29% | 9 | 30-6-2025 |

## Bestanden

| Bestand | Wat |
|---|---|
| `esdl/stationskwartier_net_winter.esdl`, `_net_zonnig.esdl` | het net met per trafo één vraag. **Begin hier.** Met per wijktrafo het gasverbruik en een eigen profiel per poort (te openen in de MapEditor) |
| `esdl/stationskwartier_huishoudens_verbruik_winter.esdl`, `_zonnig.esdl` | elke woning apart, alleen verbruik: geen zon, geen warmtepomp |
| `esdl/stationskwartier_net_warmtepomp_5panelen_winter.esdl`, `_zonnig.esdl` | vergelijkingsgeval: elke woning een warmtepomp en 5 zonnepanelen (gemaakt met `voeg_toe.py`) |
| scenario's met zon, warmtepomp of voor ESSIM | niet in de repo: maak ze met `gereedschap/voeg_toe.py` |
| `esdl/*.electrical.json` | impedanties en nominale spanning die niet in ESDL passen |
| `cgmes/` | het net als CGMES 3.0 op het piekkwartier van de winterweek |
| `net.json` | stations, kabellengtes en routes als JSON |
| `woningen.csv` | BAG-woningen met oppervlak, bouwjaar en hun trafo |
| `controle.md` | de 23 controles op deze casus |

## Rekenen

```bash
python3 gereedschap/reken.py casussen/stationskwartier/esdl/stationskwartier_net_winter.esdl --naam mijn_tafel
python3 gereedschap/reken.py casussen/stationskwartier/esdl/stationskwartier_net_zonnig.esdl --naam mijn_tafel
python3 gereedschap/voeg_toe.py casussen/stationskwartier/esdl/stationskwartier_net_zonnig.esdl werk/stationskwartier_zon.esdl --trafo alle --zon-kwp 1000
python3 gereedschap/reken.py werk/stationskwartier_zon.esdl --naam mijn_tafel_zon
```

Wat gemeten, berekend of aangenomen is: [docs/data.md](../../docs/data.md).

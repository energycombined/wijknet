# Slaaghwijk

Buurt BU05460800 in Leiden. Casus 3 van 6 aan OS Leiden Noord.

![Kaart van Slaaghwijk](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 17, samen 4.850 kVA |
| Gemeten pieken samen | 2.312 kW |
| Ring | 16,6 km, 18 kabelstukken, netopening na stuk 9 |
| Woningen in de casus | 1.494 van de 1.848 in de buurt |
| Buiten de casus | 354 woningen hangen via de kabel aan een station zonder open meetdata |
| Kabel van woning tot trafo | mediaan 84 m, 95% onder 182 m |

## Uitkomst zoals de buurt nu is, en drie scenario's

Loadflow per kwartier. Winterweek 5 tot en met 11 januari 2026 en de zonnigste week van het profieljaar, 20 tot en met 26 april 2026.

| Week | Scenario | Ring hoogste MW | Ring laagste MW | Hoogste trafo | Trafo's boven 100% | Spanning pu |
|---|---|---|---|---|---|---|
| winter | nu | 2.31 | 0.69 | 89% | 0 van 17 | 0.977 tot 0.998 |
| winter | 1 paneel per woning | 2.31 | 0.69 | 89% | 0 van 17 | 0.977 tot 0.998 |
| winter | 10 panelen per woning | 2.31 | -1.55 | 89% | 0 van 17 | 0.977 tot 1.010 |
| winter | warmtepomp in elke woning | 3.35 | 1.11 | 101% | 2 van 17 | 0.976 tot 0.997 |
| zonnig | nu | 1.48 | 0.26 | 58% | 0 van 17 | 0.986 tot 0.999 |
| zonnig | 1 paneel per woning | 1.47 | -0.24 | 58% | 0 van 17 | 0.986 tot 1.002 |
| zonnig | 10 panelen per woning | 1.47 | -4.81 | 202% | 11 van 17 | 0.986 tot 1.028 |
| zonnig | warmtepomp in elke woning | 1.71 | 0.35 | 58% | 0 van 17 | 0.985 tot 0.999 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

![Uitkomst per week](resultaat_weken.png)

## Trafo's

| Id | Capaciteit kVA | Gemeten piek kW | Piek als % | Woningen | Datum van de piek |
|---|---|---|---|---|---|
| S01 | 250 | 60 | 24% | 85 | 30-6-2025 |
| S02 | 250 | 162 | 65% | 125 | 30-6-2025 |
| S03 | 400 | 158 | 40% | 183 | 30-6-2025 |
| S04 | 250 | 150 | 60% | 144 | 30-6-2025 |
| S05 | 250 | 127 | 51% | 78 | 30-6-2025 |
| S06 | 250 | 131 | 52% | 1 | 30-6-2025 |
| S07 | 400 | 346 | 86% | 0 | 30-6-2025 |
| S08 | 250 | 45 | 18% | 0 | 30-6-2025 |
| S09 | 400 | 189 | 47% | 0 | 30-6-2025 |
| S10 | 250 | 95 | 38% | 73 | 30-6-2025 |
| S11 | 250 | 104 | 42% | 133 | 30-6-2025 |
| S12 | 250 | 70 | 28% | 35 | 30-6-2025 |
| S13 | 400 | 157 | 39% | 185 | 30-6-2025 |
| S14 | 250 | 143 | 57% | 112 | 30-6-2025 |
| S15 | 250 | 108 | 43% | 96 | 30-6-2025 |
| S16 | 250 | 151 | 60% | 114 | 30-6-2025 |
| S17 | 250 | 116 | 46% | 130 | 30-6-2025 |

## Bestanden

| Bestand | Wat |
|---|---|
| `esdl/slaaghwijk_net_winter.esdl`, `_net_zonnig.esdl` | het net met per trafo één vraag. **Begin hier.** Met per wijktrafo het gasverbruik en een eigen profiel per poort (te openen in de MapEditor) |
| `esdl/slaaghwijk_huishoudens_verbruik_winter.esdl`, `_zonnig.esdl` | elke woning apart, alleen verbruik: geen zon, geen warmtepomp |
| `esdl/slaaghwijk_net_warmtepomp_5panelen_winter.esdl`, `_zonnig.esdl` | vergelijkingsgeval: elke woning een warmtepomp en 5 zonnepanelen (gemaakt met `voeg_toe.py`) |
| scenario's met zon, warmtepomp of voor ESSIM | niet in de repo: maak ze met `gereedschap/voeg_toe.py` |
| `esdl/*.electrical.json` | impedanties en nominale spanning die niet in ESDL passen |
| `cgmes/` | het net als CGMES 3.0 op het piekkwartier van de winterweek |
| `net.json` | stations, kabellengtes en routes als JSON |
| `woningen.csv` | BAG-woningen met oppervlak, bouwjaar en hun trafo |
| `controle.md` | de 23 controles op deze casus |

## Rekenen

```bash
python3 gereedschap/reken.py casussen/slaaghwijk/esdl/slaaghwijk_net_winter.esdl --naam mijn_tafel
python3 gereedschap/reken.py casussen/slaaghwijk/esdl/slaaghwijk_net_zonnig.esdl --naam mijn_tafel
python3 gereedschap/voeg_toe.py casussen/slaaghwijk/esdl/slaaghwijk_net_zonnig.esdl werk/slaaghwijk_zon.esdl --trafo alle --zon-kwp 1000
python3 gereedschap/reken.py werk/slaaghwijk_zon.esdl --naam mijn_tafel_zon
```

Wat gemeten, berekend of aangenomen is: [docs/data.md](../../docs/data.md).

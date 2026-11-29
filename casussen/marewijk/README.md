# Marewijk

Buurt BU05460101 in Leiden. Casus 4 van 6 aan OS Leiden Noord.

![Kaart van Marewijk](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 14, samen 5.080 kVA |
| Gemeten pieken samen | 2.011 kW |
| Ring | 6,1 km, 15 kabelstukken, netopening na stuk 6 |
| Woningen in de casus | 1.024 van de 1.477 in de buurt |
| Buiten de casus | 453 woningen hangen via de kabel aan een station zonder open meetdata |
| Kabel van woning tot trafo | mediaan 99 m, 95% onder 192 m |

## Uitkomst zoals de buurt nu is, en drie scenario's

Loadflow per kwartier. Winterweek 5 tot en met 11 januari 2026, zomerweek 1 tot en met 7 juni 2026.

| Week | Scenario | Ring hoogste MW | Ring laagste MW | Hoogste trafo | Trafo's boven 100% | Spanning pu |
|---|---|---|---|---|---|---|
| winter | nu | 2.03 | 0.58 | 68% | 0 van 14 | 0.983 tot 0.998 |
| winter | 1 paneel per woning | 2.03 | 0.58 | 68% | 0 van 14 | 0.983 tot 0.998 |
| winter | 10 panelen per woning | 2.03 | -0.73 | 120% | 2 van 14 | 0.983 tot 1.009 |
| winter | warmtepomp in elke woning | 3.47 | 1.01 | 147% | 4 van 14 | 0.977 tot 0.997 |
| zomer | nu | 1.41 | 0.46 | 47% | 0 van 14 | 0.988 tot 0.998 |
| zomer | 1 paneel per woning | 1.28 | 0.45 | 47% | 0 van 14 | 0.988 tot 0.999 |
| zomer | 10 panelen per woning | 1.07 | -2.67 | 231% | 5 van 14 | 0.990 tot 1.020 |
| zomer | warmtepomp in elke woning | 1.53 | 0.49 | 47% | 0 van 14 | 0.988 tot 0.998 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

![Uitkomst per week](resultaat_weken.png)

## Trafo's

| Id | Capaciteit kVA | Gemeten piek kW | Piek als % | Woningen | Datum van de piek |
|---|---|---|---|---|---|
| S01 | 400 | 147 | 37% | 268 | 30-6-2025 |
| S02 | 400 | 145 | 36% | 0 | 30-6-2025 |
| S03 | 400 | 146 | 36% | 208 | 30-6-2025 |
| S04 | 400 | 151 | 38% | 143 | 29-6-2025 |
| S05 | 250 | 91 | 36% | 0 | 29-6-2025 |
| S06 | 250 | 77 | 31% | 134 | 29-6-2025 |
| S07 | 250 | 74 | 30% | 156 | 29-6-2025 |
| S08 | 630 | 222 | 35% | 0 | 29-6-2025 |
| S09 | 250 | 151 | 60% | 0 | 29-6-2025 |
| S10 | 250 | 165 | 66% | 0 | 29-6-2025 |
| S11 | 400 | 115 | 29% | 18 | 29-6-2025 |
| S12 | 400 | 204 | 51% | 41 | 30-6-2025 |
| S13 | 400 | 206 | 52% | 15 | 30-6-2025 |
| S14 | 400 | 117 | 29% | 41 | 29-6-2025 |

## Bestanden

| Bestand | Wat |
|---|---|
| `esdl/marewijk_net_winter.esdl`, `_net_zomer.esdl` | het net met per trafo één vraag. **Begin hier.** |
| `esdl/marewijk_huishoudens_verbruik_winter.esdl`, `_zomer.esdl` | elke woning apart, alleen verbruik: geen zon, geen warmtepomp |
| scenario's met zon, warmtepomp of voor ESSIM | niet in de repo: maak ze met `gereedschap/voeg_toe.py` |
| `esdl/*.electrical.json` | impedanties en nominale spanning die niet in ESDL passen |
| `cgmes/` | het net als CGMES 3.0 op het piekkwartier van de winterweek |
| `net.json` | stations, kabellengtes en routes als JSON |
| `woningen.csv` | BAG-woningen met oppervlak, bouwjaar en hun trafo |
| `controle.md` | de 23 controles op deze casus |

## Rekenen

```bash
python3 gereedschap/reken.py casussen/marewijk/esdl/marewijk_net_winter.esdl --naam mijn_tafel
python3 gereedschap/reken.py casussen/marewijk/esdl/marewijk_net_zomer.esdl --naam mijn_tafel
python3 gereedschap/voeg_toe.py casussen/marewijk/esdl/marewijk_net_zomer.esdl werk/marewijk_zon.esdl --trafo alle --zon-kwp 1000
python3 gereedschap/reken.py werk/marewijk_zon.esdl --naam mijn_tafel_zon
```

Wat gemeten, berekend of aangenomen is: [docs/data.md](../../docs/data.md).

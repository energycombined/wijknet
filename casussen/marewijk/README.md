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

Loadflow per kwartier. Winterweek 5 tot en met 11 januari 2026 en de zonnigste week van het profieljaar, 20 tot en met 26 april 2026.

| Week | Scenario | Ring hoogste MW | Ring laagste MW | Hoogste trafo | Trafo's boven 100% | Spanning pu |
|---|---|---|---|---|---|---|
| winter | nu | 2.03 | 0.58 | 68% | 0 van 14 | 0.983 tot 0.998 |
| winter | 1 paneel per woning | 2.03 | 0.58 | 68% | 0 van 14 | 0.983 tot 0.998 |
| winter | 10 panelen per woning | 2.03 | -0.64 | 115% | 2 van 14 | 0.983 tot 1.009 |
| winter | warmtepomp in elke woning | 3.47 | 1.01 | 147% | 4 van 14 | 0.977 tot 0.997 |
| zonnig | nu | 1.45 | 0.46 | 49% | 0 van 14 | 0.988 tot 0.998 |
| zonnig | 1 paneel per woning | 1.33 | 0.46 | 49% | 0 van 14 | 0.988 tot 0.999 |
| zonnig | 10 panelen per woning | 1.21 | -2.61 | 222% | 5 van 14 | 0.989 tot 1.019 |
| zonnig | warmtepomp in elke woning | 1.73 | 0.56 | 53% | 0 van 14 | 0.988 tot 0.998 |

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
| `esdl/marewijk_net_winter.esdl`, `_net_zonnig.esdl` | het net met per trafo één vraag. **Begin hier.** Met per wijktrafo het gasverbruik en een eigen profiel per poort (te openen in de MapEditor) |
| `esdl/marewijk_huishoudens_verbruik_winter.esdl`, `_zonnig.esdl` | elke woning apart, alleen verbruik: geen zon, geen warmtepomp |
| `esdl/marewijk_net_warmtepomp_5panelen_winter.esdl`, `_zonnig.esdl` | vergelijkingsgeval: elke woning een warmtepomp en 5 zonnepanelen (gemaakt met `voeg_toe.py`) |
| scenario's met zon, warmtepomp of voor ESSIM | niet in de repo: maak ze met `gereedschap/voeg_toe.py` |
| `esdl/*.electrical.json` | impedanties en nominale spanning die niet in ESDL passen |
| `cgmes/` | het net als CGMES 3.0 op het piekkwartier van de winterweek |
| `net.json` | stations, kabellengtes en routes als JSON |
| `woningen.csv` | BAG-woningen met oppervlak, bouwjaar en hun trafo |
| `controle.md` | de 23 controles op deze casus |

## Rekenen

```bash
python3 gereedschap/reken.py casussen/marewijk/esdl/marewijk_net_winter.esdl --naam mijn_tafel
python3 gereedschap/reken.py casussen/marewijk/esdl/marewijk_net_zonnig.esdl --naam mijn_tafel
python3 gereedschap/voeg_toe.py casussen/marewijk/esdl/marewijk_net_zonnig.esdl werk/marewijk_zon.esdl --trafo alle --zon-kwp 1000
python3 gereedschap/reken.py werk/marewijk_zon.esdl --naam mijn_tafel_zon
```

Wat gemeten, berekend of aangenomen is: [docs/data.md](../../docs/data.md).

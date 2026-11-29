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

Loadflow per kwartier. Winterweek 5 tot en met 11 januari 2026, zomerweek 1 tot en met 7 juni 2026.

| Week | Scenario | Ring hoogste MW | Ring laagste MW | Hoogste trafo | Trafo's boven 100% | Spanning pu |
|---|---|---|---|---|---|---|
| winter | nu | 0.88 | 0.30 | 49% | 0 van 5 | 0.990 tot 0.998 |
| winter | 1 paneel per woning | 0.88 | 0.30 | 49% | 0 van 5 | 0.990 tot 0.998 |
| winter | 10 panelen per woning | 0.88 | -0.43 | 68% | 0 van 5 | 0.990 tot 1.005 |
| winter | warmtepomp in elke woning | 1.22 | 0.40 | 82% | 0 van 5 | 0.986 tot 0.998 |
| zomer | nu | 0.47 | 0.15 | 26% | 0 van 5 | 0.995 tot 0.999 |
| zomer | 1 paneel per woning | 0.44 | -0.02 | 24% | 0 van 5 | 0.995 tot 1.001 |
| zomer | 10 panelen per woning | 0.44 | -1.54 | 170% | 2 van 5 | 0.995 tot 1.015 |
| zomer | warmtepomp in elke woning | 0.50 | 0.17 | 29% | 0 van 5 | 0.995 tot 0.999 |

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
| `esdl/groenoord_net_winter.esdl`, `_net_zomer.esdl` | het net met per trafo één vraag. **Begin hier.** |
| `esdl/groenoord_huishoudens_verbruik_winter.esdl`, `_zomer.esdl` | elke woning apart, alleen verbruik: geen zon, geen warmtepomp |
| scenario's met zon, warmtepomp of voor ESSIM | niet in de repo: maak ze met `gereedschap/voeg_toe.py` |
| `esdl/*.electrical.json` | impedanties en nominale spanning die niet in ESDL passen |
| `cgmes/` | het net als CGMES 3.0 op het piekkwartier van de winterweek |
| `net.json` | stations, kabellengtes en routes als JSON |
| `woningen.csv` | BAG-woningen met oppervlak, bouwjaar en hun trafo |
| `controle.md` | de 23 controles op deze casus |

## Rekenen

```bash
python3 gereedschap/reken.py casussen/groenoord/esdl/groenoord_net_winter.esdl --naam mijn_tafel
python3 gereedschap/reken.py casussen/groenoord/esdl/groenoord_net_zomer.esdl --naam mijn_tafel
python3 gereedschap/voeg_toe.py casussen/groenoord/esdl/groenoord_net_zomer.esdl werk/groenoord_zon.esdl --trafo alle --zon-kwp 1000
python3 gereedschap/reken.py werk/groenoord_zon.esdl --naam mijn_tafel_zon
```

Wat gemeten, berekend of aangenomen is: [docs/data.md](../../docs/data.md).

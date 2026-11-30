# Noorderkwartier

Buurt BU05460301 in Leiden. Casus 1 van 6 aan OS Leiden Noord.

![Kaart van Noorderkwartier](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 16, samen 6.450 kVA |
| Gemeten pieken samen | 2.585 kW |
| Ring | 9,9 km, 17 kabelstukken, netopening na stuk 12 |
| Woningen in de casus | 2.678 van de 2.889 in de buurt |
| Buiten de casus | 211 woningen hangen via de kabel aan een station zonder open meetdata |
| Kabel van woning tot trafo | mediaan 153 m, 95% onder 291 m |

## Uitkomst zoals de buurt nu is, en drie scenario's

Loadflow per kwartier. Winterweek 5 tot en met 11 januari 2026 en de zonnigste week van het profieljaar, 20 tot en met 26 april 2026.

| Week | Scenario | Ring hoogste MW | Ring laagste MW | Hoogste trafo | Trafo's boven 100% | Spanning pu |
|---|---|---|---|---|---|---|
| winter | nu | 2.61 | 0.80 | 82% | 0 van 16 | 0.980 tot 0.998 |
| winter | 1 paneel per woning | 2.61 | 0.80 | 82% | 0 van 16 | 0.980 tot 0.998 |
| winter | 10 panelen per woning | 2.61 | -4.05 | 158% | 3 van 16 | 0.980 tot 1.018 |
| winter | warmtepomp in elke woning | 5.50 | 1.53 | 160% | 5 van 16 | 0.964 tot 0.997 |
| zonnig | nu | 1.54 | 0.14 | 48% | 0 van 16 | 0.988 tot 1.000 |
| zonnig | 1 paneel per woning | 1.54 | -0.78 | 48% | 0 van 16 | 0.988 tot 1.004 |
| zonnig | 10 panelen per woning | 1.54 | -9.09 | 321% | 12 van 16 | 0.988 tot 1.038 |
| zonnig | warmtepomp in elke woning | 2.06 | 0.34 | 61% | 0 van 16 | 0.986 tot 0.999 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

![Uitkomst per week](resultaat_weken.png)

## Trafo's

| Id | Capaciteit kVA | Gemeten piek kW | Piek als % | Woningen | Datum van de piek |
|---|---|---|---|---|---|
| S01 | 400 | 271 | 68% | 272 | 30-6-2025 |
| S02 | 250 | 101 | 40% | 86 | 30-6-2025 |
| S03 | 630 | 255 | 40% | 291 | 30-6-2025 |
| S04 | 630 | 146 | 23% | 136 | 30-6-2025 |
| S05 | 250 | 106 | 42% | 93 | 30-6-2025 |
| S06 | 250 | 185 | 74% | 164 | 30-6-2025 |
| S07 | 250 | 135 | 54% | 225 | 30-6-2025 |
| S08 | 400 | 131 | 33% | 194 | 30-6-2025 |
| S09 | 400 | 175 | 44% | 201 | 30-6-2025 |
| S10 | 630 | 129 | 20% | 142 | 30-6-2025 |
| S11 | 630 | 185 | 29% | 147 | 30-6-2025 |
| S12 | 200 | 65 | 32% | 69 | 30-6-2025 |
| S13 | 250 | 152 | 61% | 183 | 30-6-2025 |
| S14 | 250 | 197 | 79% | 172 | 30-6-2025 |
| S15 | 400 | 240 | 60% | 75 | 30-6-2025 |
| S16 | 630 | 112 | 18% | 228 | 30-6-2025 |

## Bestanden

| Bestand | Wat |
|---|---|
| `esdl/noorderkwartier_net_winter.esdl`, `_net_zonnig.esdl` | het net met per trafo één vraag. **Begin hier.** Met per wijktrafo het gasverbruik en een eigen profiel per poort (te openen in de MapEditor) |
| `esdl/noorderkwartier_huishoudens_verbruik_winter.esdl`, `_zonnig.esdl` | elke woning apart, alleen verbruik: geen zon, geen warmtepomp |
| `esdl/noorderkwartier_net_warmtepomp_5panelen_winter.esdl`, `_zonnig.esdl` | vergelijkingsgeval: elke woning een warmtepomp en 5 zonnepanelen (gemaakt met `voeg_toe.py`) |
| scenario's met zon, warmtepomp of voor ESSIM | niet in de repo: maak ze met `gereedschap/voeg_toe.py` |
| `esdl/*.electrical.json` | impedanties en nominale spanning die niet in ESDL passen |
| `cgmes/` | het net als CGMES 3.0 op het piekkwartier van de winterweek |
| `net.json` | stations, kabellengtes en routes als JSON |
| `woningen.csv` | BAG-woningen met oppervlak, bouwjaar en hun trafo |
| `controle.md` | de 23 controles op deze casus |

## Rekenen

```bash
python3 gereedschap/reken.py casussen/noorderkwartier/esdl/noorderkwartier_net_winter.esdl --naam mijn_tafel
python3 gereedschap/reken.py casussen/noorderkwartier/esdl/noorderkwartier_net_zonnig.esdl --naam mijn_tafel
python3 gereedschap/voeg_toe.py casussen/noorderkwartier/esdl/noorderkwartier_net_zonnig.esdl werk/noorderkwartier_zon.esdl --trafo alle --zon-kwp 1000
python3 gereedschap/reken.py werk/noorderkwartier_zon.esdl --naam mijn_tafel_zon
```

Wat gemeten, berekend of aangenomen is: [docs/data.md](../../docs/data.md).

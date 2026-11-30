# De Camp

Buurt BU05460100 in Leiden. Casus 5 van 6 aan OS Leiden Noord.

![Kaart van De Camp](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 12, samen 4.430 kVA |
| Gemeten pieken samen | 1.889 kW |
| Ring | 8,9 km, 13 kabelstukken, netopening na stuk 9 |
| Woningen in de casus | 487 van de 622 in de buurt |
| Buiten de casus | 135 woningen hangen via de kabel aan een station zonder open meetdata |
| Kabel van woning tot trafo | mediaan 88 m, 95% onder 160 m |

## Uitkomst zoals de buurt nu is, en drie scenario's

Loadflow per kwartier. Winterweek 5 tot en met 11 januari 2026 en de zonnigste week van het profieljaar, 20 tot en met 26 april 2026.

| Week | Scenario | Ring hoogste MW | Ring laagste MW | Hoogste trafo | Trafo's boven 100% | Spanning pu |
|---|---|---|---|---|---|---|
| winter | nu | 1.85 | 0.53 | 61% | 0 van 12 | 0.984 tot 0.998 |
| winter | 1 paneel per woning | 1.85 | 0.53 | 61% | 0 van 12 | 0.984 tot 0.998 |
| winter | 10 panelen per woning | 1.85 | 0.51 | 61% | 0 van 12 | 0.984 tot 0.998 |
| winter | warmtepomp in elke woning | 2.95 | 0.91 | 133% | 3 van 12 | 0.973 tot 0.998 |
| zonnig | nu | 1.37 | 0.43 | 46% | 0 van 12 | 0.988 tot 0.998 |
| zonnig | 1 paneel per woning | 1.32 | 0.43 | 46% | 0 van 12 | 0.988 tot 0.998 |
| zonnig | 10 panelen per woning | 1.25 | -0.68 | 79% | 0 van 12 | 0.989 tot 1.007 |
| zonnig | warmtepomp in elke woning | 1.53 | 0.52 | 55% | 0 van 12 | 0.987 tot 0.998 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

![Uitkomst per week](resultaat_weken.png)

## Trafo's

| Id | Capaciteit kVA | Gemeten piek kW | Piek als % | Woningen | Datum van de piek |
|---|---|---|---|---|---|
| S01 | 250 | 122 | 49% | 73 | 30-6-2025 |
| S02 | 400 | 240 | 60% | 123 | 30-6-2025 |
| S03 | 630 | 182 | 29% | 38 | 30-6-2025 |
| S04 | 400 | 223 | 56% | 106 | 30-6-2025 |
| S05 | 400 | 75 | 19% | 0 | 30-6-2025 |
| S06 | 250 | 94 | 38% | 53 | 30-6-2025 |
| S07 | 400 | 175 | 44% | 94 | 30-6-2025 |
| S08 | 400 | 243 | 61% | 0 | 30-6-2025 |
| S09 | 400 | 193 | 48% | 0 | 30-6-2025 |
| S10 | 250 | 108 | 43% | 0 | 30-6-2025 |
| S11 | 250 | 112 | 45% | 0 | 30-6-2025 |
| S12 | 400 | 122 | 30% | 0 | 30-6-2025 |

## Bestanden

| Bestand | Wat |
|---|---|
| `esdl/de_camp_net_winter.esdl`, `_net_zonnig.esdl` | het net met per trafo één vraag. **Begin hier.** Met per wijktrafo het gasverbruik en een eigen profiel per poort (te openen in de MapEditor) |
| `esdl/de_camp_huishoudens_verbruik_winter.esdl`, `_zonnig.esdl` | elke woning apart, alleen verbruik: geen zon, geen warmtepomp |
| `esdl/de_camp_net_warmtepomp_5panelen_winter.esdl`, `_zonnig.esdl` | vergelijkingsgeval: elke woning een warmtepomp en 5 zonnepanelen (gemaakt met `voeg_toe.py`) |
| scenario's met zon, warmtepomp of voor ESSIM | niet in de repo: maak ze met `gereedschap/voeg_toe.py` |
| `esdl/*.electrical.json` | impedanties en nominale spanning die niet in ESDL passen |
| `cgmes/` | het net als CGMES 3.0 op het piekkwartier van de winterweek |
| `net.json` | stations, kabellengtes en routes als JSON |
| `woningen.csv` | BAG-woningen met oppervlak, bouwjaar en hun trafo |
| `controle.md` | de 23 controles op deze casus |

## Rekenen

```bash
python3 gereedschap/reken.py casussen/de_camp/esdl/de_camp_net_winter.esdl --naam mijn_tafel
python3 gereedschap/reken.py casussen/de_camp/esdl/de_camp_net_zonnig.esdl --naam mijn_tafel
python3 gereedschap/voeg_toe.py casussen/de_camp/esdl/de_camp_net_zonnig.esdl werk/de_camp_zon.esdl --trafo alle --zon-kwp 1000
python3 gereedschap/reken.py werk/de_camp_zon.esdl --naam mijn_tafel_zon
```

Wat gemeten, berekend of aangenomen is: [docs/data.md](../../docs/data.md).

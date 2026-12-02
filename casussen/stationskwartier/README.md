# Stationskwartier

Buurt BU05460200 in Leiden. Casus 6 van 6 aan OS Leiden Noord.

![Kaart van Stationskwartier](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 24, samen 10.490 kVA |
| Trafopieken volgens Liander samen | 3.991 kW |
| Ring | 12,1 km, 25 kabelstukken, netopening na stuk 11 |
| Woningen in de casus | 1.604 van de 1.912 in de buurt |
| Aardgas en stadsverwarming (CBS) | 57% van de woningen heeft aardgas, 42% stadsverwarming |
| Verbruik per woning (CBS) | 1.820 kWh stroom en 420 m³ gas per jaar |
| Woningen als deel van het buurtverbruik | 19%; de rest is niet-woningen |
| Buiten de casus | 308 woningen hangen via de kabel aan een station zonder open meetdata |
| Kabel van woning tot trafo | mediaan 126 m, 95% onder 375 m |

## Uitkomst zoals de buurt nu is, en twee vergelijkingsgevallen

Loadflow per kwartier met `gereedschap/reken.py`. Winterweek 5 tot en met 11 januari 2026 en de zonnigste week van het profieljaar, 20 tot en met 26 april 2026.

| Week | Scenario | Ring hoogste MW | Ring laagste MW | Hoogste trafo | Trafo's boven 100% | Spanning pu |
|---|---|---|---|---|---|---|
| winter | nu | 3.83 | 1.66 | 114% | 1 van 24 | 0.969 tot 1.000 |
| winter | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 4.80 | 2.06 | 122% | 2 van 24 | 0.965 tot 1.000 |
| winter | laadpalen bij 10% van de woningen | 4.31 | 1.74 | 115% | 1 van 24 | 0.969 tot 1.000 |
| zonnig | nu | 2.95 | 1.31 | 91% | 0 van 24 | 0.976 tot 1.000 |
| zonnig | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 2.59 | -1.11 | 134% | 1 van 24 | 0.977 tot 1.013 |
| zonnig | laadpalen bij 10% van de woningen | 3.21 | 1.40 | 92% | 0 van 24 | 0.976 tot 1.000 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

## Trafo's

| Id | Capaciteit kVA | Trafopiek Liander kW | Piek als % | Woningen | Waarvan op gas | Piek woningen kW | Piek niet-woningen kW | Piek in de winterweek kW |
|---|---|---|---|---|---|---|---|---|
| S01 | 250 | 122 | 49% | 0 | 0 | 0 | 122 | 116 |
| S02 | 400 | 291 | 73% | 86 | 49 | 48 | 266 | 283 |
| S03 | 400 | 170 | 42% | 0 | 0 | 0 | 170 | 161 |
| S04 | 250 | 286 | 114% | 33 | 19 | 20 | 276 | 274 |
| S05 | 250 | 152 | 61% | 113 | 64 | 53 | 125 | 152 |
| S06 | 400 | 225 | 56% | 91 | 52 | 54 | 197 | 221 |
| S07 | 630 | 147 | 23% | 48 | 27 | 29 | 132 | 144 |
| S08 | 630 | 233 | 37% | 243 | 139 | 137 | 126 | 233 |
| S09 | 630 | 228 | 36% | 119 | 68 | 88 | 178 | 227 |
| S10 | 250 | 76 | 30% | 24 | 14 | 21 | 65 | 75 |
| S11 | 630 | 286 | 45% | 191 | 109 | 118 | 215 | 286 |
| S12 | 250 | 118 | 47% | 219 | 125 | 120 | 0 | 120 |
| S13 | 200 | 82 | 41% | 0 | 0 | 0 | 82 | 78 |
| S14 | 630 | 95 | 15% | 170 | 97 | 70 | 33 | 95 |
| S15 | 400 | 71 | 18% | 3 | 2 | 6 | 68 | 68 |
| S16 | 400 | 88 | 22% | 0 | 0 | 0 | 88 | 83 |
| S17 | 400 | 88 | 22% | 0 | 0 | 0 | 88 | 83 |
| S18 | 630 | 228 | 36% | 0 | 0 | 0 | 228 | 216 |
| S19 | 630 | 228 | 36% | 127 | 72 | 34 | 210 | 221 |
| S20 | 630 | 200 | 32% | 65 | 37 | 42 | 178 | 196 |
| S21 | 400 | 147 | 37% | 6 | 3 | 11 | 141 | 141 |
| S22 | 400 | 147 | 37% | 35 | 20 | 16 | 139 | 142 |
| S23 | 400 | 168 | 42% | 22 | 13 | 23 | 156 | 162 |
| S24 | 400 | 115 | 29% | 9 | 5 | 16 | 106 | 111 |

## Bestanden

| Bestand | Wat |
|---|---|
| `esdl/stationskwartier_net_winter.esdl`, `_net_zonnig.esdl` | het net met per trafo de woningen en de niet-woningen als twee vragen. **Begin hier.** Met per wijktrafo het gasverbruik en een eigen profiel per poort (te openen in de MapEditor) |
| `esdl/stationskwartier_huishoudens_verbruik_winter.esdl`, `_zonnig.esdl` | elke woning apart, alleen verbruik: geen zon, geen warmtepomp |
| `esdl/stationskwartier_net_warmtepomp_5panelen_winter.esdl`, `_zonnig.esdl` | vergelijkingsgeval: elke aardgaswoning een warmtepomp en elke woning 5 zonnepanelen (gemaakt met `voeg_toe.py`) |
| scenario's met zon, warmtepomp of voor ESSIM | niet in de repo: maak ze met `gereedschap/voeg_toe.py` |
| `esdl/*.electrical.json` | impedanties en nominale spanning die niet in ESDL passen |
| `cgmes/` | het net als CGMES 3.0 op het piekkwartier van de winterweek, nog met de verdeling van vóór 2 december 2026 |
| `net.json` | stations, kabellengtes en routes als JSON |
| `woningen.csv` | BAG-woningen met oppervlak, bouwjaar, hun trafo en het toegekende jaarverbruik |
| `verdeling.csv` | per trafo: woningen, woningen op gas, piek van woningen en niet-woningen ([docs/verdeling.md](../../docs/verdeling.md)) |
| `controle.md` | de 23 controles op deze casus, uitgevoerd op de verdeling van vóór 2 december 2026 |

## Rekenen

```bash
python3 gereedschap/reken.py casussen/stationskwartier/esdl/stationskwartier_net_winter.esdl --naam mijn_tafel
python3 gereedschap/reken.py casussen/stationskwartier/esdl/stationskwartier_net_zonnig.esdl --naam mijn_tafel
python3 gereedschap/voeg_toe.py casussen/stationskwartier/esdl/stationskwartier_net_zonnig.esdl werk/stationskwartier_zon.esdl --trafo alle --zon-kwp 1000
python3 gereedschap/reken.py werk/stationskwartier_zon.esdl --naam mijn_tafel_zon
```

Wat gemeten, berekend of aangenomen is: [docs/data.md](../../docs/data.md).

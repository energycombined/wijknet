# Stationskwartier

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../../DISCLAIMER.md).

Buurt BU05460200 in Leiden. Casus 6 van 6 aan OS Leiden Noord.

![Kaart van Stationskwartier](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 24, samen 10.490 kVA |
| Trafopieken samen | 4.054 kW in deze verdeling; Liander geeft 3.991 kW op (alleen als toets, 6 van 24 trafo's binnen 30%) |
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
| winter | nu | 3.85 | 1.66 | 118% | 2 van 24 | 0.968 tot 1.000 |
| winter | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 4.83 | 2.07 | 143% | 4 van 24 | 0.959 tot 1.000 |
| winter | laadpalen bij 10% van de woningen | 4.33 | 1.75 | 126% | 3 van 24 | 0.964 tot 1.000 |
| zonnig | nu | 2.97 | 1.32 | 92% | 0 van 24 | 0.976 tot 1.000 |
| zonnig | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 2.60 | -1.10 | 124% | 1 van 24 | 0.977 tot 1.011 |
| zonnig | laadpalen bij 10% van de woningen | 3.22 | 1.41 | 94% | 0 van 24 | 0.974 tot 1.000 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

## Trafo's

| Id | Capaciteit kVA | Woningen | Waarvan op gas | Piek woningen kW | Piek niet-woningen kW | Jaarpiek kW | Jaarpiek als % | Piek in de winterweek kW | Toets: piek Liander kW |
|---|---|---|---|---|---|---|---|---|---|
| S01 | 250 | 0 | 0 | 0 | 0 | 0 | 0% | 0 | 122 |
| S02 | 400 | 86 | 49 | 48 | 66 | 99 | 25% | 99 | 291 |
| S03 | 400 | 0 | 0 | 0 | 24 | 24 | 6% | 23 | 170 |
| S04 | 250 | 33 | 19 | 20 | 28 | 42 | 17% | 42 | 286 |
| S05 | 250 | 113 | 64 | 53 | 151 | 178 | 73% | 176 | 152 |
| S06 | 400 | 91 | 52 | 54 | 41 | 85 | 22% | 85 | 225 |
| S07 | 630 | 48 | 27 | 29 | 43 | 63 | 10% | 63 | 147 |
| S08 | 630 | 243 | 139 | 137 | 662 | 733 | 119% | 714 | 233 |
| S09 | 630 | 119 | 68 | 88 | 128 | 187 | 30% | 187 | 228 |
| S10 | 250 | 24 | 14 | 21 | 0 | 21 | 9% | 21 | 76 |
| S11 | 630 | 191 | 109 | 118 | 24 | 135 | 22% | 135 | 286 |
| S12 | 250 | 219 | 125 | 120 | 49 | 156 | 64% | 156 | 118 |
| S13 | 200 | 0 | 0 | 0 | 11 | 11 | 6% | 11 | 82 |
| S14 | 630 | 170 | 97 | 70 | 21 | 86 | 14% | 86 | 95 |
| S15 | 400 | 3 | 2 | 6 | 250 | 253 | 64% | 240 | 71 |
| S16 | 400 | 0 | 0 | 0 | 450 | 450 | 115% | 427 | 88 |
| S17 | 400 | 0 | 0 | 0 | 129 | 129 | 33% | 123 | 88 |
| S18 | 630 | 0 | 0 | 0 | 82 | 82 | 13% | 77 | 228 |
| S19 | 630 | 127 | 72 | 34 | 245 | 263 | 43% | 255 | 228 |
| S20 | 630 | 65 | 37 | 42 | 246 | 268 | 43% | 260 | 200 |
| S21 | 400 | 6 | 3 | 11 | 296 | 302 | 77% | 288 | 147 |
| S22 | 400 | 35 | 20 | 16 | 117 | 126 | 32% | 121 | 147 |
| S23 | 400 | 22 | 13 | 23 | 117 | 129 | 33% | 126 | 168 |
| S24 | 400 | 9 | 5 | 16 | 221 | 230 | 59% | 220 | 115 |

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

# Slaaghwijk

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../../DISCLAIMER.md).

Buurt BU05460800 in Leiden. Casus 3 van 6 aan OS Leiden Noord.

![Kaart van Slaaghwijk](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 17, samen 4.850 kVA |
| Trafopieken samen | 2.167 kW in deze verdeling; Liander geeft 2.312 kW op (alleen als toets, 7 van 17 trafo's binnen 30%) |
| Ring | 16,6 km, 18 kabelstukken, netopening na stuk 9 |
| Woningen in de casus | 1.494 van de 1.848 in de buurt |
| Aardgas en stadsverwarming (CBS) | 39% van de woningen heeft aardgas, 61% stadsverwarming |
| Verbruik per woning (CBS) | 2.460 kWh stroom en 360 m³ gas per jaar |
| Woningen als deel van het buurtverbruik | 47%; de rest is niet-woningen |
| Buiten de casus | 354 woningen hangen via de kabel aan een station zonder open meetdata |
| Kabel van woning tot trafo | mediaan 84 m, 95% onder 182 m |

## Uitkomst zoals de buurt nu is, en twee vergelijkingsgevallen

Loadflow per kwartier met `gereedschap/reken.py`. Winterweek 5 tot en met 11 januari 2026 en de zonnigste week van het profieljaar, 20 tot en met 26 april 2026.

| Week | Scenario | Ring hoogste MW | Ring laagste MW | Hoogste trafo | Trafo's boven 100% | Spanning pu |
|---|---|---|---|---|---|---|
| winter | nu | 1.98 | 0.59 | 102% | 1 van 17 | 0.972 tot 1.000 |
| winter | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 2.82 | 0.36 | 102% | 1 van 17 | 0.969 tot 1.000 |
| winter | laadpalen bij 10% van de woningen | 2.81 | 0.68 | 102% | 1 van 17 | 0.969 tot 1.000 |
| zonnig | nu | 1.33 | 0.51 | 79% | 0 van 17 | 0.980 tot 1.000 |
| zonnig | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 1.45 | -1.59 | 83% | 0 van 17 | 0.981 tot 1.011 |
| zonnig | laadpalen bij 10% van de woningen | 2.17 | 0.59 | 79% | 0 van 17 | 0.978 tot 1.000 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

## Trafo's

| Id | Capaciteit kVA | Woningen | Waarvan op gas | Piek woningen kW | Piek niet-woningen kW | Jaarpiek kW | Jaarpiek als % | Piek in de winterweek kW | Toets: piek Liander kW |
|---|---|---|---|---|---|---|---|---|---|
| S01 | 250 | 85 | 33 | 80 | 0 | 81 | 33% | 81 | 60 |
| S02 | 250 | 125 | 49 | 112 | 0 | 112 | 46% | 112 | 162 |
| S03 | 400 | 183 | 71 | 130 | 6 | 134 | 34% | 134 | 158 |
| S04 | 250 | 144 | 56 | 94 | 19 | 109 | 45% | 109 | 150 |
| S05 | 250 | 78 | 30 | 49 | 1 | 49 | 20% | 49 | 127 |
| S06 | 250 | 1 | 0 | 1 | 167 | 168 | 68% | 147 | 131 |
| S07 | 400 | 0 | 0 | 0 | 316 | 316 | 81% | 277 | 346 |
| S08 | 250 | 0 | 0 | 0 | 7 | 7 | 3% | 6 | 45 |
| S09 | 400 | 0 | 0 | 0 | 449 | 449 | 114% | 393 | 189 |
| S10 | 250 | 73 | 28 | 47 | 4 | 50 | 21% | 50 | 95 |
| S11 | 250 | 133 | 52 | 85 | 0 | 85 | 35% | 85 | 104 |
| S12 | 250 | 35 | 14 | 22 | 147 | 161 | 66% | 147 | 70 |
| S13 | 400 | 185 | 72 | 116 | 8 | 122 | 31% | 122 | 157 |
| S14 | 250 | 112 | 44 | 72 | 22 | 90 | 37% | 90 | 143 |
| S15 | 250 | 96 | 37 | 61 | 2 | 62 | 25% | 62 | 108 |
| S16 | 250 | 114 | 44 | 78 | 4 | 81 | 33% | 81 | 151 |
| S17 | 250 | 130 | 51 | 89 | 4 | 92 | 37% | 92 | 116 |

## Bestanden

| Bestand | Wat |
|---|---|
| `esdl/slaaghwijk_net_winter.esdl`, `_net_zonnig.esdl` | het net met per trafo de woningen en de niet-woningen als twee vragen. **Begin hier.** Met per wijktrafo het gasverbruik en een eigen profiel per poort (te openen in de MapEditor) |
| `esdl/slaaghwijk_huishoudens_verbruik_winter.esdl`, `_zonnig.esdl` | elke woning apart, alleen verbruik: geen zon, geen warmtepomp |
| `esdl/slaaghwijk_net_warmtepomp_5panelen_winter.esdl`, `_zonnig.esdl` | vergelijkingsgeval: elke aardgaswoning een warmtepomp en elke woning 5 zonnepanelen (gemaakt met `voeg_toe.py`) |
| scenario's met zon, warmtepomp of voor ESSIM | niet in de repo: maak ze met `gereedschap/voeg_toe.py` |
| `esdl/*.electrical.json` | impedanties en nominale spanning die niet in ESDL passen |
| `cgmes/` | het net als CGMES 3.0 op het piekkwartier van de winterweek, nog met de verdeling van vóór 2 december 2026 |
| `net.json` | stations, kabellengtes en routes als JSON |
| `woningen.csv` | BAG-woningen met oppervlak, bouwjaar, hun trafo en het toegekende jaarverbruik |
| `verdeling.csv` | per trafo: woningen, woningen op gas, piek van woningen en niet-woningen ([docs/verdeling.md](../../docs/verdeling.md)) |
| `controle.md` | de 23 controles op deze casus, uitgevoerd op de verdeling van vóór 2 december 2026 |

## Rekenen

```bash
python3 gereedschap/reken.py casussen/slaaghwijk/esdl/slaaghwijk_net_winter.esdl --naam mijn_tafel
python3 gereedschap/reken.py casussen/slaaghwijk/esdl/slaaghwijk_net_zonnig.esdl --naam mijn_tafel
python3 gereedschap/voeg_toe.py casussen/slaaghwijk/esdl/slaaghwijk_net_zonnig.esdl werk/slaaghwijk_zon.esdl --trafo alle --zon-kwp 1000
python3 gereedschap/reken.py werk/slaaghwijk_zon.esdl --naam mijn_tafel_zon
```

Wat gemeten, berekend of aangenomen is: [docs/data.md](../../docs/data.md).

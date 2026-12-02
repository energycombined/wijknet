# Slaaghwijk

Buurt BU05460800 in Leiden. Casus 3 van 6 aan OS Leiden Noord.

![Kaart van Slaaghwijk](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 17, samen 4.850 kVA |
| Trafopieken volgens Liander samen | 2.312 kW |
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
| winter | nu | 2.19 | 0.66 | 78% | 0 van 17 | 0.980 tot 1.000 |
| winter | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 3.03 | 0.52 | 96% | 0 van 17 | 0.975 tot 1.000 |
| winter | laadpalen bij 10% van de woningen | 3.03 | 0.74 | 94% | 0 van 17 | 0.975 tot 1.000 |
| zonnig | nu | 1.49 | 0.57 | 61% | 0 van 17 | 0.985 tot 1.000 |
| zonnig | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 1.61 | -1.46 | 76% | 0 van 17 | 0.986 tot 1.010 |
| zonnig | laadpalen bij 10% van de woningen | 2.32 | 0.66 | 74% | 0 van 17 | 0.981 tot 1.000 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

## Trafo's

| Id | Capaciteit kVA | Trafopiek Liander kW | Piek als % | Woningen | Waarvan op gas | Piek woningen kW | Piek niet-woningen kW | Piek in de winterweek kW |
|---|---|---|---|---|---|---|---|---|
| S01 | 250 | 60 | 24% | 85 | 33 | 80 | 0 | 80 |
| S02 | 250 | 162 | 65% | 125 | 49 | 112 | 63 | 162 |
| S03 | 400 | 158 | 40% | 183 | 71 | 130 | 35 | 158 |
| S04 | 250 | 150 | 60% | 144 | 56 | 94 | 70 | 150 |
| S05 | 250 | 127 | 51% | 78 | 30 | 49 | 88 | 119 |
| S06 | 250 | 131 | 52% | 1 | 0 | 1 | 131 | 115 |
| S07 | 400 | 346 | 86% | 0 | 0 | 0 | 346 | 303 |
| S08 | 250 | 45 | 18% | 0 | 0 | 0 | 45 | 39 |
| S09 | 400 | 189 | 47% | 0 | 0 | 0 | 189 | 166 |
| S10 | 250 | 95 | 38% | 73 | 28 | 47 | 56 | 92 |
| S11 | 250 | 104 | 42% | 133 | 52 | 85 | 24 | 104 |
| S12 | 250 | 70 | 28% | 35 | 14 | 22 | 52 | 65 |
| S13 | 400 | 157 | 39% | 185 | 72 | 116 | 52 | 157 |
| S14 | 250 | 143 | 57% | 112 | 44 | 72 | 84 | 139 |
| S15 | 250 | 108 | 43% | 96 | 37 | 61 | 57 | 107 |
| S16 | 250 | 151 | 60% | 114 | 44 | 78 | 86 | 147 |
| S17 | 250 | 116 | 46% | 130 | 51 | 89 | 34 | 116 |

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

# Marewijk

Buurt BU05460101 in Leiden. Casus 4 van 6 aan OS Leiden Noord.

![Kaart van Marewijk](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 14, samen 5.080 kVA |
| Trafopieken volgens Liander samen | 2.011 kW |
| Ring | 6,1 km, 15 kabelstukken, netopening na stuk 6 |
| Woningen in de casus | 1.024 van de 1.477 in de buurt |
| Aardgas en stadsverwarming (CBS) | 96% van de woningen heeft aardgas, 0% stadsverwarming |
| Verbruik per woning (CBS) | 2.020 kWh stroom en 810 m³ gas per jaar |
| Woningen als deel van het buurtverbruik | 45%; de rest is niet-woningen |
| Buiten de casus | 453 woningen hangen via de kabel aan een station zonder open meetdata |
| Kabel van woning tot trafo | mediaan 99 m, 95% onder 192 m |

## Uitkomst zoals de buurt nu is, en twee vergelijkingsgevallen

Loadflow per kwartier met `gereedschap/reken.py`. Winterweek 5 tot en met 11 januari 2026 en de zonnigste week van het profieljaar, 20 tot en met 26 april 2026.

| Week | Scenario | Ring hoogste MW | Ring laagste MW | Hoogste trafo | Trafo's boven 100% | Spanning pu |
|---|---|---|---|---|---|---|
| winter | nu | 1.85 | 0.52 | 60% | 0 van 14 | 0.985 tot 1.000 |
| winter | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 3.18 | 0.92 | 131% | 4 van 14 | 0.970 tot 1.000 |
| winter | laadpalen bij 10% van de woningen | 2.33 | 0.58 | 75% | 0 van 14 | 0.982 tot 1.000 |
| zonnig | nu | 1.44 | 0.43 | 50% | 0 van 14 | 0.988 tot 1.000 |
| zonnig | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 1.43 | -0.59 | 99% | 0 van 14 | 0.988 tot 1.008 |
| zonnig | laadpalen bij 10% van de woningen | 1.95 | 0.49 | 63% | 0 van 14 | 0.985 tot 1.000 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

## Trafo's

| Id | Capaciteit kVA | Trafopiek Liander kW | Piek als % | Woningen | Waarvan op gas | Piek woningen kW | Piek niet-woningen kW | Piek in de winterweek kW |
|---|---|---|---|---|---|---|---|---|
| S01 | 400 | 147 | 37% | 268 | 257 | 140 | 8 | 147 |
| S02 | 400 | 145 | 36% | 0 | 0 | 0 | 145 | 128 |
| S03 | 400 | 146 | 36% | 208 | 200 | 110 | 44 | 146 |
| S04 | 400 | 151 | 38% | 143 | 137 | 90 | 74 | 151 |
| S05 | 250 | 91 | 36% | 0 | 0 | 0 | 91 | 81 |
| S06 | 250 | 77 | 31% | 134 | 129 | 75 | 2 | 77 |
| S07 | 250 | 74 | 30% | 156 | 150 | 95 | 0 | 95 |
| S08 | 630 | 222 | 35% | 0 | 0 | 0 | 222 | 197 |
| S09 | 250 | 151 | 60% | 0 | 0 | 0 | 151 | 134 |
| S10 | 250 | 165 | 66% | 0 | 0 | 0 | 165 | 146 |
| S11 | 400 | 115 | 29% | 18 | 17 | 12 | 110 | 105 |
| S12 | 400 | 204 | 51% | 41 | 39 | 28 | 191 | 190 |
| S13 | 400 | 206 | 52% | 15 | 14 | 9 | 202 | 184 |
| S14 | 400 | 117 | 29% | 41 | 39 | 22 | 107 | 112 |

## Bestanden

| Bestand | Wat |
|---|---|
| `esdl/marewijk_net_winter.esdl`, `_net_zonnig.esdl` | het net met per trafo de woningen en de niet-woningen als twee vragen. **Begin hier.** Met per wijktrafo het gasverbruik en een eigen profiel per poort (te openen in de MapEditor) |
| `esdl/marewijk_huishoudens_verbruik_winter.esdl`, `_zonnig.esdl` | elke woning apart, alleen verbruik: geen zon, geen warmtepomp |
| `esdl/marewijk_net_warmtepomp_5panelen_winter.esdl`, `_zonnig.esdl` | vergelijkingsgeval: elke aardgaswoning een warmtepomp en elke woning 5 zonnepanelen (gemaakt met `voeg_toe.py`) |
| scenario's met zon, warmtepomp of voor ESSIM | niet in de repo: maak ze met `gereedschap/voeg_toe.py` |
| `esdl/*.electrical.json` | impedanties en nominale spanning die niet in ESDL passen |
| `cgmes/` | het net als CGMES 3.0 op het piekkwartier van de winterweek, nog met de verdeling van vóór 2 december 2026 |
| `net.json` | stations, kabellengtes en routes als JSON |
| `woningen.csv` | BAG-woningen met oppervlak, bouwjaar, hun trafo en het toegekende jaarverbruik |
| `verdeling.csv` | per trafo: woningen, woningen op gas, piek van woningen en niet-woningen ([docs/verdeling.md](../../docs/verdeling.md)) |
| `controle.md` | de 23 controles op deze casus, uitgevoerd op de verdeling van vóór 2 december 2026 |

## Rekenen

```bash
python3 gereedschap/reken.py casussen/marewijk/esdl/marewijk_net_winter.esdl --naam mijn_tafel
python3 gereedschap/reken.py casussen/marewijk/esdl/marewijk_net_zonnig.esdl --naam mijn_tafel
python3 gereedschap/voeg_toe.py casussen/marewijk/esdl/marewijk_net_zonnig.esdl werk/marewijk_zon.esdl --trafo alle --zon-kwp 1000
python3 gereedschap/reken.py werk/marewijk_zon.esdl --naam mijn_tafel_zon
```

Wat gemeten, berekend of aangenomen is: [docs/data.md](../../docs/data.md).

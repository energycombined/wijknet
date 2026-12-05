# Noorderkwartier

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../../DISCLAIMER.md).

Buurt BU05460301 in Leiden. Casus 1 van 6 aan OS Leiden Noord.

![Kaart van Noorderkwartier](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 16, samen 6.450 kVA |
| Trafopieken samen | 2.112 kW in deze verdeling; Liander geeft 2.585 kW op (alleen als toets, 6 van 16 trafo's binnen 30%) |
| Ring | 9,9 km, 17 kabelstukken, netopening na stuk 12 |
| Woningen in de casus | 2.678 van de 2.889 in de buurt |
| Aardgas en stadsverwarming (CBS) | 81% van de woningen heeft aardgas, 17% stadsverwarming |
| Verbruik per woning (CBS) | 1.980 kWh stroom en 620 m³ gas per jaar |
| Woningen als deel van het buurtverbruik | 63%; de rest is niet-woningen |
| Buiten de casus | 211 woningen hangen via de kabel aan een station zonder open meetdata |
| Kabel van woning tot trafo | mediaan 153 m, 95% onder 291 m |

## Uitkomst zoals de buurt nu is, en twee vergelijkingsgevallen

Loadflow per kwartier met `gereedschap/reken.py`. Winterweek 5 tot en met 11 januari 2026 en de zonnigste week van het profieljaar, 20 tot en met 26 april 2026.

| Week | Scenario | Ring hoogste MW | Ring laagste MW | Hoogste trafo | Trafo's boven 100% | Spanning pu |
|---|---|---|---|---|---|---|
| winter | nu | 2.08 | 0.64 | 64% | 0 van 16 | 0.983 tot 1.000 |
| winter | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 4.95 | 0.09 | 164% | 5 van 16 | 0.954 tot 1.000 |
| winter | laadpalen bij 10% van de woningen | 3.51 | 0.78 | 114% | 1 van 16 | 0.969 tot 1.000 |
| zonnig | nu | 1.24 | 0.49 | 38% | 0 van 16 | 0.990 tot 1.000 |
| zonnig | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 1.72 | -3.77 | 131% | 4 van 16 | 0.986 tot 1.016 |
| zonnig | laadpalen bij 10% van de woningen | 2.78 | 0.63 | 92% | 0 van 16 | 0.975 tot 1.000 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

## Trafo's

| Id | Capaciteit kVA | Woningen | Waarvan op gas | Piek woningen kW | Piek niet-woningen kW | Jaarpiek kW | Jaarpiek als % | Piek in de winterweek kW | Toets: piek Liander kW |
|---|---|---|---|---|---|---|---|---|---|
| S01 | 400 | 272 | 220 | 142 | 9 | 149 | 38% | 149 | 271 |
| S02 | 250 | 86 | 70 | 46 | 1 | 47 | 19% | 47 | 101 |
| S03 | 630 | 291 | 236 | 173 | 17 | 186 | 30% | 186 | 255 |
| S04 | 630 | 136 | 110 | 107 | 28 | 130 | 21% | 130 | 146 |
| S05 | 250 | 93 | 75 | 56 | 0 | 56 | 23% | 56 | 106 |
| S06 | 250 | 164 | 133 | 78 | 43 | 113 | 46% | 113 | 185 |
| S07 | 250 | 225 | 182 | 124 | 37 | 154 | 63% | 154 | 135 |
| S08 | 400 | 194 | 157 | 112 | 30 | 137 | 35% | 137 | 131 |
| S09 | 400 | 201 | 163 | 111 | 4 | 114 | 29% | 114 | 175 |
| S10 | 630 | 142 | 115 | 68 | 0 | 68 | 11% | 68 | 129 |
| S11 | 630 | 147 | 119 | 92 | 258 | 341 | 55% | 309 | 185 |
| S12 | 200 | 69 | 56 | 34 | 23 | 54 | 27% | 53 | 65 |
| S13 | 250 | 183 | 148 | 89 | 59 | 138 | 56% | 138 | 152 |
| S14 | 250 | 172 | 139 | 103 | 12 | 113 | 46% | 113 | 197 |
| S15 | 400 | 75 | 61 | 36 | 63 | 94 | 24% | 88 | 240 |
| S16 | 630 | 228 | 185 | 138 | 93 | 217 | 35% | 215 | 112 |

## Bestanden

| Bestand | Wat |
|---|---|
| `esdl/noorderkwartier_net_winter.esdl`, `_net_zonnig.esdl` | het net met per trafo de woningen en de niet-woningen als twee vragen. **Begin hier.** Met per wijktrafo het gasverbruik en een eigen profiel per poort (te openen in de MapEditor) |
| `esdl/noorderkwartier_huishoudens_verbruik_winter.esdl`, `_zonnig.esdl` | elke woning apart, alleen verbruik: geen zon, geen warmtepomp |
| `esdl/noorderkwartier_net_warmtepomp_5panelen_winter.esdl`, `_zonnig.esdl` | vergelijkingsgeval: elke aardgaswoning een warmtepomp en elke woning 5 zonnepanelen (gemaakt met `voeg_toe.py`) |
| scenario's met zon, warmtepomp of voor ESSIM | niet in de repo: maak ze met `gereedschap/voeg_toe.py` |
| `esdl/*.electrical.json` | impedanties en nominale spanning die niet in ESDL passen |
| `cgmes/` | het net als CGMES 3.0 op het piekkwartier van de winterweek, nog met de verdeling van vóór 2 december 2026 |
| `net.json` | stations, kabellengtes en routes als JSON |
| `woningen.csv` | BAG-woningen met oppervlak, bouwjaar, hun trafo en het toegekende jaarverbruik |
| `verdeling.csv` | per trafo: woningen, woningen op gas, piek van woningen en niet-woningen ([docs/verdeling.md](../../docs/verdeling.md)) |
| `controle.md` | de 23 controles op deze casus, uitgevoerd op de verdeling van vóór 2 december 2026 |

## Rekenen

```bash
python3 gereedschap/reken.py casussen/noorderkwartier/esdl/noorderkwartier_net_winter.esdl --naam mijn_tafel
python3 gereedschap/reken.py casussen/noorderkwartier/esdl/noorderkwartier_net_zonnig.esdl --naam mijn_tafel
python3 gereedschap/voeg_toe.py casussen/noorderkwartier/esdl/noorderkwartier_net_zonnig.esdl werk/noorderkwartier_zon.esdl --trafo alle --zon-kwp 1000
python3 gereedschap/reken.py werk/noorderkwartier_zon.esdl --naam mijn_tafel_zon
```

Wat gemeten, berekend of aangenomen is: [docs/data.md](../../docs/data.md).

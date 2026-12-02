# Noorderkwartier

Buurt BU05460301 in Leiden. Casus 1 van 6 aan OS Leiden Noord.

![Kaart van Noorderkwartier](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 16, samen 6.450 kVA |
| Trafopieken volgens Liander samen | 2.585 kW |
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
| winter | nu | 2.55 | 0.80 | 79% | 0 van 16 | 0.981 tot 1.000 |
| winter | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 5.42 | 0.45 | 155% | 5 van 16 | 0.955 tot 1.000 |
| winter | laadpalen bij 10% van de woningen | 3.93 | 0.95 | 114% | 5 van 16 | 0.969 tot 1.000 |
| zonnig | nu | 1.53 | 0.62 | 48% | 0 van 16 | 0.988 tot 1.000 |
| zonnig | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 2.04 | -3.54 | 135% | 2 van 16 | 0.985 tot 1.017 |
| zonnig | laadpalen bij 10% van de woningen | 3.04 | 0.77 | 87% | 0 van 16 | 0.976 tot 1.000 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

## Trafo's

| Id | Capaciteit kVA | Trafopiek Liander kW | Piek als % | Woningen | Waarvan op gas | Piek woningen kW | Piek niet-woningen kW | Piek in de winterweek kW |
|---|---|---|---|---|---|---|---|---|
| S01 | 400 | 271 | 68% | 272 | 220 | 142 | 143 | 262 |
| S02 | 250 | 101 | 40% | 86 | 70 | 46 | 60 | 96 |
| S03 | 630 | 255 | 40% | 291 | 236 | 173 | 99 | 255 |
| S04 | 630 | 146 | 23% | 136 | 110 | 107 | 47 | 146 |
| S05 | 250 | 106 | 42% | 93 | 75 | 56 | 56 | 102 |
| S06 | 250 | 185 | 74% | 164 | 133 | 78 | 115 | 174 |
| S07 | 250 | 135 | 54% | 225 | 182 | 124 | 14 | 135 |
| S08 | 400 | 131 | 33% | 194 | 157 | 112 | 23 | 131 |
| S09 | 400 | 175 | 44% | 201 | 163 | 111 | 75 | 174 |
| S10 | 630 | 129 | 20% | 142 | 115 | 68 | 68 | 124 |
| S11 | 630 | 185 | 29% | 147 | 119 | 92 | 102 | 177 |
| S12 | 200 | 65 | 32% | 69 | 56 | 34 | 34 | 63 |
| S13 | 250 | 152 | 61% | 183 | 148 | 89 | 72 | 149 |
| S14 | 250 | 197 | 79% | 172 | 139 | 103 | 104 | 190 |
| S15 | 400 | 240 | 60% | 75 | 61 | 36 | 208 | 210 |
| S16 | 630 | 112 | 18% | 228 | 185 | 138 | 0 | 138 |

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

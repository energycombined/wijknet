# De Camp

Buurt BU05460100 in Leiden. Casus 5 van 6 aan OS Leiden Noord.

![Kaart van De Camp](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 12, samen 4.430 kVA |
| Trafopieken volgens Liander samen | 1.889 kW |
| Ring | 8,9 km, 13 kabelstukken, netopening na stuk 9 |
| Woningen in de casus | 487 van de 622 in de buurt |
| Aardgas en stadsverwarming (CBS) | 95% van de woningen heeft aardgas, 0% stadsverwarming |
| Verbruik per woning (CBS) | 2.000 kWh stroom en 790 m³ gas per jaar |
| Woningen als deel van het buurtverbruik | 22%; de rest is niet-woningen |
| Buiten de casus | 135 woningen hangen via de kabel aan een station zonder open meetdata |
| Kabel van woning tot trafo | mediaan 88 m, 95% onder 160 m |

## Uitkomst zoals de buurt nu is, en twee vergelijkingsgevallen

Loadflow per kwartier met `gereedschap/reken.py`. Winterweek 5 tot en met 11 januari 2026 en de zonnigste week van het profieljaar, 20 tot en met 26 april 2026.

| Week | Scenario | Ring hoogste MW | Ring laagste MW | Hoogste trafo | Trafo's boven 100% | Spanning pu |
|---|---|---|---|---|---|---|
| winter | nu | 1.71 | 0.48 | 58% | 0 van 12 | 0.985 tot 1.000 |
| winter | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 2.24 | 0.69 | 94% | 0 van 12 | 0.976 tot 1.000 |
| winter | laadpalen bij 10% van de woningen | 1.91 | 0.50 | 73% | 0 van 12 | 0.982 tot 1.000 |
| zonnig | nu | 1.33 | 0.40 | 44% | 0 van 12 | 0.989 tot 1.000 |
| zonnig | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 1.28 | 0.26 | 46% | 0 van 12 | 0.989 tot 1.000 |
| zonnig | laadpalen bij 10% van de woningen | 1.59 | 0.42 | 62% | 0 van 12 | 0.985 tot 1.000 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

## Trafo's

| Id | Capaciteit kVA | Trafopiek Liander kW | Piek als % | Woningen | Waarvan op gas | Piek woningen kW | Piek niet-woningen kW | Piek in de winterweek kW |
|---|---|---|---|---|---|---|---|---|
| S01 | 250 | 122 | 49% | 73 | 69 | 47 | 95 | 122 |
| S02 | 400 | 240 | 60% | 123 | 117 | 53 | 216 | 226 |
| S03 | 630 | 182 | 29% | 38 | 36 | 18 | 174 | 162 |
| S04 | 400 | 223 | 56% | 106 | 101 | 49 | 200 | 210 |
| S05 | 400 | 75 | 19% | 0 | 0 | 0 | 75 | 64 |
| S06 | 250 | 94 | 38% | 53 | 50 | 40 | 69 | 94 |
| S07 | 400 | 175 | 44% | 94 | 89 | 52 | 151 | 173 |
| S08 | 400 | 243 | 61% | 0 | 0 | 0 | 243 | 208 |
| S09 | 400 | 193 | 48% | 0 | 0 | 0 | 193 | 166 |
| S10 | 250 | 108 | 43% | 0 | 0 | 0 | 108 | 93 |
| S11 | 250 | 112 | 45% | 0 | 0 | 0 | 112 | 96 |
| S12 | 400 | 122 | 30% | 0 | 0 | 0 | 122 | 105 |

## Bestanden

| Bestand | Wat |
|---|---|
| `esdl/de_camp_net_winter.esdl`, `_net_zonnig.esdl` | het net met per trafo de woningen en de niet-woningen als twee vragen. **Begin hier.** Met per wijktrafo het gasverbruik en een eigen profiel per poort (te openen in de MapEditor) |
| `esdl/de_camp_huishoudens_verbruik_winter.esdl`, `_zonnig.esdl` | elke woning apart, alleen verbruik: geen zon, geen warmtepomp |
| `esdl/de_camp_net_warmtepomp_5panelen_winter.esdl`, `_zonnig.esdl` | vergelijkingsgeval: elke aardgaswoning een warmtepomp en elke woning 5 zonnepanelen (gemaakt met `voeg_toe.py`) |
| scenario's met zon, warmtepomp of voor ESSIM | niet in de repo: maak ze met `gereedschap/voeg_toe.py` |
| `esdl/*.electrical.json` | impedanties en nominale spanning die niet in ESDL passen |
| `cgmes/` | het net als CGMES 3.0 op het piekkwartier van de winterweek, nog met de verdeling van vóór 2 december 2026 |
| `net.json` | stations, kabellengtes en routes als JSON |
| `woningen.csv` | BAG-woningen met oppervlak, bouwjaar, hun trafo en het toegekende jaarverbruik |
| `verdeling.csv` | per trafo: woningen, woningen op gas, piek van woningen en niet-woningen ([docs/verdeling.md](../../docs/verdeling.md)) |
| `controle.md` | de 23 controles op deze casus, uitgevoerd op de verdeling van vóór 2 december 2026 |

## Rekenen

```bash
python3 gereedschap/reken.py casussen/de_camp/esdl/de_camp_net_winter.esdl --naam mijn_tafel
python3 gereedschap/reken.py casussen/de_camp/esdl/de_camp_net_zonnig.esdl --naam mijn_tafel
python3 gereedschap/voeg_toe.py casussen/de_camp/esdl/de_camp_net_zonnig.esdl werk/de_camp_zon.esdl --trafo alle --zon-kwp 1000
python3 gereedschap/reken.py werk/de_camp_zon.esdl --naam mijn_tafel_zon
```

Wat gemeten, berekend of aangenomen is: [docs/data.md](../../docs/data.md).

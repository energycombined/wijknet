# De Camp

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../../DISCLAIMER.md).

Buurt BU05460100 in Leiden. Casus 5 van 6 aan OS Leiden Noord.

![Kaart van De Camp](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 12, samen 4.430 kVA |
| Trafopieken samen | 948 kW in deze verdeling; Liander geeft 1.889 kW op (alleen als toets, 2 van 12 trafo's binnen 30%) |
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
| winter | nu | 0.90 | 0.26 | 65% | 0 van 12 | 0.985 tot 1.000 |
| winter | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 1.44 | 0.46 | 92% | 0 van 12 | 0.978 tot 1.000 |
| winter | laadpalen bij 10% van de woningen | 1.13 | 0.28 | 76% | 0 van 12 | 0.982 tot 1.000 |
| zonnig | nu | 0.67 | 0.21 | 50% | 0 van 12 | 0.989 tot 1.000 |
| zonnig | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 0.70 | -0.25 | 49% | 0 van 12 | 0.989 tot 1.002 |
| zonnig | laadpalen bij 10% van de woningen | 0.95 | 0.24 | 64% | 0 van 12 | 0.985 tot 1.000 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

## Trafo's

| Id | Capaciteit kVA | Woningen | Waarvan op gas | Piek woningen kW | Piek niet-woningen kW | Jaarpiek kW | Jaarpiek als % | Piek in de winterweek kW | Toets: piek Liander kW |
|---|---|---|---|---|---|---|---|---|---|
| S01 | 250 | 73 | 69 | 47 | 70 | 102 | 41% | 102 | 122 |
| S02 | 400 | 123 | 117 | 53 | 68 | 105 | 27% | 105 | 240 |
| S03 | 630 | 38 | 36 | 18 | 68 | 76 | 12% | 72 | 182 |
| S04 | 400 | 106 | 101 | 49 | 126 | 149 | 38% | 149 | 223 |
| S05 | 400 | 0 | 0 | 0 | 113 | 113 | 29% | 97 | 75 |
| S06 | 250 | 53 | 50 | 40 | 56 | 83 | 34% | 83 | 94 |
| S07 | 400 | 94 | 89 | 52 | 249 | 273 | 70% | 253 | 175 |
| S08 | 400 | 0 | 0 | 0 | 0 | 0 | 0% | 0 | 243 |
| S09 | 400 | 0 | 0 | 0 | 0 | 0 | 0% | 0 | 193 |
| S10 | 250 | 0 | 0 | 0 | 0 | 0 | 0% | 0 | 108 |
| S11 | 250 | 0 | 0 | 0 | 0 | 0 | 0% | 0 | 112 |
| S12 | 400 | 0 | 0 | 0 | 46 | 46 | 12% | 39 | 122 |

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

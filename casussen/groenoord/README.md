# Groenoord

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../../DISCLAIMER.md).

Buurt BU05460300 in Leiden. Casus 2 van 6 aan OS Leiden Noord.

![Kaart van Groenoord](kaart.png)

## In het kort

| | |
|---|---|
| Wijktrafo's | 5, samen 2.390 kVA |
| Trafopieken samen | 651 kW in deze verdeling; Liander geeft 880 kW op (alleen als toets, 3 van 5 trafo's binnen 30%) |
| Ring | 4,6 km, 6 kabelstukken, netopening na stuk 3 |
| Woningen in de casus | 463 van de 1.492 in de buurt |
| Aardgas en stadsverwarming (CBS) | 44% van de woningen heeft aardgas, 50% stadsverwarming |
| Verbruik per woning (CBS) | 2.170 kWh stroom en 350 m³ gas per jaar |
| Woningen als deel van het buurtverbruik | 56%; de rest is niet-woningen |
| Buiten de casus | 1.029 woningen hangen via de kabel aan een station zonder open meetdata |
| Kabel van woning tot trafo | mediaan 258 m, 95% onder 386 m |

## Uitkomst zoals de buurt nu is, en twee vergelijkingsgevallen

Loadflow per kwartier met `gereedschap/reken.py`. Winterweek 5 tot en met 11 januari 2026 en de zonnigste week van het profieljaar, 20 tot en met 26 april 2026.

| Week | Scenario | Ring hoogste MW | Ring laagste MW | Hoogste trafo | Trafo's boven 100% | Spanning pu |
|---|---|---|---|---|---|---|
| winter | nu | 0.65 | 0.23 | 79% | 0 van 5 | 0.985 tot 1.000 |
| winter | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 0.92 | 0.09 | 107% | 1 van 5 | 0.979 tot 1.000 |
| winter | laadpalen bij 10% van de woningen | 0.88 | 0.26 | 102% | 1 van 5 | 0.980 tot 1.000 |
| zonnig | nu | 0.38 | 0.17 | 46% | 0 van 5 | 0.991 tot 1.000 |
| zonnig | elke aardgaswoning een warmtepomp, elke woning 5 panelen | 0.43 | -0.57 | 62% | 0 van 5 | 0.990 tot 1.005 |
| zonnig | laadpalen bij 10% van de woningen | 0.62 | 0.19 | 70% | 0 van 5 | 0.987 tot 1.000 |

Een negatieve waarde voor de ring is teruglevering naar het onderstation.

## Trafo's

| Id | Capaciteit kVA | Woningen | Waarvan op gas | Piek woningen kW | Piek niet-woningen kW | Jaarpiek kW | Jaarpiek als % | Piek in de winterweek kW | Toets: piek Liander kW |
|---|---|---|---|---|---|---|---|---|---|
| S01 | 630 | 100 | 44 | 76 | 49 | 124 | 20% | 124 | 162 |
| S02 | 250 | 116 | 51 | 54 | 137 | 191 | 78% | 191 | 120 |
| S03 | 630 | 8 | 4 | 8 | 38 | 45 | 7% | 45 | 241 |
| S04 | 250 | 111 | 49 | 75 | 33 | 107 | 44% | 107 | 96 |
| S05 | 630 | 128 | 56 | 83 | 102 | 183 | 30% | 183 | 261 |

## Bestanden

| Bestand | Wat |
|---|---|
| `esdl/groenoord_net_winter.esdl`, `_net_zonnig.esdl` | het net met per trafo de woningen en de niet-woningen als twee vragen. **Begin hier.** Met per wijktrafo het gasverbruik en een eigen profiel per poort (te openen in de MapEditor) |
| `esdl/groenoord_huishoudens_verbruik_winter.esdl`, `_zonnig.esdl` | elke woning apart, alleen verbruik: geen zon, geen warmtepomp |
| `esdl/groenoord_net_warmtepomp_5panelen_winter.esdl`, `_zonnig.esdl` | vergelijkingsgeval: elke aardgaswoning een warmtepomp en elke woning 5 zonnepanelen (gemaakt met `voeg_toe.py`) |
| scenario's met zon, warmtepomp of voor ESSIM | niet in de repo: maak ze met `gereedschap/voeg_toe.py` |
| `esdl/*.electrical.json` | impedanties en nominale spanning die niet in ESDL passen |
| `cgmes/` | het net als CGMES 3.0 op het piekkwartier van de winterweek, nog met de verdeling van vóór 2 december 2026 |
| `net.json` | stations, kabellengtes en routes als JSON |
| `woningen.csv` | BAG-woningen met oppervlak, bouwjaar, hun trafo en het toegekende jaarverbruik |
| `verdeling.csv` | per trafo: woningen, woningen op gas, piek van woningen en niet-woningen ([docs/verdeling.md](../../docs/verdeling.md)) |
| `controle.md` | de 23 controles op deze casus, uitgevoerd op de verdeling van vóór 2 december 2026 |

## Rekenen

```bash
python3 gereedschap/reken.py casussen/groenoord/esdl/groenoord_net_winter.esdl --naam mijn_tafel
python3 gereedschap/reken.py casussen/groenoord/esdl/groenoord_net_zonnig.esdl --naam mijn_tafel
python3 gereedschap/voeg_toe.py casussen/groenoord/esdl/groenoord_net_zonnig.esdl werk/groenoord_zon.esdl --trafo alle --zon-kwp 1000
python3 gereedschap/reken.py werk/groenoord_zon.esdl --naam mijn_tafel_zon
```

Wat gemeten, berekend of aangenomen is: [docs/data.md](../../docs/data.md).

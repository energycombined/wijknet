# Twee vergelijkingsgevallen, vooraf doorgerekend

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../DISCLAIMER.md).

Aantal wijktrafo's boven 100% in de week, met tussen haakjes de zwaarst belaste trafo. Doorgerekend met `gereedschap/reken.py` op de net-bestanden.

| Buurt | trafo's | winter: nu | winter: WP + 5 panelen | winter: 10% laadpalen | zonnig: nu | zonnig: WP + 5 panelen | zonnig: 10% laadpalen |
|---|---|---|---|---|---|---|---|
| Noorderkwartier | 16 | 0 (64%) | 5 (164%) | 1 (114%) | 0 (38%) | 4 (131%) | 0 (92%) |
| Groenoord | 5 | 0 (79%) | 1 (107%) | 1 (102%) | 0 (46%) | 0 (62%) | 0 (70%) |
| Slaaghwijk | 17 | 1 (102%) | 1 (102%) | 1 (102%) | 0 (79%) | 0 (83%) | 0 (79%) |
| Marewijk | 14 | 0 (53%) | 4 (131%) | 0 (79%) | 0 (43%) | 0 (99%) | 0 (65%) |
| De Camp | 12 | 0 (65%) | 0 (92%) | 0 (76%) | 0 (50%) | 0 (49%) | 0 (64%) |
| Stationskwartier | 24 | 2 (118%) | 4 (143%) | 3 (126%) | 0 (92%) | 1 (124%) | 0 (94%) |
| **Samen** | 88 | 3 trafo's vol, onderstation 3,9 tot 10,1 MW | 15 trafo's vol, onderstation 4,1 tot 16,7 MW | 6 trafo's vol, onderstation 4,3 tot 13,8 MW | 0 trafo's vol, onderstation 3,0 tot 6,8 MW | 5 trafo's vol, onderstation -8,1 tot 7,3 MW | 0 trafo's vol, onderstation 3,4 tot 10,8 MW |

## Elke aardgaswoning een warmtepomp, elke woning 5 zonnepanelen

Staat klaar als `casussen/<buurt>/esdl/<buurt>_net_warmtepomp_5panelen_<week>.esdl`. Gemaakt met:

```bash
python3 gereedschap/voeg_toe.py casussen/<buurt>/esdl/<buurt>_net_<week>.esdl <uit>.esdl --trafo alle --warmtepompen <woningen op gas> --zon-kwp <woningen x 5 x 0,445>
```

Woningen met stadsverwarming krijgen geen warmtepomp (`docs/verdeling.md`). Het bord toont dit geval als stippellijn.

## Laadpalen bij 10% van de huishoudens

Niet als bestand in de repo; zelf maken met `--trafo alle --laadpalen <0,1 x woningen>` (11 kW per paal).

Het rekent overal door: alle kwartieren convergeren. Drie trafo's zijn in deze verdeling ook zonder laadpalen al vol (één in Slaaghwijk, twee in Stationskwartier); dat komt door niet-woningen die wij aan die trafo toewijzen en is dus onzeker.

Let op de aanname: het laadprofiel in `voeg_toe.py` is een grove eigen schatting (tussen 18 en 21 uur laadt ongeveer de helft van de palen tegelijk op vol vermogen, 's nachts 5%). Er zit geen gemeten laadgedrag en geen slim laden in. Met slim laden of een andere gelijktijdigheid verandert de uitkomst sterk; geef een eigen profiel mee met `--vraag-csv` als je dat wilt onderzoeken.

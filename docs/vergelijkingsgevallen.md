# Twee vergelijkingsgevallen, vooraf doorgerekend

Aantal wijktrafo's boven 100% in de week, met tussen haakjes de zwaarst belaste trafo. Doorgerekend met `gereedschap/reken.py` op de net-bestanden.

| Buurt | trafo's | winter: nu | winter: WP + 5 panelen | winter: 10% laadpalen | zonnig: nu | zonnig: WP + 5 panelen | zonnig: 10% laadpalen |
|---|---|---|---|---|---|---|---|
| Noorderkwartier | 16 | 0 (79%) | 5 (155%) | 5 (114%) | 0 (48%) | 2 (135%) | 0 (87%) |
| Groenoord | 5 | 0 (49%) | 0 (77%) | 0 (74%) | 0 (29%) | 0 (64%) | 0 (55%) |
| Slaaghwijk | 17 | 0 (78%) | 0 (96%) | 0 (94%) | 0 (61%) | 0 (76%) | 0 (74%) |
| Marewijk | 14 | 0 (60%) | 4 (131%) | 0 (75%) | 0 (50%) | 0 (99%) | 0 (63%) |
| De Camp | 12 | 0 (58%) | 0 (94%) | 0 (73%) | 0 (44%) | 0 (46%) | 0 (62%) |
| Stationskwartier | 24 | 1 (114%) | 2 (122%) | 1 (115%) | 0 (91%) | 1 (134%) | 0 (92%) |
| **Samen** | 88 | 1 trafo's vol, onderstation 4,6 tot 12,4 MW | 11 trafo's vol, onderstation 6,2 tot 19,0 MW | 6 trafo's vol, onderstation 5,1 tot 16,0 MW | 0 trafo's vol, onderstation 3,7 tot 8,5 MW | 3 trafo's vol, onderstation -6,6 tot 8,7 MW | 0 trafo's vol, onderstation 4,1 tot 12,5 MW |

## Elke aardgaswoning een warmtepomp, elke woning 5 zonnepanelen

Staat klaar als `casussen/<buurt>/esdl/<buurt>_net_warmtepomp_5panelen_<week>.esdl`. Gemaakt met:

```bash
python3 gereedschap/voeg_toe.py casussen/<buurt>/esdl/<buurt>_net_<week>.esdl <uit>.esdl --trafo alle --warmtepompen <woningen op gas> --zon-kwp <woningen x 5 x 0,445>
```

Woningen met stadsverwarming krijgen geen warmtepomp (`docs/verdeling.md`). Het bord toont dit geval als stippellijn.

## Laadpalen bij 10% van de huishoudens

Niet als bestand in de repo; zelf maken met `--trafo alle --laadpalen <0,1 x woningen>` (11 kW per paal).

Het rekent overal door: alle kwartieren convergeren. In Noorderkwartier raken vijf trafo's vol; in Stationskwartier is één trafo ook zonder laadpalen al vol.

Let op de aanname: het laadprofiel in `voeg_toe.py` is een grove eigen schatting (tussen 18 en 21 uur laadt ongeveer de helft van de palen tegelijk op vol vermogen, 's nachts 5%). Er zit geen gemeten laadgedrag en geen slim laden in. Met slim laden of een andere gelijktijdigheid verandert de uitkomst sterk; geef een eigen profiel mee met `--vraag-csv` als je dat wilt onderzoeken.

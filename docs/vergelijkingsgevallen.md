# Twee vergelijkingsgevallen, vooraf doorgerekend

Aantal wijktrafo's boven 100% in de week, met tussen haakjes de zwaarst belaste trafo. Doorgerekend met `gereedschap/reken.py` op de net-bestanden.

| Buurt | trafo's | winter: nu | winter: WP + 5 panelen | winter: 10% laadpalen | zonnig: nu | zonnig: WP + 5 panelen | zonnig: 10% laadpalen |
|---|---|---|---|---|---|---|---|
| Noorderkwartier | 16 | 0 (82%) | 5 (158%) | 5 (117%) | 0 (48%) | 2 (133%) | 0 (88%) |
| Groenoord | 5 | 0 (49%) | 0 (84%) | 0 (74%) | 0 (28%) | 0 (63%) | 0 (55%) |
| Slaaghwijk | 17 | 0 (89%) | 2 (102%) | 0 (94%) | 0 (58%) | 0 (72%) | 0 (74%) |
| Marewijk | 14 | 0 (68%) | 4 (145%) | 0 (76%) | 0 (49%) | 0 (90%) | 0 (66%) |
| De Camp | 12 | 0 (61%) | 3 (132%) | 0 (75%) | 0 (46%) | 0 (51%) | 0 (63%) |
| Stationskwartier | 24 | 1 (117%) | 2 (125%) | 1 (118%) | 0 (90%) | 1 (129%) | 0 (91%) |
| **Samen** | 88 | 1 trafo's vol, onderstation 4.8 tot 13.2 MW | 16 trafo's vol, onderstation 7.0 tot 20.7 MW | 6 trafo's vol, onderstation 5.2 tot 16.7 MW | 0 trafo's vol, onderstation 3.7 tot 8.9 MW | 3 trafo's vol, onderstation -6.5 tot 9.2 MW | 0 trafo's vol, onderstation 4.2 tot 12.7 MW |

## Elke woning een warmtepomp en 5 zonnepanelen

Staat klaar als `casussen/<buurt>/esdl/<buurt>_net_warmtepomp_5panelen_<week>.esdl`. Gemaakt met:

```bash
python3 gereedschap/voeg_toe.py casussen/<buurt>/esdl/<buurt>_net_<week>.esdl <uit>.esdl --trafo alle --warmtepompen <woningen> --zon-kwp <woningen x 5 x 0,445>
```

Het bord toont dit geval als stippellijn.

## Laadpalen bij 10% van de huishoudens

Niet als bestand in de repo; zelf maken met `--trafo alle --laadpalen <0,1 x woningen>` (11 kW per paal).

Het rekent overal door: alle kwartieren convergeren, de laagste spanning blijft boven 0,96 pu. Alleen in Noorderkwartier raken trafo's vol.

Let op de aanname: het laadprofiel in `voeg_toe.py` is een grove eigen schatting (tussen 18 en 21 uur laadt ongeveer de helft van de palen tegelijk op vol vermogen, 's nachts 5%). Er zit geen gemeten laadgedrag en geen slim laden in. Met slim laden of een andere gelijktijdigheid verandert de uitkomst sterk; geef een eigen profiel mee met `--vraag-csv` als je dat wilt onderzoeken.

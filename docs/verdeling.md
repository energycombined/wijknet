# Hoe het verbruik over de trafo's is verdeeld

De workshop vertrekt vanuit de energiegebiedsprofielen (EDSN): stroom en gas per buurt. Die zeggen niets over trafo's of woningen. Dit document beschrijft hoe het buurtverbruik over de wijktrafo's is verdeeld, wat daarbij een aanname is en hoe goed het klopt.

Het script is `opbouw/verdeel.py`. Per trafo staat de uitkomst in `casussen/<buurt>/verdeling.csv`.

## In drie stappen

1. **Woningen.** Elke woning uit de BAG krijgt het gemiddelde stroomverbruik per woning van zijn buurt (CBS, kerncijfers wijken en buurten 2024), verdeeld naar vloeroppervlak. De vorm over het jaar is het gemiddelde gebiedsprofiel van drie Leidse woonbuurten waar woningen ruim 70% van het verbruik zijn: Kloosterhof, Professorenwijk-West en Tuinstadwijk (`opbouw/bronnen/woonvorm_leiden.csv`).
2. **Niet-woningen.** Het buurtprofiel min alle woningen in de buurt is de vorm van de niet-woningen: winkels, kantoren, scholen en grote aansluitingen. Per trafo is die vorm zo geschaald dat de trafo over het hele jaar precies op zijn piek volgens Liander uitkomt.
3. **Gas en stadsverwarming.** Alleen het aandeel aardgaswoningen (CBS) heeft een gasprofiel en kan een warmtepomp krijgen. Het gas per woning komt van CBS, de vorm uit het buurtprofiel gas.

In een `_net_`-bestand staan per trafo daarom twee vragen: `S01-VRAAG` (de woningen) en `S01-OVERIG` (de niet-woningen).

## Per buurt

| Buurt | Woningen in de casus | kWh per woning (CBS) | Woningen als deel van het buurtverbruik | Aardgaswoningen | Stadsverwarming | Piek woningen samen (kW) | Trafopieken Liander samen (kW) | Gelijktijdige piek winterweek (kW) | Niet-woningen: som van de schaalfactoren |
|---|---|---|---|---|---|---|---|---|---|
| Noorderkwartier | 2.678 | 1980 | 63% | 81% | 17% | 1.510 | 2.585 | 2.525 | 1,50 |
| Groenoord | 463 | 2170 | 56% | 44% | 50% | 296 | 880 | 880 | 1,00 |
| Slaaghwijk | 1.494 | 2460 | 47% | 39% | 61% | 1.034 | 2.312 | 2.168 | 1,19 |
| Marewijk | 1.024 | 2020 | 45% | 96% | 0% | 581 | 2.011 | 1.837 | 1,76 |
| De Camp | 487 | 2000 | 22% | 95% | 0% | 258 | 1.889 | 1.697 | 1,57 |
| Stationskwartier | 1.604 | 1820 | 19% | 57% | 42% | 905 | 3.991 | 3.786 | 0,99 |

De laatste kolom zegt hoeveel keer de niet-woninglast van de hele buurt achter de trafo's in de casus zit. Boven 1 past het niet: Liander geeft dan meer belasting op dan het buurtprofiel aan niet-woningen bevat. Dat is zo in Noorderkwartier, Slaaghwijk, Marewijk en De Camp.

## Wat we over de bronnen weten

- **Gebiedsprofielen.** Klein- en grootverbruik zitten samen in één reeks per buurt. Grootverbruik is gemeten. Kleinverbruik is berekend: het jaarverbruik per aansluiting maal een profiel per netgebied. Onbemeten aansluitingen (openbare verlichting) zitten er niet in. Zie `docs/data.md`.
- **Trafopiek van Liander.** Volgens Liander de hoogste piekbelasting in het afgelopen jaar. De datum in het bestand is hier bijna altijd 30 juni 2025 en landelijk voor 99% een dag tussen april en juli 2025. Dat is waarschijnlijk een peildatum en niet het moment van de piek. Een definitie hebben we niet gevonden.
- **CBS.** Gemiddeld stroom- en gasverbruik per woning, aandeel aardgaswoningen en aandeel stadsverwarming per buurt. De cijfers zijn van een eerder jaar dan de profielen.

## Hoe goed klopt het

- Vier trafo's hebben volgens deze verdeling al meer woninglast dan hun piek volgens Liander (kolom `woningen_boven_liander`). Daar is de koppeling van woningen aan trafo's of het verbruik per woning te hoog.
- De trafopiek van Liander hangt nauwelijks samen met het aantal woningen achter een trafo (correlatie 0,16). Twintig trafo's hebben in onze koppeling geen woning en wel een piek van 70 tot 240 kW.
- Verdeel je het hele buurtprofiel zonder Liander, met niet-woningen naar vloeroppervlak bij de dichtstbijzijnde trafo, dan komt de som van de trafopieken op 81% van Liander en ligt bij 30 van de 88 trafo's de piek binnen 30%. Daarom houden we de trafopiek van Liander aan en gebruiken we het buurtprofiel voor de vorm en voor de woningen.

## Aannames

- Verbruik schaalt met vloeroppervlak (begrensd tussen 25 en 250 m²). Er is geen meting per woning.
- Alle woningen hebben dezelfde vorm, alle niet-woningen in een buurt ook.
- Welke woning stadsverwarming heeft is onbekend: het aandeel is gelijk over de trafo's verdeeld.
- Bestaande zonnepanelen zitten niet apart in de bestanden. De teruglevering van de buurt is klein (1 tot 12% van de afname).
- Het gas van niet-woningen staat niet in de bestanden.

## Wat eerder anders was

Tot 2 december 2026 kreeg elke trafo de vorm van zijn eigen buurtprofiel, geschaald op de trafopiek, en werd die hele vraag over de woningen verdeeld. Een woning kreeg daardoor mediaan 1,3 kW piek; volgens CBS en de gebiedsprofielen is het ongeveer 0,6 kW. Woningen met stadsverwarming konden een warmtepomp krijgen. De workshop van 1 december 2026 is met die eerdere verdeling gedaan.

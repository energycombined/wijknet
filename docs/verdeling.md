# Hoe het verbruik over de trafo's is verdeeld

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../DISCLAIMER.md).

De workshop vertrekt vanuit de energiegebiedsprofielen (EDSN): stroom en gas per buurt. Die zeggen niets over trafo's of woningen. Dit document beschrijft hoe het buurtverbruik over de wijktrafo's is verdeeld, wat daarbij een aanname is en hoe goed het klopt.

Het script is `opbouw/verdeel.py`. Per trafo staat de uitkomst in `casussen/<buurt>/verdeling.csv`.

## In drie stappen

1. **Woningen.** Elke woning uit de BAG krijgt het gemiddelde stroomverbruik per woning van zijn buurt (CBS, kerncijfers wijken en buurten 2024), verdeeld naar vloeroppervlak. De vorm over het jaar is het gemiddelde gebiedsprofiel van drie Leidse woonbuurten waar woningen ruim 70% van het verbruik zijn: Kloosterhof, Professorenwijk-West en Tuinstadwijk (`opbouw/bronnen/woonvorm_leiden.csv`).
2. **Niet-woningen.** Het buurtprofiel min alle woningen in de buurt is de vraag van de niet-woningen: winkels, kantoren, scholen en grote aansluitingen. Die is over de stations verdeeld naar het vloeroppervlak van de niet-woningen (BAG) die het dichtst bij elk station liggen. Stations buiten de casus krijgen hun deel ook; dat deel zit niet in de bestanden.
3. **Gas en stadsverwarming.** Alleen het aandeel aardgaswoningen (CBS) heeft een gasprofiel en kan een warmtepomp krijgen. Het gas per woning komt van CBS, de vorm uit het buurtprofiel gas.

In een `_net_`-bestand staan per trafo daarom twee vragen: `S01-VRAAG` (de woningen) en `S01-OVERIG` (de niet-woningen). Een trafo zonder niet-woningen in de buurt heeft geen `-OVERIG`.

## Wat we van de trafo gebruiken

Alleen de plek en de capaciteit in kVA. De piekbelasting die Liander per trafo opgeeft is geen invoer. Ze dient als toets: `verdeling.csv` zet de jaarpiek van deze verdeling naast die van Liander (`toets_liander_piek_kw`, `verhouding_tot_liander`).

## Per buurt

| Buurt | Woningen in de casus | kWh per woning (CBS) | Woningen als deel van het buurtverbruik | Aardgaswoningen | Stadsverwarming | Niet-woningvraag van de buurt achter de casustrafo's | Gelijktijdige piek winterweek (kW) | Som trafopieken, deze verdeling (kW) | Som trafopieken, Liander (kW) | Trafo's binnen 30% van Liander |
|---|---|---|---|---|---|---|---|---|---|---|
| Noorderkwartier | 2.678 | 1.980 | 63% | 81% | 17% | 83% | 2.066 | 2.112 | 2.585 | 6 van 16 |
| Groenoord | 463 | 2.170 | 56% | 44% | 50% | 61% | 651 | 651 | 880 | 3 van 5 |
| Slaaghwijk | 1.494 | 2.460 | 47% | 39% | 61% | 98% | 1.962 | 2.167 | 2.312 | 7 van 17 |
| Marewijk | 1.024 | 2.020 | 45% | 96% | 0% | 73% | 1.102 | 1.159 | 2.011 | 6 van 14 |
| De Camp | 487 | 2.000 | 22% | 95% | 0% | 71% | 894 | 948 | 1.889 | 2 van 12 |
| Stationskwartier | 1.604 | 1.820 | 19% | 57% | 42% | 99% | 3.800 | 4.054 | 3.991 | 6 van 24 |

## De toets: het klopt per buurt redelijk, per trafo niet

- De som van de trafopieken komt op 81% van Liander. In Stationskwartier en Slaaghwijk klopt de som; in Marewijk en De Camp is het ongeveer de helft.
- Per trafo ligt bij 30 van de 88 de piek binnen 30% van Liander. De samenhang is zwak (correlatie 0,22).
- 7 trafo's hebben in deze verdeling geen belasting: er is geen woning aan gekoppeld en er ligt geen niet-woning het dichtst bij. Liander geeft daar wel een piek op.

Wat het verschil kan verklaren, zonder dat we het uit elkaar kunnen halen:

- **Onze koppeling.** Welke woning en welk bedrijf aan welke trafo hangt bepalen wij zelf, uit de ligging van de kabels en de afstand. De echte aansluitingen staan niet in open data.
- **Andere buurten.** Trafo's voeden over de buurtgrens. Bij de trafo's van De Camp ligt bijna evenveel vloeroppervlak aan niet-woningen uit Pieterswijk het dichtst bij als uit De Camp zelf.
- **Pieken op verschillende momenten.** Liander geeft per trafo de eigen hoogste waarde. De som daarvan is hoger dan wat de buurt op één moment vraagt.
- **Wat de piek van Liander is.** Volgens Liander de hoogste piekbelasting in het afgelopen jaar. De datum in het bestand is hier bijna altijd 30 juni 2025; op die dag is de afname van de buurt de helft tot tweederde van de som van de trafopieken. Waarschijnlijk is het een peildatum. Of teruglevering erin zit, is niet bekend.
- **Wat er in het buurtprofiel zit.** Klein- en grootverbruik samen; kleinverbruik is berekend met een profiel per netgebied, onbemeten aansluitingen ontbreken. Zie `docs/data.md`.

De conclusie: met open data is de belasting per trafo niet realistisch te maken. Daarvoor is nodig: een tijdreeks per trafo, welke aansluitingen achter welk station zitten, en een profiel per soort gebruiker.

## Aannames

- Welke woning aan welke trafo hangt: kortste weg over de laagspanningskabels. Welke niet-woning: het dichtstbijzijnde station in rechte lijn.
- Verbruik schaalt met vloeroppervlak (woningen begrensd tussen 25 en 250 m²). Er is geen meting per woning of bedrijf.
- Alle woningen hebben dezelfde vorm; alle niet-woningen in een buurt hebben dezelfde vorm en hetzelfde verbruik per m².
- Welke woning stadsverwarming heeft is onbekend: het aandeel is gelijk over de trafo's verdeeld.
- Bestaande zonnepanelen zitten niet apart in de bestanden. Het gas van niet-woningen ook niet.

## Wat eerder anders was

- Tot 2 december 2026 kreeg elke trafo de vorm van zijn eigen buurtprofiel, geschaald op de trafopiek van Liander, en werd die hele vraag over de woningen verdeeld. Een woning kreeg daardoor mediaan 1,3 kW piek; volgens CBS en de gebiedsprofielen is het ongeveer 0,6 kW. De workshop van 1 december 2026 is zo gedaan.
- Op 2 december 2026 zijn woningen en niet-woningen gesplitst, met de niet-woningen per trafo opgeschaald tot de trafopiek van Liander.
- Sinds 3 december 2026 is de trafopiek geen invoer meer.

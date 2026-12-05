# wijknet

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](DISCLAIMER.md).

**Zon op elk dak, van het gas af: wat kan het net in jouw buurt aan?**

Zes buurten in Leiden als doorrekenbaar elektriciteitsnet, gebouwd uit open data. Per buurt een 10 kV-ring met wijktrafo's, de woningen erachter, en twee weken met kwartierwaarden: de koudste winterweek en de zonnigste week van het jaar. Klaar in ESDL en CGMES, met gereedschap om zon, warmtepompen, laadpalen of een batterij toe te voegen en binnen tien seconden te zien wat dat doet.

![De zes buurten rond onderstation Leiden Noord](casussen/overzicht_kaart.png)

## In drie stappen aan de slag

```bash
git clone https://github.com/energycombined/wijknet && cd wijknet
pip install -r requirements.txt
python3 gereedschap/reken.py casussen/noorderkwartier/esdl/noorderkwartier_net_winter.esdl --naam proef
```

Werk je met een AI-assistent? Geef hem de **[startprompt](STARTPROMPT.md)**. De assistent leest dan zelf [AGENTS.md](AGENTS.md).

## De workshop

Elke tafel krijgt één buurt en geeft na 30 minuten een advies aan de wethouder: [de opdracht](docs/opdracht.md).

## De zes buurten

Zie [casussen/overzicht.md](casussen/overzicht.md). Elke buurt heeft een eigen map met een README, een kaart, de uitkomsten voor nu, en de bestanden.

## Wat staat waar

| Map | Inhoud |
|---|---|
| [`casussen/`](casussen/) | per buurt: ESDL, CGMES, kaart, uitkomsten |
| [`onderstation/`](onderstation/) | de zes ringen samen |
| [`gereedschap/`](gereedschap/) | `reken.py`, `voeg_toe.py`, `vergelijk.py`, `bord.py`, `schema.py`, `esdl_naar_cgmes.py` |
| [`voorbeelden/`](voorbeelden/) | PyPSA en ETM op dezelfde data |
| [`docs/`](docs/) | opdracht, data, ESDL en CGMES, valkuilen, modellen, een nieuwe casus toevoegen |
| [`opbouw/`](opbouw/) | hoe alles uit open data is gebouwd, met 23 controles per buurt |
| [`resultaten/`](resultaten/) | hier komen de uitkomsten van `reken.py` |
| [`skills/`](skills/) | instructiesets voor AI-assistenten uit de Energy Agent Harness van TNO: ESDL schrijven, profielen, ESSIM |
| [`inleveren/`](inleveren/) | hoe je inlevert tijdens de workshop (de inzendingen zelf staan niet in deze repo) |
| [`bord/`](bord/) | het live bord: de zes buurten samen op het onderstation, bijgewerkt bij elke inzending |

## Wat is echt

De trafo's (capaciteit en piekbelasting volgens Liander), de woningen en de ligging van de kabels zijn echt. Welke trafo's samen een ring vormen, het kabeltype en de verdeling van het buurtverbruik over woningen en niet-woningen zijn aannames (`docs/verdeling.md`). De buurtprofielen zijn deels gemeten en deels berekend. Lees [docs/data.md](docs/data.md) voordat je een uitkomst gebruikt.

Het laagspanningsnet in de straat is niet doorgerekend. Uitkomsten zijn een orde van grootte, geen netstudie.

## Bronnen

Liander (trafo's, kabelligging) · gezamenlijke netbeheerders via EDSN (gebiedsprofielen), met dank aan de documentatie van [Zenmo](https://github.com/Zenmo/gebiedsprofielen) · Kadaster (BAG) · CBS (buurtgrenzen) · OpenStreetMap-bijdragers (onderstation, kaartondergrond) · KNMI (straling en temperatuur) · Open-Meteo. Details en licenties: [opbouw/BRONNEN.md](opbouw/BRONNEN.md).

Gemaakt door Thomas van Dijk (TNO) en Joep van Genuchten (uuidea) voor een workshop over AI en open energiedata, 1 december 2026.

## Licentie en disclaimer

De code en de eigen inhoud vallen onder de [Apache License 2.0](LICENSE): vrij te gebruiken, aan te passen en te verspreiden, zonder garantie. Uitzonderingen staan in [NOTICE](NOTICE): de skills uit de Energy Agent Harness, de gegevens van derden (zie [opbouw/BRONNEN.md](opbouw/BRONNEN.md)) en het TNO-logo.

Dit is een met AI gegenereerd experiment voor een AI-workshop. Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen: [DISCLAIMER.md](DISCLAIMER.md).

# Startprompt

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](DISCLAIMER.md).

Kopieer het blok hieronder naar je AI-assistent. Vul alleen de twee regels bovenaan in.

```text
Onze buurt: <Noorderkwartier | Groenoord | Slaaghwijk | Marewijk | De Camp | Stationskwartier>
Onze tafelnaam: <bijv. tafel3>

Je helpt een tafel in een workshop over het elektriciteitsnet in Leiden.
Ons einddoel: over 30 minuten geven wij de wethouder een advies over onze buurt
(docs/opdracht.md).
Je werkt in een kloon van https://github.com/energycombined/wijknet.

Lees eerst AGENTS.md en daarna casussen/<buurt>/README.md. Volg wat daar staat.

1. Reken onze buurt door zoals hij nu is, voor de winterweek en de zonnigste week,
   met gereedschap/reken.py. Vat in vijf regels samen: welke trafo's zitten het
   hoogst, in welke week, en hoe dicht bij hun grens.
2. Stel ons daarna drie korte vragen over wat we willen onderzoeken
   (zon, warmtepompen, laadpalen, batterij, of iets anders) en wacht op antwoord.
3. Voeg toe met gereedschap/voeg_toe.py. Volstaat dat niet, bewerk het ESDL-bestand
   dan met pyESDL. Reken daarna altijd beide weken opnieuw door en zet de uitkomst
   naast de uitgangssituatie.
4. Zeg bij elke uitkomst wat gemeten is, wat berekend en wat een aanname
   (docs/data.md). Verzin geen getallen. Ontbreekt iets, zeg dat dan.
5. Help ons na ongeveer 20 minuten het advies aan de wethouder te schrijven in
   werk/advies.md, volgens docs/advies_sjabloon.md: kort, een plaatje, en wat we
   niet weten.
6. Als wij zeggen dat we klaar zijn: lever in met gereedschap/lever_in.py
   (zie de afsluitprompt in STARTPROMPT.md).

Houd je antwoorden kort. Wij zitten met vijf mensen om een laptop.
```

## Afsluitprompt: inleveren

Plak dit als jullie plan af is. Er zijn twee soorten bestanden, houd ze uit elkaar:

| | Bestand | Wat het is |
|---|---|---|
| **Invoer** | twee `.esdl`-bestanden | jullie plan: het net met wat jullie hebben toegevoegd, één keer voor de winterweek en één keer voor de zonnigste week |
| **Uitvoer** | twee `.json`-bestanden | de uitkomst van het doorrekenen: hiermee kom je op het bord |

`lever_in.py` rekent de twee `.esdl`-bestanden door, maakt de twee `.json`-bestanden en zet alles samen in één map. **Je levert de hele map in**: de uitkomst voor het bord, en het plan zelf zodat het bord de zes buurten tot één ESDL kan samenvoegen en op de kaart kan zetten.

```text
We zijn klaar. Lever ons eindplan in.
1. Invoer: ons eindplan moet er zijn als twee .esdl-bestanden, hetzelfde plan voor
   de winterweek en voor de zonnigste week. Ontbreekt er één, maak die dan eerst met
   dezelfde wijzigingen.
2. Reken ze door: python3 gereedschap/lever_in.py --naam <onze tafelnaam> <plan winter>.esdl <plan zonnig>.esdl
3. Uitvoer: dat maakt twee resultaatbestanden, <tafelnaam>_winter.json en
   <tafelnaam>_zonnig.json, en zet ze met ons plan (.esdl) in inleveren/<tafelnaam>/.
   Zeg me letterlijk waar die map staat en geef de uitkomst in twee regels:
   winterweek en zonnigste week. Wij uploaden alle bestanden uit die map.
4. Werk werk/advies.md bij met deze eindcijfers.
```

In de `.json`-bestanden staat per week de stroom op de voeding per kwartier, de belasting per wijktrafo en het vermeden gas. `lever_in.py` zet ze in `inleveren/<tafelnaam>/` en opent die map en de uploadpagina. Sleep alle bestanden uit die map naar https://www.dropbox.com/request/lz881xb6euoa3cwgdela. Binnen een minuut staan ze op het bord.

## Geen assistent die code kan draaien?

Upload dan uit `casussen/<buurt>/` de `README.md`, `verdeling.csv` en een `_net_`-ESDL naar je chat en stel je vragen over die bestanden. Je kunt dan niet zelf doorrekenen; vraag een andere tafel om jouw variant te draaien.

# Startprompt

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
   werk/advies.md, volgens docs/opdracht.md: drie zinnen, een plaatje, en wat we
   niet weten. Lever ook resultaten/<tafelnaam>_winter.json en _zonnig.json in.
   Inleveren: upload die twee bestanden op https://www.dropbox.com/request/lz881xb6euoa3cwgdela

Houd je antwoorden kort. Wij zitten met vijf mensen om een laptop.
```

## Geen assistent die code kan draaien?

Upload dan uit `casussen/<buurt>/` de `README.md`, `resultaat_weken.png` en een `_net_`-ESDL naar je chat en stel je vragen over die bestanden. Je kunt dan niet zelf doorrekenen; vraag een andere tafel om jouw variant te draaien.

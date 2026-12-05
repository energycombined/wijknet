# Inleveren

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../DISCLAIMER.md).

Tijdens de workshop van 1 december 2026 lever je in via deze uploadlink (geen account nodig):

**https://www.dropbox.com/request/lz881xb6euoa3cwgdela**

## Wat lever je in

Twee resultaatbestanden (`.json`): de uitkomst van het doorrekenen van jullie eindplan, voor de winterweek en voor de zonnigste week. Je maakt ze uit de twee `.esdl`-bestanden van jullie plan:

```bash
python3 gereedschap/lever_in.py --naam tafel3 werk/plan_winter.esdl werk/plan_zonnig.esdl
```

De twee `.esdl`-bestanden zijn de invoer (jullie plan). Het script rekent ze door en maakt de uitvoer: `inleveren/tafel3/tafel3_winter.json` en `inleveren/tafel3/tafel3_zonnig.json`. Het zet ook jullie plan (`.esdl` met zijbestand) in die map, en opent de map en de uploadpagina. Sleep **alle bestanden uit de map** naar de uploadpagina: de `.json` zet jullie buurt op het bord, de `.esdl` komt in de samengevoegde ESDL van het hele onderstation en op de kaart. Of plak de afsluitprompt uit `STARTPROMPT.md`; dan doet je assistent dit.

Een `.esdl`-bestand inleveren mag ook; dat rekent het bord zelf door.

Het bord op het scherm telt de zes buurten op tot het onderstation. Per buurt en per week telt de laatst ingeleverde.
Een buurt zonder inzending telt mee zoals ze nu is.

## Inleveren via GitHub

Kan ook, als je met git werkt:

1. Fork de repo en maak een branch.
2. Draai `lever_in.py` (zie boven); dat maakt `inleveren/<tafelnaam>/`.
3. Commit alleen die map en open een pull request naar `main`.

Het bord leest elke drie minuten de mappen `inleveren/<tafelnaam>/` op `main` en in open pull requests (alleen `.json` en `.esdl`). Je inlevering telt dus mee zodra de pull request openstaat; samenvoegen is daarvoor niet nodig en gebeurt met de hand.

## Waar komen de inzendingen terecht?

Niet in deze repo. De uploadlink zet ze in een Dropbox-map van de organisator. Het bord leest die map.

Zelf het bord draaien met een eigen map: `python3 gereedschap/bord.py --inzendingen <map>` en open `bord/bord.html`. Zie `bord/README.md`.

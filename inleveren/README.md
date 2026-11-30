# Inleveren

Tijdens de workshop van 1 december 2026 lever je in via deze uploadlink (geen account nodig):

**https://www.dropbox.com/request/lz881xb6euoa3cwgdela**

## Wat lever je in

Twee resultaatbestanden: jullie eindplan, doorgerekend voor de winterweek en voor de zonnigste week.

```bash
python3 gereedschap/lever_in.py --naam tafel3 werk/plan_winter.esdl werk/plan_zonnig.esdl
```

Dat maakt `inleveren/tafel3/tafel3_winter.json` en `inleveren/tafel3/tafel3_zonnig.json`, en opent die map en de uploadpagina. Sleep de twee bestanden naar de uploadpagina. Of plak de afsluitprompt uit `STARTPROMPT.md`; dan doet je assistent dit.

Een `.esdl`-bestand inleveren mag ook; dat rekent het bord zelf door.

Het bord op het scherm telt de zes buurten op tot het onderstation. Per buurt en per week telt de laatst ingeleverde.
Een buurt zonder inzending telt mee zoals ze nu is.

## Waar komen de inzendingen terecht?

Niet in deze repo. De uploadlink zet ze in een Dropbox-map van de organisator. Het bord leest die map.

Zelf het bord draaien met een eigen map: `python3 gereedschap/bord.py --inzendingen <map>` en open `bord/bord.html`. Zie `bord/README.md`.

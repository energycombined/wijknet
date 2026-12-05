# De opdracht: een advies aan de wethouder

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../DISCLAIMER.md).

De gemeente wil van het gas af en zon op elk dak. De wethouder vraagt jullie tafel: **wat kan het net in deze buurt aan, en wat moet ik doen?**

Jullie hebben 30 minuten, één laptop, één AI-assistent en één buurt.

## Wat jullie opleveren

Eén advies, voor te lezen in één minuut:

1. **Wat kan nu al.** Hoeveel zon of hoeveel warmtepompen passen er zonder dat een trafo volloopt?
2. **Waar knelt het het eerst.** Welke trafo, in welke week, bij welke keuze?
3. **Wat raden we aan.** Eén keuze voor de wethouder: verzwaren, spreiden, opslag, een warmtenet, of iets anders. Met het getal dat die keuze onderbouwt.
4. **Wat weten we niet.** Eén ding dat het advies kan omgooien.

Plus één plaatje en de inlevermap `inleveren/<tafelnaam>/`: de twee resultaatbestanden (`<tafelnaam>_winter.json` en `_zonnig.json`) en jullie plan zelf (de `.esdl`-bestanden).

Die map maak je met `python3 gereedschap/lever_in.py --naam <tafelnaam> <plan winter>.esdl <plan zonnig>.esdl`, of met de afsluitprompt in `STARTPROMPT.md`. Ze komen in `inleveren/<tafelnaam>/`. Inleveren doe je door alle bestanden uit die map te uploaden op https://www.dropbox.com/request/lz881xb6euoa3cwgdela (geen account nodig). Het bord op het scherm telt dan de zes buurten opnieuw op tot het onderstation. Een `.esdl`-bestand uploaden mag ook.

Gebruik `werk/advies.md`; het sjabloon staat in `docs/advies_sjabloon.md`.

## Spelregels

- Reken altijd de winterweek en de zonnigste week door.
- Iedereen aan tafel stelt vragen; één persoon typt.
- Een getal zonder "gemeten", "berekend" of "aanname" erbij telt niet (`docs/data.md`).
- Klopt een uitkomst niet met je gevoel? Vraag de assistent waarom, voordat je hem gelooft.

## Aan het eind

Elke tafel leest zijn advies voor. Daarna tellen we de zes buurten op bij het onderstation (`gereedschap/vergelijk.py`): wat betekent het voor de stad als elke buurt zijn eigen advies volgt?

## Ideeën om te onderzoeken

- Hoeveel panelen per woning tot de eerste trafo vol is?
- Alle woningen een warmtepomp: welke trafo's moeten vervangen worden?
- Helpt een buurtbatterij, en in welke week wel en niet?
- Wat als alleen de helft van de buurt meedoet?
- Laadpalen erbij: maakt het uit bij welke trafo?

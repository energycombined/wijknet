# Voor AI-assistenten

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](DISCLAIMER.md).

Lees dit helemaal voordat je iets doet. Het is kort.

## Wat dit is

Zes buurten in Leiden, elk als een 10 kV-ring met wijktrafo's aan onderstation Leiden Noord. Per buurt staat het net klaar in ESDL en CGMES, voor een winterweek (5 tot en met 11 januari 2026) en de zonnigste week van dat jaar (20 tot en met 26 april 2026), met kwartierwaarden. Het doel: assets toevoegen en zien wat dat doet met de trafo's.

## Waar wat staat

| Pad | Inhoud |
|---|---|
| `casussen/<buurt>/README.md` | feiten over de buurt: trafo's, woningen, uitkomsten nu |
| `casussen/<buurt>/esdl/` | ESDL-bestanden, zie "Welke variant" |
| `casussen/<buurt>/net.json` | hetzelfde net als platte JSON (stations, kabellengtes, routes) |
| `gereedschap/reken.py` | rekent een ESDL door: loadflow per kwartier over de week |
| `gereedschap/voeg_toe.py` | voegt zon, warmtepompen, laadpalen, batterij of een eigen profiel toe |
| `gereedschap/vergelijk.py` | zet alle uitkomsten in `resultaten/` naast elkaar |
| `gereedschap/bord.py` | het live bord: telt de ingeleverde resultaten van de zes buurten op tot het onderstation (`bord/README.md`) |
| `gereedschap/lever_in.py` | rekent het eindplan door voor beide weken en zet de twee resultaatbestanden klaar in `inleveren/<tafelnaam>/` |
| `inleveren/README.md` | hoe en waar een tafel inlevert |
| `gereedschap/voor_mapeditor.py` | zet in een ESDL-bestand elk profiel bij zijn eigen poort en voegt het gasverbruik per wijktrafo toe. De `_net_`-bestanden zijn al zo gemaakt |
| `gereedschap/schema.py` | zoekt ESDL-klassen, attributen, eenheden en enum-waarden op in pyESDL |
| `skills/` | instructiesets voor ESDL schrijven met pyESDL, profielen en ESSIM (`skills/README.md`) |
| `voorbeelden/generator_sjabloon.py` | sjabloon voor een eigen aanpassing met pyESDL |
| `gereedschap/esdl_naar_cgmes.py` | de vertaling ESDL naar CGMES die `reken.py` gebruikt |
| `docs/data.md` | per gegeven: gemeten, berekend of aanname |
| `docs/verdeling.md` | hoe het buurtverbruik over trafo's, woningen en niet-woningen is verdeeld |
| `casussen/<buurt>/verdeling.csv` | per trafo: woningen, woningen op gas, piek van woningen en niet-woningen, en de toets tegen de trafopiek van Liander |
| `docs/valkuilen.md` | fouten die we zelf maakten |
| `opbouw/` | hoe alles uit open data is gebouwd; niet nodig om mee te rekenen |

## Commando's

```bash
pip install -r requirements.txt          # voor voorbeelden/ en opbouw/ ook: -r requirements-extra.txt
python3 gereedschap/reken.py casussen/noorderkwartier/esdl/noorderkwartier_net_winter.esdl --naam tafel1
python3 gereedschap/voeg_toe.py IN.esdl UIT.esdl --trafo S05 --zon-kwp 200
python3 gereedschap/voeg_toe.py IN.esdl UIT.esdl --trafo alle --warmtepompen 500
python3 gereedschap/voeg_toe.py IN.esdl UIT.esdl --trafo S05 --batterij-kw 250 --batterij-kwh 500 --grens 80
python3 gereedschap/reken.py UIT.esdl --naam tafel1_met_zon
python3 gereedschap/vergelijk.py
```

Elke run van `reken.py` duurt ongeveer tien seconden en schrijft `resultaten/<naam>_<week>.json` en `.png`.

Handig om te weten:

- **Mapnaam van een buurt:** kleine letters, spatie wordt een streepje laag: De Camp is `casussen/de_camp/`.
- **Beide weken:** elk plan maak en reken je twee keer, op `<buurt>_net_winter.esdl` en op `<buurt>_net_zonnig.esdl`, met dezelfde opties.
- **Welke trafo zit het hoogst:** `reken.py` drukt de drie zwaarst belaste af; alle trafo's staan in het `.json` onder `trafo_max_pct` (procent) en `trafo_uren_boven_100`.
- **Warmtepompen:** het aantal woningen op gas per trafo staat in `casussen/<buurt>/verdeling.csv` (kolom `woningen_gas`). Voor de hele buurt: `--trafo alle --warmtepompen <som van woningen_gas>`.
- **Panelen:** `voeg_toe.py` wil kWp. Eén paneel is 0,445 kWp, dus 5 panelen op 100 woningen is `--zon-kwp 222.5`.
- **Kosten:** de aannames staan in `voorbeelden/kosten.csv` (met bron per regel). Het bord rekent ze voor een ingeleverd plan uit op het tabblad "Plannen per buurt". `voorbeelden/pypsa_gasvrij.py <buurt>` zoekt de goedkoopste manier om de hele buurt van het gas te halen.
- **Inleveren:** `python3 gereedschap/lever_in.py --naam <tafelnaam> <plan winter>.esdl <plan zonnig>.esdl`, daarna alle bestanden uit `inleveren/<tafelnaam>/` uploaden.
- **Meldingen bij elke run** over `'opf' extra dependencies` en `java.lang.System` zijn onschuldig.

## Welke variant

Per buurt en per week staan er twee bestanden in `casussen/<buurt>/esdl/`:

- `<buurt>_net_winter.esdl`, `_net_zonnig.esdl`: per trafo twee vragen, de woningen samen en de niet-woningen. Klein en snel. **Begin hier.**
- `<buurt>_huishoudens_verbruik_winter.esdl`, `_zonnig.esdl`: elke woning apart, alleen verbruik. Gebruik dit als woningen van elkaar moeten verschillen. Het verbruik per woning schaalt met het vloeroppervlak; de vorm is voor alle woningen gelijk. Per trafo is de uitkomst gelijk aan het net-bestand.

Geen van beide bevat zon of warmtepompen: die voeg je toe.

## Regels

1. Reken altijd beide weken door. Warmtepompen knellen in de winterweek, zon in de zonnigste week.
2. Eenheden: profielen in watt, `capacity` van een trafo in VA, van een batterij in joule, spanning in volt, kabellengte in meter. Een profiel in kW met het label watt is de fout die we het vaakst zagen.
3. Schrijf nooit over een bestand in `casussen/` heen. Bewaar je eigen varianten in `werk/`.
4. Een asset telt alleen mee als het via een poort aan het net hangt (`connectedTo`) en een profiel heeft. Zonder profiel rekent `reken.py` met het opgestelde vermogen, de hele week lang, en meldt dat als aanname.
5. Lees de regels `aanname`, `waarschuwing` en `fout` in de uitvoer van `reken.py` en geef ze door aan de gebruiker.
6. Een trafo is "vol" boven 100% van zijn kVA. De spanning hoort tussen 0,90 en 1,10 pu te blijven.
7. Zeg wat je niet weet. Het laagspanningsnet in de straat is niet doorgerekend; uitspraken over spanning bij woningen kun je hiermee niet doen.

## Gas

In elk `_net_`-bestand staat per wijktrafo ook het gasverbruik van de aardgaswoningen erachter (`GasDemand`, id `<trafo>-GAS`, uurprofiel in watt, 8,79 kWh per m³). In de naam staat hoeveel woningen er zijn en hoeveel nog op gas staan. Een deel van de woningen heeft stadsverwarming (17 tot 61% in vier van de zes buurten): die hebben geen gasprofiel en krijgen geen warmtepomp. `voeg_toe.py --warmtepompen` plaatst hooguit zoveel warmtepompen als er woningen op gas staan, meldt het als je er meer vraagt, en verlaagt het gas naar rato. Het resultaat van `reken.py` geeft `gas_m3` (gas dat nog in het bestand staat, in die week) en `gas_vermeden_m3`. Er is geen ligging van gasleidingen; het gasnet in het bestand is één knoop.

## Zelf een ESDL aanpassen

Voor zon, warmtepompen, laadpalen en batterijen is `voeg_toe.py` de snelste weg. Wil je iets anders, werk dan zo (uit `skills/esdl-authoring/SKILL.md`):

1. Schrijf de aanpassing als script `werk/<naam>.py` dat `werk/<naam>.esdl` schrijft. Begin met `voorbeelden/generator_sjabloon.py`. Het script is de bron; bewaar het.
2. Bewerk nooit de XML van een `.esdl` met de hand of met zoek-en-vervang. Alles via pyESDL.
3. Laat het bronbestand in `casussen/` ongemoeid. Laad het, pas aan, bewaar onder een nieuwe naam.
4. Zoek klassen, attributen en eenheden op met `python3 gereedschap/schema.py <Klasse>`. Niet gokken. `power` is in watt en een kommagetal.
5. Geef elk nieuw object een id en controleer daarna dat het bestand geen `"//@` bevat.
6. Controleer dat er geen poorten zonder verbinding zijn, tenzij dat de bedoeling is.
7. Kopieer het zijbestand `.electrical.json` mee onder dezelfde naam, en reken door met `reken.py`. Lees de aannames en waarschuwingen in de uitvoer.
8. Een waarde uit eigen kennis in plaats van uit de data: zet haar als benoemde constante bovenin het script en noem haar in het advies als aanname.

## Id's in de ESDL-bestanden

`S01` trafo · `S01-MS` 10 kV-rail · `S01-LS` 400 V-rail · `S01-VRAAG` de woningen · `S01-OVERIG` de niet-woningen · `S01-GAS` gas van de aardgaswoningen · `K01` ringkabel · `OS-T1`, `OS-T2` onderstationstrafo's · `OS-MS-RAIL` · `NET-HS` voeding · `W-<bag-id>` woning · `NIEUW-001-S05` iets wat met `voeg_toe.py` is toegevoegd.

Profielen in elk bestand: `vorm-afname` (buurtprofiel, 1 = jaarpiek van de buurt), `vorm-woning` (W voor een gemiddelde woning), `vorm-zon` (W per Wp), `vorm-warmtepomp` (W elektrisch per aardgaswoning). Zon, vraag en gas komen uit hetzelfde jaar (oktober 2025 tot en met september 2026), dus het weer klopt onderling.

## Wat het model is en niet is

Echt: de plek en capaciteit van de trafo's, de woningen, de ligging van de kabels, het buurtverbruik en de gemiddelden per woning van CBS. Aanname: welke trafo's samen een ring vormen, de netopening, het kabeltype, hoe het buurtverbruik over de trafo's is verdeeld en welke woningen stadsverwarming hebben. De trafopiek van Liander is niet gebruikt; ze is een toets, en die laat zien dat de belasting per trafo met open data niet realistisch te maken is (30 van de 88 binnen 30%). Zie `docs/data.md` en `docs/verdeling.md`. Geef uitkomsten daarom als orde van grootte, niet tot op de kilowatt.

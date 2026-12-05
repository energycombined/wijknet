# Het bord

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../DISCLAIMER.md).

Eén scherm met de zes buurten samen op onderstation Leiden Noord: de winterweek, de zonnigste week, en per buurt het aantal wijktrafo's boven 100%.

```bash
pip3 install -r requirements.txt     # eenmalig: het tabblad Kaart en ESDL heeft pyesdl nodig, een ingeleverd .esdl doorrekenen pypowsybl
python3 gereedschap/bord.py --inzendingen <map met inzendingen>
```

Zonder `--inzendingen` leest het bord de map `inzendingen` die náást de repo staat, als die er is. Rechtsboven op het bord staat welke map het leest en wat de uploadlink is.

Open daarna `bord/bord.html` in een browser. De pagina ververst zichzelf elke 5 seconden; het script kijkt elke 3 seconden of er iets nieuws in de map staat.

- **Start**: zonder inzendingen toont het bord de situatie nu (alleen het gemeten verbruik, geen extra zon of warmtepompen).
- **Inzending**: een resultaatbestand van `reken.py` (`<naam>_winter.json`, `<naam>_zonnig.json`) of een `.esdl`-bestand (staat het `.json` met dezelfde naam ernaast, dan rekent het bord het `.esdl` niet nog eens door). Het bord herkent de buurt aan de naam van het energiesysteem in het bestand.
- **Optellen**: per buurt en per week telt de laatst ingeleverde; de andere buurten tellen mee zoals ze nu zijn. Het totaal is de som van de zes voedingen, kwartier voor kwartier.
- **Tabblad Kaart en ESDL**: het bord voegt de zes buurten samen tot één ESDL voor het hele onderstation (`bord/ingeleverd_winter.esdl` en `_zonnig.esdl`, met zijbestand), met per buurt het laatst ingeleverde `.esdl` en anders de buurt zoals hij nu is. De kaart toont de ringen, de wijktrafo's (kleur naar belasting in de winterweek) en wat de tafels hebben toegevoegd. De samengevoegde bestanden zijn door te rekenen met `reken.py` en te openen in de ESDL MapEditor.
- **Tabblad Plannen per buurt**: per buurt met een inzending de twee weken voor en na, wat er is toegevoegd (uit het ingeleverde `.esdl`) en wat het ongeveer kost: de investering, de verzwaring die nog nodig is voor wijktrafo's boven 100%, en de verandering in stroom en gas per jaar. De bedragen komen uit `voorbeelden/kosten.csv` en zijn aannames; het aantal warmtepompen is afgeleid uit het vermeden gas.
- **Gas**: `reken.py` telt de stroom van alle warmtepompen in het bestand op en rekent uit hoeveel gas een cv-ketel voor dezelfde warmte had verstookt (rendement 0,9; 8,79 kWh per m³). Dat is het vermeden gas. Het gas nu is wat het geval 'elke woning een warmtepomp' vermijdt. Al het gas van de buurt is over de woningen verdeeld, dus ook dat van bedrijven; koken en warm water zitten erin.
- **Gestapelde vlakken**: in de twee weekgrafieken staan de zes buurten gestapeld, elk in zijn eigen kleur, zodat je ziet hoe ze optellen tot het onderstation. De zwarte lijn is de som met de inzendingen, de gestreepte lijn de som nu; de rode stip is het hoogste kwartier. In de lijst rechtsonder staat bij elke inzending of ze meetelt of door een latere is vervangen.
- **Via GitHub**: het bord leest elke drie minuten de mappen `inleveren/<tafelnaam>/` uit de repo op GitHub, op `main` en in open pull requests, en zet ze in `<inzendingen>/_github/`. Het leest alleen; het voegt niets samen. Uitzetten met `--geen-github`.
- **Versturen**: `python3 gereedschap/bord.py --momentopname` schrijft `bord/bord_momentopname.html`: één los bestand met alle grafieken en tabellen erin, dat niet ververst. Dat kun je mailen of delen; de ESDL-bestanden zelf zitten er niet in.
- **Stippellijn**: ter vergelijking het geval dat elke woning een warmtepomp en 5 zonnepanelen heeft (`casussen/<buurt>/esdl/<buurt>_net_warmtepomp_5panelen_<week>.esdl`).

`bord/basis/` bevat de doorgerekende uitgangssituatie (`nu`) en dat vergelijkingsgeval (`alles`). Opnieuw maken: `python3 gereedschap/bord.py --basis` (ongeveer twee minuten).

Wat het bord niet doet: het rekent het onderstation niet als één net door. Het telt zes losse ringen op en vergelijkt dat met 20 MVA (één trafo) en 40 MVA (twee). De grootte van het onderstation is een aanname.

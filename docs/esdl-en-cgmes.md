# ESDL en CGMES: wat staat waar

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../DISCLAIMER.md).

Hetzelfde net staat klaar in twee talen.

| | ESDL | CIM / CGMES 3.0 |
|---|---|---|
| Van | TNO | IEC 61970/61968, ENTSO-E |
| Beschrijft | een heel energiesysteem: alle dragers, ligging, profielen, kosten | een elektriciteitsnet voor netberekeningen |
| In ons bestand | trafo's en ringkabels met ligging, woningen met adres, zonnepanelen en warmtepompen, kwartierprofielen | stations, kabels en trafo's met impedantie (EQ), de belasting op één moment (SSH), knooppunten (TP), uitkomst loadflow (SV) |
| Niet in ons bestand | impedanties (staan in `.electrical.json` ernaast) | woningen, profielen over de tijd, ligging |

## Bestanden per buurt en week

| Bestand | Inhoud | Gebruik |
|---|---|---|
| `_net_` | per trafo één stroomvraag en één gasvraag, elk met een eigen profiel bij de poort; geen zon of warmtepomp | begin hier; ook te openen in de ESDL MapEditor |
| `_huishoudens_verbruik_` | elke woning apart, alleen verbruik | per woning aanpassen, op de kaart bekijken |

**Gas.** In de `_net_`-bestanden hangt per wijktrafo een `GasDemand` met het uurprofiel van de woningen erachter aan één `GasNetwork`. De ligging van gasleidingen zit niet in de data: de lijnen naar het gasnet zijn geen echte leidingen. Voeg je warmtepompen toe met `voeg_toe.py`, dan wordt het gasprofiel bij die trafo naar rato kleiner. `reken.py` rekent alleen het elektriciteitsnet door en meldt het gas dat nog in het bestand staat (`gas_m3`) en het gas dat de warmtepompen vermijden (`gas_vermeden_m3`).

**Profielen.** Elke poort heeft zijn eigen profiel in watt (`TimeSeriesProfile`), zodat je het in de MapEditor kunt openen. De drie gedeelde vormprofielen (`vorm-afname`, `vorm-zon`, `vorm-warmtepomp`) staan er ook nog in; `voeg_toe.py` gebruikt ze. Ook de `_huishoudens_`-bestanden hebben een eigen profiel per woning en het gas per wijktrafo; ze zijn daardoor 2 tot 13 MB per stuk.

Scenario's maak je zelf met `gereedschap/voeg_toe.py`. Kant-en-klare scenariobestanden (elke woning een paneel, elke woning een warmtepomp, en varianten voor ESSIM) staan niet in de repo; ze komen uit `opbouw/herbouw.py`.

## Waarom per trafo samengevoegd, en wanneer per woning

Beide bestaan. Samengevoegd is de standaard, om drie redenen:

1. **Er is geen meting per woning.** De vraag per woning is het CBS-gemiddelde van de buurt naar vloeroppervlak, met voor elke woning dezelfde vorm. Per trafo geeft het bestand met alle woningen daarom dezelfde uitkomst als het net-bestand met één opgetelde woningvraag.
2. **Het laagspanningsnet wordt niet doorgerekend.** De berekening houdt op bij de 400 V-rail van de trafo. Waar een woning in de straat zit maakt voor de uitkomst dus niet uit.
3. **Snelheid.** Een `_net_`-bestand heeft ongeveer 70 assets, een `_huishoudens_`-bestand 500 tot 2.800. MapEditor en ESSIM worden daar traag van.

Per woning is zinvol zodra woningen van elkaar gaan verschillen: een deel van de straat krijgt zon, alleen woningen van voor 1950 een warmtepomp, of vraag naar oppervlak uit de BAG (`woningen.csv` heeft oppervlak en bouwjaar). `reken.py` leest beide soorten bestanden en telt zelf op per trafo.

## Vertalen

`gereedschap/esdl_naar_cgmes.py` zet elk ESDL-bestand om naar CGMES. Het volgt de poorten, niet de namen. Wat ESDL niet heeft (impedantie, blindvermogen) komt uit het zijbestand of uit standaardwaarden, en elke aanname staat in het rapport. Niet gedekt: schakelaars, trapstanden, driewikkelingstrafo's. Het CGMES is niet gevalideerd tegen de officiële regels.

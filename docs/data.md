# Wat is gemeten, wat berekend, wat een aanname

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../DISCLAIMER.md).

Lees dit voordat je een uitkomst presenteert.

## Per gegeven

| Gegeven | Bron | Soort | Toelichting |
|---|---|---|---|
| Wijktrafo: plek, capaciteit (kVA) | Liander, Netbewust publiek laden 2026-01 | Register | |
| Wijktrafo: hoogste belasting (kW) | idem | **Opgave Liander, niet gebruikt** | Volgens Liander de hoogste piekbelasting in het afgelopen jaar, met een datum (hier bijna altijd 30 juni 2025, waarschijnlijk een peildatum). Geen invoer: alleen een toets op onze verdeling (`docs/verdeling.md`). |
| Ligging laag- en middenspanningskabels, stations | Liander Open Data Elektra (ArcGIS, CC-BY 4.0) | Register | Alleen de ligging. Geen kabeltype, geen schakelstand, geen huisaansluiting. |
| Woningen: adres, oppervlak, bouwjaar | BAG via PDOK | Register | |
| Buurtgrenzen | CBS wijk- en buurtkaart 2025 | Register | |
| Onderstation: plek en naam | OpenStreetMap | Register | Capaciteit 2 x 20 MVA is een aanname. |
| Stroom per buurt per kwartier | Energiegebiedsprofielen (netbeheerders, EDSN) | **Deels gemeten, deels berekend** | Zie hieronder. |
| Gas per buurt per uur | idem | **Deels gemeten, deels berekend** | Zie hieronder. |
| Straling en temperatuur per uur | KNMI, station Voorschoten (5 km van Leiden) | **Gemeten** | Het profieljaar zelf, oktober 2025 tot en met september 2026. |
| Zonopbrengst per kwartier | wij, uit de KNMI-straling | Berekend | Omgerekend naar een paneel op 35 graden zuid met de verhouding uit Open-Meteo (ERA5). Geijkt op PVGIS: dezelfde rekenwijze geeft voor 2023 dezelfde jaaropbrengst (1.057 kWh/kWp). Het profieljaar geeft 1.111 kWh/kWp. |
| Welke trafo's samen een ring vormen, netopening | wij | **Aanname** | De route tussen twee trafo's volgt wel echte kabels. |
| Kabeltype en impedantie, trafo-impedantie | wij | **Aanname** | 3x240 Al, uk 4%. |
| Welke woning aan welke trafo | wij, uit de kabelligging | **Afgeleid** | Kortste weg over de laagspanningskabels, alsof alles doorverbonden is. |
| Stroom en gas per woning, aandeel aardgas en stadsverwarming | CBS, kerncijfers wijken en buurten 2024 | Register | Gemiddelden per buurt, van een eerder jaar dan de profielen. |
| Vraag per woning | wij | **Aanname** | CBS-gemiddelde van de buurt naar vloeroppervlak, met de vorm van Leidse woonbuurten. Geen meting. Zie `docs/verdeling.md`. |
| Vraag niet-woningen per trafo | wij | **Aanname** | Buurtprofiel min de woningen, verdeeld naar vloeroppervlak van de niet-woningen bij het dichtstbijzijnde station. |
| Warmtepomp per woning | wij | **Aanname** | Alleen voor aardgaswoningen: gas per woning (CBS) x 8,79 kWh/m3 x 0,9 / COP 2,5, met de vorm van het buurtprofiel gas. |

## De gebiedsprofielen: wat is gemeten en wat niet

De buurtreeks is de som van twee delen die in de data niet te scheiden zijn:

- **Grootverbruik is gemeten.** Dat is telemetrie van de netbeheerder, per kwartier.
- **Kleinverbruik is berekend, met een gemeten jaartotaal.** Per aansluiting is het jaarverbruik bekend uit de eigen meterstanden. Dat wordt over de kwartieren verdeeld met een profiel per netgebied, dat elke dag wordt bepaald uit een steekproef van slimme meters. De *hoeveelheid* per buurt is dus echt; de *vorm* over de dag is die van de regio, niet van de buurt.

Wat je er dus wel en niet mee kunt:

| Wel | Niet |
|---|---|
| Jaarverbruik en seizoenspatroon van een buurt | De echte piek van een woonbuurt op een koude avond |
| Het weer van dat jaar (koude week, zonnige week) | Verschillen in dagritme tussen woonbuurten |
| Buurten met veel bedrijven: daar is het grootste deel gemeten | |

Echte pieken zijn scherper dan dit profiel. Hoe het verbruik over woningen en niet-woningen is verdeeld, en hoe dat zich verhoudt tot de trafopieken van Liander, staat in [verdeling.md](verdeling.md).

Een bekende fout: grootverbruik gas ligt in veel buurten vóór 1 juni 2026 een factor tien of meer te hoog. Leiden is gekozen omdat dat hier het minst speelt.

Achtergrond: [Zenmo, docs/bron.md](https://github.com/Zenmo/gebiedsprofielen/blob/main/docs/bron.md).

## De twee weken

Vraag, gas en zon komen uit hetzelfde jaar. Een koude dag in het gasprofiel is dus dezelfde dag als in het stroomprofiel, en een zonnige dag in de teruglevering dezelfde als in de berekende zonopbrengst.

| Week | Waarom |
|---|---|
| Winterweek, 5 tot en met 11 januari 2026 | de week met de hoogste gasvraag; gemiddeld 0,5 °C, minimum -4,9 °C |
| Zonnigste week, 20 tot en met 26 april 2026 | de hoogste zonopbrengst van het jaar (41,5 kWh per kWp), bij een lage vraag |

De zonnigste week valt in april, niet in de zomer. De eerste week van juni 2026 gaf een derde minder.

## Woningen buiten de casus

Niet elke woning in een buurt hangt aan een trafo waar open meetdata van is. Van de 10.240 woningen in de zes buurten zitten er 7.750 in de casussen. De rest hangt via de kabel aan een ander station en is weggelaten. In Groenoord is dat tweederde.

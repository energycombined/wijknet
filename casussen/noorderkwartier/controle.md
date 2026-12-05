# Controle Noorderkwartier

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../../DISCLAIMER.md).

| Controle | Uitkomst | Toelichting |
|---|---|---|
| Profiel: heel jaar in kloktijd (35.040 kwartieren; alleen het wintertijd-uur dubbel en het zomertijd-uur leeg) | goed | 35040 rijen; 4 dubbele kwartieren op 26-10-2025 samengevoegd; gat op 2026-03-29 03:00:00 |
| Profiel: vlaggen in orde (>=10 aansluitingen, geen uitschieter) | goed |  |
| Week winter: 672 kwartieren | goed |  |
| Week zonnig: 672 kwartieren | goed |  |
| Trafo's: elke Liander-trafo met deze buurtcode zit in het net | goed | 16 trafo's, 6450 kVA, som pieken 2585 kW |
| Woningen in de casus: uniek, binnen de buurtgrens, elk aan één trafo | goed | 2678 woningen, 162 andere verblijfsobjecten |
| Net: ring gesloten met netopening | goed | 9.86 km |
| Ligging (Liander): elk ringsegment loopt over een echt middenspanningstracé; minstens 90% van de trafo's ligt binnen 15 m van een MS-kabel en elke trafo binnen 15 m van een LS-kabel | goed | 17 van 17 segmenten; 0 trafo('s) verder dan 15 m van een MS-kabel; trafo tot LS-kabel max 7.0 m; onderstation tot MS-kabel 13.3 m |
| Ligging (Liander): minstens 90% van de woningen in de casus via een laagspanningskabel aan haar trafo gekoppeld | goed | buurt 2889 woningen: 2678 in de casus (2616 via kabel, 62 via afstand), 211 hangen via de kabel aan een ander station en vallen buiten de casus; 747 kregen een andere trafo dan de dichtstbijzijnde; kabellengte mediaan 153 m, 95% onder 291 m |
| Loadflow: alle berekeningen geconvergeerd | goed | 5376 loadflows in 16 s |
| Vermogensbalans op het piekkwartier: onderstation = belasting + verlies (0-3%) | goed | 2.609 MW = 2.585 + 23.7 kW verlies (0.92%) |
| Tweede rekenkern (power-grid-model) geeft dezelfde spanning en trafobelasting | goed | grootste verschil spanning 0.00007 pu, trafobelasting 0.00 procentpunt |
| ESDL net (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 85 assets, 16 vraag (2585 kW), 0 zon (0 kWp) |
| ESDL huishoudens_kaal (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 2747 assets, 2678 vraag (2585 kW), 0 zon (0 kWp) |
| ESDL huishoudens (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 5425 assets, 2678 vraag (2585 kW), 2678 zon (1192 kWp); zonprofiel max 0.48 W per Wp; 0 trafo's zonder woningen houden hun eigen vraag; S03 om 2026-01-05 13:00:00: ESDL 102.91 kW, simulatie 102.91 kW (zonder bestaande teruglevering) |
| ESDL essim (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 99 assets, 16 vraag (2585 kW), 16 zon (1192 kWp) |
| ESDL huishoudens_wp (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 5425 assets, 2678 vraag (2585 kW), 0 zon (0 kWp) |
| ESDL essim_wp (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 115 assets, 16 vraag (2585 kW), 16 zon (1192 kWp) |
| ESDL net (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 85 assets, 16 vraag (2585 kW), 0 zon (0 kWp) |
| ESDL huishoudens_kaal (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 2747 assets, 2678 vraag (2585 kW), 0 zon (0 kWp) |
| ESDL huishoudens (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 5425 assets, 2678 vraag (2585 kW), 2678 zon (1192 kWp); zonprofiel max 0.81 W per Wp; 0 trafo's zonder woningen houden hun eigen vraag; S03 om 2026-04-25 13:00:00: ESDL 9.24 kW, simulatie 9.24 kW (zonder bestaande teruglevering) |
| ESDL essim (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 99 assets, 16 vraag (2585 kW), 16 zon (1192 kWp) |
| ESDL huishoudens_wp (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 5425 assets, 2678 vraag (2585 kW), 0 zon (0 kWp) |
| ESDL essim_wp (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 115 assets, 16 vraag (2585 kW), 16 zon (1192 kWp) |
| CGMES 3.0: geschreven, teruggelezen, zelfde aantallen en zelfde stroom door het onderstation | goed | 17 kabels, 18 trafo's, 16 belastingen; het voedende net komt terug als injectie van 2.609 MW; onderstation 2.609 MW origineel, 2.609 MW na teruglezen |

# Controle Slaaghwijk

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../../DISCLAIMER.md).

| Controle | Uitkomst | Toelichting |
|---|---|---|
| Profiel: heel jaar in kloktijd (35.040 kwartieren; alleen het wintertijd-uur dubbel en het zomertijd-uur leeg) | goed | 35040 rijen; 4 dubbele kwartieren op 26-10-2025 samengevoegd; gat op 2026-03-29 03:00:00 |
| Profiel: vlaggen in orde (>=10 aansluitingen, geen uitschieter) | goed |  |
| Week winter: 672 kwartieren | goed |  |
| Week zonnig: 672 kwartieren | goed |  |
| Trafo's: elke Liander-trafo met deze buurtcode zit in het net | goed | 17 trafo's, 4850 kVA, som pieken 2312 kW |
| Woningen in de casus: uniek, binnen de buurtgrens, elk aan één trafo | goed | 1494 woningen, 199 andere verblijfsobjecten |
| Net: ring gesloten met netopening | goed | 16.64 km |
| Ligging (Liander): elk ringsegment loopt over een echt middenspanningstracé; minstens 90% van de trafo's ligt binnen 15 m van een MS-kabel en elke trafo binnen 15 m van een LS-kabel | FOUT | 18 van 18 segmenten; 3 trafo('s) verder dan 15 m van een MS-kabel (tot 160 m, met een recht stuk aangesloten); trafo tot LS-kabel max 4.1 m; onderstation tot MS-kabel 13.3 m |
| Ligging (Liander): minstens 90% van de woningen in de casus via een laagspanningskabel aan haar trafo gekoppeld | goed | buurt 1848 woningen: 1494 in de casus (1490 via kabel, 4 via afstand), 354 hangen via de kabel aan een ander station en vallen buiten de casus; 194 kregen een andere trafo dan de dichtstbijzijnde; kabellengte mediaan 84 m, 95% onder 182 m |
| Loadflow: alle berekeningen geconvergeerd | goed | 5376 loadflows in 16 s |
| Vermogensbalans op het piekkwartier: onderstation = belasting + verlies (0-3%) | goed | 2.312 MW = 2.287 + 24.7 kW verlies (1.08%) |
| Tweede rekenkern (power-grid-model) geeft dezelfde spanning en trafobelasting | goed | grootste verschil spanning 0.00005 pu, trafobelasting 0.00 procentpunt |
| ESDL net (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 90 assets, 17 vraag (2312 kW), 0 zon (0 kWp) |
| ESDL huishoudens_kaal (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 1570 assets, 1497 vraag (2312 kW), 0 zon (0 kWp) |
| ESDL huishoudens (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 3064 assets, 1497 vraag (2312 kW), 1494 zon (665 kWp); zonprofiel max 0.48 W per Wp; 3 trafo's zonder woningen houden hun eigen vraag; S13 om 2026-01-05 13:00:00: ESDL 72.46 kW, simulatie 72.45 kW (zonder bestaande teruglevering) |
| ESDL essim (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 105 assets, 17 vraag (2312 kW), 17 zon (666 kWp) |
| ESDL huishoudens_wp (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 3064 assets, 1497 vraag (2312 kW), 0 zon (0 kWp) |
| ESDL essim_wp (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 119 assets, 17 vraag (2312 kW), 17 zon (666 kWp) |
| ESDL net (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 90 assets, 17 vraag (2312 kW), 0 zon (0 kWp) |
| ESDL huishoudens_kaal (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 1570 assets, 1497 vraag (2312 kW), 0 zon (0 kWp) |
| ESDL huishoudens (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 3064 assets, 1497 vraag (2312 kW), 1494 zon (665 kWp); zonprofiel max 0.81 W per Wp; 3 trafo's zonder woningen houden hun eigen vraag; S13 om 2026-04-25 13:00:00: ESDL 15.27 kW, simulatie 15.27 kW (zonder bestaande teruglevering) |
| ESDL essim (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 105 assets, 17 vraag (2312 kW), 17 zon (666 kWp) |
| ESDL huishoudens_wp (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 3064 assets, 1497 vraag (2312 kW), 0 zon (0 kWp) |
| ESDL essim_wp (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 119 assets, 17 vraag (2312 kW), 17 zon (666 kWp) |
| CGMES 3.0: geschreven, teruggelezen, zelfde aantallen en zelfde stroom door het onderstation | goed | 18 kabels, 19 trafo's, 17 belastingen; het voedende net komt terug als injectie van 2.312 MW; onderstation 2.312 MW origineel, 2.313 MW na teruglezen |

# Controle Marewijk

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../../DISCLAIMER.md).

| Controle | Uitkomst | Toelichting |
|---|---|---|
| Profiel: heel jaar in kloktijd (35.040 kwartieren; alleen het wintertijd-uur dubbel en het zomertijd-uur leeg) | goed | 35040 rijen; 4 dubbele kwartieren op 26-10-2025 samengevoegd; gat op 2026-03-29 03:00:00 |
| Profiel: vlaggen in orde (>=10 aansluitingen, geen uitschieter) | goed |  |
| Week winter: 672 kwartieren | goed |  |
| Week zonnig: 672 kwartieren | goed |  |
| Trafo's: elke Liander-trafo met deze buurtcode zit in het net | goed | 14 trafo's, 5080 kVA, som pieken 2011 kW |
| Woningen in de casus: uniek, binnen de buurtgrens, elk aan één trafo | goed | 1024 woningen, 278 andere verblijfsobjecten |
| Net: ring gesloten met netopening | goed | 6.06 km |
| Ligging (Liander): elk ringsegment loopt over een echt middenspanningstracé; minstens 90% van de trafo's ligt binnen 15 m van een MS-kabel en elke trafo binnen 15 m van een LS-kabel | goed | 15 van 15 segmenten; 0 trafo('s) verder dan 15 m van een MS-kabel; trafo tot LS-kabel max 3.1 m; onderstation tot MS-kabel 13.3 m |
| Ligging (Liander): minstens 90% van de woningen in de casus via een laagspanningskabel aan haar trafo gekoppeld | goed | buurt 1477 woningen: 1024 in de casus (1024 via kabel, 0 via afstand), 453 hangen via de kabel aan een ander station en vallen buiten de casus; 218 kregen een andere trafo dan de dichtstbijzijnde; kabellengte mediaan 99 m, 95% onder 192 m |
| Loadflow: alle berekeningen geconvergeerd | goed | 5376 loadflows in 16 s |
| Vermogensbalans op het piekkwartier: onderstation = belasting + verlies (0-3%) | goed | 2.026 MW = 2.011 + 14.8 kW verlies (0.73%) |
| Tweede rekenkern (power-grid-model) geeft dezelfde spanning en trafobelasting | goed | grootste verschil spanning 0.00006 pu, trafobelasting 0.00 procentpunt |
| ESDL net (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 75 assets, 14 vraag (2011 kW), 0 zon (0 kWp) |
| ESDL huishoudens_kaal (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 1090 assets, 1029 vraag (2011 kW), 0 zon (0 kWp) |
| ESDL huishoudens (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 2114 assets, 1029 vraag (2011 kW), 1024 zon (456 kWp); zonprofiel max 0.48 W per Wp; 5 trafo's zonder woningen houden hun eigen vraag; S01 om 2026-01-05 13:00:00: ESDL 55.14 kW, simulatie 55.14 kW (zonder bestaande teruglevering) |
| ESDL essim (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 87 assets, 14 vraag (2011 kW), 14 zon (458 kWp) |
| ESDL huishoudens_wp (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 2114 assets, 1029 vraag (2011 kW), 0 zon (0 kWp) |
| ESDL essim_wp (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 96 assets, 14 vraag (2011 kW), 14 zon (458 kWp) |
| ESDL net (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 75 assets, 14 vraag (2011 kW), 0 zon (0 kWp) |
| ESDL huishoudens_kaal (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 1090 assets, 1029 vraag (2011 kW), 0 zon (0 kWp) |
| ESDL huishoudens (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 2114 assets, 1029 vraag (2011 kW), 1024 zon (456 kWp); zonprofiel max 0.81 W per Wp; 5 trafo's zonder woningen houden hun eigen vraag; S01 om 2026-04-25 13:00:00: ESDL -18.19 kW, simulatie -18.19 kW (zonder bestaande teruglevering) |
| ESDL essim (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 87 assets, 14 vraag (2011 kW), 14 zon (458 kWp) |
| ESDL huishoudens_wp (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 2114 assets, 1029 vraag (2011 kW), 0 zon (0 kWp) |
| ESDL essim_wp (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 96 assets, 14 vraag (2011 kW), 14 zon (458 kWp) |
| CGMES 3.0: geschreven, teruggelezen, zelfde aantallen en zelfde stroom door het onderstation | goed | 15 kabels, 16 trafo's, 14 belastingen; het voedende net komt terug als injectie van 2.026 MW; onderstation 2.026 MW origineel, 2.026 MW na teruglezen |

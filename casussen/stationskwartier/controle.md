# Controle Stationskwartier

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../../DISCLAIMER.md).

| Controle | Uitkomst | Toelichting |
|---|---|---|
| Profiel: heel jaar in kloktijd (35.040 kwartieren; alleen het wintertijd-uur dubbel en het zomertijd-uur leeg) | goed | 35040 rijen; 4 dubbele kwartieren op 26-10-2025 samengevoegd; gat op 2026-03-29 03:00:00 |
| Profiel: vlaggen in orde (>=10 aansluitingen, geen uitschieter) | goed |  |
| Week winter: 672 kwartieren | goed |  |
| Week zonnig: 672 kwartieren | goed |  |
| Trafo's: elke Liander-trafo met deze buurtcode zit in het net | goed | 24 trafo's, 10490 kVA, som pieken 3991 kW |
| Woningen in de casus: uniek, binnen de buurtgrens, elk aan één trafo | goed | 1604 woningen, 294 andere verblijfsobjecten |
| Net: ring gesloten met netopening | goed | 12.05 km |
| Ligging (Liander): elk ringsegment loopt over een echt middenspanningstracé; minstens 90% van de trafo's ligt binnen 15 m van een MS-kabel en elke trafo binnen 15 m van een LS-kabel | goed | 25 van 25 segmenten; 0 trafo('s) verder dan 15 m van een MS-kabel; trafo tot LS-kabel max 3.1 m; onderstation tot MS-kabel 13.3 m |
| Ligging (Liander): minstens 90% van de woningen in de casus via een laagspanningskabel aan haar trafo gekoppeld | goed | buurt 1912 woningen: 1604 in de casus (1492 via kabel, 112 via afstand), 308 hangen via de kabel aan een ander station en vallen buiten de casus; 534 kregen een andere trafo dan de dichtstbijzijnde; kabellengte mediaan 126 m, 95% onder 375 m |
| Loadflow: alle berekeningen geconvergeerd | goed | 5376 loadflows in 18 s |
| Vermogensbalans op het piekkwartier: onderstation = belasting + verlies (0-3%) | goed | 3.961 MW = 3.919 + 42.0 kW verlies (1.07%) |
| Tweede rekenkern (power-grid-model) geeft dezelfde spanning en trafobelasting | goed | grootste verschil spanning 0.00012 pu, trafobelasting 0.00 procentpunt |
| ESDL net (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 125 assets, 24 vraag (3991 kW), 0 zon (0 kWp) |
| ESDL huishoudens_kaal (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 1711 assets, 1610 vraag (3991 kW), 0 zon (0 kWp) |
| ESDL huishoudens (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 3315 assets, 1610 vraag (3991 kW), 1604 zon (714 kWp); zonprofiel max 0.48 W per Wp; 6 trafo's zonder woningen houden hun eigen vraag; S08 om 2026-01-05 13:00:00: ESDL 153.37 kW, simulatie 153.37 kW (zonder bestaande teruglevering) |
| ESDL essim (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 147 assets, 24 vraag (3991 kW), 24 zon (716 kWp) |
| ESDL huishoudens_wp (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 3315 assets, 1610 vraag (3991 kW), 0 zon (0 kWp) |
| ESDL essim_wp (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 165 assets, 24 vraag (3991 kW), 24 zon (716 kWp) |
| ESDL net (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 125 assets, 24 vraag (3991 kW), 0 zon (0 kWp) |
| ESDL huishoudens_kaal (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 1711 assets, 1610 vraag (3991 kW), 0 zon (0 kWp) |
| ESDL huishoudens (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 3315 assets, 1610 vraag (3991 kW), 1604 zon (714 kWp); zonprofiel max 0.81 W per Wp; 6 trafo's zonder woningen houden hun eigen vraag; S08 om 2026-04-25 13:00:00: ESDL 11.60 kW, simulatie 11.61 kW (zonder bestaande teruglevering) |
| ESDL essim (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 147 assets, 24 vraag (3991 kW), 24 zon (716 kWp) |
| ESDL huishoudens_wp (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 3315 assets, 1610 vraag (3991 kW), 0 zon (0 kWp) |
| ESDL essim_wp (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 165 assets, 24 vraag (3991 kW), 24 zon (716 kWp) |
| CGMES 3.0: geschreven, teruggelezen, zelfde aantallen en zelfde stroom door het onderstation | goed | 25 kabels, 26 trafo's, 24 belastingen; het voedende net komt terug als injectie van 3.961 MW; onderstation 3.961 MW origineel, 3.962 MW na teruglezen |

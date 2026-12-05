# Controle De Camp

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../../DISCLAIMER.md).

| Controle | Uitkomst | Toelichting |
|---|---|---|
| Profiel: heel jaar in kloktijd (35.040 kwartieren; alleen het wintertijd-uur dubbel en het zomertijd-uur leeg) | goed | 35040 rijen; 4 dubbele kwartieren op 26-10-2025 samengevoegd; gat op 2026-03-29 03:00:00 |
| Profiel: vlaggen in orde (>=10 aansluitingen, geen uitschieter) | goed |  |
| Week winter: 672 kwartieren | goed |  |
| Week zonnig: 672 kwartieren | goed |  |
| Trafo's: elke Liander-trafo met deze buurtcode zit in het net | goed | 12 trafo's, 4430 kVA, som pieken 1889 kW |
| Woningen in de casus: uniek, binnen de buurtgrens, elk aan één trafo | goed | 487 woningen, 189 andere verblijfsobjecten |
| Net: ring gesloten met netopening | goed | 8.90 km |
| Ligging (Liander): elk ringsegment loopt over een echt middenspanningstracé; minstens 90% van de trafo's ligt binnen 15 m van een MS-kabel en elke trafo binnen 15 m van een LS-kabel | goed | 13 van 13 segmenten; 0 trafo('s) verder dan 15 m van een MS-kabel; trafo tot LS-kabel max 2.3 m; onderstation tot MS-kabel 13.3 m |
| Ligging (Liander): minstens 90% van de woningen in de casus via een laagspanningskabel aan haar trafo gekoppeld | goed | buurt 622 woningen: 487 in de casus (487 via kabel, 0 via afstand), 135 hangen via de kabel aan een ander station en vallen buiten de casus; 190 kregen een andere trafo dan de dichtstbijzijnde; kabellengte mediaan 88 m, 95% onder 160 m |
| Loadflow: alle berekeningen geconvergeerd | goed | 5376 loadflows in 15 s |
| Vermogensbalans op het piekkwartier: onderstation = belasting + verlies (0-3%) | goed | 1.851 MW = 1.836 + 15.2 kW verlies (0.83%) |
| Tweede rekenkern (power-grid-model) geeft dezelfde spanning en trafobelasting | goed | grootste verschil spanning 0.00005 pu, trafobelasting 0.00 procentpunt |
| ESDL net (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 65 assets, 12 vraag (1889 kW), 0 zon (0 kWp) |
| ESDL huishoudens_kaal (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 546 assets, 493 vraag (1889 kW), 0 zon (0 kWp) |
| ESDL huishoudens (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 1033 assets, 493 vraag (1889 kW), 487 zon (217 kWp); zonprofiel max 0.48 W per Wp; 6 trafo's zonder woningen houden hun eigen vraag; S02 om 2026-01-05 13:00:00: ESDL 170.72 kW, simulatie 170.73 kW (zonder bestaande teruglevering) |
| ESDL essim (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 75 assets, 12 vraag (1889 kW), 12 zon (219 kWp) |
| ESDL huishoudens_wp (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 1033 assets, 493 vraag (1889 kW), 0 zon (0 kWp) |
| ESDL essim_wp (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 81 assets, 12 vraag (1889 kW), 12 zon (219 kWp) |
| ESDL net (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 65 assets, 12 vraag (1889 kW), 0 zon (0 kWp) |
| ESDL huishoudens_kaal (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 546 assets, 493 vraag (1889 kW), 0 zon (0 kWp) |
| ESDL huishoudens (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 1033 assets, 493 vraag (1889 kW), 487 zon (217 kWp); zonprofiel max 0.81 W per Wp; 6 trafo's zonder woningen houden hun eigen vraag; S02 om 2026-04-25 13:00:00: ESDL 99.41 kW, simulatie 99.43 kW (zonder bestaande teruglevering) |
| ESDL essim (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 75 assets, 12 vraag (1889 kW), 12 zon (219 kWp) |
| ESDL huishoudens_wp (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 1033 assets, 493 vraag (1889 kW), 0 zon (0 kWp) |
| ESDL essim_wp (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 81 assets, 12 vraag (1889 kW), 12 zon (219 kWp) |
| CGMES 3.0: geschreven, teruggelezen, zelfde aantallen en zelfde stroom door het onderstation | goed | 13 kabels, 14 trafo's, 12 belastingen; het voedende net komt terug als injectie van 1.851 MW; onderstation 1.851 MW origineel, 1.851 MW na teruglezen |

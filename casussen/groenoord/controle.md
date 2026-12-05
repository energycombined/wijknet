# Controle Groenoord

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../../DISCLAIMER.md).

| Controle | Uitkomst | Toelichting |
|---|---|---|
| Profiel: heel jaar in kloktijd (35.040 kwartieren; alleen het wintertijd-uur dubbel en het zomertijd-uur leeg) | goed | 35040 rijen; 4 dubbele kwartieren op 26-10-2025 samengevoegd; gat op 2026-03-29 03:00:00 |
| Profiel: vlaggen in orde (>=10 aansluitingen, geen uitschieter) | goed |  |
| Week winter: 672 kwartieren | goed |  |
| Week zonnig: 672 kwartieren | goed |  |
| Trafo's: elke Liander-trafo met deze buurtcode zit in het net | goed | 5 trafo's, 2390 kVA, som pieken 880 kW |
| Woningen in de casus: uniek, binnen de buurtgrens, elk aan één trafo | goed | 463 woningen, 205 andere verblijfsobjecten |
| Net: ring gesloten met netopening | goed | 4.64 km |
| Ligging (Liander): elk ringsegment loopt over een echt middenspanningstracé; minstens 90% van de trafo's ligt binnen 15 m van een MS-kabel en elke trafo binnen 15 m van een LS-kabel | goed | 6 van 6 segmenten; 0 trafo('s) verder dan 15 m van een MS-kabel; trafo tot LS-kabel max 14.7 m; onderstation tot MS-kabel 13.3 m |
| Ligging (Liander): minstens 90% van de woningen in de casus via een laagspanningskabel aan haar trafo gekoppeld | goed | buurt 1492 woningen: 463 in de casus (463 via kabel, 0 via afstand), 1029 hangen via de kabel aan een ander station en vallen buiten de casus; 40 kregen een andere trafo dan de dichtstbijzijnde; kabellengte mediaan 258 m, 95% onder 386 m |
| Loadflow: alle berekeningen geconvergeerd | goed | 5376 loadflows in 14 s |
| Vermogensbalans op het piekkwartier: onderstation = belasting + verlies (0-3%) | goed | 0.884 MW = 0.880 + 4.3 kW verlies (0.49%) |
| Tweede rekenkern (power-grid-model) geeft dezelfde spanning en trafobelasting | goed | grootste verschil spanning 0.00002 pu, trafobelasting 0.00 procentpunt |
| ESDL net (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 30 assets, 5 vraag (880 kW), 0 zon (0 kWp) |
| ESDL huishoudens_kaal (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 488 assets, 463 vraag (880 kW), 0 zon (0 kWp) |
| ESDL huishoudens (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 951 assets, 463 vraag (880 kW), 463 zon (206 kWp); zonprofiel max 0.48 W per Wp; 0 trafo's zonder woningen houden hun eigen vraag; S05 om 2026-01-05 13:00:00: ESDL 139.71 kW, simulatie 139.72 kW (zonder bestaande teruglevering) |
| ESDL essim (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 33 assets, 5 vraag (880 kW), 5 zon (206 kWp) |
| ESDL huishoudens_wp (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 951 assets, 463 vraag (880 kW), 0 zon (0 kWp) |
| ESDL essim_wp (winter): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 38 assets, 5 vraag (880 kW), 5 zon (206 kWp) |
| ESDL net (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 30 assets, 5 vraag (880 kW), 0 zon (0 kWp) |
| ESDL huishoudens_kaal (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 488 assets, 463 vraag (880 kW), 0 zon (0 kWp) |
| ESDL huishoudens (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 951 assets, 463 vraag (880 kW), 463 zon (206 kWp); zonprofiel max 0.81 W per Wp; 0 trafo's zonder woningen houden hun eigen vraag; S05 om 2026-04-25 13:00:00: ESDL 61.85 kW, simulatie 61.85 kW (zonder bestaande teruglevering) |
| ESDL essim (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 33 assets, 5 vraag (880 kW), 5 zon (206 kWp) |
| ESDL huishoudens_wp (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 951 assets, 463 vraag (880 kW), 0 zon (0 kWp) |
| ESDL essim_wp (zonnig): teruggelezen met pyESDL, alle poorten verbonden, elk profiel aanwezig | goed | 38 assets, 5 vraag (880 kW), 5 zon (206 kWp) |
| CGMES 3.0: geschreven, teruggelezen, zelfde aantallen en zelfde stroom door het onderstation | goed | 6 kabels, 7 trafo's, 5 belastingen; het voedende net komt terug als injectie van 0.884 MW; onderstation 0.884 MW origineel, 0.885 MW na teruglezen |

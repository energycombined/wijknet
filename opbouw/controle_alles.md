# Controle alle casussen

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../DISCLAIMER.md).

# Controle Noorderkwartier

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

# Controle Groenoord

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

# Controle Slaaghwijk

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

# Controle Marewijk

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

# Controle De Camp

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

# Controle Stationskwartier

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

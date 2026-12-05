# Valkuilen

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../DISCLAIMER.md).

Fouten die we bij het bouwen zelf maakten of tegenkwamen. Een model rekent ze allemaal zonder klagen door.

1. **Eenheden.** Een zonprofiel stond een factor duizend te klein in een eerder bestand. Niemand zag het, want "één paneel doet weinig" klonk plausibel.
2. **De verkeerde week.** De eerste week van december leek een goede wintertoets. Het koudste uur van het jaar gaf 1,7 keer zoveel warmtepompvraag. En de eerste week van juni leek een goede zonweek, tot het weer van dat jaar erbij kwam: de zonnigste week was eind april.
3. **Te veel woningen op een trafo.** In Groenoord hingen 1.492 woningen aan vijf trafo's, tot de kabelligging liet zien dat tweederde elders aan hangt. De conclusie "Groenoord loopt het eerst vol" verdween.
4. **Een piek zonder definitie.** De trafopiek van Liander leek een gemeten winterpiek. De datum erbij was 30 juni, bij bijna elke trafo dezelfde: waarschijnlijk een peildatum. Wat de piek precies is, staat nergens.
5. **Gemeten of berekend.** Het buurtprofiel ziet eruit als een meting. Voor kleinverbruik is alleen het jaartotaal gemeten.
6. **Rekennauwkeurigheid.** Een loadflow die "geconvergeerd" meldt kan er per knoop 5 kW naast zitten als de tolerantie ruim staat. Wij rekenen met 1e-7.
7. **Nominale spanning.** ESDL kent geen nominale trafospanning. 10 in plaats van 10,5 kV gaf 5% te hoge spanning.
8. **Zomertijd.** Het profiel staat in kloktijd: in oktober vier dubbele kwartieren, in maart een gat.
9. **Een batterij tegen kou.** Een tweeuursbatterij haalt een trafo niet onder zijn grens als de overbelasting een hele koude dag duurt.
10. **Weer uit een ander jaar.** De zon kwam eerst uit 2023 en de vraag uit 2025-2026. Dan valt een zonnige dag in het ene profiel op een bewolkte dag in het andere.
11. **Geldig is niet waar.** Een bestand dat door het schema komt kan nog steeds onzin bevatten.
12. **De hele trafopiek aan de woningen geven.** Eerst verdeelden we de trafopiek van Liander over de woningen erachter. Een woning kreeg zo mediaan 1,3 kW piek, ruim twee keer te veel: achter een trafo zitten ook winkels, kantoren en scholen, en welke woningen erachter zitten bepalen we zelf. Nu vertrekken we vanuit het buurtprofiel en CBS, en is de trafopiek alleen nog een toets (`docs/verdeling.md`).
13. **Elke woning een warmtepomp.** In vier van de zes buurten heeft 17 tot 61% van de woningen stadsverwarming. Die hebben geen gasprofiel en geen warmtepomp nodig.

## Wat helpt

- Twee rekenkernen naast elkaar (PowSyBl en power-grid-model).
- Elk bestand teruglezen en de som vergelijken met de bron.
- Bij elke uitkomst de vraag: is dit een orde van grootte die kan?

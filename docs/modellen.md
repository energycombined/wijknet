# Modellen die je hierop kunt loslaten

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../DISCLAIMER.md).

Tijden gemeten op een laptop, met de data klaar. Voor PyPSA en `opbouw/` eerst: `pip install -r requirements-extra.txt`.

| Model | Waarvoor | Hier | Tijd |
|---|---|---|---|
| [PowSyBl](https://www.powsybl.org) | loadflow, CGMES lezen en schrijven | `gereedschap/reken.py` | 672 loadflows in ongeveer 10 s |
| [power-grid-model](https://github.com/PowerGridModel/power-grid-model) | snelle loadflow voor distributienetten | tweede rekenkern in `opbouw/herbouw.py` | seconden |
| [PyPSA](https://pypsa.org) | optimaliseren: waar en hoe groot | `voorbeelden/pypsa_batterij.py` | installeren 20 s, een week 8 s |
| [PyPSA](https://pypsa.org) | goedkoopste route van het gas af: warmtepomp, warmtenet, verzwaren, batterij, buffervat | `voorbeelden/pypsa_gasvrij.py`, kosten in `voorbeelden/kosten.csv` | zes scenario's in een minuut (per uur) |
| [ETM](https://energytransitionmodel.com) | scenario voor een gemeente of land | `voorbeelden/etm_leiden.py` | 20 s, niets installeren |
| [ESSIM](https://github.com/ESSIM-Simulator) | energiebalans per kwartier op ESDL | ESSIM-varianten uit `opbouw/herbouw.py` | niet getest: heeft een draaiende server nodig |

## Wat elk model je vertelt

- **Loadflow (PowSyBl, power-grid-model):** loopt een trafo of kabel vol, en blijft de spanning binnen de band. Zegt niets over kosten of over wat je het best kunt doen.
- **PyPSA:** wat is de goedkoopste manier om binnen de grenzen te blijven. De uitkomst hangt sterk af van de kosten en grenzen die je opgeeft.
- **ETM:** wat betekent een keuze voor heel Leiden: energie, kosten, CO2. Kent geen wijknet.
- **ESSIM:** klopt de energiebalans over de tijd, ook met warmte en gas erbij. Rekent geen spanning.

Het rekenen kost seconden. De tijd zit in het klaarzetten van de data en het controleren van de uitkomst.

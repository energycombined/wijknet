# Onderstation: de zes ringen samen

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../DISCLAIMER.md).

Dezelfde zes buurten in één ESDL-bestand per week, voor wie op het niveau van het onderstation wil rekenen.

```bash
python3 gereedschap/reken.py onderstation/os_leiden_noord_zes_ringen_net_winter.esdl --naam onderstation
```

![Onderstation](overzicht_onderstation.png)

Alleen de net-versie staat in de repo. De versies voor ESSIM en met elke woning apart maak je met `opbouw/maak_esdl_onderstation.py`.

De twee ESDL-bestanden volgen de verdeling uit `docs/verdeling.md`. De afbeelding en `overzicht_resultaten.csv` zijn nog van de verdeling van vóór 2 december 2026.

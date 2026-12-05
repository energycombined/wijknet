# Een andere buurt of stad toevoegen

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../DISCLAIMER.md).

Alles in `casussen/` is gemaakt door `opbouw/herbouw.py`. Bovenin dat bestand staan drie instellingen:

```python
GEMEENTE = "Leiden"
BUURTEN = ["Noorderkwartier", "Groenoord", ...]
OS = dict(naam="OS Leiden Noord", lat=52.1675465, lon=4.4931732, ...)
```

Stappen:

```bash
cd opbouw
python3 herbouw.py bronnen                  # trafo's, buurtgrenzen, BAG, zon, profielen per buurt
python3 herbouw.py weer                     # straling en temperatuur van het profieljaar (KNMI, Open-Meteo)
python3 herbouw.py kabels                   # ligging van de kabels (Liander)
python3 herbouw.py casus "Noorderkwartier"  # per buurt: net, simulatie, ESDL, CGMES, controles
python3 herbouw.py overzicht
python3 maak_esdl_onderstation.py
python3 maak_repo.py                        # zet alles in de mappen van deze repo
```

Wat je nodig hebt:

- De twee landelijke bestanden met gebiedsprofielen (2,3 GB, niet in deze repo; ook de uittreksels per buurt staan er niet in). Zonder deze bestanden kun je de casussen wel gebruiken maar niet opnieuw opbouwen. Download ze bij [Partners in Energie](https://data.partnersinenergie.nl/producten/energiegebiedsprofielen) en zet de omgevingsvariabele `GEBIEDSPROFIELEN_DIR`.
- Een gemeente in het gebied van Liander. Alleen Liander publiceert per trafo de capaciteit en de gemeten piek.
- Een onderstation met een bekende plek (OpenStreetMap).

Elke casus krijgt 23 controles. Lees `controle.md` voordat je de uitkomst gebruikt.

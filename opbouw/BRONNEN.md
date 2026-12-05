# Bronnen en licenties

> **Let op: dit is een met AI gegenereerd experiment, gemaakt voor een AI-workshop.** Het bevat nadrukkelijk geen door TNO gevalideerde aannames, cijfers, data of oplossingen. Zie [DISCLAIMER.md](../DISCLAIMER.md).

| Dataset | Eigenaar | Waar | Licentie | In deze repo |
|---|---|---|---|---|
| Netbewust publiek laden 2026-01 (trafo's) | Liander | liander.nl, open data | open data Liander: nagaan | `bronnen/liander_trafos.csv` |
| Liander Open Data Elektra (ligging kabels en stations) | Liander | ArcGIS, `services1.arcgis.com/v6W5HAVrpgSg3vts` | CC-BY 4.0 | uitsnede Leiden-Noord |
| Energiegebiedsprofielen | gezamenlijke netbeheerders, beheer EDSN | data.partnersinenergie.nl | niet vastgesteld | **niet in de repo**; zelf downloaden. De ESDL-bestanden bevatten alleen de daaruit afgeleide vorm per buurt |
| BAG verblijfsobjecten | Kadaster | PDOK WFS | publiek domein (CC0) | per buurt |
| Wijk- en buurtkaart 2025 | CBS | via Zenmo/gebiedsprofielen | CC-BY 4.0 | grenzen van Leiden |
| OpenStreetMap | OSM-bijdragers | Overpass, tegels | ODbL; vermeld "© OpenStreetMap" bij kaarten | in de kaartplaatjes |
| Uurgegevens straling en temperatuur, station 215 Voorschoten | KNMI | daggegevens.knmi.nl/klimatologie/uurgegevens | open data KNMI (CC-BY 4.0) | `bronnen/weer_knmi_voorschoten.json` |
| Historisch weer (ERA5), straling op schuin vlak | Open-Meteo | archive-api.open-meteo.com | CC-BY 4.0 | `bronnen/weer_openmeteo.json` |
| PVGIS 5.3 (alleen voor de ijking en als terugval) | Europese Commissie, JRC | re.jrc.ec.europa.eu | vrij te gebruiken met bronvermelding | `bronnen/pvgis_leiden_2023.json` |

De woningbestanden bevatten adressen uit de BAG met een **berekende** vraag per woning. Dat is geen meting en zegt niets over het werkelijke verbruik op dat adres.

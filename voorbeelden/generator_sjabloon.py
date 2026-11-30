#!/usr/bin/env python3
"""Sjabloon voor een eigen aanpassing aan een ESDL-bestand met pyESDL.

Kopieer naar werk/<naam>.py en draai het: het schrijft werk/<naam>.esdl (zelfde naam als het script) en het zijbestand.
Het bronbestand blijft ongemoeid. Daarna:  python3 gereedschap/reken.py werk/<naam>.esdl --naam <tafel>

De werkwijze (script bewaren, nooit XML met de hand bewerken, id's toekennen) komt uit skills/esdl-authoring/SKILL.md."""
import shutil, uuid
from pathlib import Path
from esdl import esdl
from esdl.esdl_handler import EnergySystemHandler

HIER = Path(__file__).resolve()
UIT = HIER.with_suffix(".esdl")                                   # uitvoer heeft altijd dezelfde naam als dit script
BRON = HIER.parents[1] / "casussen/noorderkwartier/esdl/noorderkwartier_net_winter.esdl"
assert BRON.resolve() != UIT, "bron en uitvoer mogen niet hetzelfde bestand zijn"

esh = EnergySystemHandler()
es = esh.load_file(str(BRON))
es.name = "Noorderkwartier " + HIER.stem                          # laat de buurtnaam erin staan: daaraan herkent het bord de buurt
es.id = str(uuid.uuid4())

# --- jouw aanpassing hier. Zoek klassen en eenheden eerst op:  python3 gereedschap/schema.py Battery
# for a in es.eAllContents():
#     if isinstance(a, esdl.Transformer): print(a.id, a.name)

for o in es.eAllContents():                                       # elk nieuw object een id, anders ontstaan '//@'-verwijzingen
    if hasattr(o, "id") and not o.id:
        o.id = str(uuid.uuid4())
esh.save(filename=str(UIT))
shutil.copyfile(BRON.with_suffix(".electrical.json"), UIT.with_suffix(".electrical.json"))   # impedanties en trafogegevens
assert '"//@' not in UIT.read_text(), "er zijn objecten zonder id"
los = [(a.name, p.name) for a in es.eAllContents() if hasattr(a, "port") for p in a.port if not p.connectedTo]
print(f"geschreven: {UIT.name}; poorten zonder verbinding: {len(los)}", los[:5])

---
name: esdl-authoring
description:
  Write or modify an ESDL file with pyESDL in the sandbox. Use for new files and for edits to an existing file. The two
  paths differ only in their entry point.
---

# ESDL authoring

Do not create or overwrite `.esdl` files with generic file tools or inline execution. Persist the same-stem pyESDL
generator and call the native `generate_esdl` tool; the sandbox blocks common direct `.esdl` writes and uploads.

Follow the general ESDL authoring boundary in `AGENTS.md`. This skill provides the detailed pyESDL patterns, generator
layout, ID assignment, and structural validation needed to implement that boundary.

The same-stem generator is mandatory for every output. Put all Python that creates or mutates the ESDL in
`/workspace/<output-name>.py`, including edits, profiles, connections, and merges. Use `execute` to run that persisted
file and to perform read-only inspection or validation; never leave the authoring logic only in an inline execution
snippet or a differently named script. When extending a supplied ESDL, keep the supplied input unchanged and choose a
new output stem, for example `/workspace/electricity_demands_with_producer.py` and
`/workspace/electricity_demands_with_producer.esdl` reading `/workspace/electricity_demands.esdl`.

Do not type an independent output filename into the generator. Derive its default output path from the generator's own
filename and reject any override whose stem differs. This makes a mismatched pair fail before it can overwrite an ESDL:

```python
from pathlib import Path


GENERATOR_FILE = Path(__file__).resolve()
OUTPUT_FILE = GENERATOR_FILE.with_suffix(".esdl")


def require_matching_output(output_file: str | Path) -> Path:
    output_path = Path(output_file).resolve()
    if output_path.stem != GENERATOR_FILE.stem:
        raise ValueError(
            f"Generator {GENERATOR_FILE.name} cannot write {output_path.name}; filename stems must match"
        )
    return output_path
```

Call `require_matching_output` before loading or mutating the source ESDL. A generator named after the supplied source,
such as `Electricity demand.py`, must not write a derived output such as `Electricity demand-pv.esdl`; create the new
same-stem generator `Electricity demand-pv.py` first, leaving the supplied source untouched. Before every generator run
and every hand-off, list the selected generator, input, and output paths, verify
`Path(generator).stem == Path(output).stem`, and verify that the input path is not the output path. Treat a mismatch as
a blocking validation error, even if the output ESDL otherwise reloads successfully.

If `generate_esdl` returns a tool error, read the generator traceback, inspect the relevant pyESDL API, repair the
persisted generator, and call `generate_esdl` again. Do not treat a failed run or an existing output from an earlier run
as a completed model.

All ESDL content changes must be made programmatically through pyESDL. Never patch, search-and-replace, or hand-edit the
serialised `.esdl` XML, including profile XML, IDs, references, quantities, or connections. When a matching generator
exists, repair or extend that generator and regenerate the output from the generator's original input. Do not load the
latest generated output as the mutable starting point, and do not change the generator's source path to its own output.
Reload a generated output only for read-only inspection and validation. Loading an ESDL for mutation is permitted only
when bootstrapping a generator from a user-supplied input or an orphaned ESDL with no matching generator. If pyESDL
cannot load such an input, restore a valid source copy rather than editing the XML to make it loadable.

Every newly produced ESDL must set a meaningful `EnergySystem.name` and assign a fresh `EnergySystem.id`; do not reuse
the source system's name or id for a new output. Keep the generated name aligned with the output purpose and call
`uuid.uuid4()` for the new system id before saving. `assign_missing_ids` must still assign IDs to any other objects that
do not already have one.

In this skill, "rebuild with pyESDL" means "write or update the generator, load the supplied input with
`EnergySystemHandler.load_file`, mutate that object graph, and save a new output". It never means manually recreating
the XML or replacing the input with a newly invented system. If the XML looks difficult, inspect it through pyESDL and
continue with the generator-backed edit.

`create_empty_energy_system` only assigns an id to the energy system, instance, and area. Every other object you
construct (carriers, assets, ports) starts with no id. pyESDL does not require one to run, but a reference to an object
with no id (e.g. a port's `carrier`) serializes as an EMF path fragment
(`carrier="//@energySystemInformation/@carriers/@carrier.0"`) instead of `carrier="<uuid>"`. That is a silent
correctness bug, not a validation error, so it will not surface unless you check for it. Always run
`assign_missing_ids(es)` below immediately before every `esh.save(...)`, no matter how small the change, so this never
depends on remembering it per element type:

```python
import uuid


def assign_missing_ids(es):
    if not es.id:
        es.id = str(uuid.uuid4())
    for obj in es.eAllContents():
        if hasattr(obj, "id") and not obj.id:
            obj.id = str(uuid.uuid4())
```

## ESDL references

ESDL uses reference wrapper objects such as `BuildingUsageReference`, `DataSourceReference`, `MatterReference`,
`MeasureGroupReference`, `MeasureReference`, `ProfileReference`, and `QuantityAndUnitReference`. A wrapper identifies
the relationship; its `reference` property identifies the target object.

When inspecting an ESDL loaded with pyESDL, inspect both objects. Keep the wrapper type visible so the relationship is
clear, then resolve `wrapper.reference` and report the target's class, name, ID, and relevant set attributes. A resolved
reference is present metadata, not a missing value. In particular, a resolved `QuantityAndUnitReference` supplies the
referenced `QuantityAndUnitType`; do not ask the user to confirm it again or report it missing just because the XML uses
a reference wrapper. Report a reference as unresolved only when its loaded `reference` target is actually `None`.

When creating a reference, point the wrapper at the existing target object from the same loaded ESDL resource. Do not
copy the target into the wrapper, create a duplicate target, or assign a raw ID string where pyESDL expects an object.
During a merge, remap references through the source-to-output object mapping so each wrapper targets the corresponding
object in the output resource. Redact credential-like values when displaying referenced `DataSource` details.

## Create

For a new ESDL named `/workspace/<name>.esdl`, first create its generator as `/workspace/<name>.py`, with the exact same
filename stem. For example, `/workspace/Electricity demand-pv.py` must generate `/workspace/Electricity demand-pv.esdl`.
Keep this script as the source of truth: make every later structural change in the script, run it, and overwrite the
matching `.esdl`. Do not leave an ESDL created only by an inline `execute` command or a script with a different name.
Before reporting completion, verify that both files exist and that running the generator in a clean output path
reproduces the ESDL.

```python
import uuid

from esdl import esdl
from esdl.esdl_handler import EnergySystemHandler

esh = EnergySystemHandler()
es = esh.create_empty_energy_system(
    name="ES1 generated",
    es_description="",
    inst_title="instance 1",
    area_title="Area 1",
)
es.id = str(uuid.uuid4())
area = es.instance[0].area
turbine = esdl.WindTurbine(name="WT1", power=5.0)
turbine.geometry = esdl.Point(lat=52.4574139, lon=4.6116211)
area.asset.append(turbine)
# add carriers, assets, and ports here
assign_missing_ids(es)
esh.save(filename="mini.esdl")
```

## Edit

For an ESDL supplied by the user and a separate requested output, leave the supplied source at its original path and
name. Create a new same-stem generator and output for the derived model; the generator loads the supplied source path,
and the derived output must not overwrite it. Keep the script as the source of truth for all later edits, and before
reporting completion verify that the source, generator, and derived output exist and that the generator reproduces the
output.

When the user selects an existing `.esdl` to continue from, first look for the matching `<name>.py` in the same
workspace and update it when available. If the matching generator is missing, leave the selected source unchanged and
create a new generator/output stem that loads it with `EnergySystemHandler.load_file` before saving the derived ESDL.

For an ESDL created during the current conversation, update the matching `/workspace/<name>.py` and rerun it to
overwrite `/workspace/<name>.esdl`. Do not create a separate input copy for conversation-created artefacts. Every
`.esdl` produced by the agent must have a corresponding same-stem `.py` generator before it is reported, uploaded, or
sent to MapEditor. Never repurpose a differently named generator that happens to contain an `OUTPUT_FILE` constant
pointing at the selected ESDL. The generator must continue to build from scratch or load its preserved original input;
it must never load its own generated `<name>.esdl` and apply only the newest change on top.

After every successful `generate_esdl` call, use its baseline and output metadata for the detailed diff view. Keep the
user-facing model filenames stable across follow-up changes: `<name>.py` and `<name>.esdl`. For a new model, compare an
empty baseline. For an edit, use the unchanged supplied source as the baseline. For a follow-up change to an existing
generated model, pass its current ESDL as the `baseline_path` argument to `generate_esdl`. Do not create a new numbered
set of user-facing files.

Always pass a `title` of at most six words that names the overall change made for the user's current request so far,
in the user's terms (for example "Add 3 MW solar park"). When one request needs several `generate_esdl` calls, the
title of the last call names the whole request in the model history.

The workspace is shared by all conversations. Before editing an existing model, read its generator again: another
conversation or the user may have changed it since you last looked.

The detailed diff view compares loaded pyESDL object graphs by stable IDs. Include created, updated, and removed assets,
carriers, ports, profiles, and relevant system metadata. Keep geometry separate from descriptive attributes. Do not
compare raw XML text, because pyESDL serialisation order and generated IDs can create noise. In the final response,
describe the relevant changes concisely.

If an execution has already produced an `.esdl` without a generator, stop treating that file as the source of truth:
leave it unchanged, create a new generator/output stem that loads it with `EnergySystemHandler`, make the requested
mutation through pyESDL, and save the derived ESDL. Do not patch the orphaned output to make it pass validation.

End every successful ESDL authoring response with concise closing remarks in this order:

List only files created or edited by the current request. Do not list every file in the workspace or unchanged source
files that were merely used as inputs.

```text
Created and validated the ESDL.

Files in the workspace:

- `<name>.esdl`
- `<name>.py`

Summary:

- <what was created or changed>

<state any intentional omissions or unresolved user decisions, such as leaving assets unconnected>

```

Use only facts established by the generator, validation output, and the user's request. Do not claim that profiles,
connections, or hand-offs succeeded unless they actually did. Keep validation details internal unless the user asks for
them.

```python
from esdl.esdl_handler import EnergySystemHandler

esh = EnergySystemHandler()
es = esh.load_file("mini-source.esdl")
# locate the target and mutate it, for example:
# es.instance[0].area.asset[0].commissioningDate = "2025-01-01T00:00:00.000000+0000"
assign_missing_ids(es)
esh.save(filename="mini.esdl")
```

## Merge

Treat combining ESDL files as a new authoring workflow, not as a normal edit. First clarify whether the user wants to
combine independent systems, add assets from one file to another, merge matching assets, or combine networks and
reconnect them. Do not silently choose between these meanings.

Load every source with `EnergySystemHandler.load_file` and inspect the source object graphs before mutating anything.
Compare the energy-system metadata, areas, carriers, assets, ports, profiles, IDs, and existing connections. Preserve
the source files and create a new same-stem generator and output for the merged system.

Do not append arbitrary objects from one loaded ESDL resource directly into another. Their containment and references
belong to their original EMF resource. Instead, construct the output object graph through pyESDL and maintain explicit
source-to-output mappings for:

- source energy systems, areas, carriers, assets, ports, and profiles;
- old IDs to new IDs; and
- source ports to their corresponding output ports for connection rebuilding.

Use a fresh output `EnergySystem.id`, and assign fresh IDs to copied objects. Deduplicate carriers only when the user
has confirmed that they represent the same carrier; assets that share a carrier in the output must reference the same
output carrier object. Resolve duplicate asset names, IDs, areas, and profile names explicitly. Do not silently suffix,
overwrite, or discard duplicates.

Rebuild connections only after the output assets, ports, and carriers exist. Resolve connections from the inspected
source ports, preserve reciprocal references, and create separate conductor routes where required. Copy or recreate
profiles deliberately, especially database-backed profiles and their database configuration; do not assume that a
profile reference from one source resource remains valid in the output resource.

For complex files, use small helper functions such as `copy_carrier`, `copy_asset`, `copy_port`, and `reconnect_ports`,
each accepting an explicit source-to-output mapping. For simpler files, a normalised intermediate table of carriers,
assets, ports, profiles, and connections may be easier to validate than a generic deep copy.

Save the merged output through pyESDL, reload it, and validate that all expected assets and carriers are present, IDs
are unique, references point into the output resource, profiles are attached to the intended ports, and connections are
reciprocal. Do not report or hand off the merge until the generator reproduces the validated output.

For edits, `read_file` the target `.esdl` first so you know which elements and IDs are already in play.

Before changing connections, inspect the loaded object graph, not just the ESDL class schema or the asset names. The
file is authoritative for the ports actually present on each asset. For every candidate asset, print its concrete class,
name, geometry, and each port's concrete class, name, carrier, and existing `connectedTo` targets:

```python
for asset in es.eAllContents():
    if not hasattr(asset, "port"):
        continue
    print(asset.eClass.name, asset.name, asset.geometry)
    for port in asset.port:
        targets = [getattr(target.eContainer(), "name", None) for target in port.connectedTo]
        print(" ", port.eClass.name, port.name, getattr(port.carrier, "name", None), targets)
```

Do not infer that a Battery, producer, demand, or conductor has a particular port direction from its class name or a
schema lookup. If the loaded file lacks the required `InPort` or `OutPort`, report that concrete blocker and do not
pretend that a connection was made. If the asset model permits the missing port to be added, add it with the carrier
already used by the asset and validate the result; otherwise ask only the specific question needed to resolve the model.

If `connectedTo.append(...)` raises a pyEcore type or reference error, treat that as a diagnostic result, not a stopping
condition. Inspect the failed port's `connectedTo` feature (`eType`, multiplicity, and opposite reference when present),
inspect at least one existing valid connection in the same file, and compare the concrete port classes on both sides.
Then retry with the direction and reference shape demonstrated by the loaded model. Do not catch the exception and
report that the ESDL is impossible, and do not keep retrying permutations without inspecting the model. After a
successful mutation, save and reload before declaring the connection valid.

The diagnostic must be a separate read-only step before the next mutation. At minimum, print the reference metadata and
the first existing connection, if one exists:

```python
feature = port.eClass.findEStructuralFeature("connectedTo")
print(
    port.eClass.name,
    feature.eType.name if feature and feature.eType else None,
    feature.lowerBound if feature else None,
    feature.upperBound if feature else None,
    feature.eOpposite.name if feature and feature.eOpposite else None,
)
for candidate in es.eAllContents():
    if hasattr(candidate, "connectedTo") and candidate.connectedTo:
        print("existing connection", candidate.eClass.name, candidate.name, candidate.connectedTo[0])
        break
```

Do not make a second blind connection attempt before this diagnostic has produced output. If the diagnostic is
inconclusive, inspect the pyESDL implementation or a known-good example next. Once the user has already said "try
again", continue through this diagnostic, mutation, validation, and requested hand-off without asking permission again.

## Practices

- Before setting any class, attribute, or enum value: call `esdl_schema_lookup` once with every needed class in
  `queries`. Do not guess names, types, or units.
- When a generator creates or replaces a profile, load `profile-handling` and use `create_time_series_profile`,
  `create_date_time_profile`, or `create_data_table_profile` while writing the generator. Do not use direct profile
  constructors or manual `profileQuantityAndUnit` assignment.
- One structural change per `execute`, then validate.
- Multi-valued containment references (`.instance`, `.asset`, `.port`, `.carrier`, ...) are `EOrderedSet`. Index with
  `[i]` to reach one element, iterate to visit all, `.append(...)` to add. Do not call `.attr` on the container.
  Single-valued references like `Instance.area` return the target object directly.
- Downstream simulators (ESSIM in particular) reject assets without at least one port and a carrier reference.
  `esh.save()` itself does not enforce this; add ports and carriers if the file is destined for simulation.
- Create only the assets and relationships the user requested. Do not infer profiles, control strategies, costs, or
  extra assets beyond what was listed. It is appropriate to add the ports and carriers needed to define each requested
  asset. Whether to also connect those ports depends on what the request implies, not only on an explicit "connect them"
  instruction:
  - If the user asked for a standalone asset or a set of assets with no stated relationship, leave the ports unconnected
    and ask before adding cables, pipes, or other network assets.
  - If the user describes a system meant to work together (a demand fed by producers and conversions, anything headed
    for an ESSIM run, or a scenario built with `essim-scenario-design`), connections are part of the request even when
    not spelled out asset-by-asset: every port that participates in an energy flow needs a physical route (see
    Connections below) before the model is complete. A set of assets with matching ports and no connections is not a
    partially-finished version of that request, it is a different, broken one.
  - When it is genuinely ambiguous which of the two the user means, ask.
- When a value comes from your own knowledge rather than from the user, a user file or a saved download (for example a
  typical efficiency the user agreed to), keep it visible as an assumption: read it from a named input file such as
  `assumptions.csv` that states the basis of each value, or set it as a named, commented constant at the top of the
  generator. Read downloaded data from its saved workspace file instead of fetching it inside the generator. The model
  history lists the files a generator read and marks those with no recorded source.
- Every asset needs a `geometry`. See the Geometry section below.
- After every save, `execute` a check that the file contains no `//@` fragment references (`grep -c '"//@' <file>`
  should be `0`). Their presence means some object is missing an id; re-run `assign_missing_ids` and re-save rather than
  patching the serialized reference by hand.
- After every save of a system meant to work together (see the connection rule above), `execute` a check that counts
  ports with an empty `connectedTo`, the same way the `//@` check above catches missing ids mechanically instead of by
  eye:

  ```python
  from esdl.esdl_handler import EnergySystemHandler

  esh = EnergySystemHandler()
  es = esh.load_file("<name>.esdl")
  unconnected = [
      (asset.name, port.name)
      for asset in es.eAllContents()
      if hasattr(asset, "port")
      for port in asset.port
      if not port.connectedTo
  ]
  print(f"unconnected ports: {len(unconnected)}", unconnected)
  ```

  A non-empty result means the script never wired those ports; add the missing conductor and `connectedTo` pairs and
  re-save rather than reporting completion. Skip this check only for a request that explicitly asked for standalone or
  intentionally disconnected assets.

- If you need an API idiom you do not remember (resource cloning, profiles), follow the routing in `AGENTS.md` to the
  pyESDL docs.
- A profile is attached to a port's `profile` collection, not to an asset. Resolve the concrete port first. For demand
  or input data use an `InPort`; for production or output data use an `OutPort`. If the direction is unclear, ask the
  user before mutating the ESDL. If no suitable port exists, inspect the asset model and report the missing endpoint
  rather than appending `profile` to the asset or inventing a port.
- `power` is an EDouble. Use float values such as `500_000.0`, not integer literals such as `500_000`.

## Geometry

Every asset needs a `geometry`. Without it the ESDL will not render on a map and downstream tools reject it.

`Geometry` itself is an abstract EClass; do not instantiate `esdl.Geometry(...)`. Assign a concrete subclass instead:
`Point`, `Line`, `Polygon`, `MultiPolygon`, `MultiLine`, `WKT`, `WKB`. Two shapes cover almost everything:

- **Point** for stationary assets (producers, consumers, conversion, storage, generic point assets). Example classes in
  the wild: `GenericProducer`, `WindTurbine`, `PVInstallation`, `HeatingDemand`, `ElectricityDemand`, `HeatPump`,
  `GasHeater`, `Battery`.
- **Line** for transport assets that connect two points along a route (`Pipe`, `ElectricityCable`, and other subclasses
  of `AbstractConductor`). A Line is a sequence of `Point`s in order, starting upstream and ending downstream. Connect
  its ports to the asset ports, but inset its first and last geometry Points by $5\%$ of the route from the asset
  locations. This leaves the connection visible in MapEditor instead of drawing the line beneath the assets.

`Area` has an optional geometry (`Polygon`). Do not add one unless the user asks for it or a downstream tool needs it. A
named `Area` without a polygon is normal and matches the common ESDL usage.

**Idiom.** From the pyESDL Quickstart:

```python
from esdl import esdl

# Point asset:
wind_turbine.geometry = esdl.Point(lat=52.6030475337285, lon=4.729614257812501)

# Line asset (cable/pipe): geometry inset by 2% at each end.
line = esdl.Line()
line.point.append(esdl.Point(lat=53.43722863500182, lon=5.672144551108203))  # near the producer
line.point.append(esdl.Point(lat=53.441036542100036, lon=5.680274963378907))
line.point.append(esdl.Point(lat=53.43903239284884, lon=5.708873749142497))  # near the consumer
cable.geometry = line
```

CRS defaults to `WGS84`; do not set it manually.

**Where does the coordinate come from.**

1. **User specified a place or coordinates.** If the user gave a place name ("wind turbine at IJmuiden"), resolve it
   with the `geocode` tool and use the returned `lat`/`lon`. If the user gave explicit coordinates, use them verbatim.
2. **User did not specify.** Call `ask_user` before saving. Ask concretely, one question per missing location, for
   example: `"Where should the WindTurbine 'WT1' be placed? Give a place name or 'lat, lon'."`. Then `geocode` the
   answer if it is a name.
3. **Line routing.** Connect the conductor ports to the asset ports, then place the first and last geometry points close
   to, but not on, the connected assets. Inset each endpoint by $2\%$ of the route, including for a straight two-point
   Line. Intermediate points shape the route on the map.

When the user asks to add a connection, follow this routing sequence before editing the ESDL:

1. Ask whether the request is a physical connection through a conductor or network asset, or an explicitly logical
   direct connection. Recommend a physical conductor for normal energy-system routes. Do not silently choose direct
   port-to-port references.
2. For a physical connection, identify the conductor class from the carrier when possible, for example
   `ElectricityCable` for electricity or `Pipe` for gas or heat. Ask the user to choose the conductor type when more
   than one model is plausible or the carrier does not determine it.
3. Identify the upstream `OutPort`, downstream `InPort`, carrier, and selected conductor class. Do not connect asset
   names without resolving their ports.
4. If both asset locations are known and no route was requested, use a straight route and compute the 2% endpoint inset.
   Do not place the conductor geometry endpoints on the asset points.
5. If the route should follow streets, existing infrastructure, or a specified path, ask for route coordinates or a
   route source before creating intermediate `Line` points. Do not invent a detailed route.
6. Confirm the route assumptions when they affect the model, then connect both conductor-port pairs and assign the same
   carrier object throughout the physical route.

For a batch request that derives relationships between existing assets, use a deterministic relationship-edit workflow:

1. Collect the requested source and target asset classes from the loaded file and verify the attributes needed by the
   selection rule, such as geometry, carrier, name, or id.
2. Apply the stated selection rule, such as nearest distance or an explicit mapping, and record the selected assets and
   any derived values before mutation. Do not silently substitute an asset class, use insertion order as a proxy for a
   missing rule, or hide ties and missing candidates.
3. Resolve the actual ports, directions, carriers, and existing connections from the loaded objects. Do not connect by
   asset name alone or assume that a class has a particular port layout.
4. Create only the requested relationship objects, such as conductors, and connect both ends reciprocally. Give each
   physical route its own conductor and conductor ports; do not reuse ports or create an accidental junction.
5. Save through pyESDL, reload the output, and validate the requested relationships, reciprocal references, carrier
   identity, unique ports, and the recorded selection rule.
6. Only after validation passes, perform the requested hand-off, such as pushing to MapEditor, and report the output
   path, selected relationships, validation result, and hand-off result.

For nearest-neighbour requests, calculate distances from the loaded geometries and report the selected names and
distances. If a source has no geometry, a compatible target is absent, or the nearest candidates are tied, stop with
that specific unresolved condition rather than inventing a selection. If one source intentionally connects to several
targets, make the branching rule explicit and create a separate physical route for each target.

Once the user confirms an ambiguous choice or says to continue, carry out the remaining edit and validation in the same
workflow. Do not stop with a speculative explanation, ask whether to continue again, or report a plan as if it were a
completed ESDL.

**Ambiguity.** When `geocode` returns several candidates, show the top result's `display_name` back to the user and
confirm before committing. Do not silently pick the first match for anything more specific than a well-known city or
region.

**Precision.** `geocode` returns 6 or 7 decimals; keep them as-is. Do not round to a tidy number, the extra precision
costs nothing and preserves the source.

## Connections

Choose a conductor from the connected **ports**, not from the asset names. A conversion asset can connect to several
carriers, for example a `HeatPump` can use an electricity `InPort` and/or one or two heat `InPort`(s), and one or two
heat `OutPort`(s).

- A normal physical connection is `upstream OutPort -> conductor InPort -> conductor OutPort -> downstream InPort`. Do
  not connect two non-conductor asset ports directly unless the user explicitly requests a logical connection without a
  cable or pipe.
- The two asset ports and both conductor ports must reference the same carrier object. Never connect electricity, heat,
  gas, or another carrier to a different carrier.
- Use `ElectricityCable` for an `ElectricityCommodity`. Use `Pipe` for `GasCommodity` and `HeatCommodity`.
- Create one conductor with one `InPort` and one `OutPort` per physical route. For multiple producers or consumers,
  create separate conductors. Do not use a multi-input or multi-output `Pipe` or `ElectricityCable` as a junction.
- Never use `asset.port[0]` as a connection endpoint. Select the endpoint by inspecting the concrete type, for example
  `next(port for port in asset.port if isinstance(port, esdl.InPort))`, then verify its carrier and existing
  connections. An `OutPort -> OutPort` or `InPort -> InPort` attempt is a model error, not a pyEcore quirk.
- A Battery `OutPort` represents discharge and cannot receive the output of a conductor. To charge a battery, resolve an
  actual compatible `InPort` from the loaded asset. If none exists, do not connect a cable to the battery's output port
  or invent a port direction; report the missing charging endpoint and inspect the battery model before changing the
  asset.
- Give each conductor a `Line` that starts near its upstream asset and ends near its downstream asset. Do not reuse a
  line geometry for a different route. The connector end should be somewhat inset from the asset location so the line is
  visible in MapEditor. See the Geometry section above.
- Before introducing an unfamiliar carrier or transport class, include it in the batched `esdl_schema_lookup` call.

### Split an existing conductor

Before splitting a cable or pipe, read
`/skills/esdl-authoring/examples/split-conductor.py`. Its `split_conductor` helper works on the loaded pyESDL model;
it does not require MapEditor sessions, project-manager dictionaries, or UI connection lists.

Copy the helper and its supporting functions into the same-stem workspace generator. Resolve the conductor and its
owning `Area` or `Building` from the original input model, then call
`split_conductor(conductor, {"lat": latitude, "lng": longitude}, mode, container)`.
Use `mode="connect"` to join the two segments directly, or `mode="add_joint"` when a Joint is requested. Do not insert
a Joint or add a branch unless the user requested it. The return value is `(first_segment, second_segment, joint)`,
where `joint` is `None` in `connect` mode.

The helper requires a `Line`, exactly one `InPort` and one `OutPort`, and the same carrier object on both ports.
Verify that the geometry runs from the InPort end towards the OutPort end before calling it; port collection order is
not a direction rule. The supplied coordinate selects the nearest segment and is inserted verbatim, not snapped to
the original route. Confirm the location if this would change the intended route.

The outer port objects, their profiles, IDs, and existing connections are retained. New segments and copied metadata
receive fresh IDs; each segment gets its own geometry and an approximate horizontal length in metres. Geometry points
are copied rather than moved between containment collections. Copied costs and other extensive quantities are not
apportioned between segments; resolve their treatment before reporting a completed model. Check references to the
removed conductor and explicitly update any that should target the new segments.

The helper does not save a file. Call `assign_missing_ids`, save through `generate_esdl`, reload, and check both outer
connections, the inner connection or Joint, carrier identity, unique IDs, metadata references and segment geometries
before reporting success.

## Reference examples

Before authoring any new ESDL, `read_file` one of these first, even for a simple ask. Match their conventions: UUID
`id`s (not readable strings), and `geometry` (`Point`/`Line`) on every asset.

- `/skills/esdl-authoring/examples/Ameland.esdl`: a profiled Ameland system with a generic producer, heat pump, gas
  heater, heating demand, carriers, pipes, and an electricity cable.
- `/skills/esdl-authoring/examples/carriers-and-ports.py`: create `ElectricityCommodity` and `GasCommodity`, then assign
  them to producer, consumer, and conversion ports. Read this before adding carriers or ports.
- `/skills/esdl-authoring/examples/cable-pipe-connections.py`: connect a producer, conversion asset, and demand through
  a `Pipe` and `ElectricityCable`, each with a two-point `Line` geometry. Read this before adding transport assets or
  connections.
- `/skills/esdl-authoring/examples/split-conductor.py`: split an existing cable or pipe while preserving its outer
  ports and connections, either joining the segments directly or inserting a Joint. Read this before splitting an
  existing route.

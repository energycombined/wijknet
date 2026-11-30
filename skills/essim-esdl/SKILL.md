---
name: essim-esdl
description:
  Author ESDL for use with ESSIM using the documented asset attributes, operation modes, profiles, and control
  strategies. This skill provides modelling guidance only; it does not validate or run an ESDL in ESSIM.
---

# ESSIM ESDL authoring

Use this skill when the user intends to run an ESDL in ESSIM. It supplements `esdl-authoring`; it does not replace the
pyESDL workflow, schema lookups, ID assignment, geometry requirements, or regeneration checks described there.

Pushing an ESDL to MapEditor does not require ESSIM compliance. Apply this skill only when ESSIM compatibility is part
of the user's goal.

## ESSIM reasoning model

ESSIM is a discrete-time simulator. It uses the ESDL system description to calculate energy flows at each timestep over
a simulation period, then derives effects such as network loading, emissions, costs, and imbalance. Do not reason from
annual totals alone: a producer and consumer can have equal yearly energy while still being imbalanced at many hourly
timesteps because their profiles differ.

Before creating or editing an ESDL, reason through the system in this order:

1. Identify the energy services and asset roles: producers, consumers, conversions, storage, and transport.
2. Identify each energy carrier or commodity and the assets that produce or consume it.
3. Draw the port-level flow direction. A normal route is producer `OutPort` to transport `InPort`, transport `OutPort`
   to consumer or conversion `InPort`; conversions can consume one carrier and produce another.
4. Model each physical route through a conductor or network asset. The normal route is
   `upstream OutPort -> conductor InPort -> conductor OutPort -> downstream InPort`. Use a `Pipe`, `ElectricityCable`,
   or appropriate network asset; do not connect two non-conductor asset ports directly unless the user explicitly
   requests a logical connection without a conductor.
5. Partition the model into carrier-specific transport networks. ESSIM treats connected assets using the same carrier as
   one network; isolated connected components form separate networks. A conversion can therefore participate in multiple
   networks, once for each carrier it consumes or produces.
6. Decide which assets are inflexible and receive profiles, and which are flexible and should be scheduled using power,
   limits, control strategies, and marginal costs.
7. Consider timestep balance and capacity, not just annual supply and demand. Add or size imports, exports, storage, or
   transport assets when profiles create local imbalance or overload.

ESSIM builds the transport-network trees during preprocessing and does not change their topology during a simulation.
The ESDL must therefore describe the intended network connections and carrier assignments before the run. Transport
assets form the branches, while producer, consumer, conversion, and storage assets are the leaves being balanced.

## ESSIM runtime profile behaviour

The open-sourced ESSIM engine currently handles several profile forms. Create newly attached profiles only through the
factory functions required by `profile-handling`; do not introduce direct profile constructors for deployment-specific
variants. Prefer `DataTableProfile` for PostgreSQL and other new database-backed workflows. Do not assume that a profile
class supported by pyESDL is supported by every ESSIM deployment.

ESSIM reads profiles through a central profile data manager and resamples them to the simulation timestep:

- Energy quantities such as joules or kWh are aggregated by summing interval values.
- Power, temperature, price, and other state-like quantities are resampled using an interval-aware average or equivalent
  interpolation behaviour.
- Match the profile quantity and unit to the meaning of the values before choosing a timestep or multiplier.
- Profiles with physical quantity `COEFFICIENT` can be scaled against an asset's rated power, which allows a normalised
  profile to be reused across assets with different capacities. Verify the exact quantity semantics for the target ESSIM
  version before using percentage or coefficient scaling.

When an external profile must be made self-contained, ESSIM can convert it to an embedded `TimeSeriesProfile` for a
requested simulation window and timestep. The conversion is available through `POST /simulation/convert` or the Java
utility `ESDLUtil.convertExternalToTimeSeriesProfiles`. It replaces external profiles with embedded values, preserves
profile type and units, and avoids requiring the original database during the simulation. This conversion is an ESSIM
operation, not a reason to use `TimeSeriesProfile` by default in MapEditor authoring.

ESSIM caches loaded time-series data during a simulation. Do not infer that a profile source was contacted at every
timestep, and do not report profile availability without successfully loading or converting the requested data.

## General rules

- Treat the ESSIM configuration documentation as guidance about simulation behaviour, not as a complete validation
  specification. The documentation is work in progress.
- Configure the asset according to its operation mode: flexible, inflexible, or both.
- Give every simulated asset the ports, carrier references, and profiles or control strategy needed for its mode of
  operation. `esh.save()` serializes the object graph but does not validate these ESSIM relationships.
- Every port must have an explicit non-null reference to a declared carrier. This includes producer output ports,
  consumer input ports, storage ports, and both ports of every conductor. ESSIM discovers networks per carrier; a
  connected producer port with no carrier can be excluded from the network and lead to misleading errors such as "has no
  energy producers in it" or "Only one asset in network". Verify `port.carrier` after loading the final ESDL, rather
  than inferring it from the asset class, profile, or neighbouring port.
- Use SI units as documented: power in watts, energy in joules, and rates in joules per second (watts).
- Set commissioning and decommissioning dates when the asset should be active only during a defined period. Assets are
  disabled outside that period.
- Give assets meaningful names. ESSIM uses names, or an asset-class and ID fallback, in dashboard annotations.
- Set a consumer sector when sector-level emissions reporting is relevant. The default sector is `Default`.
- Do not invent unsupported carriers or asset-specific attributes. Look up unfamiliar classes and enum values with
  `esdl_schema_lookup` before using them.

## Asset patterns

### Consumer

- Flexible consumers use `power` as their rated input power and may use `marginalCosts` to prioritise demand.
- Inflexible consumers use a `DrivenByProfile` control strategy and attach a supported profile such as
  `DateTimeProfile`, `TimeSeriesProfile`, `DataTableProfile`, `InfluxDBProfile`, or `SingleValue` to the input port.
- Electricity and heating demand are consumer subclasses; apply the consumer pattern and use the matching carrier.

### Producer

- Flexible producers use `power` as their rated output power and may use `marginalCosts` to prioritise production.
- Inflexible producers use a `DrivenByProfile` control strategy and attach a supported profile such as
  `DateTimeProfile`, `TimeSeriesProfile`, `DataTableProfile`, `InfluxDBProfile`, or `SingleValue` to the output port.
- An output-port profile takes precedence over `power`. ESSIM only falls back to `power` as the available adjustable
  output when no output-port profile supplies production, so `power` is required for a profile-less producer and is
  ignored otherwise.
- A curtailment strategy with `maxPower` can limit a producer's output when requested. The cap applies to profiled and
  adjustable output alike.
- Bidding cost for adjustable output comes from `costInformation.marginalCosts`, falling back to the output carrier's
  `cost` profile.
- `prodType` only tags the `energyType` observation. It does not affect dispatch.
- All producer subclasses share this logic. `PVInstallation`, `ElectricityProducer`, and `GenericProducer` behave
  identically, so apply the producer pattern rather than looking for class-specific attributes.

### Conversion

- Flexible conversions use rated output `power`, `efficiency`, and `marginalCosts` as appropriate.
- A conversion driven by demand uses `DrivenByDemand` on the appropriate control strategy and requires an output port.
- A conversion driven by supply uses `DrivenBySupply` and requires an input port.
- Inflexible conversions use `DrivenByProfile` with a supported profile.
- For a single input-output conversion, use `efficiency`. For multiple inputs or outputs, use `behaviour` relations with
  positive ratios, where `energy(mainPort) = ratio * energy(port)`.
- Heat pumps use `COP` and supported heat and electricity carriers. Do not use `efficiency` to model their COP.
- Co-generation currently supports heat-electricity co-generation and uses separate heat and electrical efficiencies.

### Storage

- Set `fillLevel`, `capacity`, `maxChargeRate`, and `maxDischargeRate` when modelling flexible storage. ESSIM uses
  `capacity` for the state of charge, the available charge and discharge energy, and for converting a state-of-charge
  profile to energy. The rates limit charging and discharging per timestep, and `fillLevel` carries the running state of
  charge when no direct profile is present.
- A storage strategy can define marginal charging and discharging costs. The marginal charging cost must be lower than
  the marginal discharging cost.
- Inflexible storage uses one supported charge/discharge profile attached directly to the storage asset. The profile
  sets the flow directly; `maxChargeRate`, `maxDischargeRate`, and `capacity` do not constrain it. With a
  state-of-charge profile, `capacity` is required to convert the state-of-charge change to energy, while the charge and
  discharge rates still do not constrain the resulting flow.

## Scenario patterns

The ESSIM tutorials are MapEditor walkthroughs, but their system patterns also guide pyESDL creation. Translate each
step into the corresponding ESDL assets, ports, carriers, and attributes rather than editing the XML by hand.

### Basic heat system

For a simple heat supply system, connect an `Import` to a `GasHeater` and the heater to a `HeatingDemand`. Assign a gas
commodity to the import and heater input, and a heat commodity to the heater output and demand input. Configure the
heater's efficiency and maximum power, and configure the import's power and production type. A demand profile belongs on
the consumer input port.

### Competing producers

When multiple producers serve one consumer, use relative marginal costs to express dispatch priority. Lower cost means
higher priority. For example, give a heat pump a lower cost than a gas heater when the heat pump should run first. Do
not interpret marginal cost as an absolute currency value; it is a normalised ordering between competing assets.

### Networks and balancing

- Use an `ElectricityNetwork`, `GasNetwork`, or another appropriate network asset when multiple assets share a carrier.
- Connect each producer and consumer through the network ports. Do not connect unrelated asset ports directly when a
  network or conductor is required by the scenario.
- Assign the same carrier object to the network and all relevant connected ports.
- Before running ESSIM, inspect every loaded port and fail the preflight if `port.carrier is None`, if its carrier has
  no id, or if it is not one of the declared energy-system carriers. A reciprocal `connectedTo` reference does not make
  a port valid when its carrier reference is missing.
- Use an `Export` to absorb excess local production when export to a backbone network is part of the scenario. Give it
  enough power and a suitable marginal cost so it can consume surplus after local demand is served.

### Profiles and scaling

ESSIM tutorial profiles are often normalised time series. When using one, set its multiplier and quantity or unit so the
profile represents the intended annual demand or production. For example, a normalised household profile can be scaled
to an annual energy value in GJ. Keep the profile attached to the correct port: demand profiles use consumer input
ports, and production profiles use producer output ports.

### Storage sizing

Dimension storage from the scenario it must balance. Use the relevant simulated or supplied peak power for charge and
discharge rates, and the accumulated excess energy for capacity. Set the initial state of charge with `fillLevel`.
Storage marginal costs determine whether it charges from surplus and whether it discharges before an import. These are
design inputs, not automatic sizing calculations; ask for missing assumptions rather than inventing them.

### Hydrogen systems

The tutorials model hydrogen with a `GasNetwork` carrying a hydrogen energy carrier because a dedicated hydrogen network
asset is not available in the demonstrated MapEditor workflow. An `Electrolyzer` converts electricity to hydrogen, and a
`FuelCell` can convert hydrogen back to electricity and heat. For a multi-output fuel cell, configure the fuel type,
electrical and heat efficiencies, lead commodity, and the separate output ports. Hydrogen storage can use a gas storage
asset with the hydrogen carrier. Look up the exact pyESDL classes and enum values before constructing this pattern.

### Iterative scenario design

The tutorials use simulation results to identify network imbalance and then refine the model, for example by adding an
export asset or sizing storage from observed imbalance. This is useful reasoning guidance, but the current harness does
not run ESSIM or validate the result. State the assumptions and leave simulation-based adjustments for a later run.

## Tested pyESDL snippets

The complete Ameland generator is available at `esdl-test-scripts/ameland.py`. Use it as the reference when a request
matches that system, and copy only the relevant patterns into a new generator. The following snippets are taken from
that generator and use the installed pyESDL API.

### Initialise carriers and units

The empty-system factory does not create optional information containers. Create them explicitly and assign the same
carrier objects to every relevant port:

```python
information = esdl.EnergySystemInformation()
carriers = esdl.Carriers()
heat = esdl.HeatCommodity(name="Warmte")
gas = esdl.GasCommodity(name="Aardgas")
electricity = esdl.ElectricityCommodity(name="Electricity")
carriers.carrier.extend([heat, gas, electricity])
information.carriers = carriers

quantity_units = esdl.QuantityAndUnits()
energy_kwh = esdl.QuantityAndUnitType(
    description="Energy in kWh",
    physicalQuantity="ENERGY",
    multiplier="KILO",
    unit="WATTHOUR",
)
quantity_units.quantityAndUnit.append(energy_kwh)
information.quantityAndUnits = quantity_units
energy_system.energySystemInformation = information
```

### Create an ESSIM asset and ports

Use numeric floats for power and attach ports through the asset's multi-valued `port` containment:

```python
heat_pump = esdl.HeatPump(
    efficiency=1.0,
    power=3_000.0,
    name="HeatPump",
    COP=4.0,
)
heat_pump.geometry = esdl.Point(lat=53.43899149184269, lon=5.709457397460938, CRS="WGS84")
heat_pump_in = esdl.InPort(name="In", carrier=electricity)
heat_pump_out = esdl.OutPort(name="Out", carrier=heat)
heat_pump.port.extend([heat_pump_in, heat_pump_out])
```

### Profile authoring

Follow the `profile-handling` skill for profile selection, creation, quantity and unit metadata, and port attachment.
Apply the ESSIM-specific runtime compatibility guidance above when selecting a profile for simulation.

### Connect ports and configure dispatch

Connections are represented on both ports. A `DrivenByDemand` service references the asset and the output port, and the
asset references the service:

```python
def connect(first, second):
    first.connectedTo.append(second)
    second.connectedTo.append(first)


connect(gas_producer_out, gas_pipe_in)
connect(gas_pipe_out, gas_heater_in)
connect(gas_heater_out, heater_heat_pipe_in)

heat_pump_service = esdl.DrivenByDemand(name="DrivenByDemand for HeatPump")
heat_pump_service.energyAsset = heat_pump
heat_pump_service.outPort = heat_pump_out
heat_pump.controlStrategy = heat_pump_service
```

For marginal costs, use a `CostInformation` container and a `SingleValue`:

```python
costs = esdl.CostInformation()
costs.marginalCosts = esdl.SingleValue(name="HeatPump-MarginalCosts", value=0.2)
heat_pump.costInformation = costs
```

### Save correctly

Keep the `EnergySystemHandler` that created the model and save through that handler. Assign IDs immediately before
saving:

```python
assign_missing_ids(energy_system)
handler.save(filename="Ameland.esdl")
```

## Before reporting completion

- Read `essim-preflight.md` and apply its error, warning, and advanced topology checks as an authoring preflight.
- Confirm that the generated ESDL follows the requested asset modes and has the corresponding profiles or strategies.
- Regenerate the ESDL from its source script and perform the normal pyESDL structural checks from `esdl-authoring`.
- Before every `submit_essim_simulation` call, re-apply `essim-preflight.md` to the exact file about to be sent, even if
  it was authored or preflighted earlier in the conversation and even if the run was requested in a separate turn from
  authoring. A "run essim" request is not permission to skip the preflight; ESSIM frequently fails a broken topology
  with a silent startup crash (see the caveat below) rather than a clear error, so catching it beforehand is the only
  reliable signal.
- Treat this preflight as a hard submission gate: reload the exact workspace-relative ESDL with pyESDL immediately
  before submission, repair all error-level findings through its persisted generator, and do not submit if the checks
  cannot be completed. Earlier checks against another file or an earlier version do not satisfy this requirement.
- If the user requests a run and `submit_essim_simulation` is available, invoke it with `esdl_ref` set to the
  workspace-relative path and the agreed simulation dates and timestep. Never call it with `esdl_content_b64` or
  `esdl_name` typed or reconstructed by hand; the harness reads the file bytes and encodes them, so hand-built base64
  risks silently corrupting an id or reference. If only `esdl_content_b64`/`esdl_name` are exposed (no `esdl_ref`),
  treat that as a broken tool wrapper and report it rather than typing the payload.
- There is no blocking "run and wait" tool. After `submit_essim_simulation` returns a `simulation_id`, call
  `check_essim_simulation_status` repeatedly. The web UI updates one status line from the structured tool results.
  Do not send a separate assistant message for every poll or repeat percentages in the conversation.
  Announce the start once, report failures or stalls promptly, and give a separate final answer.
  In a terminal client without the status display, give occasional concise updates rather than narrating every poll.
  `check_essim_simulation_status` returns `state`
  (`CREATED`/`RUNNING`/`COMPLETE`/`ERROR`/`OK`) and `done`; while `state` is `RUNNING`, `progress` holds ESSIM's own
  0.0-1.0 completion fraction. Keep checking until `done` is true, then set `fetch_output_esdl=True` on the final check
  to retrieve the output ESDL.
- The server tracks `state`/`progress` across checks itself and returns `stalled: True` once they have been unchanged
  for over a minute while `RUNNING` (see the returned `error` for detail). Stop polling and report that as a likely
  server-side startup crash rather than continuing to call `check_essim_simulation_status`. ESSIM can crash during
  startup (e.g. a broken topology) without ever reporting an `ERROR` state, so `stalled` is the only signal; re-check
  the ESDL topology (every port connected, no single-asset carrier networks) before assuming the run is merely slow.
- Report the returned status, dashboard URL, and output ESDL when present.
- Do not claim that the file is ESSIM-validated from authoring or preflight alone. A simulation result requires a
  successful, completed run.
- If `submit_essim_simulation` is unavailable, state clearly that ESSIM is unavailable in this session and that no
  simulation was run. Do not ask for a MapEditor email as a fallback.

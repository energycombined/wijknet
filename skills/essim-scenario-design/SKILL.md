---
name: essim-scenario-design
description:
  Guide users in framing ESSIM scenarios and choosing documented assets, carriers, profiles, control strategies, costs,
  and capacities before creating an ESDL.
---

# ESSIM scenario design

Use this skill when the user needs help deciding how to use ESSIM, not only how to write ESDL with pyESDL. It guides the
scenario definition and then hands concrete ESDL construction to `essim-esdl` and `esdl-authoring`.

ESSIM is a discrete-time simulator for energy flows, network loading, imbalance, emissions, costs, and related effects.
It is useful for what-if analysis and planning questions, but annual totals alone are insufficient because profiles can
create imbalance at individual timesteps.

## Purpose-first workflow

Start by asking what decision or question the user wants ESSIM to investigate. Examples documented by ESSIM include:

- Whether supply and demand are balanced over a simulation period.
- Whether assets or transport networks are dimensioned for timestep-level peaks.
- How competing producers, storage, imports, or exports are dispatched.
- How a heat pump, renewable source, hydrogen chain, or other conversion changes energy flows.
- How storage can absorb excess production or reduce imports.
- How energy mix, emissions, costs, network loading, or imbalance change between scenarios.

Do not select assets or parameters before the purpose is clear. Ask for the simulation period and timestep, location or
system boundary, relevant energy carriers, and any known demand or production data.

## Design sequence

1. Define the question, comparison, simulation period, timestep, and system boundary.
2. Identify producers, consumers, conversions, storage, and transport assets.
3. Assign each asset to the carrier networks it produces or consumes.
4. Map port-level flow directions and physical routes. A normal route is
   `upstream OutPort -> conductor InPort -> conductor OutPort -> downstream InPort`; do not connect two non-conductor
   asset ports directly. Use a `Pipe`, `ElectricityCable`, or appropriate network asset for each physical route unless
   the user explicitly requests a logical direct connection without a conductor.
5. Decide which assets are inflexible and profile-driven, and which are flexible and scheduled by ESSIM.
6. Read available external profile data, inspect its range and units, then choose profiles, quantities, units, power
   limits, efficiencies, costs, strategies, and storage parameters only when they answer the stated question.
7. State assumptions and uncertainties. Do not invent demand, costs, efficiencies, capacities, or profile data.
8. Hand the design to `essim-esdl` for pyESDL generation, then read `essim-preflight.md` before completion.
9. When the user wants to run ESSIM and `submit_essim_simulation` is available, use it with the generated ESDL,
   simulation period, and timestep, then poll `check_essim_simulation_status`. Do not claim simulation results from the
   ESDL or preflight alone.

If the tool is not available or the ESSIM MCP cannot be reached, explicitly tell the user that ESSIM is currently
unavailable in this agent session. State that no simulation was run, explain that the ESDL can only be prepared or
preflighted, and do not ask for a MapEditor email as a substitute.

## Configuration reasoning

### Flexible assets

Use flexible consumers, producers, conversions, or storage when ESSIM should determine allocation from capacity, limits,
control strategy, network conditions, and competing marginal costs. Flexible consumers and producers generally need a
`power` value. Marginal costs express relative dispatch priority, not necessarily an absolute monetary cost. The ESSIM
tutorials use lower cost for the source that should be dispatched first.

Do not invent marginal-cost values. Ask whether the user wants a priority ordering and what relative ordering is
intended.

Round inferred multipliers, capacities, efficiencies, costs, and other attribute values to meaningful precision. Use
engineering-scale values such as `300_000.0` or `7.2e8`, not long calculator output. Preserve detailed calculations as
rationale, but do not put false precision into the ESDL or present it as a measured fact.

### Inflexible assets

Use a profile when the behaviour should follow supplied or retrieved data. Profile choice depends on the target:

- Use `DateTimeProfile` for inline datetime-value data intended to remain editable in the current MapEditor workflow.
- Use `DataTableProfile` for new PostgreSQL-backed or other supported database workflows.
- Use `TimeSeriesProfile` when the user or downstream calculation workflow explicitly requires embedded regular series.
- Use `SingleValue` for a constant value over the simulation period when the asset model supports it.

Ask whether profile data should be inline or database-backed. Use `profile-handling` for storage, credentials, loading,
and saving. Read available external data before selecting a multiplier or claiming that its magnitude is suitable. Do
not invent a multiplier when the source cannot be read.

### Control strategies

- Use `DrivenByProfile` for inflexible profile-driven behaviour.
- Use `DrivenByDemand` when a flexible conversion should respond to demand at its output side. This is the usual default
  shown in the ESSIM guidance, but confirm the asset and scenario.
- Use `DrivenBySupply` when a flexible conversion should respond to supply at its input side.
- Use a storage strategy for flexible storage, including marginal charging and discharging costs.

These choices describe behaviour; they do not replace required ports, carriers, profiles, or asset attributes.

### Profiles and time

Match profile physical quantity and unit to the data meaning. ESSIM treats energy profiles differently from power or
state-like profiles during timestep resampling. Energy intervals are summed; power and state-like values are resampled
using averaging or equivalent interpolation behaviour.

Profiles should cover the complete simulation period. Gaps can appear as missing energy supply or demand, or as invalid
power/state results. External profiles can be converted by ESSIM to embedded `TimeSeriesProfile` values for a selected
simulation window and timestep, but the source still needs to provide data for that window.

### Storage and balancing

Use storage when the scenario asks how excess production is shifted or imports are reduced. Dimension capacity and
charge or discharge rates from supplied data or a later simulation result. Ask for missing initial fill level or limits.
Do not present tutorial values as universal defaults.

Use `Export` when the scenario includes an external sink for excess local production. Use `Import` when an external
source is needed to meet demand. Network imbalance should be treated as a result to investigate, not silently repaired
by adding an import, export, or storage asset that the user did not request.

## Confidence and hand-off

Label recommendations as one of:

- **Documented:** stated by ESSIM documentation or the open-sourced ESSIM implementation.
- **Tutorial pattern:** demonstrated in an ESSIM tutorial and applicable only when the scenario is analogous.
- **User assumption:** supplied or confirmed by the user.
- **Needs simulation:** cannot be established before running ESSIM.

Do not claim that the scenario is ESSIM-validated or that a parameter is correctly dimensioned without an ESSIM run.
After the design is agreed, use `essim-esdl` for ESDL construction and `essim-preflight.md` for the authoring checks.

## Running ESSIM through MCP

`submit_essim_simulation` + `check_essim_simulation_status` are the execution hand-off when configured and reachable;
there is no blocking "run and wait" tool. They ship a workspace ESDL to the ESSIM MCP, which submits
`POST /essim/simulation` and reports status via `GET /essim/simulation/{id}` until it reaches a terminal state
(`COMPLETE`, `OK`, or `ERROR`). Always follow submission with repeated status checks, reporting `state`, `progress`, and
the dashboard URL to the user between checks rather than going silent. The server tracks `state`/`progress` across
checks itself and returns `stalled: True` once they have been unchanged for over a minute while `RUNNING`; stop polling
and report that crash rather than continuing to call the tool. ESSIM can crash on a broken topology without ever
reporting `ERROR`, so `stalled` is the only signal.

Pass the agreed `start_date`, `end_date`, and `time_step`. Preserve the generated ESDL as the source of truth and do not
modify XML to prepare a run. If the MCP or ESSIM endpoint is unavailable, report that the simulation could not be run
and do not present preflight checks as simulation results.

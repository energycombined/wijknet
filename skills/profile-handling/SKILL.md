---
name: profile-handling
description:
  Create, assign, and load pyESDL profiles, including DataTableProfile, DateTimeProfile, and TimeSeriesProfile. Use for
  profile classes, database configuration, timestamps, units, or profile data loading.
---

# pyESDL profile handling

Use this skill alongside `esdl-authoring` when an ESDL contains load or production profiles. Use it alongside
`essim-esdl` when the profile is part of an ESSIM scenario. Profile handling is a separate concern from deciding which
asset should consume or produce the profile.

## Mandatory creation API

Create every profile that will be attached to an ESDL port with the official factory in `esdl.profiles.profile_utils`:

- `create_time_series_profile` for `TimeSeriesProfile`;
- `create_date_time_profile` for `DateTimeProfile`; and
- `create_data_table_profile` for `DataTableProfile`.

Pass the owning energy system as `es` and the confirmed `QuantityAndUnitType` as `quantity_and_unit_type`; the utility
registers and references QaU metadata correctly. Never directly instantiate an attached `esdl.TimeSeriesProfile`,
`esdl.DateTimeProfile`, `esdl.DataTableProfile`, or `esdl.InfluxDBProfile`, and never assign
`profile.profileQuantityAndUnit` manually. Direct `DataTableProfile` construction is permitted only for a transient
file-backed parser object used with `DataTableProfileManager.load`; do not attach that parser object to a port.

Import the profile utilities as one coherent API surface and use the functions relevant to the requested storage and
profile type:

```python
from esdl.profiles.profile_utils import (
    close_db_connections,
    create_data_table_profile,
    create_date_time_profile,
    create_time_series_profile,
    load_profile_data_and_header,
    save_data_table_profiles_to_database,
)
```

Use a `create_*` function to create every attached profile, `load_profile_data_and_header` to inspect existing profile
data, `save_data_table_profiles_to_database` for batched database writes, and `close_db_connections` after database
work. The type-specific sections below show the required arguments and attachment step for each factory.

## Choose profile storage first

When the user provides profile data or the agent retrieves it from a source, ask where it should be stored before
creating the ESDL:

> Should the profile data be stored inline in the ESDL, or in a database?

- For inline data that must work in MapEditor, use `DateTimeProfile` or `TimeSeriesProfile`; both are supported.
  `DateTimeProfile` holds explicit datetime-value pairs; `TimeSeriesProfile` holds a regular series defined by a start
  time and timestep, which is more compact when the data is evenly spaced.
- For database-backed data, prefer PostgreSQL. Use `DataTableProfile` and save the profile rows to PostgreSQL with the
  workflow below.
- Use another database backend only when the user or deployment requires it. InfluxDB remains supported through
  `DataTableProfile`, but PostgreSQL is the preferred new database target.
- Do not silently choose storage when the choice affects portability, credentials, or database access.

## Ask for the profile type

Before adding one or more profiles, always ask the user which profile type to use. Do not silently infer the type from
the shape of the supplied data. Ask explicitly:

> Which profile type should be used: `TimeSeriesProfile`, `DateTimeProfile`, or database-backed `DataTableProfile`?
> Should the data be stored inline in the ESDL or in a database? What `QuantityAndUnitType` should the profile use:
> physical quantity, unit, and multiplier? Are the values raw, normalised, or coefficients?

Explain the choices when needed:

- Use `TimeSeriesProfile` for an evenly spaced inline series with one start time and a fixed timestep.
- Use `DateTimeProfile` for inline values with explicit timestamps, including irregular intervals.
- Use `DataTableProfile` when the data should remain in a supported database or when the data is too large or dynamic to
  embed in the ESDL. Prefer PostgreSQL for new database-backed profiles.

If the user has not selected a type, explain the trade-offs and wait for the choice when it affects portability,
database access, or downstream compatibility. Once the user selects a type, use that type consistently for all profiles
in the request unless the user asks for different types.

### Calculation model profile direction

`ProfileTypeEnum` describes whether a profile is input to or output from a calculation model. This applies to all
profiles, independent of profile class or storage. It does not indicate whether the owning asset is a demand or
producer. Set it if required by the calculation model, do not infer it from the asset role and by default omit.

Before creating or attaching a profile, always establish its `QuantityAndUnitType` (often abbreviated QaU). Ask for or
confirm:

- `physicalQuantity`, such as `POWER`, `ENERGY`, `STATE`, or `COEFFICIENT`;
- `unit`, such as `WATT`, `WATTHOUR`, or the unit appropriate to the quantity; and
- `multiplier`, including whether it is represented by an ESDL multiplier enum or an explicit profile scaling factor.

Do not create a profile with missing or guessed quantity and unit metadata. If the data meaning suggests a QaU, propose
it, but ask the user to confirm before applying it. A normalised production curve may use `COEFFICIENT`, while measured
production values may use `POWER`; do not decide between these from the magnitude alone. Use the same confirmed QaU for
multiple profiles only when their values have the same physical meaning and units.

For general ESDL reference handling, including `QuantityAndUnitReference`, follow the reference rules in
`esdl-authoring`. A resolved `profile.profileQuantityAndUnit.reference` provides valid QaU metadata; reuse its physical
quantity, unit, and multiplier when converting or replacing the profile. Ask the user only if the field is absent, the
reference does not resolve, or the requested change would alter the data semantics.

The profile utilities manage `profileQuantityAndUnit` containment and references. Reuse the same confirmed
`QuantityAndUnitType` argument across factory calls when profiles share the same semantics; do not manually attach that
object to profiles. After saving, reload the generated ESDL with pyESDL and inspect every profile on every port. Treat a
missing `profileQuantityAndUnit`, an unresolved `QuantityAndUnitReference`, or resolved metadata that differs from the
confirmed physical quantity, unit, and multiplier as an error. Report the affected asset, port, and profile; do not
infer success from the generator code or serialised XML alone.

## Profile class selection

- Use `DataTableProfile` for profile data stored in a PostgreSQL, InfluxDB, or other supported database table.
- Use `DateTimeProfile` for values held directly as datetime-value pairs in the ESDL.
- Use `TimeSeriesProfile` for values held directly as a regular series with a start time and timestep.
- Prefer `DataTableProfile` for new database-backed profiles.
- A port's `profile` collection is multi-valued. Append profiles with `.profile.append(profile)`.
- Profiles belong to ports, not to asset objects. When the user says to add, attach, or connect a profile, inspect the
  asset's ports and attach it to the appropriate port's `profile` collection.
- Ask whether the profile belongs on an `InPort` or `OutPort` whenever the direction is not explicit. Use an `InPort`
  for demand or other input profiles and an `OutPort` for production or other output profiles, unless the asset model or
  user specifies otherwise.
- Before attaching a profile, verify the selected port's concrete class, carrier, existing profiles, and presence of a
  `profile` collection. If the asset has no suitable port, do not append the profile to the asset or invent a port;
  report the missing endpoint and inspect the model or ask the user.

Before setting profile classes, configuration fields, enum values, or quantity and unit values, use `esdl_schema_lookup`
when the exact pyESDL API is unfamiliar.

## DataTableProfile

Use `create_data_table_profile` to create a database-backed profile. It registers or reuses the database configuration
in the energy system information:

```python
from datetime import datetime, timedelta, timezone
from esdl.profiles.profile_utils import create_data_table_profile

profile_timezone = timezone(timedelta(hours=1))
profile = create_data_table_profile(
    es=energy_system,
    database_name="energy_profiles",
    table_name="standard_profiles",
    column_name="G1A",
    start_date=datetime(2019, 1, 1, tzinfo=profile_timezone),
    end_date=datetime(2020, 1, 1, tzinfo=profile_timezone),
    db_host="http://influxdb",
    db_port=8086,
    filter="",
    multiplier=50.0,
    db_type=esdl.DatabaseTypeEnum.INFLUXDB,
    profile_type=esdl.ProfileTypeEnum.INPUT,
    quantity_and_unit_type=energy_gj,
)
heating_demand_in.profile.append(profile)
```

The database configuration may contain credentials or refer to credentials managed by the pyESDL profile utilities. Do
not write secrets into an ESDL or generator script. Use the configured credential mechanism for the deployment.

## Inline profiles

For small self-contained examples, create inline profiles through the pyESDL profile utilities and attach them to the
appropriate port. For a regular series, set the start datetime, timestep in seconds, values, and quantity/unit. For
irregular or explicit timestamps, use datetime-value pairs.

```python
from esdl.profiles.profile_utils import create_date_time_profile, create_time_series_profile

production_profile = create_time_series_profile(
    es=energy_system,
    name="Solar production",
    start_date=datetime(2019, 1, 1, tzinfo=UTC),
    timestep_in_seconds=3600,
    values=[0.0, 1000.0, 2500.0],
    quantity_and_unit_type=power_kw,
)
producer_out.profile.append(production_profile)

demand_profile = create_date_time_profile(
    es=energy_system,
    name="Demand profile",
    datetime_and_values=[
        [datetime(2019, 1, 1, tzinfo=UTC), 100.0],
        [datetime(2019, 1, 1, 1, tzinfo=UTC), 125.0],
    ],
    quantity_and_unit_type=power_kw,
)
demand_in.profile.append(demand_profile)
```

## Add supplied profile data

Treat supplied profile data as source data. Read it before creating the profile and validate it before mutating the
ESDL. For more than 20 values, keep the raw data in a workspace input file and have the generator read that file. Do not
manually transcribe a large table into a Python list or serialised ESDL XML.

For CSV or other file-backed input, use `DataTableProfileManager.load` to parse the source and inspect its header and
rows. The same parsed rows can then populate multiple profiles, for example one profile per data column:

```python
from pathlib import Path

from esdl.profiles.datatableprofilemanager import DataTableProfileManager

source_profile = esdl.DataTableProfile(
    configuration=esdl.FileConfiguration(
        uri=str(Path("inputs/profile.csv")),
        type=esdl.FileTypeEnum.CSV,
    ),
)
source_manager = DataTableProfileManager.load(source_profile)
profile_header = source_manager.profile_header
profile_rows = source_manager.profile_data_list

# Select and validate each requested value column before creating profiles.
first_profile_rows = [[row[0], row[1]] for row in profile_rows]
second_profile_rows = [[row[0], row[2]] for row in profile_rows]
```

For inline `TimeSeriesProfile` or `DateTimeProfile`, convert the validated rows into the selected utility's expected
arguments. Use `values=[row[1] for row in rows]` for a regular series, or pass `[timestamp, value]` pairs as
`datetime_and_values` for explicit timestamps. For database-backed `DataTableProfile`, assign the validated rows to one
`DataTableProfileManager` per profile and save all managers in one `save_data_table_profiles_to_database` call where
possible.

Before creating or assigning profiles, validate the source data's column names, row count, timestamp parsing and order,
duplicate timestamps, missing values, numeric values, timestep regularity, units, and timezone. Confirm which column
belongs to which asset or port. Do not silently drop rows, fill gaps, reorder values, or apply a multiplier. Report the
validation summary and ask about any unresolved ambiguity.

## Units and time

- Use Python `datetime` values for profile dates, not serialised XML timestamp strings.
- Make the profile quantity and unit explicit and compatible with the values. ESSIM scenarios commonly use power in W or
  energy in J, while tutorial profiles may be scaled in GJ.
- Set the multiplier deliberately. A normalised profile usually needs a multiplier to represent the intended annual
  demand or production.
- Attach demand profiles to consumer input ports and production profiles to producer output ports unless the asset model
  explicitly documents another location.
- Keep the profile period compatible with the intended ESSIM simulation period and timestep.

## Completion report

After regenerating and validating the ESDL, report for each distinct profile configuration:

- profile class and attached port direction;
- physical quantity, unit, and multiplier exactly as stored in the ESDL;
- value count and whether the values are raw, normalised, or coefficients;
- start and end timestamps or explicit timestamp coverage, timestep, and timezone; and
- source file or database table used.

Do not report only the profile class, timestep, value count, and start time. Quantity, unit, and multiplier are required
completion details. If any metadata remains unknown, report the ESDL edit as blocked rather than completed.

## Loading profile data

Use `DataTableProfileManager` and the profile utility functions for supported database and file-backed profiles. Profile
loading may require optional database dependencies and credentials; creating an ESDL should remain reproducible without
embedding those credentials.

```python
from esdl.profiles.profile_utils import load_profile_data_and_header

profile_data, profile_header = load_profile_data_and_header(
    profile,
    enable_cache=True,
    apply_multiplier=True,
)
```

When an external profile is available, load it before choosing or changing its multiplier. Inspect the returned header,
row count, first and last timestamps, minimum, maximum, mean, units, and whether values are raw, normalised, energy,
power, or coefficients. Preserve the source semantics; do not relabel tiny or normalised values as watts merely to make
their magnitude look plausible.

Choose a multiplier only after the user confirms the intended target magnitude or asset scale. Derive it transparently
from the inspected data, for example `target_peak / observed_peak`, then round it to meaningful precision before putting
it in the ESDL. Prefer values such as `1e6`, `2.5e5`, or `7.2e8` over an unhelpfully precise value such as
`718652383.0513022`. Report approximate min, max, and mean values with sensible rounding. Never apply arbitrary factors
such as `0.1` or `1e9` without a stated unit conversion or user-confirmed target. If the source cannot be read, warn
that the magnitude and coverage cannot be verified instead of inventing a multiplier.

Try `load_profile_data_and_header` first when the ESDL contains a database-backed profile. If loading fails with an
authentication or authorisation error, ask the user to provide or update credentials through the secure mechanism. In
pyESDL, PostgreSQL failures propagate as `psycopg.Error` subclasses such as `OperationalError` or `InvalidPassword`;
InfluxDB failures are wrapped in `InfluxDBProfileLoadError` with the original error included. Do not ask for a password
for a timeout, unreachable host, missing database, missing table, malformed profile, or other non-authentication error.
Do not claim that a profile was loaded successfully unless the load actually completed.

## Save profile data to PostgreSQL

For PostgreSQL-backed profiles, create the `DataTableProfile` with `create_data_table_profile`, assign rows through
`DataTableProfileManager`, and persist them with `save_data_table_profiles_to_database`. The helper registers the
database configuration in the energy system information. The database must be reachable and credentials must be
configured before writing.

Use the optional `PYESDL_POSTGRES_HOST`, `PYESDL_POSTGRES_PORT`, `PYESDL_POSTGRES_USER`, and `PYESDL_POSTGRES_PASSWORD`
environment variables. Register the credentials with pyESDL before creating or loading the profile. The credential key
must match the database configuration host and port:

```python
import os

from esdl.profiles.credentials import Credentials

postgres_host = os.environ.get("PYESDL_POSTGRES_HOST", "localhost")
postgres_port = int(os.environ.get("PYESDL_POSTGRES_PORT", "5432"))
postgres_database = os.environ.get("PYESDL_POSTGRES_TIMESERIES_DATABASE", "energy_profiles")
postgres_user = os.environ.get("PYESDL_POSTGRES_USER")
postgres_password = os.environ.get("PYESDL_POSTGRES_PASSWORD")

if postgres_user and postgres_password:
    Credentials.add_credential(
        f"{postgres_host}:{postgres_port}",
        postgres_user,
        postgres_password,
    )
```

```python
from esdl.profiles.datatableprofilemanager import DataTableProfileManager
from esdl.profiles.profile_utils import (
    create_data_table_profile,
    save_data_table_profiles_to_database,
)

profile = create_data_table_profile(
    es=energy_system,
    database_name=postgres_database,
    table_name="heating_profiles",
    column_name="G1A",
    start_date=datetime(2019, 1, 1, tzinfo=UTC),
    end_date=datetime(2020, 1, 1, tzinfo=UTC),
    db_host="localhost",
    db_port=5432,
    filter="",
    db_type=esdl.DatabaseTypeEnum.POSTGRESQL,
    quantity_and_unit_type=energy_gj,
)

manager = DataTableProfileManager(profile)
manager.profile_data_list = [
    [datetime(2019, 1, 1, tzinfo=UTC), 100.0],
    [datetime(2019, 1, 1, 1, tzinfo=UTC), 125.0],
]
profile_port.profile.append(profile)
save_data_table_profiles_to_database([manager])
```

For multiple profiles targeting the same database, pass all managers in one call. This lets pyESDL combine compatible
writes. Do not report that database storage succeeded until the write has completed without an exception.

When saving to a non-PostgreSQL backend, ask for the database host and port and any backend-specific connection details
that are not already configured. Do not assume PostgreSQL settings. Passwords must be provided through a secure
environment variable or terminal prompt, never in chat, an ESDL, or a generated script.

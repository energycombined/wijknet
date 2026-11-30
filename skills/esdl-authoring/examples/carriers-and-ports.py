"""Create an ESDL with electricity and gas carriers assigned to asset ports."""

from pathlib import Path
from uuid import uuid4

from esdl import esdl
from esdl.esdl_handler import EnergySystemHandler


def assign_missing_ids(energy_system):
    if not energy_system.id:
        energy_system.id = str(uuid4())
    for item in energy_system.eAllContents():
        if hasattr(item, "id") and not item.id:
            item.id = str(uuid4())


def create_esdl(output_file: str = "/workspace/carriers-and-ports.esdl"):
    handler = EnergySystemHandler()
    energy_system = handler.create_empty_energy_system(
        name="Carriers and ports example",
        es_description="Producer, demand, and gas heater with typed ports.",
        inst_title="Example instance",
        area_title="Example area",
    )
    area = energy_system.instance[0].area

    information = esdl.EnergySystemInformation()
    carriers = esdl.Carriers()
    electricity = esdl.ElectricityCommodity(name="Electricity")
    natural_gas = esdl.GasCommodity(name="Natural gas")
    carriers.carrier.extend([electricity, natural_gas])
    information.carriers = carriers
    energy_system.energySystemInformation = information

    producer = esdl.GenericProducer(name="Electricity producer", power=1_000_000.0)
    producer.geometry = esdl.Point(lat=52.0907, lon=5.1214)
    producer_port = esdl.OutPort(name="Electricity out", carrier=electricity)
    producer.port.append(producer_port)

    demand = esdl.ElectricityDemand(name="Electricity demand", power=500_000.0)
    demand.geometry = esdl.Point(lat=52.0917, lon=5.1224)
    demand_port = esdl.InPort(name="Electricity in", carrier=electricity)
    demand.port.append(demand_port)

    heater = esdl.GasHeater(name="Gas heater", power=250_000.0, efficiency=0.9)
    heater.geometry = esdl.Point(lat=52.0897, lon=5.1204)
    gas_port = esdl.InPort(name="Gas in", carrier=natural_gas)
    heat_port = esdl.OutPort(name="Heat out")
    heater.port.extend([gas_port, heat_port])

    area.asset.extend([producer, demand, heater])
    assign_missing_ids(energy_system)
    Path(output_file).parent.mkdir(parents=True, exist_ok=True)
    handler.save(filename=output_file)


if __name__ == "__main__":
    create_esdl()

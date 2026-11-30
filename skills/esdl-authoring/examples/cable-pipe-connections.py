"""Create an ESDL with a gas pipe and electricity cable between typed ports."""

from pathlib import Path
from uuid import uuid4

from esdl import esdl
from esdl.esdl_handler import EnergySystemHandler

_ENDPOINT_INSET = 0.05
_CONDUCTOR_BY_CARRIER = {
    "ElectricityCommodity": esdl.ElectricityCable,
    "GasCommodity": esdl.Pipe,
    "HeatCommodity": esdl.Pipe,
}


def assign_missing_ids(energy_system):
    if not energy_system.id:
        energy_system.id = str(uuid4())
    for item in energy_system.eAllContents():
        if hasattr(item, "id") and not item.id:
            item.id = str(uuid4())


def line_between(start, end):
    start_lat, start_lon = start
    end_lat, end_lon = end
    line_start = (
        start_lat + (end_lat - start_lat) * _ENDPOINT_INSET,
        start_lon + (end_lon - start_lon) * _ENDPOINT_INSET,
    )
    line_end = (
        end_lat - (end_lat - start_lat) * _ENDPOINT_INSET,
        end_lon - (end_lon - start_lon) * _ENDPOINT_INSET,
    )
    line = esdl.Line()
    line.point.append(esdl.Point(lat=line_start[0], lon=line_start[1]))
    line.point.append(esdl.Point(lat=line_end[0], lon=line_end[1]))
    return line


def connect_with_conductor(area, name, upstream, downstream, start, end):
    if not isinstance(upstream, esdl.OutPort) or not isinstance(downstream, esdl.InPort):
        raise ValueError("Connections require an upstream OutPort and a downstream InPort")
    if upstream.carrier is None or upstream.carrier is not downstream.carrier:
        raise ValueError("Connected ports must use the same carrier")

    conductor_class = _CONDUCTOR_BY_CARRIER.get(type(upstream.carrier).__name__)
    if conductor_class is None:
        raise ValueError(f"No conductor rule for {type(upstream.carrier).__name__}")

    conductor = conductor_class(name=name)
    conductor.geometry = line_between(start, end)
    conductor_in = esdl.InPort(name="In", carrier=upstream.carrier)
    conductor_out = esdl.OutPort(name="Out", carrier=upstream.carrier)
    conductor.port.extend([conductor_in, conductor_out])
    upstream.connectedTo.append(conductor_in)
    conductor_out.connectedTo.append(downstream)
    area.asset.append(conductor)
    return conductor


def create_esdl(output_file: str = "/workspace/cable-pipe-connections.esdl"):
    handler = EnergySystemHandler()
    energy_system = handler.create_empty_energy_system(
        name="Cable and pipe connections example",
        es_description="Gas producer, gas heater, electricity demand, pipe, and cable.",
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

    producer_location = (52.0907, 5.1214)
    heater_location = (52.0917, 5.1224)
    demand_location = (52.0927, 5.1234)

    producer = esdl.GenericProducer(name="Gas producer", power=1_000_000.0)
    producer.geometry = esdl.Point(lat=producer_location[0], lon=producer_location[1])
    producer_port = esdl.OutPort(name="Gas out", carrier=natural_gas)
    producer.port.append(producer_port)

    heater = esdl.GasHeater(name="Gas heater", power=500_000.0, efficiency=0.9)
    heater.geometry = esdl.Point(lat=heater_location[0], lon=heater_location[1])
    heater_gas_port = esdl.InPort(name="Gas in", carrier=natural_gas)
    heater_electricity_port = esdl.OutPort(name="Electricity out", carrier=electricity)
    heater.port.extend([heater_gas_port, heater_electricity_port])

    demand = esdl.ElectricityDemand(name="Electricity demand", power=500_000.0)
    demand.geometry = esdl.Point(lat=demand_location[0], lon=demand_location[1])
    demand_port = esdl.InPort(name="Electricity in", carrier=electricity)
    demand.port.append(demand_port)

    area.asset.extend([producer, heater, demand])
    connect_with_conductor(
        area,
        "Gas pipe",
        producer_port,
        heater_gas_port,
        producer_location,
        heater_location,
    )
    connect_with_conductor(
        area,
        "Electricity cable",
        heater_electricity_port,
        demand_port,
        heater_location,
        demand_location,
    )
    assign_missing_ids(energy_system)
    Path(output_file).parent.mkdir(parents=True, exist_ok=True)
    handler.save(filename=output_file)


if __name__ == "__main__":
    create_esdl()

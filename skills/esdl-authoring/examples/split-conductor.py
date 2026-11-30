"""Split a pyESDL cable or pipe without MapEditor session or UI dependencies."""

from collections.abc import Mapping, Sequence
from math import asin, cos, hypot, isfinite, radians, sin, sqrt
from typing import Literal
from uuid import uuid4

from esdl import esdl
from esdl.support_functions import deepcopy
from pyecore.ecore import EReference


def _segment_distance(point: esdl.Point, start: esdl.Point, end: esdl.Point) -> float:
    scale = cos(radians(point.lat))
    dx, dy = (end.lon - start.lon) * scale, end.lat - start.lat
    px, py = (point.lon - start.lon) * scale, point.lat - start.lat
    fraction = max(0.0, min(1.0, (px * dx + py * dy) / (dx * dx + dy * dy))) if dx or dy else 0.0
    return hypot(px - fraction * dx, py - fraction * dy)


def _line(points: Sequence[esdl.Point]) -> esdl.Line:
    line = esdl.Line()
    for point in points:
        if line.point and (line.point[-1].lat, line.point[-1].lon) == (point.lat, point.lon):
            continue
        line.point.append(esdl.Point(lat=point.lat, lon=point.lon, elevation=point.elevation))
    if len(line.point) < 2:
        raise ValueError("The split must leave two non-empty conductor segments")
    return line


def _length(line: esdl.Line) -> float:
    metres = 0.0
    points = list(line.point)
    for start, end in zip(points, points[1:], strict=False):
        dlat, dlon = radians(end.lat - start.lat), radians(end.lon - start.lon)
        haversine = sin(dlat / 2) ** 2 + cos(radians(start.lat)) * cos(radians(end.lat)) * sin(dlon / 2) ** 2
        metres += 2 * 6_371_000 * asin(sqrt(min(1.0, haversine)))
    return round(metres, 2)


def _copy_conductor(conductor: esdl.Pipe | esdl.ElectricityCable) -> esdl.Pipe | esdl.ElectricityCable:
    memo = {}
    duplicate = deepcopy(conductor, memo=memo, copy_xrefs=False)
    if not isinstance(duplicate, (esdl.Pipe, esdl.ElectricityCable)):
        raise TypeError("The copied conductor must be a Pipe or ElectricityCable")
    endpoints = {item for port in conductor.port for item in [port, *port.eAllContents()]}
    references = {**memo, **{item: item for item in endpoints}}
    for port in list(duplicate.port):
        port.delete()
    # Copy metadata references, but never duplicate the endpoint connections.
    for source, target in memo.items():
        if source in endpoints:
            continue
        for feature in source.eClass.eAllStructuralFeatures():
            if not isinstance(feature, EReference) or feature.containment or feature.name == "connectedTo":
                continue
            if feature.eOpposite is not None and feature.eOpposite.containment:
                continue
            value = source.eGet(feature)
            if feature.many:
                target.eGet(feature).extend(references.get(item, item) for item in value)
            elif value is not None:
                target.eSet(feature, references.get(value, value))
        if hasattr(target, "id"):
            target.id = str(uuid4())
    return duplicate


def split_conductor(
    conductor: esdl.Pipe | esdl.ElectricityCable,
    location: Mapping[str, float],
    mode: Literal["connect", "add_joint"],
    conductor_container: esdl.Area | esdl.Building,
) -> tuple[esdl.Pipe | esdl.ElectricityCable, esdl.Pipe | esdl.ElectricityCable, esdl.Joint | None]:
    """Replace a two-port conductor with two segments at ``location['lat'], location['lng']``.

    Geometry must run from the InPort end towards the OutPort end. The nearest original segment is
    selected, and the supplied location is inserted without snapping. ``connect`` links the new inner
    ports; ``add_joint`` inserts a Joint. Original outer ports, profiles and connections are retained.
    The caller saves and validates the model through its same-stem generator.
    """
    if mode not in {"connect", "add_joint"}:
        raise ValueError("mode must be 'connect' or 'add_joint'")
    if (
        not isinstance(conductor, (esdl.Pipe, esdl.ElectricityCable))
        or conductor not in conductor_container.asset
    ):
        raise ValueError("The cable or pipe must belong to the supplied area or building")
    geometry = conductor.geometry
    if not isinstance(geometry, esdl.Line) or len(geometry.point) < 2:
        raise ValueError("Splitting requires a Line geometry with at least two points")
    inputs = [port for port in conductor.port if isinstance(port, esdl.InPort)]
    outputs = [port for port in conductor.port if isinstance(port, esdl.OutPort)]
    if len(conductor.port) != 2 or len(inputs) != 1 or len(outputs) != 1:
        raise ValueError("Splitting requires exactly one InPort and one OutPort")
    upstream, downstream = inputs[0], outputs[0]
    carrier = upstream.carrier
    if carrier is None or downstream.carrier is not carrier:
        raise ValueError("Both conductor ports must reference the same carrier")
    middle = esdl.Point(lat=location["lat"], lon=location["lng"], elevation=location.get("elevation", 0.0))
    points = list(geometry.point)
    for point in [*points, middle]:
        if (
            not all(isfinite(value) for value in (point.lat, point.lon, point.elevation))
            or not -90 <= point.lat <= 90
            or not -180 <= point.lon <= 180
        ):
            raise ValueError("Geometry coordinates must be finite WGS84 coordinates")
    segment = min(
        range(len(points) - 1),
        key=lambda index: _segment_distance(middle, points[index], points[index + 1]),
    )
    line1 = _line([*points[: segment + 1], middle])
    line2 = _line([middle, *points[segment + 1 :]])
    first, second = _copy_conductor(conductor), _copy_conductor(conductor)
    first.name, second.name = f"{conductor.name}_a", f"{conductor.name}_b"
    first.geometry, second.geometry = line1, line2
    first.length, second.length = _length(line1), _length(line2)
    inner_out = esdl.OutPort(id=str(uuid4()), name="Out", carrier=carrier)
    inner_in = esdl.InPort(id=str(uuid4()), name="In", carrier=carrier)
    joint = None
    if mode == "connect":
        inner_out.connectedTo.append(inner_in)
    else:
        joint = esdl.Joint(id=str(uuid4()), name=f"{conductor.name}_joint", geometry=middle)
        joint_in = esdl.InPort(id=str(uuid4()), name="In", carrier=carrier)
        joint_out = esdl.OutPort(id=str(uuid4()), name="Out", carrier=carrier)
        joint.port.extend([joint_in, joint_out])
        inner_out.connectedTo.append(joint_in)
        joint_out.connectedTo.append(inner_in)
    first.port.extend([upstream, inner_out])
    second.port.extend([inner_in, downstream])
    conductor_container.asset.remove(conductor)
    conductor_container.asset.extend([first, second])
    if joint is not None:
        conductor_container.asset.append(joint)
    return first, second, joint

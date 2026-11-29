#!/usr/bin/env python3
"""Energietransitiemodel (ETM) via de openbare API: wat gebeurt er in heel Leiden als elke woning een lucht-waterwarmtepomp krijgt?
Niets te installeren; duurt ongeveer 20 seconden.   python3 voorbeelden/etm_leiden.py"""
import json, urllib.request, urllib.error

B = "https://engine.energytransitionmodel.com/api/v3"

def call(methode, url, body=None):
    r = urllib.request.Request(url, data=json.dumps(body).encode() if body else None, method=methode, headers={"Content-Type": "application/json", "Accept": "application/json"})
    try:
        return json.load(urllib.request.urlopen(r, timeout=60))
    except urllib.error.HTTPError as e:
        raise SystemExit(f"ETM gaf {e.code}: {e.read().decode()[:300]}")

if __name__ == "__main__":
    sid = call("POST", B + "/scenarios", {"scenario": {"area_code": "GM0546_leiden", "end_year": 2050}})["id"]
    schuiven = call("GET", f"{B}/scenarios/{sid}/inputs")
    verwarming = [k for k in schuiven if k.startswith("households_heater") and k.endswith("_share")]
    print("Verwarming van woningen in Leiden nu (%):", {k.replace("households_heater_", "").replace("_share", ""): round(schuiven[k]["default"], 1) for k in verwarming if schuiven[k]["default"] > 0.5})
    keuze = {k: 0.0 for k in verwarming}; keuze["households_heater_heatpump_air_water_electricity_share"] = 100.0
    vragen = ["final_demand_of_electricity_in_households", "final_demand_of_electricity", "dashboard_total_costs", "dashboard_reduction_of_co2_emissions_versus_1990"]
    r = call("PUT", f"{B}/scenarios/{sid}", {"scenario": {"user_values": keuze}, "gqueries": vragen})["gqueries"]
    for k, v in r.items():
        print(f"{k}: nu {v['present']:.3f}, straks {v['future']:.3f} {v['unit']}")
    print(f"Bekijk het scenario: https://energytransitionmodel.com/scenarios/{sid}")

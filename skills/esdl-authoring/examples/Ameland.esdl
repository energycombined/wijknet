<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" version="3" id="268161bf-e12e-4db2-84d3-5b40d0597414" description="" esdlVersion="v2211" name="Simple Ameland">
  <services xsi:type="esdl:Services">
    <service xsi:type="esdl:DrivenByDemand" id="e618814f-fd30-4449-8bd9-133edb12825e" name="DrivenByDemand for HeatPump_0db0" energyAsset="0db0c79a-e7be-47e3-9b50-20f58bd50d77" outPort="16c06616-b849-4624-8ab4-121657bb1c66"/>
    <service xsi:type="esdl:DrivenByDemand" id="4ddb3f1e-398a-4ac4-b889-13b2b562d00d" name="DrivenByDemand for GasHeater_782c" energyAsset="782cc5bf-3f31-45ba-9fb5-6a6d3f1e3acd" outPort="ffa0d830-11de-45c6-8f54-685ae2aec22a"/>
  </services>
  <energySystemInformation xsi:type="esdl:EnergySystemInformation" id="1fac5c16-7de2-4b06-bd24-e912c51a7f0b">
    <carriers xsi:type="esdl:Carriers" id="e22ad0ae-61b7-4571-9b5e-77aff815fe35">
      <carrier xsi:type="esdl:HeatCommodity" name="Warmte" id="7c6439be-42df-4f09-8263-a3f1e49ee0ce"/>
      <carrier xsi:type="esdl:GasCommodity" name="Aardgas" id="b6896136-6010-42e6-a6f8-f518b1992e32"/>
      <carrier xsi:type="esdl:ElectricityCommodity" name="Electricity" id="9ae925af-c191-4932-8ed1-f3e84c5f172d"/>
    </carriers>
    <quantityAndUnits xsi:type="esdl:QuantityAndUnits" id="c0fd5abf-05bf-49fe-bde5-a4831d0a94c7">
      <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" id="12c481c0-f81e-49b6-9767-90457684d24a" description="Energy in GJ" physicalQuantity="ENERGY" multiplier="GIGA" unit="JOULE"/>
    </quantityAndUnits>
  </energySystemInformation>
  <instance xsi:type="esdl:Instance" id="d0d51bbd-12b6-4dd8-8655-7074ae4ba735" name="Untitled instance">
    <area xsi:type="esdl:Area" name="Untitled area" id="eef9190e-89a6-4a25-8a6e-c1653ad9c42b">
      <asset xsi:type="esdl:GenericProducer" power="1000000.0" id="1188a75d-24d7-4460-bd03-0bc2bd93483d" prodType="FOSSIL" name="GenericProducer_1188">
        <port xsi:type="esdl:OutPort" id="383e8bf1-bee3-48a8-b694-443a4aa5f928" name="Out" carrier="b6896136-6010-42e6-a6f8-f518b1992e32" connectedTo="b5f3288f-3c35-4de6-a89e-677cea6cd2b0"/>
        <geometry xsi:type="esdl:Point" lon="5.671005249023438" lat="53.45902874036418" CRS="WGS84"/>
      </asset>
      <asset xsi:type="esdl:GenericProducer" power="1000000.0" id="77df7f24-3f11-4e0b-8dca-3633cefe0dc5" prodType="FOSSIL" name="GenericProducer_77df">
        <port xsi:type="esdl:OutPort" id="36c0f379-e7d3-4dad-aa6e-1484f7c7800d" name="Out" carrier="9ae925af-c191-4932-8ed1-f3e84c5f172d" connectedTo="739220ce-7ca1-49fe-ad08-001549152956"/>
        <geometry xsi:type="esdl:Point" lon="5.671691894531251" lat="53.43715086245288" CRS="WGS84"/>
      </asset>
      <asset xsi:type="esdl:HeatingDemand" id="6992d3af-f3b7-4c91-8d81-67d861df8726" name="HeatingDemand_6992">
        <port xsi:type="esdl:InPort" id="2d09f9f3-3567-470f-a229-c654f41cadce" name="In" carrier="7c6439be-42df-4f09-8263-a3f1e49ee0ce" connectedTo="6832964b-b760-4e3a-bdcc-7f2e4f3f2083 dc4f49e1-ee18-469f-a60d-e1311f2d5097">
          <profile xsi:type="esdl:InfluxDBProfile" multiplier="50.0" measurement="NEDU" field="G1A" host="https://edr-profiles.hesi.energy" port="443" database="edr-profiles" filters="" startDate="2018-12-31T23:00:00.000000+0000" endDate="2019-12-31T22:00:00.000000+0000" id="f31ff016-c899-472f-9bc3-10b58f6188b9" profileType="INPUT">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="12c481c0-f81e-49b6-9767-90457684d24a"/>
          </profile>
        </port>
        <geometry xsi:type="esdl:Point" lon="5.753059387207032" lat="53.45044250555688" CRS="WGS84"/>
      </asset>
      <asset xsi:type="esdl:HeatPump" efficiency="1.0" id="0db0c79a-e7be-47e3-9b50-20f58bd50d77" power="3000.0" name="HeatPump_0db0" COP="4.0" controlStrategy="e618814f-fd30-4449-8bd9-133edb12825e">
        <costInformation xsi:type="esdl:CostInformation">
          <marginalCosts xsi:type="esdl:SingleValue" name="HeatPump_0db0-MarginalCosts" value="0.2" id="8d9e7ee6-fff1-4766-b2ef-ab545814f117"/>
        </costInformation>
        <port xsi:type="esdl:InPort" id="94659d24-b7ab-4cd1-983c-40638d70f648" name="In" carrier="9ae925af-c191-4932-8ed1-f3e84c5f172d" connectedTo="77bcfe1d-826a-4619-ba10-ec7a5190ae96"/>
        <port xsi:type="esdl:OutPort" id="16c06616-b849-4624-8ab4-121657bb1c66" name="Out" carrier="7c6439be-42df-4f09-8263-a3f1e49ee0ce" connectedTo="d40d22e3-a1c6-4e7d-b2e9-2ac52d662cdb"/>
        <geometry xsi:type="esdl:Point" lon="5.709457397460938" lat="53.43899149184269"/>
      </asset>
      <asset xsi:type="esdl:GasHeater" efficiency="0.9" id="782cc5bf-3f31-45ba-9fb5-6a6d3f1e3acd" power="3000.0" name="GasHeater_782c" controlStrategy="4ddb3f1e-398a-4ac4-b889-13b2b562d00d">
        <costInformation xsi:type="esdl:CostInformation">
          <marginalCosts xsi:type="esdl:SingleValue" name="GasHeater_782c-MarginalCosts" value="0.5" id="a10dda6f-7e51-4ac6-9d3a-0a25f003567c"/>
        </costInformation>
        <port xsi:type="esdl:InPort" id="6f311197-714a-4d6e-9521-66d34eb21052" name="In" carrier="b6896136-6010-42e6-a6f8-f518b1992e32" connectedTo="a584cab1-67b1-44ae-8a59-23b8a1799224"/>
        <port xsi:type="esdl:OutPort" id="ffa0d830-11de-45c6-8f54-685ae2aec22a" name="Out" carrier="7c6439be-42df-4f09-8263-a3f1e49ee0ce" connectedTo="b3521a65-f930-470a-8ba5-571327e8d7d6"/>
        <geometry xsi:type="esdl:Point" lon="5.709114074707032" lat="53.45861991140519" CRS="WGS84"/>
      </asset>
      <asset xsi:type="esdl:Pipe" id="ab21b879-96ce-4f48-9b68-897ff23c5797" length="2806.4" name="Pipe_ab21">
        <port xsi:type="esdl:InPort" id="b5f3288f-3c35-4de6-a89e-677cea6cd2b0" name="In" connectedTo="383e8bf1-bee3-48a8-b694-443a4aa5f928" carrier="b6896136-6010-42e6-a6f8-f518b1992e32"/>
        <port xsi:type="esdl:OutPort" id="a584cab1-67b1-44ae-8a59-23b8a1799224" name="Out" connectedTo="6f311197-714a-4d6e-9521-66d34eb21052" carrier="b6896136-6010-42e6-a6f8-f518b1992e32"/>
        <geometry xsi:type="esdl:Line" CRS="WGS84">
          <point xsi:type="esdl:Point" lon="5.671005249023438" lat="53.45902874036418"/>
          <point xsi:type="esdl:Point" lon="5.680789947509766" lat="53.45647349478839"/>
          <point xsi:type="esdl:Point" lon="5.690059661865234" lat="53.46035740729531"/>
          <point xsi:type="esdl:Point" lon="5.7013893127441415" lat="53.45739340090971"/>
          <point xsi:type="esdl:Point" lon="5.709114074707032" lat="53.45861991140519"/>
        </geometry>
      </asset>
      <asset xsi:type="esdl:ElectricityCable" length="3244.0" id="7414461d-5abb-4f7e-a912-8cbebae2a128" name="ElectricityCable_7414">
        <port xsi:type="esdl:InPort" id="739220ce-7ca1-49fe-ad08-001549152956" name="In" connectedTo="36c0f379-e7d3-4dad-aa6e-1484f7c7800d" carrier="9ae925af-c191-4932-8ed1-f3e84c5f172d"/>
        <port xsi:type="esdl:OutPort" id="77bcfe1d-826a-4619-ba10-ec7a5190ae96" name="Out" connectedTo="94659d24-b7ab-4cd1-983c-40638d70f648" carrier="9ae925af-c191-4932-8ed1-f3e84c5f172d"/>
        <geometry xsi:type="esdl:Line" CRS="WGS84">
          <point xsi:type="esdl:Point" lon="5.671691894531251" lat="53.43715086245288"/>
          <point xsi:type="esdl:Point" lon="5.680274963378907" lat="53.441036542100036"/>
          <point xsi:type="esdl:Point" lon="5.685081481933595" lat="53.4354124170422"/>
          <point xsi:type="esdl:Point" lon="5.698471069335938" lat="53.44083204150361"/>
          <point xsi:type="esdl:Point" lon="5.709457397460938" lat="53.43899149184269"/>
        </geometry>
      </asset>
      <asset xsi:type="esdl:Pipe" id="c5be528e-31bb-423f-b9f3-8b34f1e13d95" length="3614.0" name="Pipe_c5be">
        <port xsi:type="esdl:InPort" id="b3521a65-f930-470a-8ba5-571327e8d7d6" name="In" connectedTo="ffa0d830-11de-45c6-8f54-685ae2aec22a" carrier="7c6439be-42df-4f09-8263-a3f1e49ee0ce"/>
        <port xsi:type="esdl:OutPort" id="6832964b-b760-4e3a-bdcc-7f2e4f3f2083" name="Out" connectedTo="2d09f9f3-3567-470f-a229-c654f41cadce" carrier="7c6439be-42df-4f09-8263-a3f1e49ee0ce"/>
        <geometry xsi:type="esdl:Line" CRS="WGS84">
          <point xsi:type="esdl:Point" lon="5.709114074707032" lat="53.45861991140519"/>
          <point xsi:type="esdl:Point" lon="5.718212127685548" lat="53.45340699712139"/>
          <point xsi:type="esdl:Point" lon="5.7302284240722665" lat="53.457700031854955"/>
          <point xsi:type="esdl:Point" lon="5.738983154296875" lat="53.45136254232427"/>
          <point xsi:type="esdl:Point" lon="5.753059387207032" lat="53.45044250555688"/>
        </geometry>
      </asset>
      <asset xsi:type="esdl:Pipe" id="5812b07e-84fb-4acb-bbe1-cfc650f6d8ea" length="3570.0" name="Pipe_5812">
        <port xsi:type="esdl:InPort" id="d40d22e3-a1c6-4e7d-b2e9-2ac52d662cdb" name="In" connectedTo="16c06616-b849-4624-8ab4-121657bb1c66" carrier="7c6439be-42df-4f09-8263-a3f1e49ee0ce"/>
        <port xsi:type="esdl:OutPort" id="dc4f49e1-ee18-469f-a60d-e1311f2d5097" name="Out" connectedTo="2d09f9f3-3567-470f-a229-c654f41cadce" carrier="7c6439be-42df-4f09-8263-a3f1e49ee0ce"/>
        <geometry xsi:type="esdl:Line" CRS="WGS84">
          <point xsi:type="esdl:Point" lon="5.709457397460938" lat="53.43899149184269"/>
          <point xsi:type="esdl:Point" lon="5.7163238525390625" lat="53.444615143207926"/>
          <point xsi:type="esdl:Point" lon="5.729198455810548" lat="53.44328598369821"/>
          <point xsi:type="esdl:Point" lon="5.73589324951172" lat="53.4491135283748"/>
          <point xsi:type="esdl:Point" lon="5.753059387207032" lat="53.45044250555688"/>
        </geometry>
      </asset>
    </area>
  </instance>
</esdl:EnergySystem>

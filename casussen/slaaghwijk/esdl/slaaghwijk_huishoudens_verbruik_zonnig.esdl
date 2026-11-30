<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="Slaaghwijk Leiden (huishoudens_kaal, zonnigste week 20-26 april 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (straling KNMI, zelfde jaar). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="0210151c-6040-4d9f-8c12-8f2d5752f722">
  <instance xsi:type="esdl:Instance" id="05e5d700-c536-4f3f-ac45-c92822a4d349" name="Instance">
    <area xsi:type="esdl:Area" id="90171bde-ff4f-4478-96b9-6a2edb2eb6b0" name="Leiden">
      <area xsi:type="esdl:Area" id="BU05460800" name="Slaaghwijk" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17357896" lon="4.500331118"/>
          <port xsi:type="esdl:InPort" id="S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-in K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S01" name="Slaaghwijk S01" description="Liander: capaciteit 250, gemeten piek 60 kW; 85 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002826-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17357896" lon="4.500331118"/>
          <port xsi:type="esdl:InPort" id="S01-in" name="InPort" carrier="elektriciteit" connectedTo="S01-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17357896" lon="4.500331118"/>
          <port xsi:type="esdl:InPort" id="S01-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000032140-in W-0546010000032141-in W-0546010000032142-in W-0546010000032143-in W-0546010000032144-in W-0546010000032145-in W-0546010000032146-in W-0546010000032147-in W-0546010000032148-in W-0546010000032149-in W-0546010000032150-in W-0546010000032151-in W-0546010000032152-in W-0546010000032153-in W-0546010000032154-in W-0546010000032155-in W-0546010000032156-in W-0546010000032157-in W-0546010000032158-in W-0546010000032159-in W-0546010000032160-in W-0546010000032161-in W-0546010000032162-in W-0546010000032163-in W-0546010000032164-in W-0546010000032165-in W-0546010000032166-in W-0546010000032167-in W-0546010000032169-in W-0546010000032170-in W-0546010000032171-in W-0546010000032172-in W-0546010000032173-in W-0546010000032174-in W-0546010000032175-in W-0546010000032176-in W-0546010000032177-in W-0546010000032178-in W-0546010000032179-in W-0546010000032180-in W-0546010000032181-in W-0546010000032182-in W-0546010000032183-in W-0546010000032184-in W-0546010000032185-in W-0546010000032186-in W-0546010000032187-in W-0546010000032188-in W-0546010000032189-in W-0546010000032190-in W-0546010000032191-in W-0546010000032192-in W-0546010000032193-in W-0546010000032194-in W-0546010000032195-in W-0546010000032196-in W-0546010000032197-in W-0546010000032198-in W-0546010000032199-in W-0546010000032200-in W-0546010000032201-in W-0546010000032202-in W-0546010000032203-in W-0546010000032204-in W-0546010000032205-in W-0546010000032206-in W-0546010000032207-in W-0546010000032208-in W-0546010000032209-in W-0546010000032210-in W-0546010000032211-in W-0546010000032212-in W-0546010000032213-in W-0546010000032214-in W-0546010000032215-in W-0546010000032216-in W-0546010000032217-in W-0546010000032218-in W-0546010000032219-in W-0546010000032220-in W-0546010000032221-in W-0546010000032222-in W-0546010000032223-in W-0546010000032224-in W-0546010000076131-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032140" name="Iepenrode 1" originalIdInSource="BAG:0546010000032140" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.172886" lon="4.50079"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032140-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032140-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032141" name="Iepenrode 11" originalIdInSource="BAG:0546010000032141" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173132" lon="4.500759"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032141-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032141-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032142" name="Iepenrode 13" originalIdInSource="BAG:0546010000032142" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.17318" lon="4.500767"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032142-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032142-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032143" name="Iepenrode 15" originalIdInSource="BAG:0546010000032143" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173235" lon="4.500776"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032143-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032143-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032144" name="Iepenrode 17" originalIdInSource="BAG:0546010000032144" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173261" lon="4.500846"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032144-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032144-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032145" name="Iepenrode 19" originalIdInSource="BAG:0546010000032145" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173328" lon="4.500857"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032145-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032145-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032146" name="Iepenrode 21" originalIdInSource="BAG:0546010000032146" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173357" lon="4.500862"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032146-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032146-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032147" name="Iepenrode 23" originalIdInSource="BAG:0546010000032147" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173432" lon="4.500874"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032147-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032147-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032148" name="Iepenrode 25" originalIdInSource="BAG:0546010000032148" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173467" lon="4.50088"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032148-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032148-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032149" name="Iepenrode 27" originalIdInSource="BAG:0546010000032149" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173524" lon="4.500889"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032149-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032149-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032150" name="Iepenrode 29" originalIdInSource="BAG:0546010000032150" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173652" lon="4.500742"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032150-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032150-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032151" name="Iepenrode 3" originalIdInSource="BAG:0546010000032151" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.172937" lon="4.500792"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032151-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032151-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032152" name="Iepenrode 31" originalIdInSource="BAG:0546010000032152" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173686" lon="4.500747"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032152-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032152-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032153" name="Iepenrode 5" originalIdInSource="BAG:0546010000032153" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.172974" lon="4.500798"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032153-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032153-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032154" name="Iepenrode 7" originalIdInSource="BAG:0546010000032154" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173033" lon="4.500808"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032154-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032154-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032155" name="Iepenrode 9" originalIdInSource="BAG:0546010000032155" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173068" lon="4.500749"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032155-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032155-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032156" name="Iepenrode 33" originalIdInSource="BAG:0546010000032156" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173721" lon="4.500753"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032156-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032156-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032157" name="Iepenrode 35" originalIdInSource="BAG:0546010000032157" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173762" lon="4.50076"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032157-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032157-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032158" name="Iepenrode 37" originalIdInSource="BAG:0546010000032158" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173798" lon="4.500766"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032158-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032158-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032159" name="Iepenrode 39" originalIdInSource="BAG:0546010000032159" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173839" lon="4.50073"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032159-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032159-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032160" name="Iepenrode 41" originalIdInSource="BAG:0546010000032160" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173874" lon="4.500736"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032160-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032160-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032161" name="Iepenrode 43" originalIdInSource="BAG:0546010000032161" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173915" lon="4.500743"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032161-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032161-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032162" name="Iepenrode 45" originalIdInSource="BAG:0546010000032162" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173955" lon="4.50075"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032162-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032162-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032163" name="Iepenrode 47" originalIdInSource="BAG:0546010000032163" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173993" lon="4.500756"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032163-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032163-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032164" name="Iepenrode 49" originalIdInSource="BAG:0546010000032164" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174037" lon="4.500763"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032164-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032164-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032165" name="Iepenrode 51" originalIdInSource="BAG:0546010000032165" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174062" lon="4.50081"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032165-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032165-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032166" name="Iepenrode 53" originalIdInSource="BAG:0546010000032166" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174105" lon="4.500817"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032166-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032166-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032167" name="Iepenrode 55" originalIdInSource="BAG:0546010000032167" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174145" lon="4.500824"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032167-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032167-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032169" name="Iepenrode 59" originalIdInSource="BAG:0546010000032169" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174216" lon="4.500835"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032169-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032169-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032170" name="Iepenrode 61" originalIdInSource="BAG:0546010000032170" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174255" lon="4.500842"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032170-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032170-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032171" name="Iepenrode 63" originalIdInSource="BAG:0546010000032171" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174296" lon="4.500853"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032171-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032171-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032172" name="Iepenrode 10" originalIdInSource="BAG:0546010000032172" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173186" lon="4.500509"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032172-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032172-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032173" name="Iepenrode 12" originalIdInSource="BAG:0546010000032173" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173234" lon="4.500517"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032173-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032173-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032174" name="Iepenrode 14" originalIdInSource="BAG:0546010000032174" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173283" lon="4.500525"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032174-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032174-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032175" name="Iepenrode 16" originalIdInSource="BAG:0546010000032175" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173328" lon="4.500467"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032175-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032175-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032176" name="Iepenrode 18" originalIdInSource="BAG:0546010000032176" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173373" lon="4.500474"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032176-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032176-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032177" name="Iepenrode 2" originalIdInSource="BAG:0546010000032177" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.172992" lon="4.500411"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032177-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032177-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032178" name="Iepenrode 20" originalIdInSource="BAG:0546010000032178" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173425" lon="4.500483"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032178-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032178-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032179" name="Iepenrode 22" originalIdInSource="BAG:0546010000032179" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173476" lon="4.500491"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032179-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032179-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032180" name="Iepenrode 24" originalIdInSource="BAG:0546010000032180" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173759" lon="4.500446"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032180-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032180-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032181" name="Iepenrode 26" originalIdInSource="BAG:0546010000032181" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173799" lon="4.500452"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032181-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032181-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032182" name="Iepenrode 28" originalIdInSource="BAG:0546010000032182" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173836" lon="4.500458"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032182-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032182-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032183" name="Iepenrode 30" originalIdInSource="BAG:0546010000032183" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173879" lon="4.500466"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032183-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032183-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032184" name="Iepenrode 32" originalIdInSource="BAG:0546010000032184" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173911" lon="4.500514"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032184-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032184-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032185" name="Iepenrode 34" originalIdInSource="BAG:0546010000032185" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173945" lon="4.500519"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032185-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032185-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032186" name="Iepenrode 36" originalIdInSource="BAG:0546010000032186" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173987" lon="4.500526"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032186-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032186-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032187" name="Iepenrode 38" originalIdInSource="BAG:0546010000032187" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174025" lon="4.500532"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032187-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032187-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032188" name="Iepenrode 4" originalIdInSource="BAG:0546010000032188" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173049" lon="4.500421"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032188-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032188-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032189" name="Iepenrode 40" originalIdInSource="BAG:0546010000032189" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174059" lon="4.500538"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032189-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032189-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032190" name="Iepenrode 42" originalIdInSource="BAG:0546010000032190" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.1741" lon="4.500502"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032190-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032190-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032191" name="Iepenrode 44" originalIdInSource="BAG:0546010000032191" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174141" lon="4.500511"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032191-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032191-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032192" name="Iepenrode 46" originalIdInSource="BAG:0546010000032192" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174183" lon="4.500515"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032192-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032192-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032193" name="Iepenrode 48" originalIdInSource="BAG:0546010000032193" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174221" lon="4.500521"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032193-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032193-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032194" name="Iepenrode 6" originalIdInSource="BAG:0546010000032194" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173094" lon="4.500428"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032194-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032194-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032195" name="Iepenrode 8" originalIdInSource="BAG:0546010000032195" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173137" lon="4.500501"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032195-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032195-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032196" name="Bosrode 1" originalIdInSource="BAG:0546010000032196" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.172986" lon="4.499871"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032196-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032196-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032197" name="Bosrode 10" originalIdInSource="BAG:0546010000032197" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173432" lon="4.499943"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032197-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032197-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032198" name="Bosrode 11" originalIdInSource="BAG:0546010000032198" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173476" lon="4.49995"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032198-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032198-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032199" name="Bosrode 12" originalIdInSource="BAG:0546010000032199" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173526" lon="4.499959"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032199-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032199-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032200" name="Bosrode 13" originalIdInSource="BAG:0546010000032200" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173574" lon="4.499967"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032200-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032200-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032201" name="Bosrode 14" originalIdInSource="BAG:0546010000032201" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173632" lon="4.499975"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032201-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032201-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032202" name="Bosrode 15" originalIdInSource="BAG:0546010000032202" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173685" lon="4.499984"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032202-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032202-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032203" name="Bosrode 16" originalIdInSource="BAG:0546010000032203" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173773" lon="4.499867"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032203-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032203-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032204" name="Bosrode 17" originalIdInSource="BAG:0546010000032204" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173821" lon="4.499875"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032204-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032204-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032205" name="Bosrode 18" originalIdInSource="BAG:0546010000032205" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.17387" lon="4.499883"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032205-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032205-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032206" name="Bosrode 19" originalIdInSource="BAG:0546010000032206" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.17392" lon="4.499891"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032206-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032206-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032207" name="Bosrode 2" originalIdInSource="BAG:0546010000032207" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173038" lon="4.499877"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032207-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032207-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032208" name="Bosrode 3" originalIdInSource="BAG:0546010000032208" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.17308" lon="4.499884"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032208-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032208-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032209" name="Bosrode 4" originalIdInSource="BAG:0546010000032209" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.17314" lon="4.499894"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032209-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032209-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032210" name="Bosrode 5" originalIdInSource="BAG:0546010000032210" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173181" lon="4.499834"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032210-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032210-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032211" name="Bosrode 6" originalIdInSource="BAG:0546010000032211" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.17324" lon="4.499844"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032211-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032211-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032212" name="Bosrode 7" originalIdInSource="BAG:0546010000032212" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173287" lon="4.499855"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032212-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032212-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032213" name="Bosrode 8" originalIdInSource="BAG:0546010000032213" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.17333" lon="4.499859"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032213-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032213-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032214" name="Bosrode 9" originalIdInSource="BAG:0546010000032214" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173368" lon="4.499933"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032214-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032214-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032215" name="Bosrode 20" originalIdInSource="BAG:0546010000032215" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.173973" lon="4.499834"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032215-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032215-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032216" name="Bosrode 21" originalIdInSource="BAG:0546010000032216" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174019" lon="4.499842"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032216-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032216-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032217" name="Bosrode 22" originalIdInSource="BAG:0546010000032217" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174069" lon="4.49985"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032217-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032217-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032218" name="Bosrode 23" originalIdInSource="BAG:0546010000032218" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174119" lon="4.499859"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032218-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032218-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032219" name="Bosrode 24" originalIdInSource="BAG:0546010000032219" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174163" lon="4.499932"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032219-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032219-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032220" name="Bosrode 25" originalIdInSource="BAG:0546010000032220" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174211" lon="4.499939"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032220-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032220-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032221" name="Bosrode 26" originalIdInSource="BAG:0546010000032221" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174262" lon="4.499948"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032221-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032221-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032222" name="Bosrode 27" originalIdInSource="BAG:0546010000032222" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174304" lon="4.499955"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032222-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032222-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032223" name="Bosrode 28" originalIdInSource="BAG:0546010000032223" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174355" lon="4.499963"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032223-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032223-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032224" name="Bosrode 29" originalIdInSource="BAG:0546010000032224" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174407" lon="4.499979"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032224-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032224-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076131" name="Iepenrode 57" originalIdInSource="BAG:0546010000076131" power="705.88">
          <geometry xsi:type="esdl:Point" lat="52.174183" lon="4.500877"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076131-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076131-p" multiplier="705.88" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-MS" name="S02 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17497979" lon="4.501569271"/>
          <port xsi:type="esdl:InPort" id="S02-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K02-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-in K03-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S02" name="Slaaghwijk S02" description="Liander: capaciteit 250, gemeten piek 162 kW; 125 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002763-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17497979" lon="4.501569271"/>
          <port xsi:type="esdl:InPort" id="S02-in" name="InPort" carrier="elektriciteit" connectedTo="S02-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17497979" lon="4.501569271"/>
          <port xsi:type="esdl:InPort" id="S02-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S02-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000032225-in W-0546010000032226-in W-0546010000032227-in W-0546010000032228-in W-0546010000032229-in W-0546010000032230-in W-0546010000032231-in W-0546010000032232-in W-0546010000032233-in W-0546010000032234-in W-0546010000032235-in W-0546010000032236-in W-0546010000032237-in W-0546010000032238-in W-0546010000032239-in W-0546010000032240-in W-0546010000032241-in W-0546010000032242-in W-0546010000032243-in W-0546010000032244-in W-0546010000032245-in W-0546010000032246-in W-0546010000032247-in W-0546010000032248-in W-0546010000032249-in W-0546010000032250-in W-0546010000032251-in W-0546010000032252-in W-0546010000032253-in W-0546010000032254-in W-0546010000032255-in W-0546010000032256-in W-0546010000032257-in W-0546010000032258-in W-0546010000032259-in W-0546010000032260-in W-0546010000032261-in W-0546010000032262-in W-0546010000032264-in W-0546010000032265-in W-0546010000032266-in W-0546010000032267-in W-0546010000032268-in W-0546010000032269-in W-0546010000032270-in W-0546010000032271-in W-0546010000032272-in W-0546010000032273-in W-0546010000032274-in W-0546010000032275-in W-0546010000032276-in W-0546010000032277-in W-0546010000032278-in W-0546010000032279-in W-0546010000032280-in W-0546010000032281-in W-0546010000032282-in W-0546010000032283-in W-0546010000032284-in W-0546010000032285-in W-0546010000032286-in W-0546010000032287-in W-0546010000032288-in W-0546010000032289-in W-0546010000032290-in W-0546010000032291-in W-0546010000032292-in W-0546010000032293-in W-0546010000032294-in W-0546010000032295-in W-0546010000032296-in W-0546010000032297-in W-0546010000032298-in W-0546010000032299-in W-0546010000032300-in W-0546010000032301-in W-0546010000032302-in W-0546010000032303-in W-0546010000032304-in W-0546010000032305-in W-0546010000032306-in W-0546010000032307-in W-0546010000032308-in W-0546010000032309-in W-0546010000032310-in W-0546010000032311-in W-0546010000032312-in W-0546010000032335-in W-0546010000032336-in W-0546010000032337-in W-0546010000032338-in W-0546010000032339-in W-0546010000032340-in W-0546010000032341-in W-0546010000032342-in W-0546010000032343-in W-0546010000032344-in W-0546010000032345-in W-0546010000032346-in W-0546010000032347-in W-0546010000032348-in W-0546010000032359-in W-0546010000032360-in W-0546010000032361-in W-0546010000032362-in W-0546010000032363-in W-0546010000032364-in W-0546010000032365-in W-0546010000032366-in W-0546010000032367-in W-0546010000032368-in W-0546010000032369-in W-0546010000032370-in W-0546010000054773-in W-0546010000054774-in W-0546010000054775-in W-0546010000054776-in W-0546010000054777-in W-0546010000054778-in W-0546010000054779-in W-0546010000054780-in W-0546010000054781-in W-0546010000054782-in W-0546010000054783-in W-0546010000054784-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032225" name="Bosrode 30" originalIdInSource="BAG:0546010000032225" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175261" lon="4.500156"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032225-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032225-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032226" name="Bosrode 31" originalIdInSource="BAG:0546010000032226" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175316" lon="4.500165"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032226-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032226-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032227" name="Bosrode 32" originalIdInSource="BAG:0546010000032227" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175354" lon="4.500171"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032227-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032227-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032228" name="Bosrode 33" originalIdInSource="BAG:0546010000032228" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175404" lon="4.500179"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032228-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032228-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032229" name="Bosrode 34" originalIdInSource="BAG:0546010000032229" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175455" lon="4.500189"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032229-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032229-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032230" name="Bosrode 35" originalIdInSource="BAG:0546010000032230" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175509" lon="4.500197"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032230-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032230-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032231" name="Bosrode 36" originalIdInSource="BAG:0546010000032231" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175558" lon="4.500206"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032231-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032231-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032232" name="Bosrode 37" originalIdInSource="BAG:0546010000032232" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175598" lon="4.500211"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032232-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032232-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032233" name="Bosrode 38" originalIdInSource="BAG:0546010000032233" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175657" lon="4.500221"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032233-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032233-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032234" name="Olmenrode 1" originalIdInSource="BAG:0546010000032234" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.17461" lon="4.500434"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032234-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032234-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032235" name="Olmenrode 11" originalIdInSource="BAG:0546010000032235" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174856" lon="4.500475"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032235-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032235-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032236" name="Olmenrode 13" originalIdInSource="BAG:0546010000032236" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174898" lon="4.500482"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032236-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032236-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032237" name="Olmenrode 15" originalIdInSource="BAG:0546010000032237" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174953" lon="4.500447"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032237-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032237-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032238" name="Olmenrode 17" originalIdInSource="BAG:0546010000032238" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175015" lon="4.500457"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032238-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032238-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032239" name="Olmenrode 19" originalIdInSource="BAG:0546010000032239" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175066" lon="4.500465"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032239-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032239-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032240" name="Olmenrode 21" originalIdInSource="BAG:0546010000032240" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175116" lon="4.500474"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032240-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032240-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032241" name="Olmenrode 3" originalIdInSource="BAG:0546010000032241" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174665" lon="4.500443"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032241-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032241-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032242" name="Olmenrode 5" originalIdInSource="BAG:0546010000032242" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174719" lon="4.500452"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032242-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032242-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032243" name="Olmenrode 7" originalIdInSource="BAG:0546010000032243" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174757" lon="4.500458"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032243-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032243-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032244" name="Olmenrode 9" originalIdInSource="BAG:0546010000032244" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174808" lon="4.50047"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032244-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032244-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032245" name="Platanenrode 1" originalIdInSource="BAG:0546010000032245" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175097" lon="4.501002"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032245-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032245-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032246" name="Platanenrode 11" originalIdInSource="BAG:0546010000032246" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175361" lon="4.501002"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032246-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032246-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032247" name="Platanenrode 13" originalIdInSource="BAG:0546010000032247" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175412" lon="4.501011"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032247-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032247-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032248" name="Platanenrode 15" originalIdInSource="BAG:0546010000032248" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175461" lon="4.501019"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032248-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032248-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032249" name="Platanenrode 17" originalIdInSource="BAG:0546010000032249" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.17551" lon="4.501027"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032249-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032249-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032250" name="Platanenrode 19" originalIdInSource="BAG:0546010000032250" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.17555" lon="4.501034"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032250-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032250-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032251" name="Platanenrode 21" originalIdInSource="BAG:0546010000032251" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175605" lon="4.501043"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032251-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032251-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032252" name="Platanenrode 23" originalIdInSource="BAG:0546010000032252" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175657" lon="4.501051"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032252-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032252-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032253" name="Platanenrode 3" originalIdInSource="BAG:0546010000032253" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175167" lon="4.501013"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032253-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032253-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032254" name="Platanenrode 5" originalIdInSource="BAG:0546010000032254" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175215" lon="4.501021"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032254-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032254-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032255" name="Platanenrode 7" originalIdInSource="BAG:0546010000032255" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175253" lon="4.500985"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032255-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032255-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032256" name="Platanenrode 9" originalIdInSource="BAG:0546010000032256" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175301" lon="4.500993"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032256-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032256-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032257" name="Platanenrode 10" originalIdInSource="BAG:0546010000032257" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175423" lon="4.500706"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032257-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032257-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032258" name="Platanenrode 12" originalIdInSource="BAG:0546010000032258" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175471" lon="4.500714"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032258-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032258-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032259" name="Platanenrode 14" originalIdInSource="BAG:0546010000032259" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175516" lon="4.500721"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032259-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032259-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032260" name="Platanenrode 16" originalIdInSource="BAG:0546010000032260" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175552" lon="4.500771"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032260-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032260-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032261" name="Platanenrode 18" originalIdInSource="BAG:0546010000032261" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175596" lon="4.500778"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032261-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032261-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032262" name="Platanenrode 2" originalIdInSource="BAG:0546010000032262" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175207" lon="4.500669"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032262-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032262-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032264" name="Platanenrode 22" originalIdInSource="BAG:0546010000032264" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175699" lon="4.500796"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032264-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032264-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032265" name="Platanenrode 24" originalIdInSource="BAG:0546010000032265" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175748" lon="4.500804"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032265-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032265-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032266" name="Platanenrode 4" originalIdInSource="BAG:0546010000032266" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175269" lon="4.500679"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032266-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032266-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032267" name="Platanenrode 6" originalIdInSource="BAG:0546010000032267" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175316" lon="4.500687"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032267-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032267-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032268" name="Platanenrode 8" originalIdInSource="BAG:0546010000032268" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175363" lon="4.500695"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032268-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032268-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032269" name="Wilgenrode 1" originalIdInSource="BAG:0546010000032269" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174367" lon="4.501161"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032269-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032269-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032270" name="Wilgenrode 11" originalIdInSource="BAG:0546010000032270" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.17461" lon="4.501246"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032270-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032270-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032271" name="Wilgenrode 13" originalIdInSource="BAG:0546010000032271" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174658" lon="4.501254"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032271-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032271-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032272" name="Wilgenrode 15" originalIdInSource="BAG:0546010000032272" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174723" lon="4.501265"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032272-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032272-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032273" name="Wilgenrode 17" originalIdInSource="BAG:0546010000032273" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174759" lon="4.501271"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032273-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032273-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032274" name="Wilgenrode 19" originalIdInSource="BAG:0546010000032274" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174803" lon="4.501278"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032274-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032274-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032275" name="Wilgenrode 21" originalIdInSource="BAG:0546010000032275" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174868" lon="4.501289"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032275-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032275-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032276" name="Wilgenrode 23" originalIdInSource="BAG:0546010000032276" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174903" lon="4.501295"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032276-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032276-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032277" name="Wilgenrode 25" originalIdInSource="BAG:0546010000032277" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174966" lon="4.501305"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032277-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032277-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032278" name="Wilgenrode 3" originalIdInSource="BAG:0546010000032278" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174433" lon="4.501172"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032278-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032278-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032279" name="Wilgenrode 5" originalIdInSource="BAG:0546010000032279" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174464" lon="4.501177"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032279-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032279-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032280" name="Wilgenrode 7" originalIdInSource="BAG:0546010000032280" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.17452" lon="4.501186"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032280-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032280-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032281" name="Wilgenrode 9" originalIdInSource="BAG:0546010000032281" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174566" lon="4.501239"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032281-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032281-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032282" name="Wilgenrode 10" originalIdInSource="BAG:0546010000032282" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174786" lon="4.500988"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032282-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032282-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032283" name="Wilgenrode 12" originalIdInSource="BAG:0546010000032283" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174833" lon="4.500995"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032283-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032283-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032284" name="Wilgenrode 14" originalIdInSource="BAG:0546010000032284" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174877" lon="4.501003"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032284-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032284-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032285" name="Wilgenrode 16" originalIdInSource="BAG:0546010000032285" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174916" lon="4.501009"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032285-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032285-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032286" name="Wilgenrode 18" originalIdInSource="BAG:0546010000032286" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174972" lon="4.501019"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032286-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032286-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032287" name="Wilgenrode 2" originalIdInSource="BAG:0546010000032287" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174572" lon="4.500952"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032287-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032287-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032288" name="Wilgenrode 4" originalIdInSource="BAG:0546010000032288" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174639" lon="4.500963"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032288-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032288-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032289" name="Wilgenrode 6" originalIdInSource="BAG:0546010000032289" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174684" lon="4.500968"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032289-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032289-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032290" name="Wilgenrode 8" originalIdInSource="BAG:0546010000032290" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174724" lon="4.500977"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032290-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032290-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032291" name="Peppelrode 1" originalIdInSource="BAG:0546010000032291" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.17515" lon="4.501796"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032291-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032291-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032292" name="Peppelrode 11" originalIdInSource="BAG:0546010000032292" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175407" lon="4.501794"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032292-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032292-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032293" name="Peppelrode 13" originalIdInSource="BAG:0546010000032293" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175454" lon="4.501802"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032293-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032293-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032294" name="Peppelrode 15" originalIdInSource="BAG:0546010000032294" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175504" lon="4.50181"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032294-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032294-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032295" name="Peppelrode 17" originalIdInSource="BAG:0546010000032295" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175542" lon="4.501817"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032295-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032295-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032296" name="Peppelrode 19" originalIdInSource="BAG:0546010000032296" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175593" lon="4.501825"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032296-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032296-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032297" name="Peppelrode 21" originalIdInSource="BAG:0546010000032297" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175645" lon="4.501834"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032297-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032297-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032298" name="Peppelrode 3" originalIdInSource="BAG:0546010000032298" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175203" lon="4.501806"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032298-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032298-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032299" name="Peppelrode 5" originalIdInSource="BAG:0546010000032299" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175251" lon="4.501814"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032299-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032299-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032300" name="Peppelrode 7" originalIdInSource="BAG:0546010000032300" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175291" lon="4.501819"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032300-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032300-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032301" name="Peppelrode 9" originalIdInSource="BAG:0546010000032301" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175345" lon="4.501784"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032301-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032301-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032302" name="Peppelrode 10" originalIdInSource="BAG:0546010000032302" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175464" lon="4.501541"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032302-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032302-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032303" name="Peppelrode 12" originalIdInSource="BAG:0546010000032303" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.17551" lon="4.501549"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032303-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032303-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032304" name="Peppelrode 14" originalIdInSource="BAG:0546010000032304" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175571" lon="4.501559"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032304-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032304-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032305" name="Peppelrode 16" originalIdInSource="BAG:0546010000032305" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175604" lon="4.501522"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032305-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032305-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032306" name="Peppelrode 18" originalIdInSource="BAG:0546010000032306" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175663" lon="4.501532"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032306-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032306-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032307" name="Peppelrode 2" originalIdInSource="BAG:0546010000032307" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175268" lon="4.501508"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032307-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032307-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032308" name="Peppelrode 20" originalIdInSource="BAG:0546010000032308" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175717" lon="4.501541"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032308-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032308-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032309" name="Peppelrode 22" originalIdInSource="BAG:0546010000032309" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175765" lon="4.501549"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032309-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032309-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032310" name="Peppelrode 4" originalIdInSource="BAG:0546010000032310" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175326" lon="4.501518"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032310-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032310-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032311" name="Peppelrode 6" originalIdInSource="BAG:0546010000032311" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.17537" lon="4.501525"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032311-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032311-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032312" name="Peppelrode 8" originalIdInSource="BAG:0546010000032312" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175424" lon="4.501534"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032312-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032312-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032335" name="Sparrenrode 10" originalIdInSource="BAG:0546010000032335" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174582" lon="4.501766"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032335-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032335-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032336" name="Sparrenrode 12" originalIdInSource="BAG:0546010000032336" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174616" lon="4.501772"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032336-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032336-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032337" name="Sparrenrode 14" originalIdInSource="BAG:0546010000032337" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174669" lon="4.501781"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032337-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032337-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032338" name="Sparrenrode 16" originalIdInSource="BAG:0546010000032338" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174716" lon="4.501789"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032338-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032338-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032339" name="Sparrenrode 18" originalIdInSource="BAG:0546010000032339" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174759" lon="4.501841"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032339-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032339-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032340" name="Sparrenrode 2" originalIdInSource="BAG:0546010000032340" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174381" lon="4.501733"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032340-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032340-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032341" name="Sparrenrode 20" originalIdInSource="BAG:0546010000032341" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174819" lon="4.501851"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032341-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032341-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032342" name="Sparrenrode 22" originalIdInSource="BAG:0546010000032342" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174855" lon="4.501857"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032342-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032342-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032343" name="Sparrenrode 24" originalIdInSource="BAG:0546010000032343" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174908" lon="4.501866"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032343-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032343-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032344" name="Sparrenrode 26" originalIdInSource="BAG:0546010000032344" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174959" lon="4.501874"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032344-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032344-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032345" name="Sparrenrode 28" originalIdInSource="BAG:0546010000032345" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175015" lon="4.501884"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032345-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032345-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032346" name="Sparrenrode 4" originalIdInSource="BAG:0546010000032346" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174429" lon="4.501741"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032346-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032346-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032347" name="Sparrenrode 6" originalIdInSource="BAG:0546010000032347" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.17448" lon="4.501748"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032347-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032347-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032348" name="Sparrenrode 8" originalIdInSource="BAG:0546010000032348" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174529" lon="4.501755"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032348-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032348-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032359" name="Essenrode 10" originalIdInSource="BAG:0546010000032359" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175267" lon="4.502339"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032359-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032359-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032360" name="Essenrode 12" originalIdInSource="BAG:0546010000032360" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175309" lon="4.502302"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032360-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032360-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032361" name="Essenrode 14" originalIdInSource="BAG:0546010000032361" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175365" lon="4.502312"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032361-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032361-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032362" name="Essenrode 16" originalIdInSource="BAG:0546010000032362" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175422" lon="4.502321"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032362-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032362-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032363" name="Essenrode 18" originalIdInSource="BAG:0546010000032363" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175458" lon="4.502327"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032363-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032363-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032364" name="Essenrode 2" originalIdInSource="BAG:0546010000032364" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175067" lon="4.502306"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032364-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032364-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032365" name="Essenrode 20" originalIdInSource="BAG:0546010000032365" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175512" lon="4.502336"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032365-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032365-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032366" name="Essenrode 22" originalIdInSource="BAG:0546010000032366" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175551" lon="4.502343"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032366-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032366-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032367" name="Essenrode 24" originalIdInSource="BAG:0546010000032367" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175602" lon="4.502352"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032367-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032367-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032368" name="Essenrode 4" originalIdInSource="BAG:0546010000032368" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175114" lon="4.502313"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032368-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032368-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032369" name="Essenrode 6" originalIdInSource="BAG:0546010000032369" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175171" lon="4.502323"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032369-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032369-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032370" name="Essenrode 8" originalIdInSource="BAG:0546010000032370" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175219" lon="4.502331"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032370-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032370-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054773" name="Olmenrode 2" originalIdInSource="BAG:0546010000054773" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174596" lon="4.500167"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054773-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054773-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054774" name="Olmenrode 4" originalIdInSource="BAG:0546010000054774" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174646" lon="4.500175"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054774-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054774-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054775" name="Olmenrode 6" originalIdInSource="BAG:0546010000054775" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174707" lon="4.500185"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054775-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054775-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054776" name="Olmenrode 8" originalIdInSource="BAG:0546010000054776" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174752" lon="4.500149"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054776-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054776-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054777" name="Olmenrode 10" originalIdInSource="BAG:0546010000054777" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174806" lon="4.500158"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054777-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054777-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054778" name="Olmenrode 12" originalIdInSource="BAG:0546010000054778" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174853" lon="4.500165"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054778-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054778-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054779" name="Olmenrode 14" originalIdInSource="BAG:0546010000054779" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174902" lon="4.500174"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054779-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054779-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054780" name="Olmenrode 16" originalIdInSource="BAG:0546010000054780" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174953" lon="4.500182"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054780-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054780-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054781" name="Olmenrode 18" originalIdInSource="BAG:0546010000054781" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.174994" lon="4.500189"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054781-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054781-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054782" name="Olmenrode 20" originalIdInSource="BAG:0546010000054782" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175047" lon="4.500197"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054782-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054782-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054783" name="Olmenrode 22" originalIdInSource="BAG:0546010000054783" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175094" lon="4.500205"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054783-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054783-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054784" name="Olmenrode 24" originalIdInSource="BAG:0546010000054784" power="1296.0">
          <geometry xsi:type="esdl:Point" lat="52.175147" lon="4.500214"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054784-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054784-p" multiplier="1296.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-MS" name="S03 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17493523" lon="4.503803289"/>
          <port xsi:type="esdl:InPort" id="S03-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K03-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-in K04-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S03" name="Slaaghwijk S03" description="Liander: capaciteit 400, gemeten piek 158 kW; 183 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002759-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17493523" lon="4.503803289"/>
          <port xsi:type="esdl:InPort" id="S03-in" name="InPort" carrier="elektriciteit" connectedTo="S03-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17493523" lon="4.503803289"/>
          <port xsi:type="esdl:InPort" id="S03-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S03-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000032053-in W-0546010000032054-in W-0546010000032055-in W-0546010000032056-in W-0546010000032057-in W-0546010000032313-in W-0546010000032314-in W-0546010000032315-in W-0546010000032316-in W-0546010000032317-in W-0546010000032318-in W-0546010000032319-in W-0546010000032320-in W-0546010000032321-in W-0546010000032322-in W-0546010000032323-in W-0546010000032324-in W-0546010000032325-in W-0546010000032326-in W-0546010000032327-in W-0546010000032328-in W-0546010000032329-in W-0546010000032330-in W-0546010000032331-in W-0546010000032332-in W-0546010000032333-in W-0546010000032334-in W-0546010000032349-in W-0546010000032350-in W-0546010000032351-in W-0546010000032352-in W-0546010000032353-in W-0546010000032354-in W-0546010000032355-in W-0546010000032356-in W-0546010000032357-in W-0546010000032358-in W-0546010000032613-in W-0546010000032614-in W-0546010000032615-in W-0546010000032616-in W-0546010000032617-in W-0546010000032618-in W-0546010000032619-in W-0546010000032620-in W-0546010000032621-in W-0546010000032624-in W-0546010000032625-in W-0546010000032626-in W-0546010000032627-in W-0546010000032628-in W-0546010000032629-in W-0546010000032630-in W-0546010000032632-in W-0546010000032633-in W-0546010000032634-in W-0546010000032635-in W-0546010000032636-in W-0546010000032637-in W-0546010000032638-in W-0546010000032639-in W-0546010000032640-in W-0546010000032641-in W-0546010000032642-in W-0546010000032643-in W-0546010000032644-in W-0546010000032645-in W-0546010000032646-in W-0546010000032647-in W-0546010000032648-in W-0546010000032649-in W-0546010000032650-in W-0546010000032651-in W-0546010000032652-in W-0546010000032653-in W-0546010000032654-in W-0546010000032655-in W-0546010000032656-in W-0546010000032657-in W-0546010000032658-in W-0546010000032659-in W-0546010000032660-in W-0546010000032661-in W-0546010000032662-in W-0546010000032663-in W-0546010000032664-in W-0546010000032665-in W-0546010000032666-in W-0546010000032667-in W-0546010000032668-in W-0546010000032669-in W-0546010000032670-in W-0546010000032671-in W-0546010000032672-in W-0546010000032673-in W-0546010000032674-in W-0546010000032675-in W-0546010000032676-in W-0546010000032677-in W-0546010000032678-in W-0546010000032679-in W-0546010000032680-in W-0546010000032681-in W-0546010000032682-in W-0546010000032683-in W-0546010000032684-in W-0546010000032685-in W-0546010000032686-in W-0546010000032687-in W-0546010000032688-in W-0546010000032689-in W-0546010000032690-in W-0546010000032691-in W-0546010000032692-in W-0546010000032693-in W-0546010000032694-in W-0546010000032695-in W-0546010000032696-in W-0546010000032697-in W-0546010000032698-in W-0546010000032699-in W-0546010000032700-in W-0546010000032701-in W-0546010000032702-in W-0546010000032703-in W-0546010000032704-in W-0546010000032705-in W-0546010000032706-in W-0546010000032707-in W-0546010000032708-in W-0546010000032709-in W-0546010000032710-in W-0546010000032711-in W-0546010000032712-in W-0546010000032713-in W-0546010000032714-in W-0546010000032715-in W-0546010000032716-in W-0546010000032717-in W-0546010000032718-in W-0546010000032719-in W-0546010000032720-in W-0546010000032721-in W-0546010000032722-in W-0546010000032723-in W-0546010000032724-in W-0546010000032725-in W-0546010000032726-in W-0546010000032727-in W-0546010000032728-in W-0546010000032729-in W-0546010000032730-in W-0546010000032731-in W-0546010000032732-in W-0546010000032733-in W-0546010000032734-in W-0546010000032735-in W-0546010000032736-in W-0546010000032737-in W-0546010000032738-in W-0546010000032739-in W-0546010000032740-in W-0546010000032741-in W-0546010000054761-in W-0546010000054762-in W-0546010000054763-in W-0546010000054764-in W-0546010000054765-in W-0546010000054766-in W-0546010000054767-in W-0546010000054768-in W-0546010000054769-in W-0546010000054770-in W-0546010000054771-in W-0546010000054772-in W-0546010000055968-in W-0546010000055969-in W-0546010000070337-in W-0546010000070338-in W-0546010000070339-in W-0546010000070340-in W-0546010000070341-in W-0546010000070342-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032053" name="Lariksrode 1" originalIdInSource="BAG:0546010000032053" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174356" lon="4.503183"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032053-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032053-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032054" name="Lariksrode 2" originalIdInSource="BAG:0546010000032054" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174394" lon="4.50319"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032054-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032054-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032055" name="Lariksrode 3" originalIdInSource="BAG:0546010000032055" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174434" lon="4.503196"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032055-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032055-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032056" name="Lariksrode 4" originalIdInSource="BAG:0546010000032056" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174473" lon="4.503203"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032056-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032056-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032057" name="Lariksrode 5" originalIdInSource="BAG:0546010000032057" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174512" lon="4.50321"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032057-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032057-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032313" name="Sparrenrode 1" originalIdInSource="BAG:0546010000032313" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.17418" lon="4.502265"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032313-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032313-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032314" name="Sparrenrode 11" originalIdInSource="BAG:0546010000032314" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174666" lon="4.502057"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032314-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032314-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032315" name="Sparrenrode 13" originalIdInSource="BAG:0546010000032315" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174706" lon="4.502064"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032315-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032315-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032316" name="Sparrenrode 15" originalIdInSource="BAG:0546010000032316" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174745" lon="4.502071"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032316-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032316-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032317" name="Sparrenrode 17" originalIdInSource="BAG:0546010000032317" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174777" lon="4.502076"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032317-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032317-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032318" name="Sparrenrode 19" originalIdInSource="BAG:0546010000032318" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174819" lon="4.502083"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032318-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032318-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032319" name="Sparrenrode 21" originalIdInSource="BAG:0546010000032319" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174857" lon="4.50209"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032319-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032319-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032320" name="Sparrenrode 23" originalIdInSource="BAG:0546010000032320" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174846" lon="4.502416"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032320-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032320-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032321" name="Sparrenrode 25" originalIdInSource="BAG:0546010000032321" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174842" lon="4.502476"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032321-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032321-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032322" name="Sparrenrode 27" originalIdInSource="BAG:0546010000032322" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174838" lon="4.502534"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032322-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032322-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032323" name="Sparrenrode 29" originalIdInSource="BAG:0546010000032323" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174834" lon="4.502598"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032323-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032323-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032324" name="Sparrenrode 3" originalIdInSource="BAG:0546010000032324" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174217" lon="4.502271"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032324-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032324-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032325" name="Sparrenrode 31" originalIdInSource="BAG:0546010000032325" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.17483" lon="4.502661"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032325-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032325-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032326" name="Sparrenrode 33" originalIdInSource="BAG:0546010000032326" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174733" lon="4.502779"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032326-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032326-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032327" name="Sparrenrode 35" originalIdInSource="BAG:0546010000032327" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174729" lon="4.502842"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032327-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032327-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032328" name="Sparrenrode 37" originalIdInSource="BAG:0546010000032328" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174726" lon="4.502905"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032328-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032328-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032329" name="Sparrenrode 39" originalIdInSource="BAG:0546010000032329" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174722" lon="4.502968"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032329-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032329-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032330" name="Sparrenrode 41" originalIdInSource="BAG:0546010000032330" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174718" lon="4.50303"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032330-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032330-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032331" name="Sparrenrode 43" originalIdInSource="BAG:0546010000032331" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174714" lon="4.503095"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032331-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032331-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032332" name="Sparrenrode 5" originalIdInSource="BAG:0546010000032332" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174259" lon="4.502278"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032332-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032332-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032333" name="Sparrenrode 7" originalIdInSource="BAG:0546010000032333" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174299" lon="4.502284"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032333-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032333-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032334" name="Sparrenrode 9" originalIdInSource="BAG:0546010000032334" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174622" lon="4.50205"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032334-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032334-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032349" name="Dennenrode 1" originalIdInSource="BAG:0546010000032349" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174494" lon="4.502272"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032349-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032349-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032350" name="Dennenrode 10" originalIdInSource="BAG:0546010000032350" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.17437" lon="4.502873"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032350-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032350-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032351" name="Dennenrode 2" originalIdInSource="BAG:0546010000032351" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174491" lon="4.502329"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032351-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032351-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032352" name="Dennenrode 3" originalIdInSource="BAG:0546010000032352" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174486" lon="4.502397"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032352-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032352-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032353" name="Dennenrode 4" originalIdInSource="BAG:0546010000032353" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174483" lon="4.502454"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032353-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032353-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032354" name="Dennenrode 5" originalIdInSource="BAG:0546010000032354" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174478" lon="4.502525"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032354-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032354-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032355" name="Dennenrode 6" originalIdInSource="BAG:0546010000032355" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174474" lon="4.502589"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032355-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032355-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032356" name="Dennenrode 7" originalIdInSource="BAG:0546010000032356" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174384" lon="4.502669"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032356-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032356-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032357" name="Dennenrode 8" originalIdInSource="BAG:0546010000032357" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.17438" lon="4.50272"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032357-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032357-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032358" name="Dennenrode 9" originalIdInSource="BAG:0546010000032358" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174376" lon="4.502786"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032358-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032358-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032613" name="Arendshorst 11" originalIdInSource="BAG:0546010000032613" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174242" lon="4.504062"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032613-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032613-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032614" name="Arendshorst 12" originalIdInSource="BAG:0546010000032614" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174354" lon="4.504031"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032614-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032614-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032615" name="Arendshorst 13" originalIdInSource="BAG:0546010000032615" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174428" lon="4.503995"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032615-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032615-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032616" name="Arendshorst 14" originalIdInSource="BAG:0546010000032616" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174496" lon="4.50396"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032616-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032616-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032617" name="Arendshorst 15" originalIdInSource="BAG:0546010000032617" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174567" lon="4.503927"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032617-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032617-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032618" name="Arendshorst 16" originalIdInSource="BAG:0546010000032618" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174661" lon="4.503864"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032618-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032618-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032619" name="Arendshorst 17" originalIdInSource="BAG:0546010000032619" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174731" lon="4.503831"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032619-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032619-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032620" name="Arendshorst 18" originalIdInSource="BAG:0546010000032620" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174803" lon="4.503794"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032620-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032620-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032621" name="Arendshorst 19" originalIdInSource="BAG:0546010000032621" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174948" lon="4.503664"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032621-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032621-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032624" name="Arendshorst 20" originalIdInSource="BAG:0546010000032624" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175036" lon="4.503697"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032624-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032624-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032625" name="Arendshorst 21" originalIdInSource="BAG:0546010000032625" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175124" lon="4.503731"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032625-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032625-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032626" name="Arendshorst 22" originalIdInSource="BAG:0546010000032626" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175215" lon="4.503766"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032626-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032626-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032627" name="Arendshorst 23" originalIdInSource="BAG:0546010000032627" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175303" lon="4.503799"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032627-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032627-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032628" name="Arendshorst 24" originalIdInSource="BAG:0546010000032628" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175388" lon="4.503832"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032628-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032628-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032629" name="Arendshorst 25" originalIdInSource="BAG:0546010000032629" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175476" lon="4.503865"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032629-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032629-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032630" name="Arendshorst 26" originalIdInSource="BAG:0546010000032630" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175573" lon="4.503927"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032630-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032630-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032632" name="Arendshorst 31" originalIdInSource="BAG:0546010000032632" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174279" lon="4.504052"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032632-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032632-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032633" name="Arendshorst 32" originalIdInSource="BAG:0546010000032633" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174376" lon="4.504005"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032633-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032633-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032634" name="Arendshorst 33" originalIdInSource="BAG:0546010000032634" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174447" lon="4.50397"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032634-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032634-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032635" name="Arendshorst 34" originalIdInSource="BAG:0546010000032635" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174518" lon="4.503935"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032635-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032635-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032636" name="Arendshorst 36" originalIdInSource="BAG:0546010000032636" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174634" lon="4.503863"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032636-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032636-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032637" name="Arendshorst 37" originalIdInSource="BAG:0546010000032637" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174703" lon="4.503829"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032637-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032637-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032638" name="Arendshorst 38" originalIdInSource="BAG:0546010000032638" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174775" lon="4.503793"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032638-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032638-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032639" name="Arendshorst 39" originalIdInSource="BAG:0546010000032639" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174922" lon="4.503668"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032639-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032639-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032640" name="Arendshorst 40" originalIdInSource="BAG:0546010000032640" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175005" lon="4.503701"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032640-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032640-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032641" name="Arendshorst 41" originalIdInSource="BAG:0546010000032641" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175095" lon="4.503734"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032641-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032641-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032642" name="Arendshorst 42" originalIdInSource="BAG:0546010000032642" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175183" lon="4.503768"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032642-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032642-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032643" name="Arendshorst 43" originalIdInSource="BAG:0546010000032643" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175273" lon="4.503803"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032643-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032643-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032644" name="Arendshorst 44" originalIdInSource="BAG:0546010000032644" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175361" lon="4.503836"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032644-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032644-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032645" name="Arendshorst 45" originalIdInSource="BAG:0546010000032645" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175451" lon="4.50387"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032645-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032645-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032646" name="Arendshorst 46" originalIdInSource="BAG:0546010000032646" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175536" lon="4.503903"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032646-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032646-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032647" name="Arendshorst 51" originalIdInSource="BAG:0546010000032647" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174257" lon="4.504047"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032647-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032647-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032648" name="Arendshorst 52" originalIdInSource="BAG:0546010000032648" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174346" lon="4.504004"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032648-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032648-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032649" name="Arendshorst 53" originalIdInSource="BAG:0546010000032649" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174421" lon="4.503967"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032649-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032649-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032650" name="Arendshorst 54" originalIdInSource="BAG:0546010000032650" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174488" lon="4.503934"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032650-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032650-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032651" name="Arendshorst 55" originalIdInSource="BAG:0546010000032651" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174559" lon="4.5039"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032651-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032651-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032652" name="Arendshorst 56" originalIdInSource="BAG:0546010000032652" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174657" lon="4.503837"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032652-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032652-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032653" name="Arendshorst 57" originalIdInSource="BAG:0546010000032653" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174726" lon="4.503802"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032653-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032653-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032654" name="Arendshorst 58" originalIdInSource="BAG:0546010000032654" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174799" lon="4.503766"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032654-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032654-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032655" name="Arendshorst 59" originalIdInSource="BAG:0546010000032655" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174944" lon="4.503692"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032655-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032655-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032656" name="Arendshorst 60" originalIdInSource="BAG:0546010000032656" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175031" lon="4.503726"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032656-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032656-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032657" name="Arendshorst 61" originalIdInSource="BAG:0546010000032657" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.17512" lon="4.503759"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032657-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032657-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032658" name="Arendshorst 62" originalIdInSource="BAG:0546010000032658" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175211" lon="4.503794"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032658-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032658-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032659" name="Arendshorst 63" originalIdInSource="BAG:0546010000032659" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175297" lon="4.503827"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032659-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032659-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032660" name="Arendshorst 64" originalIdInSource="BAG:0546010000032660" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175383" lon="4.503859"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032660-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032660-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032661" name="Arendshorst 65" originalIdInSource="BAG:0546010000032661" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175471" lon="4.503893"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032661-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032661-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032662" name="Arendshorst 66" originalIdInSource="BAG:0546010000032662" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175558" lon="4.503926"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032662-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032662-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032663" name="Arendshorst 71" originalIdInSource="BAG:0546010000032663" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174274" lon="4.504023"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032663-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032663-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032664" name="Arendshorst 72" originalIdInSource="BAG:0546010000032664" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.17437" lon="4.503976"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032664-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032664-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032665" name="Arendshorst 73" originalIdInSource="BAG:0546010000032665" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174442" lon="4.503941"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032665-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032665-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032666" name="Arendshorst 74" originalIdInSource="BAG:0546010000032666" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174513" lon="4.503907"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032666-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032666-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032667" name="Arendshorst 75" originalIdInSource="BAG:0546010000032667" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174583" lon="4.503872"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032667-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032667-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032668" name="Arendshorst 76" originalIdInSource="BAG:0546010000032668" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174629" lon="4.503835"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032668-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032668-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032669" name="Arendshorst 77" originalIdInSource="BAG:0546010000032669" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174698" lon="4.5038"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032669-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032669-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032670" name="Arendshorst 78" originalIdInSource="BAG:0546010000032670" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.17477" lon="4.503766"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032670-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032670-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032671" name="Arendshorst 79" originalIdInSource="BAG:0546010000032671" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174917" lon="4.503697"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032671-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032671-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032672" name="Arendshorst 80" originalIdInSource="BAG:0546010000032672" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175001" lon="4.503729"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032672-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032672-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032673" name="Arendshorst 81" originalIdInSource="BAG:0546010000032673" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175091" lon="4.503763"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032673-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032673-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032674" name="Arendshorst 82" originalIdInSource="BAG:0546010000032674" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175179" lon="4.503797"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032674-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032674-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032675" name="Arendshorst 83" originalIdInSource="BAG:0546010000032675" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175269" lon="4.503831"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032675-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032675-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032676" name="Arendshorst 84" originalIdInSource="BAG:0546010000032676" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175355" lon="4.503864"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032676-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032676-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032677" name="Arendshorst 85" originalIdInSource="BAG:0546010000032677" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175446" lon="4.503899"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032677-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032677-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032678" name="Arendshorst 86" originalIdInSource="BAG:0546010000032678" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175531" lon="4.503931"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032678-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032678-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032679" name="Arendshorst 100" originalIdInSource="BAG:0546010000032679" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175029" lon="4.503755"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032679-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032679-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032680" name="Arendshorst 101" originalIdInSource="BAG:0546010000032680" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175117" lon="4.503788"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032680-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032680-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032681" name="Arendshorst 102" originalIdInSource="BAG:0546010000032681" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175208" lon="4.503823"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032681-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032681-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032682" name="Arendshorst 103" originalIdInSource="BAG:0546010000032682" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175294" lon="4.503856"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032682-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032682-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032683" name="Arendshorst 104" originalIdInSource="BAG:0546010000032683" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175381" lon="4.503889"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032683-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032683-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032684" name="Arendshorst 105" originalIdInSource="BAG:0546010000032684" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175469" lon="4.503922"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032684-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032684-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032685" name="Arendshorst 106" originalIdInSource="BAG:0546010000032685" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175557" lon="4.503956"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032685-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032685-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032686" name="Arendshorst 91" originalIdInSource="BAG:0546010000032686" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174252" lon="4.504019"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032686-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032686-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032687" name="Arendshorst 92" originalIdInSource="BAG:0546010000032687" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.17434" lon="4.503976"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032687-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032687-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032688" name="Arendshorst 93" originalIdInSource="BAG:0546010000032688" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174415" lon="4.50394"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032688-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032688-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032689" name="Arendshorst 94" originalIdInSource="BAG:0546010000032689" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174483" lon="4.503906"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032689-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032689-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032690" name="Arendshorst 95" originalIdInSource="BAG:0546010000032690" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174553" lon="4.503872"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032690-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032690-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032691" name="Arendshorst 96" originalIdInSource="BAG:0546010000032691" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174652" lon="4.503808"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032691-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032691-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032692" name="Arendshorst 97" originalIdInSource="BAG:0546010000032692" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.17472" lon="4.503774"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032692-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032692-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032693" name="Arendshorst 98" originalIdInSource="BAG:0546010000032693" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174794" lon="4.503738"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032693-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032693-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032694" name="Arendshorst 99" originalIdInSource="BAG:0546010000032694" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174939" lon="4.503721"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032694-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032694-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032695" name="Arendshorst 111" originalIdInSource="BAG:0546010000032695" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174269" lon="4.503996"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032695-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032695-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032696" name="Arendshorst 112" originalIdInSource="BAG:0546010000032696" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174365" lon="4.503949"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032696-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032696-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032697" name="Arendshorst 113" originalIdInSource="BAG:0546010000032697" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174437" lon="4.503913"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032697-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032697-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032698" name="Arendshorst 114" originalIdInSource="BAG:0546010000032698" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174508" lon="4.503878"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032698-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032698-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032699" name="Arendshorst 115" originalIdInSource="BAG:0546010000032699" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174577" lon="4.503844"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032699-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032699-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032700" name="Arendshorst 116" originalIdInSource="BAG:0546010000032700" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174621" lon="4.503808"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032700-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032700-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032701" name="Arendshorst 117" originalIdInSource="BAG:0546010000032701" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.17469" lon="4.503775"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032701-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032701-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032702" name="Arendshorst 118" originalIdInSource="BAG:0546010000032702" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174763" lon="4.503738"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032702-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032702-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032703" name="Arendshorst 119" originalIdInSource="BAG:0546010000032703" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174913" lon="4.503726"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032703-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032703-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032704" name="Arendshorst 120" originalIdInSource="BAG:0546010000032704" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174998" lon="4.503758"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032704-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032704-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032705" name="Arendshorst 121" originalIdInSource="BAG:0546010000032705" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175088" lon="4.503793"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032705-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032705-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032706" name="Arendshorst 122" originalIdInSource="BAG:0546010000032706" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175177" lon="4.503826"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032706-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032706-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032707" name="Arendshorst 123" originalIdInSource="BAG:0546010000032707" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175265" lon="4.50386"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032707-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032707-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032708" name="Arendshorst 124" originalIdInSource="BAG:0546010000032708" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175353" lon="4.503893"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032708-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032708-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032709" name="Arendshorst 125" originalIdInSource="BAG:0546010000032709" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175442" lon="4.503927"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032709-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032709-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032710" name="Arendshorst 126" originalIdInSource="BAG:0546010000032710" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175528" lon="4.50396"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032710-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032710-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032711" name="Arendshorst 131" originalIdInSource="BAG:0546010000032711" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174242" lon="4.503993"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032711-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032711-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032712" name="Arendshorst 132" originalIdInSource="BAG:0546010000032712" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174333" lon="4.503949"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032712-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032712-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032713" name="Arendshorst 133" originalIdInSource="BAG:0546010000032713" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174404" lon="4.503914"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032713-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032713-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032714" name="Arendshorst 134" originalIdInSource="BAG:0546010000032714" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174474" lon="4.50388"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032714-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032714-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032715" name="Arendshorst 135" originalIdInSource="BAG:0546010000032715" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174544" lon="4.503846"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032715-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032715-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032716" name="Arendshorst 136" originalIdInSource="BAG:0546010000032716" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174644" lon="4.503782"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032716-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032716-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032717" name="Arendshorst 137" originalIdInSource="BAG:0546010000032717" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174713" lon="4.503748"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032717-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032717-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032718" name="Arendshorst 138" originalIdInSource="BAG:0546010000032718" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174786" lon="4.503712"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032718-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032718-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032719" name="Arendshorst 139" originalIdInSource="BAG:0546010000032719" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174938" lon="4.50375"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032719-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032719-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032720" name="Arendshorst 140" originalIdInSource="BAG:0546010000032720" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175025" lon="4.503783"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032720-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032720-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032721" name="Arendshorst 141" originalIdInSource="BAG:0546010000032721" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175114" lon="4.503817"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032721-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032721-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032722" name="Arendshorst 142" originalIdInSource="BAG:0546010000032722" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175205" lon="4.503852"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032722-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032722-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032723" name="Arendshorst 143" originalIdInSource="BAG:0546010000032723" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175291" lon="4.503884"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032723-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032723-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032724" name="Arendshorst 144" originalIdInSource="BAG:0546010000032724" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175379" lon="4.503918"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032724-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032724-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032725" name="Arendshorst 145" originalIdInSource="BAG:0546010000032725" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175467" lon="4.503952"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032725-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032725-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032726" name="Arendshorst 146" originalIdInSource="BAG:0546010000032726" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175554" lon="4.503985"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032726-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032726-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032727" name="Arendshorst 151" originalIdInSource="BAG:0546010000032727" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174262" lon="4.503968"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032727-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032727-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032728" name="Arendshorst 152" originalIdInSource="BAG:0546010000032728" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174359" lon="4.503921"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032728-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032728-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032729" name="Arendshorst 153" originalIdInSource="BAG:0546010000032729" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174431" lon="4.503886"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032729-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032729-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032730" name="Arendshorst 154" originalIdInSource="BAG:0546010000032730" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174501" lon="4.503851"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032730-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032730-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032731" name="Arendshorst 156" originalIdInSource="BAG:0546010000032731" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174613" lon="4.503781"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032731-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032731-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032732" name="Arendshorst 157" originalIdInSource="BAG:0546010000032732" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174683" lon="4.503747"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032732-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032732-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032733" name="Arendshorst 158" originalIdInSource="BAG:0546010000032733" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174754" lon="4.503712"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032733-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032733-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032734" name="Arendshorst 159" originalIdInSource="BAG:0546010000032734" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174911" lon="4.503755"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032734-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032734-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032735" name="Arendshorst 160" originalIdInSource="BAG:0546010000032735" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174994" lon="4.503787"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032735-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032735-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032736" name="Arendshorst 161" originalIdInSource="BAG:0546010000032736" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175083" lon="4.50382"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032736-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032736-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032737" name="Arendshorst 162" originalIdInSource="BAG:0546010000032737" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175173" lon="4.503855"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032737-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032737-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032738" name="Arendshorst 163" originalIdInSource="BAG:0546010000032738" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175261" lon="4.503888"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032738-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032738-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032739" name="Arendshorst 164" originalIdInSource="BAG:0546010000032739" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175349" lon="4.503922"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032739-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032739-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032740" name="Arendshorst 165" originalIdInSource="BAG:0546010000032740" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175437" lon="4.503956"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032740-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032740-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032741" name="Arendshorst 166" originalIdInSource="BAG:0546010000032741" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175525" lon="4.503989"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032741-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032741-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054761" name="Essenrode 1" originalIdInSource="BAG:0546010000054761" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175028" lon="4.50256"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054761-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054761-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054762" name="Essenrode 3" originalIdInSource="BAG:0546010000054762" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175087" lon="4.50257"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054762-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054762-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054763" name="Essenrode 5" originalIdInSource="BAG:0546010000054763" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175126" lon="4.502577"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054763-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054763-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054764" name="Essenrode 7" originalIdInSource="BAG:0546010000054764" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175184" lon="4.502586"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054764-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054764-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054765" name="Essenrode 9" originalIdInSource="BAG:0546010000054765" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175224" lon="4.502593"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054765-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054765-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054766" name="Essenrode 11" originalIdInSource="BAG:0546010000054766" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175282" lon="4.502603"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054766-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054766-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054767" name="Essenrode 13" originalIdInSource="BAG:0546010000054767" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175325" lon="4.50261"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054767-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054767-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054768" name="Essenrode 15" originalIdInSource="BAG:0546010000054768" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175368" lon="4.502617"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054768-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054768-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054769" name="Essenrode 17" originalIdInSource="BAG:0546010000054769" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175416" lon="4.502625"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054769-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054769-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054770" name="Essenrode 19" originalIdInSource="BAG:0546010000054770" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175477" lon="4.502591"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054770-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054770-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054771" name="Essenrode 21" originalIdInSource="BAG:0546010000054771" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175519" lon="4.502599"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054771-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054771-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054772" name="Essenrode 23" originalIdInSource="BAG:0546010000054772" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.175575" lon="4.502608"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054772-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054772-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055968" name="Arendshorst 155" originalIdInSource="BAG:0546010000055968" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174572" lon="4.503817"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055968-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055968-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055969" name="Arendshorst 35" originalIdInSource="BAG:0546010000055969" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174589" lon="4.5039"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055969-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055969-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000070337" name="Arendshorst 1" originalIdInSource="BAG:0546010000070337" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174813" lon="4.5038"/>
          <port xsi:type="esdl:InPort" id="W-0546010000070337-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000070337-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000070338" name="Arendshorst 1A" originalIdInSource="BAG:0546010000070338" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174836" lon="4.503786"/>
          <port xsi:type="esdl:InPort" id="W-0546010000070338-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000070338-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000070339" name="Arendshorst 1B" originalIdInSource="BAG:0546010000070339" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174859" lon="4.503771"/>
          <port xsi:type="esdl:InPort" id="W-0546010000070339-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000070339-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000070340" name="Arendshorst 1C" originalIdInSource="BAG:0546010000070340" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174793" lon="4.503655"/>
          <port xsi:type="esdl:InPort" id="W-0546010000070340-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000070340-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000070341" name="Arendshorst 1D" originalIdInSource="BAG:0546010000070341" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.174828" lon="4.503654"/>
          <port xsi:type="esdl:InPort" id="W-0546010000070341-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000070341-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000070342" name="Arendshorst 1E" originalIdInSource="BAG:0546010000070342" power="863.39">
          <geometry xsi:type="esdl:Point" lat="52.17485" lon="4.503625"/>
          <port xsi:type="esdl:InPort" id="W-0546010000070342-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000070342-p" multiplier="863.39" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-MS" name="S04 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17530072" lon="4.505302225"/>
          <port xsi:type="esdl:InPort" id="S04-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K04-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-in K05-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S04" name="Slaaghwijk S04" description="Liander: capaciteit 250, gemeten piek 150 kW; 144 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002756-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17530072" lon="4.505302225"/>
          <port xsi:type="esdl:InPort" id="S04-in" name="InPort" carrier="elektriciteit" connectedTo="S04-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17530072" lon="4.505302225"/>
          <port xsi:type="esdl:InPort" id="S04-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S04-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000032611-in W-0546010000032742-in W-0546010000032743-in W-0546010000032744-in W-0546010000032745-in W-0546010000032746-in W-0546010000032747-in W-0546010000032748-in W-0546010000032749-in W-0546010000032750-in W-0546010000032751-in W-0546010000032752-in W-0546010000032753-in W-0546010000032754-in W-0546010000032755-in W-0546010000032756-in W-0546010000032757-in W-0546010000032758-in W-0546010000032759-in W-0546010000032760-in W-0546010000032761-in W-0546010000032762-in W-0546010000032763-in W-0546010000032764-in W-0546010000032765-in W-0546010000032766-in W-0546010000032767-in W-0546010000032768-in W-0546010000032769-in W-0546010000032770-in W-0546010000032771-in W-0546010000032772-in W-0546010000032773-in W-0546010000032774-in W-0546010000032775-in W-0546010000032776-in W-0546010000032777-in W-0546010000032778-in W-0546010000032779-in W-0546010000032780-in W-0546010000032781-in W-0546010000032782-in W-0546010000032783-in W-0546010000032784-in W-0546010000032785-in W-0546010000032793-in W-0546010000032794-in W-0546010000032795-in W-0546010000032796-in W-0546010000032797-in W-0546010000032798-in W-0546010000032799-in W-0546010000032800-in W-0546010000032801-in W-0546010000032802-in W-0546010000032803-in W-0546010000032804-in W-0546010000032805-in W-0546010000036222-in W-0546010000036223-in W-0546010000036224-in W-0546010000036225-in W-0546010000036226-in W-0546010000036227-in W-0546010000036228-in W-0546010000036229-in W-0546010000036230-in W-0546010000036231-in W-0546010000036232-in W-0546010000036233-in W-0546010000036234-in W-0546010000036235-in W-0546010000036236-in W-0546010000036237-in W-0546010000036238-in W-0546010000036239-in W-0546010000036240-in W-0546010000036241-in W-0546010000036242-in W-0546010000036243-in W-0546010000036244-in W-0546010000036245-in W-0546010000036246-in W-0546010000036247-in W-0546010000036248-in W-0546010000036249-in W-0546010000036250-in W-0546010000036251-in W-0546010000036252-in W-0546010000036253-in W-0546010000036254-in W-0546010000036255-in W-0546010000036256-in W-0546010000036257-in W-0546010000036258-in W-0546010000036259-in W-0546010000036260-in W-0546010000036261-in W-0546010000036262-in W-0546010000036263-in W-0546010000036264-in W-0546010000036265-in W-0546010000036266-in W-0546010000036267-in W-0546010000036268-in W-0546010000036269-in W-0546010000036270-in W-0546010000036271-in W-0546010000036272-in W-0546010000036273-in W-0546010000036274-in W-0546010000036275-in W-0546010000036276-in W-0546010000036277-in W-0546010000036278-in W-0546010000036279-in W-0546010000036280-in W-0546010000036281-in W-0546010000036282-in W-0546010000036283-in W-0546010000036284-in W-0546010000036285-in W-0546010000036286-in W-0546010000036287-in W-0546010000036288-in W-0546010000036289-in W-0546010000036290-in W-0546010000036291-in W-0546010000036292-in W-0546010000036293-in W-0546010000036294-in W-0546010000036295-in W-0546010000036296-in W-0546010000036297-in W-0546010000036298-in W-0546010000036299-in W-0546010000036300-in W-0546010000036301-in W-0546010000036302-in W-0546010000036303-in W-0546010000036304-in W-0546010000036305-in W-0546010000036306-in W-0546010000036307-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032611" name="Valkenhorst 98" originalIdInSource="BAG:0546010000032611" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175244" lon="4.506457"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032611-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032611-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032742" name="Buizerdhorst 1" originalIdInSource="BAG:0546010000032742" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175257" lon="4.506041"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032742-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032742-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032743" name="Buizerdhorst 11" originalIdInSource="BAG:0546010000032743" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175242" lon="4.506069"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032743-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032743-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032744" name="Buizerdhorst 12" originalIdInSource="BAG:0546010000032744" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175262" lon="4.505934"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032744-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032744-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032745" name="Buizerdhorst 13" originalIdInSource="BAG:0546010000032745" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175283" lon="4.505798"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032745-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032745-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032746" name="Buizerdhorst 14" originalIdInSource="BAG:0546010000032746" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175303" lon="4.505662"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032746-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032746-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032747" name="Buizerdhorst 15" originalIdInSource="BAG:0546010000032747" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175323" lon="4.505526"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032747-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032747-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032748" name="Buizerdhorst 16" originalIdInSource="BAG:0546010000032748" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175344" lon="4.50539"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032748-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032748-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032749" name="Buizerdhorst 17" originalIdInSource="BAG:0546010000032749" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175445" lon="4.505147"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032749-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032749-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032750" name="Buizerdhorst 18" originalIdInSource="BAG:0546010000032750" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175459" lon="4.505034"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032750-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032750-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032751" name="Buizerdhorst 19" originalIdInSource="BAG:0546010000032751" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175473" lon="4.504921"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032751-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032751-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032752" name="Buizerdhorst 2" originalIdInSource="BAG:0546010000032752" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175279" lon="4.505894"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032752-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032752-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032753" name="Buizerdhorst 20" originalIdInSource="BAG:0546010000032753" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175488" lon="4.504809"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032753-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032753-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032754" name="Buizerdhorst 21" originalIdInSource="BAG:0546010000032754" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175502" lon="4.504695"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032754-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032754-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032755" name="Buizerdhorst 22" originalIdInSource="BAG:0546010000032755" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175517" lon="4.504583"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032755-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032755-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032756" name="Buizerdhorst 3" originalIdInSource="BAG:0546010000032756" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175304" lon="4.50573"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032756-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032756-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032757" name="Buizerdhorst 4" originalIdInSource="BAG:0546010000032757" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175328" lon="4.505567"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032757-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032757-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032758" name="Buizerdhorst 5" originalIdInSource="BAG:0546010000032758" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.17535" lon="4.50542"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032758-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032758-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032759" name="Buizerdhorst 31" originalIdInSource="BAG:0546010000032759" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175228" lon="4.506064"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032759-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032759-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032760" name="Buizerdhorst 32" originalIdInSource="BAG:0546010000032760" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175249" lon="4.50593"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032760-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032760-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032761" name="Buizerdhorst 33" originalIdInSource="BAG:0546010000032761" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175269" lon="4.505794"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032761-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032761-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032762" name="Buizerdhorst 34" originalIdInSource="BAG:0546010000032762" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175289" lon="4.505657"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032762-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032762-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032763" name="Buizerdhorst 35" originalIdInSource="BAG:0546010000032763" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.17531" lon="4.505521"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032763-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032763-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032764" name="Buizerdhorst 36" originalIdInSource="BAG:0546010000032764" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.17533" lon="4.505385"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032764-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032764-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032765" name="Buizerdhorst 37" originalIdInSource="BAG:0546010000032765" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175429" lon="4.505144"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032765-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032765-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032766" name="Buizerdhorst 38" originalIdInSource="BAG:0546010000032766" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175444" lon="4.505031"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032766-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032766-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032767" name="Buizerdhorst 39" originalIdInSource="BAG:0546010000032767" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175458" lon="4.504918"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032767-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032767-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032768" name="Buizerdhorst 40" originalIdInSource="BAG:0546010000032768" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175473" lon="4.504804"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032768-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032768-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032769" name="Buizerdhorst 41" originalIdInSource="BAG:0546010000032769" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175487" lon="4.50469"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032769-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032769-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032770" name="Buizerdhorst 42" originalIdInSource="BAG:0546010000032770" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175502" lon="4.504578"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032770-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032770-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032771" name="Buizerdhorst 51" originalIdInSource="BAG:0546010000032771" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175215" lon="4.506059"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032771-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032771-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032772" name="Buizerdhorst 52" originalIdInSource="BAG:0546010000032772" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175235" lon="4.505925"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032772-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032772-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032773" name="Buizerdhorst 53" originalIdInSource="BAG:0546010000032773" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175255" lon="4.505789"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032773-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032773-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032774" name="Buizerdhorst 54" originalIdInSource="BAG:0546010000032774" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175276" lon="4.505653"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032774-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032774-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032775" name="Buizerdhorst 55" originalIdInSource="BAG:0546010000032775" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175296" lon="4.505516"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032775-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032775-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032776" name="Buizerdhorst 56" originalIdInSource="BAG:0546010000032776" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175316" lon="4.50538"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032776-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032776-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032777" name="Buizerdhorst 57" originalIdInSource="BAG:0546010000032777" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175414" lon="4.505138"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032777-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032777-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032778" name="Buizerdhorst 58" originalIdInSource="BAG:0546010000032778" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175429" lon="4.505025"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032778-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032778-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032779" name="Buizerdhorst 59" originalIdInSource="BAG:0546010000032779" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175443" lon="4.504912"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032779-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032779-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032780" name="Buizerdhorst 60" originalIdInSource="BAG:0546010000032780" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175458" lon="4.504798"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032780-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032780-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032781" name="Buizerdhorst 61" originalIdInSource="BAG:0546010000032781" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175472" lon="4.504684"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032781-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032781-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032782" name="Buizerdhorst 62" originalIdInSource="BAG:0546010000032782" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175487" lon="4.504572"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032782-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032782-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032783" name="Buizerdhorst 100" originalIdInSource="BAG:0546010000032783" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.17541" lon="4.504932"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032783-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032783-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032784" name="Buizerdhorst 101" originalIdInSource="BAG:0546010000032784" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.17546" lon="4.505154"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032784-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032784-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032785" name="Buizerdhorst 102" originalIdInSource="BAG:0546010000032785" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175453" lon="4.504593"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032785-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032785-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032793" name="Buizerdhorst 75" originalIdInSource="BAG:0546010000032793" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175205" lon="4.506023"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032793-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032793-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032794" name="Buizerdhorst 76" originalIdInSource="BAG:0546010000032794" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175235" lon="4.505819"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032794-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032794-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032795" name="Buizerdhorst 77" originalIdInSource="BAG:0546010000032795" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175266" lon="4.505615"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032795-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032795-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032796" name="Buizerdhorst 78" originalIdInSource="BAG:0546010000032796" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175297" lon="4.50541"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032796-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032796-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032797" name="Buizerdhorst 79" originalIdInSource="BAG:0546010000032797" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175403" lon="4.505107"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032797-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032797-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032798" name="Buizerdhorst 80" originalIdInSource="BAG:0546010000032798" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175424" lon="4.504937"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032798-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032798-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032799" name="Buizerdhorst 81" originalIdInSource="BAG:0546010000032799" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175446" lon="4.504766"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032799-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032799-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032800" name="Buizerdhorst 82" originalIdInSource="BAG:0546010000032800" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175468" lon="4.504598"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032800-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032800-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032801" name="Buizerdhorst 95" originalIdInSource="BAG:0546010000032801" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.17519" lon="4.506017"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032801-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032801-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032802" name="Buizerdhorst 96" originalIdInSource="BAG:0546010000032802" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175221" lon="4.505813"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032802-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032802-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032803" name="Buizerdhorst 97" originalIdInSource="BAG:0546010000032803" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175251" lon="4.505609"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032803-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032803-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032804" name="Buizerdhorst 98" originalIdInSource="BAG:0546010000032804" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175282" lon="4.505405"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032804-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032804-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032805" name="Buizerdhorst 99" originalIdInSource="BAG:0546010000032805" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.175388" lon="4.5051"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032805-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032805-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036222" name="Uilenhorst 1" originalIdInSource="BAG:0546010000036222" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174845" lon="4.505871"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036222-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036222-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036223" name="Uilenhorst 10" originalIdInSource="BAG:0546010000036223" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174404" lon="4.505703"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036223-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036223-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036224" name="Uilenhorst 11" originalIdInSource="BAG:0546010000036224" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174404" lon="4.505703"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036224-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036224-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036225" name="Uilenhorst 12" originalIdInSource="BAG:0546010000036225" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174404" lon="4.505703"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036225-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036225-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036226" name="Uilenhorst 13" originalIdInSource="BAG:0546010000036226" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174404" lon="4.505703"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036226-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036226-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036227" name="Uilenhorst 14" originalIdInSource="BAG:0546010000036227" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174404" lon="4.505703"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036227-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036227-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036228" name="Uilenhorst 15" originalIdInSource="BAG:0546010000036228" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174404" lon="4.505703"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036228-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036228-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036229" name="Uilenhorst 2" originalIdInSource="BAG:0546010000036229" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174811" lon="4.505857"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036229-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036229-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036230" name="Uilenhorst 3" originalIdInSource="BAG:0546010000036230" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174765" lon="4.505839"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036230-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036230-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036231" name="Uilenhorst 4" originalIdInSource="BAG:0546010000036231" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.17472" lon="4.505821"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036231-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036231-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036232" name="Uilenhorst 5" originalIdInSource="BAG:0546010000036232" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174673" lon="4.505801"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036232-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036232-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036233" name="Uilenhorst 6" originalIdInSource="BAG:0546010000036233" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174628" lon="4.505783"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036233-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036233-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036234" name="Uilenhorst 7" originalIdInSource="BAG:0546010000036234" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174583" lon="4.505765"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036234-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036234-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036235" name="Uilenhorst 8" originalIdInSource="BAG:0546010000036235" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174542" lon="4.505748"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036235-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036235-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036236" name="Uilenhorst 9" originalIdInSource="BAG:0546010000036236" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174508" lon="4.505734"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036236-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036236-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036237" name="Uilenhorst 16" originalIdInSource="BAG:0546010000036237" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174831" lon="4.505884"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036237-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036237-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036238" name="Uilenhorst 17" originalIdInSource="BAG:0546010000036238" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174755" lon="4.505853"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036238-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036238-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036239" name="Uilenhorst 18" originalIdInSource="BAG:0546010000036239" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174679" lon="4.505822"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036239-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036239-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036240" name="Uilenhorst 19" originalIdInSource="BAG:0546010000036240" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174603" lon="4.505791"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036240-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036240-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036241" name="Uilenhorst 20" originalIdInSource="BAG:0546010000036241" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174527" lon="4.505761"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036241-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036241-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036242" name="Uilenhorst 21" originalIdInSource="BAG:0546010000036242" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174845" lon="4.505909"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036242-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036242-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036243" name="Uilenhorst 22" originalIdInSource="BAG:0546010000036243" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174804" lon="4.505892"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036243-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036243-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036244" name="Uilenhorst 23" originalIdInSource="BAG:0546010000036244" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174762" lon="4.505875"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036244-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036244-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036245" name="Uilenhorst 24" originalIdInSource="BAG:0546010000036245" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.17472" lon="4.505857"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036245-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036245-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036246" name="Uilenhorst 25" originalIdInSource="BAG:0546010000036246" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174677" lon="4.50584"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036246-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036246-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036247" name="Uilenhorst 26" originalIdInSource="BAG:0546010000036247" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174635" lon="4.505823"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036247-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036247-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036248" name="Uilenhorst 27" originalIdInSource="BAG:0546010000036248" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174593" lon="4.505806"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036248-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036248-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036249" name="Uilenhorst 28" originalIdInSource="BAG:0546010000036249" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.17455" lon="4.505789"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036249-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036249-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036250" name="Uilenhorst 29" originalIdInSource="BAG:0546010000036250" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174508" lon="4.505771"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036250-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036250-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036251" name="Uilenhorst 30" originalIdInSource="BAG:0546010000036251" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174404" lon="4.505703"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036251-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036251-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036252" name="Uilenhorst 31" originalIdInSource="BAG:0546010000036252" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174367" lon="4.505686"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036252-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036252-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036253" name="Uilenhorst 32" originalIdInSource="BAG:0546010000036253" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.17433" lon="4.505671"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036253-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036253-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036254" name="Uilenhorst 33" originalIdInSource="BAG:0546010000036254" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174295" lon="4.505657"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036254-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036254-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036255" name="Uilenhorst 34" originalIdInSource="BAG:0546010000036255" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174265" lon="4.505645"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036255-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036255-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036256" name="Uilenhorst 35" originalIdInSource="BAG:0546010000036256" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.17423" lon="4.50563"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036256-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036256-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036257" name="Uilenhorst 37" originalIdInSource="BAG:0546010000036257" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174152" lon="4.505638"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036257-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036257-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036258" name="Uilenhorst 38" originalIdInSource="BAG:0546010000036258" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174143" lon="4.505693"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036258-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036258-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036259" name="Uilenhorst 39" originalIdInSource="BAG:0546010000036259" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174135" lon="4.505629"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036259-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036259-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036260" name="Uilenhorst 40" originalIdInSource="BAG:0546010000036260" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174125" lon="4.505684"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036260-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036260-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036261" name="Uilenhorst 41" originalIdInSource="BAG:0546010000036261" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174118" lon="4.50562"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036261-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036261-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036262" name="Uilenhorst 42" originalIdInSource="BAG:0546010000036262" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174108" lon="4.505676"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036262-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036262-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036263" name="Uilenhorst 43" originalIdInSource="BAG:0546010000036263" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174101" lon="4.505612"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036263-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036263-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036264" name="Uilenhorst 44" originalIdInSource="BAG:0546010000036264" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174091" lon="4.505669"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036264-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036264-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036265" name="Reigerhorst 1" originalIdInSource="BAG:0546010000036265" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.17486" lon="4.505218"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036265-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036265-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036266" name="Reigerhorst 10" originalIdInSource="BAG:0546010000036266" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174453" lon="4.504887"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036266-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036266-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036267" name="Reigerhorst 11" originalIdInSource="BAG:0546010000036267" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174453" lon="4.504887"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036267-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036267-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036268" name="Reigerhorst 12" originalIdInSource="BAG:0546010000036268" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174453" lon="4.504887"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036268-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036268-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036269" name="Reigerhorst 13" originalIdInSource="BAG:0546010000036269" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174453" lon="4.504887"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036269-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036269-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036270" name="Reigerhorst 14" originalIdInSource="BAG:0546010000036270" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174453" lon="4.504887"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036270-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036270-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036271" name="Reigerhorst 15" originalIdInSource="BAG:0546010000036271" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174453" lon="4.504887"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036271-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036271-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036272" name="Reigerhorst 2" originalIdInSource="BAG:0546010000036272" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174823" lon="4.505187"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036272-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036272-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036273" name="Reigerhorst 3" originalIdInSource="BAG:0546010000036273" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174784" lon="4.505154"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036273-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036273-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036274" name="Reigerhorst 4" originalIdInSource="BAG:0546010000036274" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174745" lon="4.505121"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036274-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036274-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036275" name="Reigerhorst 5" originalIdInSource="BAG:0546010000036275" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174707" lon="4.505088"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036275-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036275-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036276" name="Reigerhorst 6" originalIdInSource="BAG:0546010000036276" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174668" lon="4.505055"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036276-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036276-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036277" name="Reigerhorst 7" originalIdInSource="BAG:0546010000036277" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174629" lon="4.505022"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036277-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036277-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036278" name="Reigerhorst 8" originalIdInSource="BAG:0546010000036278" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.17459" lon="4.50499"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036278-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036278-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036279" name="Reigerhorst 9" originalIdInSource="BAG:0546010000036279" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174552" lon="4.504957"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036279-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036279-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036280" name="Reigerhorst 16" originalIdInSource="BAG:0546010000036280" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174843" lon="4.505224"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036280-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036280-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036281" name="Reigerhorst 17" originalIdInSource="BAG:0546010000036281" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174773" lon="4.505165"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036281-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036281-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036282" name="Reigerhorst 18" originalIdInSource="BAG:0546010000036282" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174704" lon="4.505105"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036282-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036282-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036283" name="Reigerhorst 19" originalIdInSource="BAG:0546010000036283" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174634" lon="4.505046"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036283-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036283-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036284" name="Reigerhorst 20" originalIdInSource="BAG:0546010000036284" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174565" lon="4.504988"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036284-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036284-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036285" name="Reigerhorst 21" originalIdInSource="BAG:0546010000036285" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174854" lon="4.505252"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036285-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036285-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036286" name="Reigerhorst 22" originalIdInSource="BAG:0546010000036286" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174816" lon="4.50522"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036286-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036286-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036287" name="Reigerhorst 23" originalIdInSource="BAG:0546010000036287" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174777" lon="4.505188"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036287-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036287-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036288" name="Reigerhorst 24" originalIdInSource="BAG:0546010000036288" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174739" lon="4.505155"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036288-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036288-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036289" name="Reigerhorst 25" originalIdInSource="BAG:0546010000036289" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.1747" lon="4.505122"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036289-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036289-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036290" name="Reigerhorst 26" originalIdInSource="BAG:0546010000036290" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174661" lon="4.505089"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036290-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036290-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036291" name="Reigerhorst 27" originalIdInSource="BAG:0546010000036291" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174622" lon="4.505056"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036291-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036291-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036292" name="Reigerhorst 28" originalIdInSource="BAG:0546010000036292" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174584" lon="4.505023"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036292-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036292-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036293" name="Reigerhorst 29" originalIdInSource="BAG:0546010000036293" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174545" lon="4.504991"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036293-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036293-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036294" name="Reigerhorst 30" originalIdInSource="BAG:0546010000036294" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174453" lon="4.504887"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036294-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036294-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036295" name="Reigerhorst 31" originalIdInSource="BAG:0546010000036295" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.17442" lon="4.504859"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036295-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036295-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036296" name="Reigerhorst 32" originalIdInSource="BAG:0546010000036296" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174389" lon="4.504833"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036296-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036296-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036297" name="Reigerhorst 33" originalIdInSource="BAG:0546010000036297" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174357" lon="4.504806"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036297-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036297-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036298" name="Reigerhorst 34" originalIdInSource="BAG:0546010000036298" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174325" lon="4.504777"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036298-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036298-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036299" name="Reigerhorst 35" originalIdInSource="BAG:0546010000036299" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174292" lon="4.50475"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036299-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036299-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036300" name="Reigerhorst 37" originalIdInSource="BAG:0546010000036300" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.17421" lon="4.504717"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036300-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036300-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036301" name="Reigerhorst 38" originalIdInSource="BAG:0546010000036301" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174194" lon="4.504769"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036301-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036301-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036302" name="Reigerhorst 39" originalIdInSource="BAG:0546010000036302" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174194" lon="4.504704"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036302-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036302-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036303" name="Reigerhorst 40" originalIdInSource="BAG:0546010000036303" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174178" lon="4.504754"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036303-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036303-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036304" name="Reigerhorst 41" originalIdInSource="BAG:0546010000036304" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174178" lon="4.504689"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036304-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036304-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036305" name="Reigerhorst 42" originalIdInSource="BAG:0546010000036305" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174162" lon="4.504741"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036305-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036305-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036306" name="Reigerhorst 43" originalIdInSource="BAG:0546010000036306" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174162" lon="4.504676"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036306-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036306-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036307" name="Reigerhorst 44" originalIdInSource="BAG:0546010000036307" power="1041.67">
          <geometry xsi:type="esdl:Point" lat="52.174146" lon="4.504728"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036307-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036307-p" multiplier="1041.67" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-MS" name="S05 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17229588" lon="4.504880094"/>
          <port xsi:type="esdl:InPort" id="S05-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K05-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-in K06-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S05" name="Slaaghwijk S05" description="Liander: capaciteit 250, gemeten piek 127 kW; 78 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002855-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17229588" lon="4.504880094"/>
          <port xsi:type="esdl:InPort" id="S05-in" name="InPort" carrier="elektriciteit" connectedTo="S05-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17229588" lon="4.504880094"/>
          <port xsi:type="esdl:InPort" id="S05-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S05-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000031785-in W-0546010000031786-in W-0546010000031791-in W-0546010000031792-in W-0546010000031793-in W-0546010000031794-in W-0546010000031795-in W-0546010000031796-in W-0546010000031797-in W-0546010000031798-in W-0546010000031799-in W-0546010000031801-in W-0546010000031802-in W-0546010000031803-in W-0546010000031804-in W-0546010000031805-in W-0546010000031806-in W-0546010000031807-in W-0546010000031808-in W-0546010000031809-in W-0546010000031811-in W-0546010000031819-in W-0546010000031820-in W-0546010000031821-in W-0546010000031822-in W-0546010000031823-in W-0546010000031824-in W-0546010000031825-in W-0546010000031826-in W-0546010000031827-in W-0546010000031828-in W-0546010000031829-in W-0546010000031830-in W-0546010000031831-in W-0546010000031832-in W-0546010000031833-in W-0546010000031834-in W-0546010000031835-in W-0546010000031843-in W-0546010000031844-in W-0546010000031845-in W-0546010000031846-in W-0546010000031847-in W-0546010000031848-in W-0546010000031849-in W-0546010000031850-in W-0546010000031851-in W-0546010000031852-in W-0546010000031853-in W-0546010000031854-in W-0546010000031855-in W-0546010000031856-in W-0546010000031857-in W-0546010000031870-in W-0546010000031871-in W-0546010000031872-in W-0546010000031873-in W-0546010000031874-in W-0546010000031875-in W-0546010000031884-in W-0546010000031885-in W-0546010000031886-in W-0546010000031887-in W-0546010000031888-in W-0546010000031889-in W-0546010000031890-in W-0546010000031891-in W-0546010000031892-in W-0546010000031893-in W-0546010000031894-in W-0546010000031895-in W-0546010000031896-in W-0546010000031897-in W-0546010000031898-in W-0546010000031899-in W-0546010000031900-in W-0546010000031901-in W-0546010000056784-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031785" name="Havikshorst 10" originalIdInSource="BAG:0546010000031785" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172296" lon="4.505888"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031785-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031785-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031786" name="Havikshorst 11" originalIdInSource="BAG:0546010000031786" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172347" lon="4.505955"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031786-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031786-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031791" name="Havikshorst 21" originalIdInSource="BAG:0546010000031791" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172394" lon="4.503823"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031791-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031791-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031792" name="Havikshorst 22" originalIdInSource="BAG:0546010000031792" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172382" lon="4.503936"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031792-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031792-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031793" name="Havikshorst 23" originalIdInSource="BAG:0546010000031793" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.17237" lon="4.504048"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031793-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031793-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031794" name="Havikshorst 24" originalIdInSource="BAG:0546010000031794" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.17236" lon="4.504183"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031794-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031794-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031795" name="Havikshorst 25" originalIdInSource="BAG:0546010000031795" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172344" lon="4.504339"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031795-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031795-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031796" name="Havikshorst 26" originalIdInSource="BAG:0546010000031796" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172325" lon="4.504513"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031796-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031796-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031797" name="Havikshorst 27" originalIdInSource="BAG:0546010000031797" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.17231" lon="4.504649"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031797-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031797-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031798" name="Havikshorst 28" originalIdInSource="BAG:0546010000031798" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172295" lon="4.504784"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031798-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031798-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031799" name="Havikshorst 29" originalIdInSource="BAG:0546010000031799" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172272" lon="4.50492"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031799-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031799-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031801" name="Havikshorst 30" originalIdInSource="BAG:0546010000031801" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172248" lon="4.505051"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031801-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031801-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031802" name="Havikshorst 31" originalIdInSource="BAG:0546010000031802" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172234" lon="4.505185"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031802-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031802-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031803" name="Havikshorst 32" originalIdInSource="BAG:0546010000031803" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172219" lon="4.505321"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031803-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031803-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031804" name="Havikshorst 33" originalIdInSource="BAG:0546010000031804" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172204" lon="4.505455"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031804-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031804-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031805" name="Havikshorst 34" originalIdInSource="BAG:0546010000031805" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172201" lon="4.505589"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031805-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031805-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031806" name="Havikshorst 35" originalIdInSource="BAG:0546010000031806" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172221" lon="4.505701"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031806-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031806-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031807" name="Havikshorst 36" originalIdInSource="BAG:0546010000031807" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172245" lon="4.505799"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031807-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031807-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031808" name="Havikshorst 37" originalIdInSource="BAG:0546010000031808" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172283" lon="4.505908"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031808-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031808-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031809" name="Havikshorst 38" originalIdInSource="BAG:0546010000031809" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172338" lon="4.505981"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031809-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031809-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031811" name="Havikshorst 4" originalIdInSource="BAG:0546010000031811" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172252" lon="4.505186"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031811-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031811-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031819" name="Havikshorst 5" originalIdInSource="BAG:0546010000031819" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172237" lon="4.50532"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031819-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031819-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031820" name="Havikshorst 51" originalIdInSource="BAG:0546010000031820" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172376" lon="4.503818"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031820-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031820-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031821" name="Havikshorst 52" originalIdInSource="BAG:0546010000031821" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172364" lon="4.503931"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031821-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031821-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031822" name="Havikshorst 53" originalIdInSource="BAG:0546010000031822" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172353" lon="4.504043"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031822-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031822-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031823" name="Havikshorst 54" originalIdInSource="BAG:0546010000031823" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172343" lon="4.504179"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031823-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031823-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031824" name="Havikshorst 55" originalIdInSource="BAG:0546010000031824" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172326" lon="4.504335"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031824-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031824-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031825" name="Havikshorst 56" originalIdInSource="BAG:0546010000031825" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172307" lon="4.504508"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031825-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031825-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031826" name="Havikshorst 57" originalIdInSource="BAG:0546010000031826" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172292" lon="4.504644"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031826-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031826-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031827" name="Havikshorst 58" originalIdInSource="BAG:0546010000031827" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172278" lon="4.504779"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031827-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031827-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031828" name="Havikshorst 59" originalIdInSource="BAG:0546010000031828" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172254" lon="4.504915"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031828-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031828-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031829" name="Havikshorst 6" originalIdInSource="BAG:0546010000031829" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172223" lon="4.505455"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031829-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031829-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031830" name="Havikshorst 60" originalIdInSource="BAG:0546010000031830" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172231" lon="4.505046"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031830-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031830-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031831" name="Havikshorst 61" originalIdInSource="BAG:0546010000031831" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172216" lon="4.50518"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031831-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031831-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031832" name="Havikshorst 62" originalIdInSource="BAG:0546010000031832" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172201" lon="4.505316"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031832-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031832-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031833" name="Havikshorst 7" originalIdInSource="BAG:0546010000031833" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172218" lon="4.505582"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031833-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031833-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031834" name="Havikshorst 8" originalIdInSource="BAG:0546010000031834" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172236" lon="4.505685"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031834-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031834-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031835" name="Havikshorst 9" originalIdInSource="BAG:0546010000031835" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172261" lon="4.505782"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031835-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031835-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031843" name="Havikshorst 114" originalIdInSource="BAG:0546010000031843" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172306" lon="4.504171"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031843-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031843-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031844" name="Havikshorst 115" originalIdInSource="BAG:0546010000031844" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.17229" lon="4.504327"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031844-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031844-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031845" name="Havikshorst 116" originalIdInSource="BAG:0546010000031845" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172271" lon="4.5045"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031845-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031845-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031846" name="Havikshorst 117" originalIdInSource="BAG:0546010000031846" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172257" lon="4.504635"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031846-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031846-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031847" name="Havikshorst 118" originalIdInSource="BAG:0546010000031847" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172242" lon="4.504771"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031847-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031847-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031848" name="Havikshorst 119" originalIdInSource="BAG:0546010000031848" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172218" lon="4.504907"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031848-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031848-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031849" name="Havikshorst 120" originalIdInSource="BAG:0546010000031849" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172195" lon="4.50504"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031849-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031849-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031850" name="Havikshorst 121" originalIdInSource="BAG:0546010000031850" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.17218" lon="4.505173"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031850-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031850-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031851" name="Havikshorst 122" originalIdInSource="BAG:0546010000031851" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172165" lon="4.50531"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031851-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031851-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031852" name="Havikshorst 123" originalIdInSource="BAG:0546010000031852" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172151" lon="4.505444"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031852-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031852-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031853" name="Havikshorst 124" originalIdInSource="BAG:0546010000031853" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172147" lon="4.505604"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031853-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031853-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031854" name="Havikshorst 125" originalIdInSource="BAG:0546010000031854" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172172" lon="4.505738"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031854-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031854-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031855" name="Havikshorst 126" originalIdInSource="BAG:0546010000031855" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172196" lon="4.505835"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031855-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031855-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031856" name="Havikshorst 127" originalIdInSource="BAG:0546010000031856" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172241" lon="4.505962"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031856-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031856-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031857" name="Havikshorst 128" originalIdInSource="BAG:0546010000031857" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172308" lon="4.506054"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031857-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031857-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031870" name="Havikshorst 63" originalIdInSource="BAG:0546010000031870" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172187" lon="4.50545"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031870-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031870-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031871" name="Havikshorst 64" originalIdInSource="BAG:0546010000031871" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172183" lon="4.505592"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031871-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031871-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031872" name="Havikshorst 65" originalIdInSource="BAG:0546010000031872" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172204" lon="4.505712"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031872-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031872-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031873" name="Havikshorst 66" originalIdInSource="BAG:0546010000031873" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172229" lon="4.50581"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031873-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031873-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031874" name="Havikshorst 67" originalIdInSource="BAG:0546010000031874" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172268" lon="4.505925"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031874-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031874-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031875" name="Havikshorst 68" originalIdInSource="BAG:0546010000031875" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172327" lon="4.506004"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031875-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031875-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031884" name="Havikshorst 81" originalIdInSource="BAG:0546010000031884" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172359" lon="4.503813"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031884-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031884-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031885" name="Havikshorst 82" originalIdInSource="BAG:0546010000031885" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172347" lon="4.503926"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031885-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031885-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031886" name="Havikshorst 83" originalIdInSource="BAG:0546010000031886" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172335" lon="4.504038"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031886-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031886-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031887" name="Havikshorst 84" originalIdInSource="BAG:0546010000031887" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172324" lon="4.504174"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031887-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031887-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031888" name="Havikshorst 85" originalIdInSource="BAG:0546010000031888" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172308" lon="4.50433"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031888-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031888-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031889" name="Havikshorst 86" originalIdInSource="BAG:0546010000031889" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172289" lon="4.504503"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031889-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031889-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031890" name="Havikshorst 87" originalIdInSource="BAG:0546010000031890" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172275" lon="4.504638"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031890-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031890-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031891" name="Havikshorst 88" originalIdInSource="BAG:0546010000031891" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.17226" lon="4.504774"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031891-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031891-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031892" name="Havikshorst 89" originalIdInSource="BAG:0546010000031892" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172236" lon="4.50491"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031892-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031892-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031893" name="Havikshorst 90" originalIdInSource="BAG:0546010000031893" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172213" lon="4.505041"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031893-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031893-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031894" name="Havikshorst 91" originalIdInSource="BAG:0546010000031894" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172198" lon="4.505175"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031894-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031894-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031895" name="Havikshorst 92" originalIdInSource="BAG:0546010000031895" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172183" lon="4.505311"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031895-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031895-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031896" name="Havikshorst 93" originalIdInSource="BAG:0546010000031896" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172169" lon="4.505445"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031896-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031896-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031897" name="Havikshorst 94" originalIdInSource="BAG:0546010000031897" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172165" lon="4.505597"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031897-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031897-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031898" name="Havikshorst 95" originalIdInSource="BAG:0546010000031898" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172188" lon="4.505723"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031898-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031898-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031899" name="Havikshorst 96" originalIdInSource="BAG:0546010000031899" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172212" lon="4.505821"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031899-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031899-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031900" name="Havikshorst 97" originalIdInSource="BAG:0546010000031900" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172254" lon="4.505942"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031900-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031900-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031901" name="Havikshorst 98" originalIdInSource="BAG:0546010000031901" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172317" lon="4.506028"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031901-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031901-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056784" name="Havikshorst 1" originalIdInSource="BAG:0546010000056784" power="1628.21">
          <geometry xsi:type="esdl:Point" lat="52.172398" lon="4.503824"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056784-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056784-p" multiplier="1628.21" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-MS" name="S06 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17541384" lon="4.498679978"/>
          <port xsi:type="esdl:InPort" id="S06-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K06-uit"/>
          <port xsi:type="esdl:OutPort" id="S06-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-in K07-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S06" name="Slaaghwijk S06" description="Liander: capaciteit 250, gemeten piek 131 kW; 1 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002764-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17541384" lon="4.498679978"/>
          <port xsi:type="esdl:InPort" id="S06-in" name="InPort" carrier="elektriciteit" connectedTo="S06-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S06-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-LS" name="S06 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17541384" lon="4.498679978"/>
          <port xsi:type="esdl:InPort" id="S06-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S06-uit"/>
          <port xsi:type="esdl:OutPort" id="S06-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000036731-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036731" name="Flevoweg 7" originalIdInSource="BAG:0546010000036731" power="131000.0">
          <geometry xsi:type="esdl:Point" lat="52.175733" lon="4.498427"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036731-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036731-p" multiplier="131000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-MS" name="S07 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17566554" lon="4.495792707"/>
          <port xsi:type="esdl:InPort" id="S07-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K07-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-in K08-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S07" name="Slaaghwijk S07" description="Liander: capaciteit 400, gemeten piek 346 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002765-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17566554" lon="4.495792707"/>
          <port xsi:type="esdl:InPort" id="S07-in" name="InPort" carrier="elektriciteit" connectedTo="S07-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-LS" name="S07 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17566554" lon="4.495792707"/>
          <port xsi:type="esdl:InPort" id="S07-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S07-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S07-VRAAG" name="Bestaande vraag S07 (0 woningen)" power="346000.0">
          <geometry xsi:type="esdl:Point" lat="52.175545539999995" lon="4.495792707"/>
          <port xsi:type="esdl:InPort" id="S07-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S07-VRAAG-p" multiplier="346000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-MS" name="S08 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17319883" lon="4.495733378"/>
          <port xsi:type="esdl:InPort" id="S08-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K08-uit"/>
          <port xsi:type="esdl:OutPort" id="S08-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-in K09-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S08" name="Slaaghwijk S08" description="Liander: capaciteit 250, gemeten piek 45 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002828-EL-T02" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17319883" lon="4.495733378"/>
          <port xsi:type="esdl:InPort" id="S08-in" name="InPort" carrier="elektriciteit" connectedTo="S08-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S08-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-LS" name="S08 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17319883" lon="4.495733378"/>
          <port xsi:type="esdl:InPort" id="S08-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S08-uit"/>
          <port xsi:type="esdl:OutPort" id="S08-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S08-VRAAG" name="Bestaande vraag S08 (0 woningen)" power="45000.0">
          <geometry xsi:type="esdl:Point" lat="52.173078829999994" lon="4.495733378"/>
          <port xsi:type="esdl:InPort" id="S08-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S08-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S08-VRAAG-p" multiplier="45000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S09-MS" name="S09 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.1741303" lon="4.497857566"/>
          <port xsi:type="esdl:InPort" id="S09-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K09-uit"/>
          <port xsi:type="esdl:OutPort" id="S09-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-in K10-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S09" name="Slaaghwijk S09" description="Liander: capaciteit 400, gemeten piek 189 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002827-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.1741303" lon="4.497857566"/>
          <port xsi:type="esdl:InPort" id="S09-in" name="InPort" carrier="elektriciteit" connectedTo="S09-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S09-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S09-LS" name="S09 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1741303" lon="4.497857566"/>
          <port xsi:type="esdl:InPort" id="S09-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S09-uit"/>
          <port xsi:type="esdl:OutPort" id="S09-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S09-VRAAG" name="Bestaande vraag S09 (0 woningen)" power="189000.0">
          <geometry xsi:type="esdl:Point" lat="52.1740103" lon="4.497857566"/>
          <port xsi:type="esdl:InPort" id="S09-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S09-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S09-VRAAG-p" multiplier="189000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S10-MS" name="S10 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17222201" lon="4.509580381"/>
          <port xsi:type="esdl:InPort" id="S10-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K10-uit"/>
          <port xsi:type="esdl:OutPort" id="S10-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-in K11-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S10" name="Slaaghwijk S10" description="Liander: capaciteit 250, gemeten piek 95 kW; 73 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002850-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17222201" lon="4.509580381"/>
          <port xsi:type="esdl:InPort" id="S10-in" name="InPort" carrier="elektriciteit" connectedTo="S10-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S10-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S10-LS" name="S10 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17222201" lon="4.509580381"/>
          <port xsi:type="esdl:InPort" id="S10-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S10-uit"/>
          <port xsi:type="esdl:OutPort" id="S10-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000031623-in W-0546010000031624-in W-0546010000031625-in W-0546010000031626-in W-0546010000031627-in W-0546010000031628-in W-0546010000031629-in W-0546010000031630-in W-0546010000031631-in W-0546010000031632-in W-0546010000031633-in W-0546010000031634-in W-0546010000031635-in W-0546010000031636-in W-0546010000031637-in W-0546010000031638-in W-0546010000031639-in W-0546010000031640-in W-0546010000031641-in W-0546010000031642-in W-0546010000031643-in W-0546010000031644-in W-0546010000031645-in W-0546010000031646-in W-0546010000031647-in W-0546010000031648-in W-0546010000031649-in W-0546010000031650-in W-0546010000031651-in W-0546010000031652-in W-0546010000031653-in W-0546010000031654-in W-0546010000031660-in W-0546010000031661-in W-0546010000031662-in W-0546010000031663-in W-0546010000031664-in W-0546010000031665-in W-0546010000031666-in W-0546010000031667-in W-0546010000031668-in W-0546010000031669-in W-0546010000031670-in W-0546010000031681-in W-0546010000031686-in W-0546010000031687-in W-0546010000031688-in W-0546010000031689-in W-0546010000031690-in W-0546010000031691-in W-0546010000031692-in W-0546010000031693-in W-0546010000031694-in W-0546010000031695-in W-0546010000031702-in W-0546010000031703-in W-0546010000031704-in W-0546010000031705-in W-0546010000031706-in W-0546010000031708-in W-0546010000031709-in W-0546010000031715-in W-0546010000031716-in W-0546010000031735-in W-0546010000031736-in W-0546010000031737-in W-0546010000031738-in W-0546010000031739-in W-0546010000031740-in W-0546010000031741-in W-0546010000031742-in W-0546010000031743-in W-0546010000031745-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031623" name="Kraaienhorst 1" originalIdInSource="BAG:0546010000031623" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171897" lon="4.508953"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031623-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031623-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031624" name="Kraaienhorst 10" originalIdInSource="BAG:0546010000031624" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171956" lon="4.508866"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031624-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031624-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031625" name="Kraaienhorst 11" originalIdInSource="BAG:0546010000031625" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171997" lon="4.508829"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031625-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031625-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031626" name="Kraaienhorst 12" originalIdInSource="BAG:0546010000031626" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172034" lon="4.508794"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031626-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031626-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031627" name="Kraaienhorst 13" originalIdInSource="BAG:0546010000031627" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172072" lon="4.508761"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031627-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031627-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031628" name="Kraaienhorst 14" originalIdInSource="BAG:0546010000031628" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172107" lon="4.508731"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031628-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031628-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031629" name="Kraaienhorst 2" originalIdInSource="BAG:0546010000031629" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171932" lon="4.508921"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031629-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031629-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031630" name="Kraaienhorst 3" originalIdInSource="BAG:0546010000031630" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171969" lon="4.508891"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031630-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031630-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031631" name="Kraaienhorst 4" originalIdInSource="BAG:0546010000031631" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172009" lon="4.508852"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031631-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031631-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031632" name="Kraaienhorst 5" originalIdInSource="BAG:0546010000031632" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172047" lon="4.508819"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031632-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031632-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031633" name="Kraaienhorst 6" originalIdInSource="BAG:0546010000031633" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172085" lon="4.508785"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031633-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031633-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031634" name="Kraaienhorst 7" originalIdInSource="BAG:0546010000031634" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.17212" lon="4.508753"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031634-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031634-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031635" name="Kraaienhorst 8" originalIdInSource="BAG:0546010000031635" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171885" lon="4.508929"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031635-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031635-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031636" name="Kraaienhorst 9" originalIdInSource="BAG:0546010000031636" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171923" lon="4.508895"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031636-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031636-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031637" name="Kraaienhorst 15" originalIdInSource="BAG:0546010000031637" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172178" lon="4.508666"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031637-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031637-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031638" name="Kraaienhorst 16" originalIdInSource="BAG:0546010000031638" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172218" lon="4.508631"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031638-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031638-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031639" name="Kraaienhorst 17" originalIdInSource="BAG:0546010000031639" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172258" lon="4.508595"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031639-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031639-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031640" name="Kraaienhorst 18" originalIdInSource="BAG:0546010000031640" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172294" lon="4.508563"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031640-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031640-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031641" name="Kraaienhorst 19" originalIdInSource="BAG:0546010000031641" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172329" lon="4.508532"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031641-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031641-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031642" name="Kraaienhorst 20" originalIdInSource="BAG:0546010000031642" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171871" lon="4.508897"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031642-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031642-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031643" name="Kraaienhorst 21" originalIdInSource="BAG:0546010000031643" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.17191" lon="4.508863"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031643-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031643-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031644" name="Kraaienhorst 22" originalIdInSource="BAG:0546010000031644" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171946" lon="4.508831"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031644-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031644-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031645" name="Kraaienhorst 23" originalIdInSource="BAG:0546010000031645" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171986" lon="4.508795"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031645-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031645-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031646" name="Kraaienhorst 24" originalIdInSource="BAG:0546010000031646" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172021" lon="4.508764"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031646-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031646-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031647" name="Kraaienhorst 25" originalIdInSource="BAG:0546010000031647" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.17206" lon="4.508729"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031647-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031647-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031648" name="Kraaienhorst 26" originalIdInSource="BAG:0546010000031648" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172096" lon="4.508697"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031648-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031648-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031649" name="Kraaienhorst 27" originalIdInSource="BAG:0546010000031649" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.17217" lon="4.50864"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031649-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031649-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031650" name="Kraaienhorst 28" originalIdInSource="BAG:0546010000031650" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172209" lon="4.508605"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031650-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031650-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031651" name="Kraaienhorst 29" originalIdInSource="BAG:0546010000031651" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172248" lon="4.50857"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031651-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031651-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031652" name="Kraaienhorst 30" originalIdInSource="BAG:0546010000031652" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172286" lon="4.508537"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031652-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031652-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031653" name="Kraaienhorst 31" originalIdInSource="BAG:0546010000031653" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172317" lon="4.508508"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031653-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031653-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031654" name="Kiekendiefhorst 1" originalIdInSource="BAG:0546010000031654" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171838" lon="4.509423"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031654-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031654-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031660" name="Kiekendiefhorst 2" originalIdInSource="BAG:0546010000031660" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171928" lon="4.50943"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031660-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031660-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031661" name="Kiekendiefhorst 21" originalIdInSource="BAG:0546010000031661" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171798" lon="4.509445"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031661-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031661-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031662" name="Kiekendiefhorst 22" originalIdInSource="BAG:0546010000031662" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171884" lon="4.509451"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031662-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031662-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031663" name="Kiekendiefhorst 23" originalIdInSource="BAG:0546010000031663" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171975" lon="4.509458"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031663-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031663-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031664" name="Kiekendiefhorst 24" originalIdInSource="BAG:0546010000031664" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172058" lon="4.509465"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031664-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031664-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031665" name="Kiekendiefhorst 25" originalIdInSource="BAG:0546010000031665" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172238" lon="4.509462"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031665-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031665-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031666" name="Kiekendiefhorst 26" originalIdInSource="BAG:0546010000031666" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172323" lon="4.509476"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031666-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031666-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031667" name="Kiekendiefhorst 27" originalIdInSource="BAG:0546010000031667" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172411" lon="4.509478"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031667-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031667-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031668" name="Kiekendiefhorst 28" originalIdInSource="BAG:0546010000031668" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172496" lon="4.509486"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031668-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031668-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031669" name="Kiekendiefhorst 29" originalIdInSource="BAG:0546010000031669" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172583" lon="4.509492"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031669-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031669-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031670" name="Kiekendiefhorst 3" originalIdInSource="BAG:0546010000031670" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172011" lon="4.509437"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031670-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031670-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031681" name="Kiekendiefhorst 4" originalIdInSource="BAG:0546010000031681" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172092" lon="4.509443"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031681-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031681-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031686" name="Kiekendiefhorst 5" originalIdInSource="BAG:0546010000031686" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.1722" lon="4.509456"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031686-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031686-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031687" name="Kiekendiefhorst 51" originalIdInSource="BAG:0546010000031687" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171796" lon="4.509474"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031687-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031687-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031688" name="Kiekendiefhorst 52" originalIdInSource="BAG:0546010000031688" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171882" lon="4.50948"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031688-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031688-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031689" name="Kiekendiefhorst 53" originalIdInSource="BAG:0546010000031689" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171972" lon="4.509488"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031689-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031689-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031690" name="Kiekendiefhorst 54" originalIdInSource="BAG:0546010000031690" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172056" lon="4.509494"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031690-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031690-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031691" name="Kiekendiefhorst 55" originalIdInSource="BAG:0546010000031691" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172237" lon="4.509491"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031691-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031691-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031692" name="Kiekendiefhorst 56" originalIdInSource="BAG:0546010000031692" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172322" lon="4.509505"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031692-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031692-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031693" name="Kiekendiefhorst 57" originalIdInSource="BAG:0546010000031693" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.17241" lon="4.509507"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031693-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031693-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031694" name="Kiekendiefhorst 58" originalIdInSource="BAG:0546010000031694" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172495" lon="4.509516"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031694-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031694-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031695" name="Kiekendiefhorst 59" originalIdInSource="BAG:0546010000031695" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172582" lon="4.509521"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031695-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031695-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031702" name="Kiekendiefhorst 115" originalIdInSource="BAG:0546010000031702" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172236" lon="4.50955"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031702-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031702-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031703" name="Kiekendiefhorst 116" originalIdInSource="BAG:0546010000031703" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172321" lon="4.509564"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031703-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031703-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031704" name="Kiekendiefhorst 117" originalIdInSource="BAG:0546010000031704" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172409" lon="4.509566"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031704-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031704-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031705" name="Kiekendiefhorst 118" originalIdInSource="BAG:0546010000031705" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172495" lon="4.509574"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031705-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031705-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031706" name="Kiekendiefhorst 119" originalIdInSource="BAG:0546010000031706" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172581" lon="4.50958"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031706-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031706-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031708" name="Kiekendiefhorst 121" originalIdInSource="BAG:0546010000031708" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172643" lon="4.509482"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031708-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031708-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031709" name="Kiekendiefhorst 122" originalIdInSource="BAG:0546010000031709" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172647" lon="4.509355"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031709-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031709-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031715" name="Kiekendiefhorst 131" originalIdInSource="BAG:0546010000031715" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172625" lon="4.50948"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031715-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031715-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031716" name="Kiekendiefhorst 132" originalIdInSource="BAG:0546010000031716" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172629" lon="4.509353"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031716-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031716-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031735" name="Kiekendiefhorst 81" originalIdInSource="BAG:0546010000031735" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171795" lon="4.509505"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031735-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031735-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031736" name="Kiekendiefhorst 82" originalIdInSource="BAG:0546010000031736" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171881" lon="4.509512"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031736-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031736-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031737" name="Kiekendiefhorst 83" originalIdInSource="BAG:0546010000031737" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.171972" lon="4.509519"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031737-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031737-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031738" name="Kiekendiefhorst 84" originalIdInSource="BAG:0546010000031738" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172055" lon="4.509526"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031738-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031738-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031739" name="Kiekendiefhorst 85" originalIdInSource="BAG:0546010000031739" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172236" lon="4.509521"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031739-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031739-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031740" name="Kiekendiefhorst 86" originalIdInSource="BAG:0546010000031740" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172321" lon="4.509535"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031740-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031740-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031741" name="Kiekendiefhorst 87" originalIdInSource="BAG:0546010000031741" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172409" lon="4.509536"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031741-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031741-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031742" name="Kiekendiefhorst 88" originalIdInSource="BAG:0546010000031742" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172494" lon="4.509545"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031742-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031742-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031743" name="Kiekendiefhorst 89" originalIdInSource="BAG:0546010000031743" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172581" lon="4.50955"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031743-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031743-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031745" name="Kiekendiefhorst 91" originalIdInSource="BAG:0546010000031745" power="1301.37">
          <geometry xsi:type="esdl:Point" lat="52.172661" lon="4.50948"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031745-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031745-p" multiplier="1301.37" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-MS" name="S11 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17268394" lon="4.506516509"/>
          <port xsi:type="esdl:InPort" id="S11-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K11-uit"/>
          <port xsi:type="esdl:OutPort" id="S11-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-in K12-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S11" name="Slaaghwijk S11" description="Liander: capaciteit 250, gemeten piek 104 kW; 133 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002854-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17268394" lon="4.506516509"/>
          <port xsi:type="esdl:InPort" id="S11-in" name="InPort" carrier="elektriciteit" connectedTo="S11-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S11-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-LS" name="S11 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17268394" lon="4.506516509"/>
          <port xsi:type="esdl:InPort" id="S11-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S11-uit"/>
          <port xsi:type="esdl:OutPort" id="S11-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000031787-in W-0546010000031788-in W-0546010000031789-in W-0546010000031790-in W-0546010000031810-in W-0546010000031812-in W-0546010000031813-in W-0546010000031814-in W-0546010000031815-in W-0546010000031816-in W-0546010000031817-in W-0546010000031818-in W-0546010000031836-in W-0546010000031837-in W-0546010000031838-in W-0546010000031839-in W-0546010000031840-in W-0546010000031841-in W-0546010000031842-in W-0546010000031858-in W-0546010000031859-in W-0546010000031860-in W-0546010000031861-in W-0546010000031862-in W-0546010000031863-in W-0546010000031864-in W-0546010000031865-in W-0546010000031866-in W-0546010000031867-in W-0546010000031868-in W-0546010000031869-in W-0546010000031876-in W-0546010000031877-in W-0546010000031878-in W-0546010000031879-in W-0546010000031880-in W-0546010000031881-in W-0546010000031882-in W-0546010000031883-in W-0546010000031902-in W-0546010000036092-in W-0546010000036093-in W-0546010000036094-in W-0546010000036095-in W-0546010000036096-in W-0546010000036112-in W-0546010000036113-in W-0546010000036114-in W-0546010000036115-in W-0546010000036116-in W-0546010000036117-in W-0546010000036118-in W-0546010000036119-in W-0546010000036120-in W-0546010000036121-in W-0546010000036122-in W-0546010000036123-in W-0546010000036124-in W-0546010000036125-in W-0546010000036126-in W-0546010000036127-in W-0546010000036128-in W-0546010000036129-in W-0546010000036130-in W-0546010000036131-in W-0546010000036132-in W-0546010000036133-in W-0546010000036134-in W-0546010000036135-in W-0546010000036136-in W-0546010000036137-in W-0546010000036138-in W-0546010000036139-in W-0546010000036140-in W-0546010000036141-in W-0546010000036142-in W-0546010000036143-in W-0546010000036144-in W-0546010000036145-in W-0546010000036146-in W-0546010000036147-in W-0546010000036148-in W-0546010000036149-in W-0546010000036150-in W-0546010000036151-in W-0546010000060923-in W-0546010000060924-in W-0546010000060925-in W-0546010000060926-in W-0546010000060927-in W-0546010000060928-in W-0546010000060929-in W-0546010000060930-in W-0546010000060931-in W-0546010000060932-in W-0546010000060933-in W-0546010000060934-in W-0546010000060935-in W-0546010000060936-in W-0546010000060937-in W-0546010000060938-in W-0546010000060939-in W-0546010000060940-in W-0546010000060941-in W-0546010000060942-in W-0546010000060943-in W-0546010000060944-in W-0546010000060945-in W-0546010000060946-in W-0546010000060947-in W-0546010000060948-in W-0546010000060949-in W-0546010000060950-in W-0546010000060951-in W-0546010000060952-in W-0546010000060953-in W-0546010000060954-in W-0546010000060955-in W-0546010000060956-in W-0546010000060957-in W-0546010000060958-in W-0546010000060959-in W-0546010000062026-in W-0546010000062027-in W-0546010000062028-in W-0546010000062029-in W-0546010000062030-in W-0546010000062031-in W-0546010000062032-in W-0546010000062033-in W-0546010000062034-in W-0546010000062035-in W-0546010000062036-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031787" name="Havikshorst 12" originalIdInSource="BAG:0546010000031787" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172405" lon="4.506023"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031787-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031787-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031788" name="Havikshorst 13" originalIdInSource="BAG:0546010000031788" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172462" lon="4.50609"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031788-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031788-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031789" name="Havikshorst 14" originalIdInSource="BAG:0546010000031789" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172534" lon="4.506174"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031789-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031789-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031790" name="Havikshorst 19" originalIdInSource="BAG:0546010000031790" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172865" lon="4.506559"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031790-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031790-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031810" name="Havikshorst 39" originalIdInSource="BAG:0546010000031810" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172395" lon="4.506048"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031810-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031810-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031812" name="Havikshorst 40" originalIdInSource="BAG:0546010000031812" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172452" lon="4.506115"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031812-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031812-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031813" name="Havikshorst 41" originalIdInSource="BAG:0546010000031813" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172522" lon="4.506197"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031813-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031813-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031814" name="Havikshorst 42" originalIdInSource="BAG:0546010000031814" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172589" lon="4.506251"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031814-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031814-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031815" name="Havikshorst 43" originalIdInSource="BAG:0546010000031815" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17264" lon="4.506311"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031815-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031815-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031816" name="Havikshorst 44" originalIdInSource="BAG:0546010000031816" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172709" lon="4.506393"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031816-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031816-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031817" name="Havikshorst 45" originalIdInSource="BAG:0546010000031817" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172784" lon="4.506482"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031817-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031817-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031818" name="Havikshorst 46" originalIdInSource="BAG:0546010000031818" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17286" lon="4.506571"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031818-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031818-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031836" name="Havikshorst 100" originalIdInSource="BAG:0546010000031836" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172432" lon="4.506164"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031836-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031836-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031837" name="Havikshorst 101" originalIdInSource="BAG:0546010000031837" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.1725" lon="4.506244"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031837-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031837-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031838" name="Havikshorst 102" originalIdInSource="BAG:0546010000031838" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172569" lon="4.5063"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031838-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031838-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031839" name="Havikshorst 103" originalIdInSource="BAG:0546010000031839" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17262" lon="4.50636"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031839-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031839-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031840" name="Havikshorst 104" originalIdInSource="BAG:0546010000031840" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172689" lon="4.506442"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031840-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031840-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031841" name="Havikshorst 105" originalIdInSource="BAG:0546010000031841" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172765" lon="4.506531"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031841-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031841-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031842" name="Havikshorst 106" originalIdInSource="BAG:0546010000031842" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17284" lon="4.50662"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031842-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031842-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031858" name="Havikshorst 129" originalIdInSource="BAG:0546010000031858" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172365" lon="4.506121"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031858-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031858-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031859" name="Havikshorst 130" originalIdInSource="BAG:0546010000031859" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172422" lon="4.506188"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031859-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031859-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031860" name="Havikshorst 131" originalIdInSource="BAG:0546010000031860" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172489" lon="4.506266"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031860-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031860-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031861" name="Havikshorst 132" originalIdInSource="BAG:0546010000031861" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172559" lon="4.506324"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031861-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031861-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031862" name="Havikshorst 133" originalIdInSource="BAG:0546010000031862" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17261" lon="4.506385"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031862-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031862-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031863" name="Havikshorst 134" originalIdInSource="BAG:0546010000031863" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172679" lon="4.506466"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031863-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031863-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031864" name="Havikshorst 135" originalIdInSource="BAG:0546010000031864" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172755" lon="4.506555"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031864-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031864-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031865" name="Havikshorst 136" originalIdInSource="BAG:0546010000031865" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17283" lon="4.506644"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031865-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031865-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031866" name="Havikshorst 163" originalIdInSource="BAG:0546010000031866" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172602" lon="4.506409"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031866-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031866-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031867" name="Havikshorst 164" originalIdInSource="BAG:0546010000031867" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172669" lon="4.50649"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031867-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031867-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031868" name="Havikshorst 165" originalIdInSource="BAG:0546010000031868" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172744" lon="4.506579"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031868-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031868-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031869" name="Havikshorst 166" originalIdInSource="BAG:0546010000031869" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17282" lon="4.506668"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031869-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031869-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031876" name="Havikshorst 69" originalIdInSource="BAG:0546010000031876" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172384" lon="4.506072"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031876-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031876-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031877" name="Havikshorst 70" originalIdInSource="BAG:0546010000031877" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172441" lon="4.506138"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031877-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031877-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031878" name="Havikshorst 71" originalIdInSource="BAG:0546010000031878" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17251" lon="4.506219"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031878-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031878-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031879" name="Havikshorst 72" originalIdInSource="BAG:0546010000031879" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172578" lon="4.506274"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031879-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031879-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031880" name="Havikshorst 73" originalIdInSource="BAG:0546010000031880" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17263" lon="4.506335"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031880-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031880-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031881" name="Havikshorst 74" originalIdInSource="BAG:0546010000031881" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172698" lon="4.506416"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031881-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031881-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031882" name="Havikshorst 75" originalIdInSource="BAG:0546010000031882" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172774" lon="4.506506"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031882-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031882-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031883" name="Havikshorst 76" originalIdInSource="BAG:0546010000031883" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172849" lon="4.506595"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031883-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031883-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031902" name="Havikshorst 99" originalIdInSource="BAG:0546010000031902" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172374" lon="4.506095"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031902-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031902-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036092" name="Wiekelhorst 15" originalIdInSource="BAG:0546010000036092" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.173003" lon="4.507321"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036092-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036092-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036093" name="Wiekelhorst 16" originalIdInSource="BAG:0546010000036093" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172969" lon="4.507281"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036093-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036093-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036094" name="Wiekelhorst 17" originalIdInSource="BAG:0546010000036094" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172934" lon="4.507239"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036094-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036094-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036095" name="Wiekelhorst 18" originalIdInSource="BAG:0546010000036095" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172898" lon="4.507197"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036095-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036095-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036096" name="Wiekelhorst 19" originalIdInSource="BAG:0546010000036096" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172862" lon="4.507156"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036096-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036096-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036112" name="Wiekelhorst 27" originalIdInSource="BAG:0546010000036112" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172989" lon="4.507349"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036112-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036112-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036113" name="Wiekelhorst 28" originalIdInSource="BAG:0546010000036113" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172955" lon="4.50731"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036113-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036113-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036114" name="Wiekelhorst 29" originalIdInSource="BAG:0546010000036114" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172919" lon="4.507268"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036114-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036114-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036115" name="Wiekelhorst 30" originalIdInSource="BAG:0546010000036115" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172883" lon="4.507225"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036115-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036115-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036116" name="Wiekelhorst 31" originalIdInSource="BAG:0546010000036116" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172847" lon="4.507183"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036116-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036116-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036117" name="Sperwerhorst 1" originalIdInSource="BAG:0546010000036117" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172682" lon="4.505855"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036117-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036117-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036118" name="Sperwerhorst 10" originalIdInSource="BAG:0546010000036118" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172771" lon="4.505128"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036118-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036118-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036119" name="Sperwerhorst 11" originalIdInSource="BAG:0546010000036119" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172778" lon="4.505069"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036119-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036119-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036120" name="Sperwerhorst 12" originalIdInSource="BAG:0546010000036120" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172783" lon="4.505019"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036120-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036120-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036121" name="Sperwerhorst 13" originalIdInSource="BAG:0546010000036121" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17279" lon="4.504956"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036121-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036121-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036122" name="Sperwerhorst 14" originalIdInSource="BAG:0546010000036122" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172795" lon="4.504907"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036122-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036122-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036123" name="Sperwerhorst 15" originalIdInSource="BAG:0546010000036123" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172801" lon="4.504854"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036123-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036123-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036124" name="Sperwerhorst 16" originalIdInSource="BAG:0546010000036124" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172668" lon="4.505815"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036124-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036124-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036125" name="Sperwerhorst 17" originalIdInSource="BAG:0546010000036125" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172687" lon="4.505636"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036125-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036125-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036126" name="Sperwerhorst 18" originalIdInSource="BAG:0546010000036126" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172705" lon="4.505478"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036126-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036126-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036127" name="Sperwerhorst 19" originalIdInSource="BAG:0546010000036127" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17272" lon="4.505334"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036127-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036127-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036128" name="Sperwerhorst 2" originalIdInSource="BAG:0546010000036128" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172691" lon="4.505772"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036128-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036128-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036129" name="Sperwerhorst 20" originalIdInSource="BAG:0546010000036129" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172727" lon="4.50527"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036129-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036129-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036130" name="Sperwerhorst 3" originalIdInSource="BAG:0546010000036130" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.1727" lon="4.505687"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036130-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036130-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036131" name="Sperwerhorst 4" originalIdInSource="BAG:0546010000036131" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172709" lon="4.5056"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036131-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036131-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036132" name="Sperwerhorst 5" originalIdInSource="BAG:0546010000036132" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172717" lon="4.505526"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036132-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036132-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036133" name="Sperwerhorst 6" originalIdInSource="BAG:0546010000036133" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172727" lon="4.50544"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036133-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036133-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036134" name="Sperwerhorst 7" originalIdInSource="BAG:0546010000036134" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172734" lon="4.505371"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036134-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036134-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036135" name="Sperwerhorst 8" originalIdInSource="BAG:0546010000036135" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17274" lon="4.505315"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036135-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036135-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036136" name="Sperwerhorst 9" originalIdInSource="BAG:0546010000036136" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172745" lon="4.505272"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036136-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036136-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036137" name="Sperwerhorst 21" originalIdInSource="BAG:0546010000036137" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172645" lon="4.505854"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036137-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036137-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036138" name="Sperwerhorst 22" originalIdInSource="BAG:0546010000036138" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172655" lon="4.505769"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036138-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036138-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036139" name="Sperwerhorst 23" originalIdInSource="BAG:0546010000036139" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172664" lon="4.505684"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036139-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036139-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036140" name="Sperwerhorst 24" originalIdInSource="BAG:0546010000036140" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172674" lon="4.505592"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036140-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036140-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036141" name="Sperwerhorst 25" originalIdInSource="BAG:0546010000036141" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172682" lon="4.505518"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036141-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036141-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036142" name="Sperwerhorst 26" originalIdInSource="BAG:0546010000036142" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172691" lon="4.505434"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036142-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036142-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036143" name="Sperwerhorst 27" originalIdInSource="BAG:0546010000036143" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172698" lon="4.505367"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036143-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036143-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036144" name="Sperwerhorst 28" originalIdInSource="BAG:0546010000036144" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172704" lon="4.505311"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036144-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036144-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036145" name="Sperwerhorst 29" originalIdInSource="BAG:0546010000036145" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172709" lon="4.505266"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036145-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036145-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036146" name="Sperwerhorst 30" originalIdInSource="BAG:0546010000036146" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172744" lon="4.50512"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036146-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036146-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036147" name="Sperwerhorst 31" originalIdInSource="BAG:0546010000036147" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17275" lon="4.505066"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036147-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036147-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036148" name="Sperwerhorst 32" originalIdInSource="BAG:0546010000036148" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172756" lon="4.505013"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036148-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036148-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036149" name="Sperwerhorst 33" originalIdInSource="BAG:0546010000036149" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172763" lon="4.504949"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036149-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036149-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036150" name="Sperwerhorst 34" originalIdInSource="BAG:0546010000036150" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172768" lon="4.504895"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036150-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036150-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036151" name="Sperwerhorst 35" originalIdInSource="BAG:0546010000036151" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172773" lon="4.504848"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036151-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036151-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060923" name="Ravenhorst 2" originalIdInSource="BAG:0546010000060923" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.171926" lon="4.50715"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060923-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060923-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060924" name="Ravenhorst 26" originalIdInSource="BAG:0546010000060924" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172085" lon="4.507167"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060924-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060924-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060925" name="Ravenhorst 28" originalIdInSource="BAG:0546010000060925" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172119" lon="4.507171"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060925-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060925-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060926" name="Ravenhorst 30" originalIdInSource="BAG:0546010000060926" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172151" lon="4.507174"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060926-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060926-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060927" name="Ravenhorst 32" originalIdInSource="BAG:0546010000060927" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172196" lon="4.507174"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060927-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060927-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060928" name="Ravenhorst 34" originalIdInSource="BAG:0546010000060928" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172239" lon="4.507183"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060928-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060928-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060929" name="Ravenhorst 36" originalIdInSource="BAG:0546010000060929" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172086" lon="4.507139"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060929-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060929-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060930" name="Ravenhorst 38" originalIdInSource="BAG:0546010000060930" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17212" lon="4.507143"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060930-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060930-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060931" name="Ravenhorst 40" originalIdInSource="BAG:0546010000060931" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172154" lon="4.507139"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060931-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060931-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060932" name="Ravenhorst 42" originalIdInSource="BAG:0546010000060932" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172192" lon="4.507145"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060932-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060932-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060933" name="Ravenhorst 44" originalIdInSource="BAG:0546010000060933" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172229" lon="4.507151"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060933-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060933-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060934" name="Ravenhorst 46" originalIdInSource="BAG:0546010000060934" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172265" lon="4.507159"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060934-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060934-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060935" name="Ravenhorst 48" originalIdInSource="BAG:0546010000060935" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172301" lon="4.507163"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060935-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060935-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060936" name="Ravenhorst 50" originalIdInSource="BAG:0546010000060936" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172334" lon="4.507163"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060936-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060936-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060937" name="Ravenhorst 52" originalIdInSource="BAG:0546010000060937" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172369" lon="4.507167"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060937-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060937-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060938" name="Ravenhorst 54" originalIdInSource="BAG:0546010000060938" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172411" lon="4.50717"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060938-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060938-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060939" name="Ravenhorst 56" originalIdInSource="BAG:0546010000060939" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172448" lon="4.507174"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060939-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060939-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060940" name="Ravenhorst 58" originalIdInSource="BAG:0546010000060940" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172491" lon="4.507175"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060940-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060940-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060941" name="Ravenhorst 60" originalIdInSource="BAG:0546010000060941" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172085" lon="4.507091"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060941-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060941-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060942" name="Ravenhorst 62" originalIdInSource="BAG:0546010000060942" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172119" lon="4.507095"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060942-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060942-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060943" name="Ravenhorst 64" originalIdInSource="BAG:0546010000060943" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172151" lon="4.507098"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060943-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060943-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060944" name="Ravenhorst 66" originalIdInSource="BAG:0546010000060944" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172193" lon="4.507103"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060944-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060944-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060945" name="Ravenhorst 68" originalIdInSource="BAG:0546010000060945" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172228" lon="4.507107"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060945-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060945-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060946" name="Ravenhorst 70" originalIdInSource="BAG:0546010000060946" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172264" lon="4.507111"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060946-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060946-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060947" name="Ravenhorst 72" originalIdInSource="BAG:0546010000060947" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.1723" lon="4.507114"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060947-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060947-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060948" name="Ravenhorst 74" originalIdInSource="BAG:0546010000060948" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172333" lon="4.507115"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060948-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060948-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060949" name="Ravenhorst 76" originalIdInSource="BAG:0546010000060949" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172368" lon="4.507119"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060949-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060949-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060950" name="Ravenhorst 78" originalIdInSource="BAG:0546010000060950" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17241" lon="4.507122"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060950-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060950-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060951" name="Ravenhorst 80" originalIdInSource="BAG:0546010000060951" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172447" lon="4.507126"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060951-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060951-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060952" name="Ravenhorst 82" originalIdInSource="BAG:0546010000060952" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17249" lon="4.507127"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060952-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060952-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060953" name="Ravenhorst 84" originalIdInSource="BAG:0546010000060953" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17209" lon="4.507032"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060953-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060953-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060954" name="Ravenhorst 86" originalIdInSource="BAG:0546010000060954" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172123" lon="4.507035"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060954-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060954-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060955" name="Ravenhorst 88" originalIdInSource="BAG:0546010000060955" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172156" lon="4.507039"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060955-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060955-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060956" name="Ravenhorst 90" originalIdInSource="BAG:0546010000060956" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172197" lon="4.507043"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060956-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060956-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060957" name="Ravenhorst 92" originalIdInSource="BAG:0546010000060957" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172232" lon="4.507048"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060957-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060957-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060958" name="Ravenhorst 94" originalIdInSource="BAG:0546010000060958" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172268" lon="4.507051"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060958-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060958-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060959" name="Ravenhorst 96" originalIdInSource="BAG:0546010000060959" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.172304" lon="4.507055"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060959-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060959-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062026" name="Ravenhorst 18" originalIdInSource="BAG:0546010000062026" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.171932" lon="4.507033"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062026-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062026-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062027" name="Ravenhorst 16" originalIdInSource="BAG:0546010000062027" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.171954" lon="4.507068"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062027-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062027-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062028" name="Ravenhorst 20" originalIdInSource="BAG:0546010000062028" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.171953" lon="4.507039"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062028-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062028-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062029" name="Ravenhorst 24" originalIdInSource="BAG:0546010000062029" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.171955" lon="4.507004"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062029-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062029-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062030" name="Ravenhorst 22" originalIdInSource="BAG:0546010000062030" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.171934" lon="4.507001"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062030-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062030-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062031" name="Ravenhorst 14" originalIdInSource="BAG:0546010000062031" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.17193" lon="4.507064"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062031-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062031-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062032" name="Ravenhorst 6" originalIdInSource="BAG:0546010000062032" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.171927" lon="4.507124"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062032-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062032-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062033" name="Ravenhorst 4" originalIdInSource="BAG:0546010000062033" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.171951" lon="4.507156"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062033-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062033-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062034" name="Ravenhorst 8" originalIdInSource="BAG:0546010000062034" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.171951" lon="4.507133"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062034-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062034-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062035" name="Ravenhorst 12" originalIdInSource="BAG:0546010000062035" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.171952" lon="4.507102"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062035-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062035-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062036" name="Ravenhorst 10" originalIdInSource="BAG:0546010000062036" power="781.95">
          <geometry xsi:type="esdl:Point" lat="52.171928" lon="4.507096"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062036-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062036-p" multiplier="781.95" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-MS" name="S12 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17360413" lon="4.507201694"/>
          <port xsi:type="esdl:InPort" id="S12-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K12-uit"/>
          <port xsi:type="esdl:OutPort" id="S12-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-in K13-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S12" name="Slaaghwijk S12" description="Liander: capaciteit 250, gemeten piek 70 kW; 35 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002853-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17360413" lon="4.507201694"/>
          <port xsi:type="esdl:InPort" id="S12-in" name="InPort" carrier="elektriciteit" connectedTo="S12-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S12-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-LS" name="S12 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17360413" lon="4.507201694"/>
          <port xsi:type="esdl:InPort" id="S12-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S12-uit"/>
          <port xsi:type="esdl:OutPort" id="S12-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000031904-in W-0546010000031905-in W-0546010000031906-in W-0546010000031907-in W-0546010000031908-in W-0546010000031909-in W-0546010000031910-in W-0546010000031911-in W-0546010000031912-in W-0546010000031921-in W-0546010000031922-in W-0546010000031924-in W-0546010000032519-in W-0546010000032531-in W-0546010000036086-in W-0546010000036087-in W-0546010000036088-in W-0546010000036089-in W-0546010000036090-in W-0546010000036091-in W-0546010000036097-in W-0546010000036098-in W-0546010000036099-in W-0546010000036100-in W-0546010000036101-in W-0546010000036102-in W-0546010000036103-in W-0546010000036104-in W-0546010000036105-in W-0546010000036106-in W-0546010000036107-in W-0546010000036108-in W-0546010000036109-in W-0546010000036110-in W-0546010000036111-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031904" name="Valkenpad 10" originalIdInSource="BAG:0546010000031904" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173639" lon="4.508014"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031904-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031904-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031905" name="Valkenpad 12" originalIdInSource="BAG:0546010000031905" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.17367" lon="4.50796"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031905-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031905-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031906" name="Valkenpad 14" originalIdInSource="BAG:0546010000031906" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173698" lon="4.507899"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031906-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031906-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031907" name="Valkenpad 16" originalIdInSource="BAG:0546010000031907" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173721" lon="4.50783"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031907-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031907-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031908" name="Valkenpad 18" originalIdInSource="BAG:0546010000031908" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173734" lon="4.507757"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031908-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031908-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031909" name="Valkenpad 2" originalIdInSource="BAG:0546010000031909" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173467" lon="4.508128"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031909-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031909-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031910" name="Valkenpad 20" originalIdInSource="BAG:0546010000031910" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173742" lon="4.507682"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031910-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031910-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031911" name="Valkenpad 22" originalIdInSource="BAG:0546010000031911" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173742" lon="4.507606"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031911-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031911-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031912" name="Valkenpad 24" originalIdInSource="BAG:0546010000031912" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173735" lon="4.507533"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031912-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031912-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031921" name="Valkenpad 4" originalIdInSource="BAG:0546010000031921" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173511" lon="4.508118"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031921-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031921-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031922" name="Valkenpad 6" originalIdInSource="BAG:0546010000031922" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173559" lon="4.508093"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031922-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031922-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031924" name="Valkenpad 8" originalIdInSource="BAG:0546010000031924" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173601" lon="4.50806"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031924-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031924-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032519" name="Milanenhorst 179" originalIdInSource="BAG:0546010000032519" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173272" lon="4.50829"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032519-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032519-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032531" name="Milanenhorst 191" originalIdInSource="BAG:0546010000032531" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173254" lon="4.508297"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032531-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032531-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036086" name="Wiekelhorst 1" originalIdInSource="BAG:0546010000036086" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173274" lon="4.507636"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036086-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036086-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036087" name="Wiekelhorst 10" originalIdInSource="BAG:0546010000036087" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173194" lon="4.507587"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036087-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036087-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036088" name="Wiekelhorst 11" originalIdInSource="BAG:0546010000036088" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173157" lon="4.507544"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036088-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036088-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036089" name="Wiekelhorst 12" originalIdInSource="BAG:0546010000036089" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173123" lon="4.507504"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036089-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036089-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036090" name="Wiekelhorst 13" originalIdInSource="BAG:0546010000036090" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173087" lon="4.507462"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036090-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036090-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036091" name="Wiekelhorst 14" originalIdInSource="BAG:0546010000036091" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173051" lon="4.50742"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036091-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036091-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036097" name="Wiekelhorst 2" originalIdInSource="BAG:0546010000036097" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173241" lon="4.507598"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036097-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036097-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036098" name="Wiekelhorst 3" originalIdInSource="BAG:0546010000036098" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173206" lon="4.507556"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036098-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036098-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036099" name="Wiekelhorst 4" originalIdInSource="BAG:0546010000036099" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.17317" lon="4.507513"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036099-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036099-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036100" name="Wiekelhorst 5" originalIdInSource="BAG:0546010000036100" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173134" lon="4.507472"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036100-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036100-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036101" name="Wiekelhorst 6" originalIdInSource="BAG:0546010000036101" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173098" lon="4.50743"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036101-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036101-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036102" name="Wiekelhorst 7" originalIdInSource="BAG:0546010000036102" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173062" lon="4.507387"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036102-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036102-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036103" name="Wiekelhorst 8" originalIdInSource="BAG:0546010000036103" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173261" lon="4.507667"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036103-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036103-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036104" name="Wiekelhorst 9" originalIdInSource="BAG:0546010000036104" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173228" lon="4.507628"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036104-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036104-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036105" name="Wiekelhorst 20" originalIdInSource="BAG:0546010000036105" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173248" lon="4.507707"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036105-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036105-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036106" name="Wiekelhorst 21" originalIdInSource="BAG:0546010000036106" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173214" lon="4.507668"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036106-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036106-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036107" name="Wiekelhorst 22" originalIdInSource="BAG:0546010000036107" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173179" lon="4.507627"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036107-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036107-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036108" name="Wiekelhorst 23" originalIdInSource="BAG:0546010000036108" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173143" lon="4.507584"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036108-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036108-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036109" name="Wiekelhorst 24" originalIdInSource="BAG:0546010000036109" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173108" lon="4.507543"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036109-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036109-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036110" name="Wiekelhorst 25" originalIdInSource="BAG:0546010000036110" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173072" lon="4.507501"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036110-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036110-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036111" name="Wiekelhorst 26" originalIdInSource="BAG:0546010000036111" power="2000.0">
          <geometry xsi:type="esdl:Point" lat="52.173036" lon="4.507458"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036111-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036111-p" multiplier="2000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S13-MS" name="S13 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17505393" lon="4.507592975"/>
          <port xsi:type="esdl:InPort" id="S13-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K13-uit"/>
          <port xsi:type="esdl:OutPort" id="S13-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-in K14-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S13" name="Slaaghwijk S13" description="Liander: capaciteit 400, gemeten piek 157 kW; 185 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002752-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17505393" lon="4.507592975"/>
          <port xsi:type="esdl:InPort" id="S13-in" name="InPort" carrier="elektriciteit" connectedTo="S13-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S13-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S13-LS" name="S13 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17505393" lon="4.507592975"/>
          <port xsi:type="esdl:InPort" id="S13-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S13-uit"/>
          <port xsi:type="esdl:OutPort" id="S13-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000032375-in W-0546010000032376-in W-0546010000032377-in W-0546010000032400-in W-0546010000032401-in W-0546010000032402-in W-0546010000032403-in W-0546010000032404-in W-0546010000032405-in W-0546010000032406-in W-0546010000032407-in W-0546010000032408-in W-0546010000032409-in W-0546010000032411-in W-0546010000032428-in W-0546010000032429-in W-0546010000032430-in W-0546010000032431-in W-0546010000032432-in W-0546010000032433-in W-0546010000032434-in W-0546010000032435-in W-0546010000032436-in W-0546010000032437-in W-0546010000032438-in W-0546010000032451-in W-0546010000032452-in W-0546010000032453-in W-0546010000032454-in W-0546010000032455-in W-0546010000032456-in W-0546010000032457-in W-0546010000032462-in W-0546010000032463-in W-0546010000032464-in W-0546010000032465-in W-0546010000032466-in W-0546010000032467-in W-0546010000032471-in W-0546010000032472-in W-0546010000032473-in W-0546010000032474-in W-0546010000032475-in W-0546010000032476-in W-0546010000032477-in W-0546010000032478-in W-0546010000032479-in W-0546010000032480-in W-0546010000032481-in W-0546010000032534-in W-0546010000032535-in W-0546010000032536-in W-0546010000032537-in W-0546010000032538-in W-0546010000032539-in W-0546010000032540-in W-0546010000032541-in W-0546010000032542-in W-0546010000032543-in W-0546010000032544-in W-0546010000032545-in W-0546010000032546-in W-0546010000032547-in W-0546010000032548-in W-0546010000032549-in W-0546010000032550-in W-0546010000032551-in W-0546010000032552-in W-0546010000032553-in W-0546010000032554-in W-0546010000032555-in W-0546010000032556-in W-0546010000032557-in W-0546010000032558-in W-0546010000032559-in W-0546010000032560-in W-0546010000032561-in W-0546010000032562-in W-0546010000032563-in W-0546010000032564-in W-0546010000032565-in W-0546010000032566-in W-0546010000032567-in W-0546010000032568-in W-0546010000032569-in W-0546010000032570-in W-0546010000032571-in W-0546010000032572-in W-0546010000032573-in W-0546010000032574-in W-0546010000032575-in W-0546010000032576-in W-0546010000032577-in W-0546010000032578-in W-0546010000032579-in W-0546010000032580-in W-0546010000032581-in W-0546010000032582-in W-0546010000032583-in W-0546010000032584-in W-0546010000032585-in W-0546010000032586-in W-0546010000032587-in W-0546010000032588-in W-0546010000032589-in W-0546010000032590-in W-0546010000032591-in W-0546010000032592-in W-0546010000032593-in W-0546010000032594-in W-0546010000032595-in W-0546010000032596-in W-0546010000032597-in W-0546010000032598-in W-0546010000032599-in W-0546010000032600-in W-0546010000032601-in W-0546010000032602-in W-0546010000032603-in W-0546010000032604-in W-0546010000032605-in W-0546010000032606-in W-0546010000032607-in W-0546010000032608-in W-0546010000032609-in W-0546010000032610-in W-0546010000036308-in W-0546010000036309-in W-0546010000036310-in W-0546010000036311-in W-0546010000036312-in W-0546010000036313-in W-0546010000036314-in W-0546010000036315-in W-0546010000036316-in W-0546010000036317-in W-0546010000036318-in W-0546010000036319-in W-0546010000036320-in W-0546010000036321-in W-0546010000036322-in W-0546010000036323-in W-0546010000036324-in W-0546010000036325-in W-0546010000036326-in W-0546010000036327-in W-0546010000036328-in W-0546010000036329-in W-0546010000036330-in W-0546010000036331-in W-0546010000036332-in W-0546010000036333-in W-0546010000036334-in W-0546010000036335-in W-0546010000036336-in W-0546010000036337-in W-0546010000036338-in W-0546010000036339-in W-0546010000036340-in W-0546010000036341-in W-0546010000036342-in W-0546010000036343-in W-0546010000036344-in W-0546010000036345-in W-0546010000036346-in W-0546010000036347-in W-0546010000036348-in W-0546010000036349-in W-0546010000036350-in W-0546010000065028-in W-0546010000065029-in W-0546010000065030-in W-0546010000065031-in W-0546010000065032-in W-0546010000065033-in W-0546010000065034-in W-0546010000065036-in W-0546010000065037-in W-0546010000065038-in W-0546010000065039-in W-0546010000065040-in W-0546010000065041-in W-0546010000065042-in W-0546010000065043-in W-0546010000065044-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032375" name="Milanenhorst 15" originalIdInSource="BAG:0546010000032375" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174614" lon="4.508716"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032375-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032375-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032376" name="Milanenhorst 16" originalIdInSource="BAG:0546010000032376" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174603" lon="4.508584"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032376-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032376-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032377" name="Milanenhorst 17" originalIdInSource="BAG:0546010000032377" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174592" lon="4.508448"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032377-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032377-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032400" name="Milanenhorst 40" originalIdInSource="BAG:0546010000032400" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174606" lon="4.508774"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032400-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032400-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032401" name="Milanenhorst 41" originalIdInSource="BAG:0546010000032401" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174597" lon="4.508649"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032401-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032401-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032402" name="Milanenhorst 42" originalIdInSource="BAG:0546010000032402" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174587" lon="4.508527"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032402-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032402-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032403" name="Milanenhorst 43" originalIdInSource="BAG:0546010000032403" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174578" lon="4.508403"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032403-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032403-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032404" name="Milanenhorst 44" originalIdInSource="BAG:0546010000032404" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174568" lon="4.508278"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032404-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032404-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032405" name="Milanenhorst 45" originalIdInSource="BAG:0546010000032405" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174559" lon="4.508154"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032405-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032405-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032406" name="Milanenhorst 46" originalIdInSource="BAG:0546010000032406" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174504" lon="4.507948"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032406-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032406-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032407" name="Milanenhorst 47" originalIdInSource="BAG:0546010000032407" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174419" lon="4.507966"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032407-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032407-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032408" name="Milanenhorst 48" originalIdInSource="BAG:0546010000032408" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174332" lon="4.508117"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032408-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032408-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032409" name="Milanenhorst 49" originalIdInSource="BAG:0546010000032409" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174254" lon="4.508134"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032409-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032409-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032411" name="Milanenhorst 50" originalIdInSource="BAG:0546010000032411" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174174" lon="4.508149"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032411-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032411-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032428" name="Milanenhorst 100" originalIdInSource="BAG:0546010000032428" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174585" lon="4.508781"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032428-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032428-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032429" name="Milanenhorst 101" originalIdInSource="BAG:0546010000032429" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174576" lon="4.508656"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032429-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032429-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032430" name="Milanenhorst 102" originalIdInSource="BAG:0546010000032430" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174566" lon="4.508534"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032430-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032430-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032431" name="Milanenhorst 103" originalIdInSource="BAG:0546010000032431" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174557" lon="4.50841"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032431-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032431-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032432" name="Milanenhorst 104" originalIdInSource="BAG:0546010000032432" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174547" lon="4.508286"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032432-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032432-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032433" name="Milanenhorst 105" originalIdInSource="BAG:0546010000032433" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174537" lon="4.508162"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032433-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032433-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032434" name="Milanenhorst 106" originalIdInSource="BAG:0546010000032434" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174509" lon="4.507983"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032434-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032434-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032435" name="Milanenhorst 107" originalIdInSource="BAG:0546010000032435" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174424" lon="4.508001"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032435-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032435-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032436" name="Milanenhorst 108" originalIdInSource="BAG:0546010000032436" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174325" lon="4.508065"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032436-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032436-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032437" name="Milanenhorst 109" originalIdInSource="BAG:0546010000032437" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174247" lon="4.508081"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032437-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032437-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032438" name="Milanenhorst 110" originalIdInSource="BAG:0546010000032438" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174168" lon="4.508096"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032438-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032438-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032451" name="Milanenhorst 130" originalIdInSource="BAG:0546010000032451" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174575" lon="4.508785"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032451-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032451-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032452" name="Milanenhorst 131" originalIdInSource="BAG:0546010000032452" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174565" lon="4.508659"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032452-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032452-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032453" name="Milanenhorst 132" originalIdInSource="BAG:0546010000032453" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174556" lon="4.508537"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032453-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032453-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032454" name="Milanenhorst 133" originalIdInSource="BAG:0546010000032454" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174546" lon="4.508413"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032454-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032454-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032455" name="Milanenhorst 134" originalIdInSource="BAG:0546010000032455" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174536" lon="4.508289"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032455-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032455-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032456" name="Milanenhorst 135" originalIdInSource="BAG:0546010000032456" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174527" lon="4.508165"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032456-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032456-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032457" name="Milanenhorst 136" originalIdInSource="BAG:0546010000032457" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174511" lon="4.508"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032457-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032457-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032462" name="Milanenhorst 151" originalIdInSource="BAG:0546010000032462" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.17456" lon="4.508731"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032462-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032462-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032463" name="Milanenhorst 152" originalIdInSource="BAG:0546010000032463" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174549" lon="4.508594"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032463-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032463-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032464" name="Milanenhorst 153" originalIdInSource="BAG:0546010000032464" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174538" lon="4.508454"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032464-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032464-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032465" name="Milanenhorst 154" originalIdInSource="BAG:0546010000032465" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174527" lon="4.508314"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032465-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032465-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032466" name="Milanenhorst 155" originalIdInSource="BAG:0546010000032466" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174517" lon="4.508175"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032466-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032466-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032467" name="Milanenhorst 156" originalIdInSource="BAG:0546010000032467" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174513" lon="4.508018"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032467-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032467-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032471" name="Milanenhorst 70" originalIdInSource="BAG:0546010000032471" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174596" lon="4.508776"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032471-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032471-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032472" name="Milanenhorst 71" originalIdInSource="BAG:0546010000032472" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174586" lon="4.508651"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032472-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032472-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032473" name="Milanenhorst 72" originalIdInSource="BAG:0546010000032473" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174577" lon="4.508529"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032473-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032473-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032474" name="Milanenhorst 73" originalIdInSource="BAG:0546010000032474" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174567" lon="4.508405"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032474-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032474-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032475" name="Milanenhorst 74" originalIdInSource="BAG:0546010000032475" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174557" lon="4.508281"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032475-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032475-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032476" name="Milanenhorst 75" originalIdInSource="BAG:0546010000032476" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174548" lon="4.508156"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032476-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032476-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032477" name="Milanenhorst 76" originalIdInSource="BAG:0546010000032477" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174506" lon="4.507966"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032477-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032477-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032478" name="Milanenhorst 77" originalIdInSource="BAG:0546010000032478" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.17442" lon="4.507984"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032478-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032478-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032479" name="Milanenhorst 78" originalIdInSource="BAG:0546010000032479" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.17433" lon="4.508091"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032479-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032479-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032480" name="Milanenhorst 79" originalIdInSource="BAG:0546010000032480" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174252" lon="4.508108"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032480-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032480-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032481" name="Milanenhorst 80" originalIdInSource="BAG:0546010000032481" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174172" lon="4.508123"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032481-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032481-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032534" name="Valkenhorst 1" originalIdInSource="BAG:0546010000032534" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174385" lon="4.507212"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032534-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032534-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032535" name="Valkenhorst 10" originalIdInSource="BAG:0546010000032535" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175209" lon="4.50699"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032535-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032535-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032536" name="Valkenhorst 11" originalIdInSource="BAG:0546010000032536" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175229" lon="4.50686"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032536-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032536-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032537" name="Valkenhorst 12" originalIdInSource="BAG:0546010000032537" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175248" lon="4.506731"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032537-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032537-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032538" name="Valkenhorst 13" originalIdInSource="BAG:0546010000032538" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175266" lon="4.506602"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032538-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032538-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032539" name="Valkenhorst 14" originalIdInSource="BAG:0546010000032539" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175286" lon="4.506473"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032539-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032539-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032540" name="Valkenhorst 2" originalIdInSource="BAG:0546010000032540" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174443" lon="4.507235"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032540-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032540-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032541" name="Valkenhorst 21" originalIdInSource="BAG:0546010000032541" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175014" lon="4.507465"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032541-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032541-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032542" name="Valkenhorst 22" originalIdInSource="BAG:0546010000032542" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174938" lon="4.507436"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032542-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032542-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032543" name="Valkenhorst 23" originalIdInSource="BAG:0546010000032543" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174862" lon="4.507408"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032543-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032543-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032544" name="Valkenhorst 24" originalIdInSource="BAG:0546010000032544" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174785" lon="4.507379"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032544-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032544-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032545" name="Valkenhorst 25" originalIdInSource="BAG:0546010000032545" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174708" lon="4.507351"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032545-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032545-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032546" name="Valkenhorst 26" originalIdInSource="BAG:0546010000032546" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174632" lon="4.507322"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032546-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032546-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032547" name="Valkenhorst 27" originalIdInSource="BAG:0546010000032547" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174555" lon="4.507294"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032547-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032547-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032548" name="Valkenhorst 28" originalIdInSource="BAG:0546010000032548" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174479" lon="4.507265"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032548-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032548-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032549" name="Valkenhorst 29" originalIdInSource="BAG:0546010000032549" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174402" lon="4.507236"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032549-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032549-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032550" name="Valkenhorst 3" originalIdInSource="BAG:0546010000032550" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174502" lon="4.507257"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032550-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032550-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032551" name="Valkenhorst 30" originalIdInSource="BAG:0546010000032551" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175125" lon="4.507505"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032551-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032551-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032552" name="Valkenhorst 31" originalIdInSource="BAG:0546010000032552" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175144" lon="4.507375"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032552-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032552-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032553" name="Valkenhorst 32" originalIdInSource="BAG:0546010000032553" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175162" lon="4.507247"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032553-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032553-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032554" name="Valkenhorst 33" originalIdInSource="BAG:0546010000032554" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175181" lon="4.507117"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032554-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032554-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032555" name="Valkenhorst 34" originalIdInSource="BAG:0546010000032555" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.1752" lon="4.506988"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032555-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032555-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032556" name="Valkenhorst 35" originalIdInSource="BAG:0546010000032556" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175219" lon="4.506858"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032556-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032556-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032557" name="Valkenhorst 36" originalIdInSource="BAG:0546010000032557" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175238" lon="4.506728"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032557-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032557-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032558" name="Valkenhorst 37" originalIdInSource="BAG:0546010000032558" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175256" lon="4.506599"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032558-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032558-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032559" name="Valkenhorst 38" originalIdInSource="BAG:0546010000032559" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175275" lon="4.506469"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032559-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032559-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032560" name="Valkenhorst 4" originalIdInSource="BAG:0546010000032560" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174659" lon="4.507315"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032560-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032560-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032561" name="Valkenhorst 41" originalIdInSource="BAG:0546010000032561" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175009" lon="4.507491"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032561-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032561-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032562" name="Valkenhorst 42" originalIdInSource="BAG:0546010000032562" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174934" lon="4.507463"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032562-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032562-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032563" name="Valkenhorst 43" originalIdInSource="BAG:0546010000032563" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174857" lon="4.507434"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032563-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032563-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032564" name="Valkenhorst 44" originalIdInSource="BAG:0546010000032564" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174781" lon="4.507406"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032564-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032564-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032565" name="Valkenhorst 45" originalIdInSource="BAG:0546010000032565" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174704" lon="4.507377"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032565-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032565-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032566" name="Valkenhorst 46" originalIdInSource="BAG:0546010000032566" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174628" lon="4.507349"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032566-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032566-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032567" name="Valkenhorst 47" originalIdInSource="BAG:0546010000032567" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174551" lon="4.50732"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032567-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032567-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032568" name="Valkenhorst 48" originalIdInSource="BAG:0546010000032568" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174474" lon="4.507292"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032568-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032568-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032569" name="Valkenhorst 49" originalIdInSource="BAG:0546010000032569" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174398" lon="4.507263"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032569-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032569-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032570" name="Valkenhorst 9" originalIdInSource="BAG:0546010000032570" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175192" lon="4.507116"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032570-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032570-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032571" name="Valkenhorst 50" originalIdInSource="BAG:0546010000032571" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175114" lon="4.507501"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032571-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032571-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032572" name="Valkenhorst 51" originalIdInSource="BAG:0546010000032572" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175133" lon="4.507371"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032572-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032572-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032573" name="Valkenhorst 52" originalIdInSource="BAG:0546010000032573" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175152" lon="4.507243"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032573-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032573-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032574" name="Valkenhorst 53" originalIdInSource="BAG:0546010000032574" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175171" lon="4.507113"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032574-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032574-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032575" name="Valkenhorst 54" originalIdInSource="BAG:0546010000032575" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.17519" lon="4.506984"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032575-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032575-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032576" name="Valkenhorst 55" originalIdInSource="BAG:0546010000032576" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175208" lon="4.506854"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032576-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032576-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032577" name="Valkenhorst 56" originalIdInSource="BAG:0546010000032577" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175227" lon="4.506724"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032577-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032577-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032578" name="Valkenhorst 57" originalIdInSource="BAG:0546010000032578" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175246" lon="4.506595"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032578-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032578-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032579" name="Valkenhorst 58" originalIdInSource="BAG:0546010000032579" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175265" lon="4.506465"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032579-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032579-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032580" name="Valkenhorst 61" originalIdInSource="BAG:0546010000032580" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175004" lon="4.507518"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032580-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032580-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032581" name="Valkenhorst 62" originalIdInSource="BAG:0546010000032581" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174929" lon="4.50749"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032581-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032581-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032582" name="Valkenhorst 63" originalIdInSource="BAG:0546010000032582" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174852" lon="4.507461"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032582-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032582-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032583" name="Valkenhorst 64" originalIdInSource="BAG:0546010000032583" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174776" lon="4.507432"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032583-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032583-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032584" name="Valkenhorst 65" originalIdInSource="BAG:0546010000032584" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174699" lon="4.507404"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032584-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032584-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032585" name="Valkenhorst 66" originalIdInSource="BAG:0546010000032585" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174622" lon="4.507375"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032585-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032585-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032586" name="Valkenhorst 67" originalIdInSource="BAG:0546010000032586" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174546" lon="4.507347"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032586-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032586-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032587" name="Valkenhorst 68" originalIdInSource="BAG:0546010000032587" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174469" lon="4.507318"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032587-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032587-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032588" name="Valkenhorst 69" originalIdInSource="BAG:0546010000032588" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174392" lon="4.507289"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032588-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032588-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032589" name="Valkenhorst 70" originalIdInSource="BAG:0546010000032589" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175104" lon="4.507497"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032589-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032589-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032590" name="Valkenhorst 71" originalIdInSource="BAG:0546010000032590" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175123" lon="4.507367"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032590-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032590-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032591" name="Valkenhorst 72" originalIdInSource="BAG:0546010000032591" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175141" lon="4.507239"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032591-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032591-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032592" name="Valkenhorst 73" originalIdInSource="BAG:0546010000032592" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.17516" lon="4.507109"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032592-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032592-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032593" name="Valkenhorst 74" originalIdInSource="BAG:0546010000032593" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175179" lon="4.50698"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032593-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032593-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032594" name="Valkenhorst 75" originalIdInSource="BAG:0546010000032594" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175198" lon="4.50685"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032594-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032594-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032595" name="Valkenhorst 76" originalIdInSource="BAG:0546010000032595" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175217" lon="4.50672"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032595-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032595-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032596" name="Valkenhorst 77" originalIdInSource="BAG:0546010000032596" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175235" lon="4.506591"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032596-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032596-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032597" name="Valkenhorst 78" originalIdInSource="BAG:0546010000032597" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175254" lon="4.506461"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032597-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032597-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032598" name="Valkenhorst 81" originalIdInSource="BAG:0546010000032598" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174767" lon="4.507457"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032598-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032598-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032599" name="Valkenhorst 82" originalIdInSource="BAG:0546010000032599" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174693" lon="4.507428"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032599-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032599-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032600" name="Valkenhorst 83" originalIdInSource="BAG:0546010000032600" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174616" lon="4.507397"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032600-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032600-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032601" name="Valkenhorst 84" originalIdInSource="BAG:0546010000032601" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174539" lon="4.507369"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032601-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032601-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032602" name="Valkenhorst 85" originalIdInSource="BAG:0546010000032602" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174463" lon="4.50734"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032602-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032602-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032603" name="Valkenhorst 90" originalIdInSource="BAG:0546010000032603" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175093" lon="4.507493"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032603-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032603-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032604" name="Valkenhorst 91" originalIdInSource="BAG:0546010000032604" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175112" lon="4.507363"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032604-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032604-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032605" name="Valkenhorst 92" originalIdInSource="BAG:0546010000032605" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175131" lon="4.507235"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032605-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032605-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032606" name="Valkenhorst 93" originalIdInSource="BAG:0546010000032606" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.17515" lon="4.507105"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032606-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032606-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032607" name="Valkenhorst 94" originalIdInSource="BAG:0546010000032607" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175169" lon="4.506976"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032607-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032607-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032608" name="Valkenhorst 95" originalIdInSource="BAG:0546010000032608" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175187" lon="4.506846"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032608-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032608-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032609" name="Valkenhorst 96" originalIdInSource="BAG:0546010000032609" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175206" lon="4.506716"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032609-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032609-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032610" name="Valkenhorst 97" originalIdInSource="BAG:0546010000032610" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175225" lon="4.506587"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032610-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032610-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036308" name="Smellekenhorst 1" originalIdInSource="BAG:0546010000036308" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174257" lon="4.506758"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036308-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036308-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036309" name="Smellekenhorst 10" originalIdInSource="BAG:0546010000036309" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174712" lon="4.506653"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036309-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036309-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036310" name="Smellekenhorst 11" originalIdInSource="BAG:0546010000036310" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174712" lon="4.506653"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036310-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036310-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036311" name="Smellekenhorst 12" originalIdInSource="BAG:0546010000036311" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174712" lon="4.506653"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036311-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036311-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036312" name="Smellekenhorst 13" originalIdInSource="BAG:0546010000036312" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174712" lon="4.506653"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036312-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036312-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036313" name="Smellekenhorst 14" originalIdInSource="BAG:0546010000036313" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174712" lon="4.506653"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036313-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036313-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036314" name="Smellekenhorst 15" originalIdInSource="BAG:0546010000036314" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174712" lon="4.506653"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036314-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036314-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036315" name="Smellekenhorst 2" originalIdInSource="BAG:0546010000036315" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174324" lon="4.506743"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036315-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036315-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036316" name="Smellekenhorst 3" originalIdInSource="BAG:0546010000036316" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174375" lon="4.506733"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036316-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036316-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036317" name="Smellekenhorst 4" originalIdInSource="BAG:0546010000036317" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174414" lon="4.506725"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036317-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036317-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036318" name="Smellekenhorst 5" originalIdInSource="BAG:0546010000036318" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174453" lon="4.506716"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036318-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036318-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036319" name="Smellekenhorst 6" originalIdInSource="BAG:0546010000036319" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174492" lon="4.506708"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036319-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036319-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036320" name="Smellekenhorst 7" originalIdInSource="BAG:0546010000036320" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174531" lon="4.5067"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036320-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036320-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036321" name="Smellekenhorst 8" originalIdInSource="BAG:0546010000036321" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174571" lon="4.506692"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036321-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036321-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036322" name="Smellekenhorst 9" originalIdInSource="BAG:0546010000036322" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.17461" lon="4.506684"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036322-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036322-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036323" name="Smellekenhorst 16" originalIdInSource="BAG:0546010000036323" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174288" lon="4.506727"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036323-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036323-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036324" name="Smellekenhorst 17" originalIdInSource="BAG:0546010000036324" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174386" lon="4.506713"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036324-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036324-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036325" name="Smellekenhorst 18" originalIdInSource="BAG:0546010000036325" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174454" lon="4.506698"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036325-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036325-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036326" name="Smellekenhorst 19" originalIdInSource="BAG:0546010000036326" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174523" lon="4.506684"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036326-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036326-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036327" name="Smellekenhorst 20" originalIdInSource="BAG:0546010000036327" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174591" lon="4.50667"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036327-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036327-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036328" name="Smellekenhorst 21" originalIdInSource="BAG:0546010000036328" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174249" lon="4.506716"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036328-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036328-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036329" name="Smellekenhorst 22" originalIdInSource="BAG:0546010000036329" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174316" lon="4.506702"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036329-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036329-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036330" name="Smellekenhorst 23" originalIdInSource="BAG:0546010000036330" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174369" lon="4.506698"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036330-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036330-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036331" name="Smellekenhorst 24" originalIdInSource="BAG:0546010000036331" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174408" lon="4.50669"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036331-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036331-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036332" name="Smellekenhorst 25" originalIdInSource="BAG:0546010000036332" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174447" lon="4.506682"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036332-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036332-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036333" name="Smellekenhorst 26" originalIdInSource="BAG:0546010000036333" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174486" lon="4.506674"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036333-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036333-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036334" name="Smellekenhorst 27" originalIdInSource="BAG:0546010000036334" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174525" lon="4.506666"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036334-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036334-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036335" name="Smellekenhorst 28" originalIdInSource="BAG:0546010000036335" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174564" lon="4.506658"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036335-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036335-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036336" name="Smellekenhorst 29" originalIdInSource="BAG:0546010000036336" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174603" lon="4.506649"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036336-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036336-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036337" name="Smellekenhorst 30" originalIdInSource="BAG:0546010000036337" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174712" lon="4.506653"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036337-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036337-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036338" name="Smellekenhorst 31" originalIdInSource="BAG:0546010000036338" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174749" lon="4.506645"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036338-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036338-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036339" name="Smellekenhorst 32" originalIdInSource="BAG:0546010000036339" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174784" lon="4.506638"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036339-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036339-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036340" name="Smellekenhorst 33" originalIdInSource="BAG:0546010000036340" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174821" lon="4.50663"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036340-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036340-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036341" name="Smellekenhorst 34" originalIdInSource="BAG:0546010000036341" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174857" lon="4.506622"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036341-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036341-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036342" name="Smellekenhorst 35" originalIdInSource="BAG:0546010000036342" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174894" lon="4.506615"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036342-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036342-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036343" name="Smellekenhorst 37" originalIdInSource="BAG:0546010000036343" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.17419" lon="4.506692"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036343-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036343-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036344" name="Smellekenhorst 38" originalIdInSource="BAG:0546010000036344" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174195" lon="4.506749"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036344-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036344-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036345" name="Smellekenhorst 39" originalIdInSource="BAG:0546010000036345" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174172" lon="4.506695"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036345-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036345-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036346" name="Smellekenhorst 40" originalIdInSource="BAG:0546010000036346" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174177" lon="4.506752"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036346-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036346-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036347" name="Smellekenhorst 41" originalIdInSource="BAG:0546010000036347" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174154" lon="4.506698"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036347-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036347-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036348" name="Smellekenhorst 42" originalIdInSource="BAG:0546010000036348" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174159" lon="4.506755"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036348-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036348-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036349" name="Smellekenhorst 43" originalIdInSource="BAG:0546010000036349" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174137" lon="4.506702"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036349-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036349-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036350" name="Smellekenhorst 44" originalIdInSource="BAG:0546010000036350" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174141" lon="4.50676"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036350-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036350-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065028" name="Valkenhof 1B" originalIdInSource="BAG:0546010000065028" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175026" lon="4.50817"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065028-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065028-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065029" name="Valkenhof 1C" originalIdInSource="BAG:0546010000065029" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175114" lon="4.508217"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065029-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065029-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065030" name="Valkenhof 1D" originalIdInSource="BAG:0546010000065030" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.17517" lon="4.508375"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065030-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065030-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065031" name="Valkenhof 1E" originalIdInSource="BAG:0546010000065031" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175155" lon="4.508448"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065031-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065031-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065032" name="Valkenhof 1F" originalIdInSource="BAG:0546010000065032" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175131" lon="4.508559"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065032-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065032-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065033" name="Valkenhof 1G" originalIdInSource="BAG:0546010000065033" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175115" lon="4.508633"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065033-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065033-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065034" name="Valkenhof 1H" originalIdInSource="BAG:0546010000065034" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174959" lon="4.508192"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065034-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065034-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065036" name="Valkenhof 1L" originalIdInSource="BAG:0546010000065036" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175065" lon="4.508245"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065036-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065036-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065037" name="Valkenhof 1K" originalIdInSource="BAG:0546010000065037" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175059" lon="4.508277"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065037-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065037-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065038" name="Valkenhof 1M" originalIdInSource="BAG:0546010000065038" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175148" lon="4.508365"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065038-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065038-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065039" name="Valkenhof 1N" originalIdInSource="BAG:0546010000065039" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175128" lon="4.508434"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065039-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065039-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065040" name="Valkenhof 1P" originalIdInSource="BAG:0546010000065040" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.17511" lon="4.508553"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065040-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065040-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065041" name="Valkenhof 1R" originalIdInSource="BAG:0546010000065041" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175093" lon="4.508622"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065041-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065041-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065042" name="Valkenhof 1S" originalIdInSource="BAG:0546010000065042" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.174953" lon="4.508232"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065042-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065042-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065043" name="Valkenhof 1T" originalIdInSource="BAG:0546010000065043" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175008" lon="4.508265"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065043-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065043-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065044" name="Valkenhof 1V" originalIdInSource="BAG:0546010000065044" power="848.65">
          <geometry xsi:type="esdl:Point" lat="52.175102" lon="4.508424"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065044-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065044-p" multiplier="848.65" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S14-MS" name="S14 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17390936" lon="4.50951416"/>
          <port xsi:type="esdl:InPort" id="S14-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K14-uit"/>
          <port xsi:type="esdl:OutPort" id="S14-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-in K15-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S14" name="Slaaghwijk S14" description="Liander: capaciteit 250, gemeten piek 143 kW; 112 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002852-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17390936" lon="4.50951416"/>
          <port xsi:type="esdl:InPort" id="S14-in" name="InPort" carrier="elektriciteit" connectedTo="S14-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S14-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S14-LS" name="S14 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17390936" lon="4.50951416"/>
          <port xsi:type="esdl:InPort" id="S14-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S14-uit"/>
          <port xsi:type="esdl:OutPort" id="S14-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000008480-in W-0546010000032371-in W-0546010000032372-in W-0546010000032373-in W-0546010000032374-in W-0546010000032379-in W-0546010000032380-in W-0546010000032381-in W-0546010000032382-in W-0546010000032383-in W-0546010000032384-in W-0546010000032385-in W-0546010000032386-in W-0546010000032387-in W-0546010000032388-in W-0546010000032389-in W-0546010000032390-in W-0546010000032391-in W-0546010000032392-in W-0546010000032393-in W-0546010000032394-in W-0546010000032395-in W-0546010000032396-in W-0546010000032397-in W-0546010000032398-in W-0546010000032399-in W-0546010000032410-in W-0546010000032412-in W-0546010000032413-in W-0546010000032414-in W-0546010000032415-in W-0546010000032416-in W-0546010000032417-in W-0546010000032418-in W-0546010000032419-in W-0546010000032420-in W-0546010000032421-in W-0546010000032422-in W-0546010000032423-in W-0546010000032424-in W-0546010000032425-in W-0546010000032426-in W-0546010000032427-in W-0546010000032439-in W-0546010000032440-in W-0546010000032441-in W-0546010000032442-in W-0546010000032443-in W-0546010000032444-in W-0546010000032445-in W-0546010000032446-in W-0546010000032447-in W-0546010000032448-in W-0546010000032449-in W-0546010000032450-in W-0546010000032458-in W-0546010000032459-in W-0546010000032460-in W-0546010000032461-in W-0546010000032468-in W-0546010000032469-in W-0546010000032470-in W-0546010000032482-in W-0546010000032483-in W-0546010000032484-in W-0546010000032485-in W-0546010000032486-in W-0546010000032487-in W-0546010000032488-in W-0546010000032489-in W-0546010000032490-in W-0546010000032491-in W-0546010000032492-in W-0546010000032493-in W-0546010000032494-in W-0546010000032495-in W-0546010000032496-in W-0546010000032497-in W-0546010000032498-in W-0546010000032499-in W-0546010000032500-in W-0546010000032501-in W-0546010000032502-in W-0546010000032503-in W-0546010000032504-in W-0546010000032505-in W-0546010000032506-in W-0546010000032507-in W-0546010000032508-in W-0546010000032509-in W-0546010000032510-in W-0546010000032511-in W-0546010000032512-in W-0546010000032513-in W-0546010000032514-in W-0546010000032515-in W-0546010000032516-in W-0546010000032517-in W-0546010000032518-in W-0546010000032520-in W-0546010000032521-in W-0546010000032522-in W-0546010000032523-in W-0546010000032524-in W-0546010000032525-in W-0546010000032526-in W-0546010000032527-in W-0546010000032528-in W-0546010000032529-in W-0546010000032530-in W-0546010000055989-in W-0546010000055990-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000008480" name="Milanenhorst 20" originalIdInSource="BAG:0546010000008480" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173278" lon="4.509363"/>
          <port xsi:type="esdl:InPort" id="W-0546010000008480-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000008480-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032371" name="Milanenhorst 1" originalIdInSource="BAG:0546010000032371" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173301" lon="4.509366"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032371-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032371-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032372" name="Milanenhorst 10" originalIdInSource="BAG:0546010000032372" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174343" lon="4.509289"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032372-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032372-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032373" name="Milanenhorst 11" originalIdInSource="BAG:0546010000032373" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174434" lon="4.509266"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032373-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032373-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032374" name="Milanenhorst 14" originalIdInSource="BAG:0546010000032374" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174624" lon="4.508844"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032374-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032374-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032379" name="Milanenhorst 2" originalIdInSource="BAG:0546010000032379" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173386" lon="4.509387"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032379-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032379-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032380" name="Milanenhorst 21" originalIdInSource="BAG:0546010000032380" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173302" lon="4.509396"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032380-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032380-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032381" name="Milanenhorst 22" originalIdInSource="BAG:0546010000032381" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173387" lon="4.509417"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032381-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032381-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032382" name="Milanenhorst 23" originalIdInSource="BAG:0546010000032382" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.17347" lon="4.509437"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032382-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032382-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032383" name="Milanenhorst 24" originalIdInSource="BAG:0546010000032383" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173554" lon="4.509458"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032383-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032383-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032384" name="Milanenhorst 25" originalIdInSource="BAG:0546010000032384" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.17363" lon="4.509461"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032384-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032384-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032385" name="Milanenhorst 26" originalIdInSource="BAG:0546010000032385" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173698" lon="4.509432"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032385-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032385-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032386" name="Milanenhorst 27" originalIdInSource="BAG:0546010000032386" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173803" lon="4.50941"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032386-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032386-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032387" name="Milanenhorst 28" originalIdInSource="BAG:0546010000032387" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173892" lon="4.509399"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032387-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032387-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032388" name="Milanenhorst 29" originalIdInSource="BAG:0546010000032388" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173966" lon="4.509369"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032388-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032388-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032389" name="Milanenhorst 3" originalIdInSource="BAG:0546010000032389" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173469" lon="4.509408"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032389-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032389-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032390" name="Milanenhorst 30" originalIdInSource="BAG:0546010000032390" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174038" lon="4.509353"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032390-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032390-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032391" name="Milanenhorst 31" originalIdInSource="BAG:0546010000032391" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174111" lon="4.509338"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032391-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032391-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032392" name="Milanenhorst 32" originalIdInSource="BAG:0546010000032392" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174189" lon="4.509351"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032392-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032392-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032393" name="Milanenhorst 33" originalIdInSource="BAG:0546010000032393" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174268" lon="4.509334"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032393-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032393-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032394" name="Milanenhorst 34" originalIdInSource="BAG:0546010000032394" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174347" lon="4.509317"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032394-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032394-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032395" name="Milanenhorst 35" originalIdInSource="BAG:0546010000032395" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174437" lon="4.509284"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032395-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032395-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032396" name="Milanenhorst 36" originalIdInSource="BAG:0546010000032396" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174517" lon="4.509254"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032396-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032396-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032397" name="Milanenhorst 37" originalIdInSource="BAG:0546010000032397" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174634" lon="4.50909"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032397-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032397-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032398" name="Milanenhorst 39" originalIdInSource="BAG:0546010000032398" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174616" lon="4.508899"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032398-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032398-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032399" name="Milanenhorst 4" originalIdInSource="BAG:0546010000032399" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173553" lon="4.509428"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032399-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032399-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032410" name="Milanenhorst 5" originalIdInSource="BAG:0546010000032410" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173624" lon="4.509433"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032410-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032410-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032412" name="Milanenhorst 51" originalIdInSource="BAG:0546010000032412" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173299" lon="4.509425"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032412-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032412-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032413" name="Milanenhorst 52" originalIdInSource="BAG:0546010000032413" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173384" lon="4.509446"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032413-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032413-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032414" name="Milanenhorst 53" originalIdInSource="BAG:0546010000032414" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173467" lon="4.509466"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032414-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032414-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032415" name="Milanenhorst 54" originalIdInSource="BAG:0546010000032415" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173551" lon="4.509487"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032415-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032415-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032416" name="Milanenhorst 55" originalIdInSource="BAG:0546010000032416" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173632" lon="4.50949"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032416-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032416-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032417" name="Milanenhorst 56" originalIdInSource="BAG:0546010000032417" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173701" lon="4.509461"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032417-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032417-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032418" name="Milanenhorst 57" originalIdInSource="BAG:0546010000032418" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173805" lon="4.509439"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032418-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032418-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032419" name="Milanenhorst 58" originalIdInSource="BAG:0546010000032419" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173895" lon="4.509428"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032419-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032419-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032420" name="Milanenhorst 59" originalIdInSource="BAG:0546010000032420" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173968" lon="4.509398"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032420-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032420-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032421" name="Milanenhorst 60" originalIdInSource="BAG:0546010000032421" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174041" lon="4.509382"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032421-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032421-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032422" name="Milanenhorst 61" originalIdInSource="BAG:0546010000032422" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174113" lon="4.509367"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032422-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032422-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032423" name="Milanenhorst 62" originalIdInSource="BAG:0546010000032423" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174192" lon="4.50938"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032423-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032423-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032424" name="Milanenhorst 63" originalIdInSource="BAG:0546010000032424" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.17427" lon="4.509363"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032424-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032424-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032425" name="Milanenhorst 64" originalIdInSource="BAG:0546010000032425" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174349" lon="4.509346"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032425-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032425-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032426" name="Milanenhorst 8" originalIdInSource="BAG:0546010000032426" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174184" lon="4.509322"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032426-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032426-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032427" name="Milanenhorst 9" originalIdInSource="BAG:0546010000032427" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174262" lon="4.509306"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032427-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032427-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032439" name="Milanenhorst 118" originalIdInSource="BAG:0546010000032439" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.1739" lon="4.509485"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032439-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032439-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032440" name="Milanenhorst 119" originalIdInSource="BAG:0546010000032440" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173974" lon="4.509455"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032440-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032440-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032441" name="Milanenhorst 120" originalIdInSource="BAG:0546010000032441" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174048" lon="4.50944"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032441-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032441-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032442" name="Milanenhorst 121" originalIdInSource="BAG:0546010000032442" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.17412" lon="4.509424"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032442-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032442-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032443" name="Milanenhorst 122" originalIdInSource="BAG:0546010000032443" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174199" lon="4.509437"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032443-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032443-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032444" name="Milanenhorst 123" originalIdInSource="BAG:0546010000032444" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174277" lon="4.509421"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032444-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032444-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032445" name="Milanenhorst 124" originalIdInSource="BAG:0546010000032445" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174356" lon="4.509404"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032445-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032445-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032446" name="Milanenhorst 125" originalIdInSource="BAG:0546010000032446" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174444" lon="4.509349"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032446-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032446-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032447" name="Milanenhorst 126" originalIdInSource="BAG:0546010000032447" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174526" lon="4.509318"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032447-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032447-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032448" name="Milanenhorst 127" originalIdInSource="BAG:0546010000032448" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174602" lon="4.5091"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032448-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032448-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032449" name="Milanenhorst 128" originalIdInSource="BAG:0546010000032449" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174595" lon="4.509039"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032449-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032449-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032450" name="Milanenhorst 129" originalIdInSource="BAG:0546010000032450" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174584" lon="4.50891"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032450-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032450-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032458" name="Milanenhorst 147" originalIdInSource="BAG:0546010000032458" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174527" lon="4.509342"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032458-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032458-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032459" name="Milanenhorst 148" originalIdInSource="BAG:0546010000032459" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174588" lon="4.509103"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032459-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032459-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032460" name="Milanenhorst 149" originalIdInSource="BAG:0546010000032460" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174584" lon="4.509041"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032460-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032460-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032461" name="Milanenhorst 150" originalIdInSource="BAG:0546010000032461" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174571" lon="4.508872"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032461-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032461-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032468" name="Milanenhorst 67" originalIdInSource="BAG:0546010000032468" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174623" lon="4.509092"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032468-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032468-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032469" name="Milanenhorst 68" originalIdInSource="BAG:0546010000032469" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174616" lon="4.50903"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032469-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032469-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032470" name="Milanenhorst 69" originalIdInSource="BAG:0546010000032470" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174605" lon="4.508901"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032470-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032470-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032482" name="Milanenhorst 81" originalIdInSource="BAG:0546010000032482" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173297" lon="4.509453"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032482-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032482-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032483" name="Milanenhorst 82" originalIdInSource="BAG:0546010000032483" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173381" lon="4.509474"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032483-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032483-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032484" name="Milanenhorst 83" originalIdInSource="BAG:0546010000032484" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173465" lon="4.509495"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032484-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032484-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032485" name="Milanenhorst 84" originalIdInSource="BAG:0546010000032485" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173548" lon="4.509516"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032485-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032485-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032486" name="Milanenhorst 85" originalIdInSource="BAG:0546010000032486" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173635" lon="4.509519"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032486-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032486-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032487" name="Milanenhorst 86" originalIdInSource="BAG:0546010000032487" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173703" lon="4.50949"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032487-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032487-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032488" name="Milanenhorst 87" originalIdInSource="BAG:0546010000032488" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173807" lon="4.509468"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032488-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032488-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032489" name="Milanenhorst 88" originalIdInSource="BAG:0546010000032489" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173897" lon="4.509457"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032489-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032489-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032490" name="Milanenhorst 89" originalIdInSource="BAG:0546010000032490" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.17397" lon="4.509427"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032490-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032490-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032491" name="Milanenhorst 90" originalIdInSource="BAG:0546010000032491" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174043" lon="4.509411"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032491-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032491-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032492" name="Milanenhorst 91" originalIdInSource="BAG:0546010000032492" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174116" lon="4.509396"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032492-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032492-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032493" name="Milanenhorst 92" originalIdInSource="BAG:0546010000032493" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174194" lon="4.509409"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032493-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032493-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032494" name="Milanenhorst 93" originalIdInSource="BAG:0546010000032494" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174273" lon="4.509392"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032494-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032494-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032495" name="Milanenhorst 94" originalIdInSource="BAG:0546010000032495" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174351" lon="4.509375"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032495-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032495-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032496" name="Milanenhorst 95" originalIdInSource="BAG:0546010000032496" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.17444" lon="4.509326"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032496-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032496-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032497" name="Milanenhorst 96" originalIdInSource="BAG:0546010000032497" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174521" lon="4.509296"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032497-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032497-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032498" name="Milanenhorst 97" originalIdInSource="BAG:0546010000032498" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174613" lon="4.509094"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032498-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032498-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032499" name="Milanenhorst 98" originalIdInSource="BAG:0546010000032499" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174605" lon="4.509033"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032499-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032499-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032500" name="Milanenhorst 99" originalIdInSource="BAG:0546010000032500" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174595" lon="4.508904"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032500-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032500-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032501" name="Milanenhorst 161" originalIdInSource="BAG:0546010000032501" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173335" lon="4.509085"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032501-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032501-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032502" name="Milanenhorst 162" originalIdInSource="BAG:0546010000032502" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173335" lon="4.509085"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032502-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032502-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032503" name="Milanenhorst 163" originalIdInSource="BAG:0546010000032503" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173335" lon="4.509085"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032503-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032503-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032504" name="Milanenhorst 164" originalIdInSource="BAG:0546010000032504" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173335" lon="4.509085"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032504-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032504-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032505" name="Milanenhorst 165" originalIdInSource="BAG:0546010000032505" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173335" lon="4.509085"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032505-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032505-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032506" name="Milanenhorst 166" originalIdInSource="BAG:0546010000032506" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173335" lon="4.509085"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032506-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032506-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032507" name="Milanenhorst 167" originalIdInSource="BAG:0546010000032507" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173335" lon="4.509085"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032507-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032507-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032508" name="Milanenhorst 168" originalIdInSource="BAG:0546010000032508" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173335" lon="4.509085"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032508-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032508-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032509" name="Milanenhorst 169" originalIdInSource="BAG:0546010000032509" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173329" lon="4.509015"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032509-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032509-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032510" name="Milanenhorst 170" originalIdInSource="BAG:0546010000032510" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173323" lon="4.50894"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032510-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032510-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032511" name="Milanenhorst 171" originalIdInSource="BAG:0546010000032511" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173318" lon="4.508869"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032511-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032511-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032512" name="Milanenhorst 172" originalIdInSource="BAG:0546010000032512" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173312" lon="4.508801"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032512-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032512-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032513" name="Milanenhorst 173" originalIdInSource="BAG:0546010000032513" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173307" lon="4.508729"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032513-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032513-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032514" name="Milanenhorst 174" originalIdInSource="BAG:0546010000032514" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173301" lon="4.508661"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032514-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032514-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032515" name="Milanenhorst 175" originalIdInSource="BAG:0546010000032515" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173293" lon="4.508558"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032515-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032515-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032516" name="Milanenhorst 176" originalIdInSource="BAG:0546010000032516" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173288" lon="4.508486"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032516-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032516-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032517" name="Milanenhorst 177" originalIdInSource="BAG:0546010000032517" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173282" lon="4.508414"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032517-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032517-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032518" name="Milanenhorst 178" originalIdInSource="BAG:0546010000032518" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173277" lon="4.508348"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032518-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032518-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032520" name="Milanenhorst 180" originalIdInSource="BAG:0546010000032520" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173317" lon="4.509087"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032520-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032520-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032521" name="Milanenhorst 181" originalIdInSource="BAG:0546010000032521" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173311" lon="4.509015"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032521-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032521-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032522" name="Milanenhorst 182" originalIdInSource="BAG:0546010000032522" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173306" lon="4.508945"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032522-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032522-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032523" name="Milanenhorst 183" originalIdInSource="BAG:0546010000032523" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.1733" lon="4.508874"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032523-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032523-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032524" name="Milanenhorst 184" originalIdInSource="BAG:0546010000032524" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173294" lon="4.508804"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032524-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032524-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032525" name="Milanenhorst 185" originalIdInSource="BAG:0546010000032525" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173289" lon="4.508733"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032525-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032525-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032526" name="Milanenhorst 186" originalIdInSource="BAG:0546010000032526" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173284" lon="4.508666"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032526-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032526-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032527" name="Milanenhorst 187" originalIdInSource="BAG:0546010000032527" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173275" lon="4.508561"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032527-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032527-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032528" name="Milanenhorst 188" originalIdInSource="BAG:0546010000032528" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173269" lon="4.508491"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032528-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032528-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032529" name="Milanenhorst 189" originalIdInSource="BAG:0546010000032529" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173263" lon="4.508417"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032529-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032529-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000032530" name="Milanenhorst 190" originalIdInSource="BAG:0546010000032530" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.173258" lon="4.508353"/>
          <port xsi:type="esdl:InPort" id="W-0546010000032530-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000032530-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055989" name="Milanenhorst 65" originalIdInSource="BAG:0546010000055989" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174438" lon="4.509306"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055989-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055989-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055990" name="Milanenhorst 66" originalIdInSource="BAG:0546010000055990" power="1276.79">
          <geometry xsi:type="esdl:Point" lat="52.174519" lon="4.509276"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055990-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055990-p" multiplier="1276.79" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S15-MS" name="S15 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17272553" lon="4.508934341"/>
          <port xsi:type="esdl:InPort" id="S15-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K15-uit"/>
          <port xsi:type="esdl:OutPort" id="S15-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S15-in K16-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S15" name="Slaaghwijk S15" description="Liander: capaciteit 250, gemeten piek 108 kW; 96 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002851-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17272553" lon="4.508934341"/>
          <port xsi:type="esdl:InPort" id="S15-in" name="InPort" carrier="elektriciteit" connectedTo="S15-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S15-uit" name="OutPort" carrier="elektriciteit" connectedTo="S15-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S15-LS" name="S15 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17272553" lon="4.508934341"/>
          <port xsi:type="esdl:InPort" id="S15-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S15-uit"/>
          <port xsi:type="esdl:OutPort" id="S15-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000006776-in W-0546010000031655-in W-0546010000031656-in W-0546010000031657-in W-0546010000031658-in W-0546010000031659-in W-0546010000031671-in W-0546010000031672-in W-0546010000031673-in W-0546010000031674-in W-0546010000031675-in W-0546010000031676-in W-0546010000031677-in W-0546010000031678-in W-0546010000031679-in W-0546010000031680-in W-0546010000031682-in W-0546010000031683-in W-0546010000031684-in W-0546010000031685-in W-0546010000031696-in W-0546010000031698-in W-0546010000031699-in W-0546010000031700-in W-0546010000031701-in W-0546010000031707-in W-0546010000031710-in W-0546010000031711-in W-0546010000031712-in W-0546010000031713-in W-0546010000031714-in W-0546010000031717-in W-0546010000031718-in W-0546010000031719-in W-0546010000031720-in W-0546010000031721-in W-0546010000031722-in W-0546010000031723-in W-0546010000031724-in W-0546010000031725-in W-0546010000031726-in W-0546010000031727-in W-0546010000031728-in W-0546010000031729-in W-0546010000031730-in W-0546010000031731-in W-0546010000031732-in W-0546010000031733-in W-0546010000031734-in W-0546010000031744-in W-0546010000031746-in W-0546010000031747-in W-0546010000031748-in W-0546010000031749-in W-0546010000031750-in W-0546010000031751-in W-0546010000031752-in W-0546010000031753-in W-0546010000062119-in W-0546010000062120-in W-0546010000062121-in W-0546010000062122-in W-0546010000062123-in W-0546010000062124-in W-0546010000062125-in W-0546010000062126-in W-0546010000062127-in W-0546010000062128-in W-0546010000062129-in W-0546010000062130-in W-0546010000062131-in W-0546010000062132-in W-0546010000062133-in W-0546010000062134-in W-0546010000062135-in W-0546010000062136-in W-0546010000062137-in W-0546010000062138-in W-0546010000062139-in W-0546010000062140-in W-0546010000062141-in W-0546010000062142-in W-0546010000062143-in W-0546010000062144-in W-0546010000062145-in W-0546010000062146-in W-0546010000062147-in W-0546010000062148-in W-0546010000062149-in W-0546010000062150-in W-0546010000062151-in W-0546010000062152-in W-0546010000062153-in W-0546010000062154-in W-0546010000062155-in W-0546010000062156-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000006776" name="Kiekendiefhorst 16" originalIdInSource="BAG:0546010000006776" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172753" lon="4.508035"/>
          <port xsi:type="esdl:InPort" id="W-0546010000006776-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000006776-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031655" name="Kiekendiefhorst 12" originalIdInSource="BAG:0546010000031655" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172737" lon="4.508578"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031655-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031655-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031656" name="Kiekendiefhorst 13" originalIdInSource="BAG:0546010000031656" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172741" lon="4.508442"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031656-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031656-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031657" name="Kiekendiefhorst 14" originalIdInSource="BAG:0546010000031657" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172745" lon="4.508306"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031657-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031657-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031658" name="Kiekendiefhorst 15" originalIdInSource="BAG:0546010000031658" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172749" lon="4.508171"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031658-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031658-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031659" name="Kiekendiefhorst 17" originalIdInSource="BAG:0546010000031659" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172757" lon="4.507899"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031659-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031659-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031671" name="Kiekendiefhorst 30" originalIdInSource="BAG:0546010000031671" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172669" lon="4.509494"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031671-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031671-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031672" name="Kiekendiefhorst 31" originalIdInSource="BAG:0546010000031672" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172697" lon="4.509483"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031672-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031672-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031673" name="Kiekendiefhorst 32" originalIdInSource="BAG:0546010000031673" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172701" lon="4.509356"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031673-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031673-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031674" name="Kiekendiefhorst 33" originalIdInSource="BAG:0546010000031674" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172704" lon="4.509227"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031674-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031674-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031675" name="Kiekendiefhorst 34" originalIdInSource="BAG:0546010000031675" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172708" lon="4.509098"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031675-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031675-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031676" name="Kiekendiefhorst 35" originalIdInSource="BAG:0546010000031676" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172712" lon="4.508969"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031676-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031676-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031677" name="Kiekendiefhorst 36" originalIdInSource="BAG:0546010000031677" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172719" lon="4.508817"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031677-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031677-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031678" name="Kiekendiefhorst 37" originalIdInSource="BAG:0546010000031678" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172724" lon="4.508712"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031678-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031678-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031679" name="Kiekendiefhorst 38" originalIdInSource="BAG:0546010000031679" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172719" lon="4.508578"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031679-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031679-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031680" name="Kiekendiefhorst 39" originalIdInSource="BAG:0546010000031680" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172723" lon="4.508443"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031680-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031680-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031682" name="Kiekendiefhorst 40" originalIdInSource="BAG:0546010000031682" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172727" lon="4.508306"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031682-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031682-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031683" name="Kiekendiefhorst 41" originalIdInSource="BAG:0546010000031683" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172731" lon="4.508169"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031683-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031683-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031684" name="Kiekendiefhorst 42" originalIdInSource="BAG:0546010000031684" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172735" lon="4.508035"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031684-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031684-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031685" name="Kiekendiefhorst 43" originalIdInSource="BAG:0546010000031685" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172739" lon="4.5079"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031685-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031685-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031696" name="Kiekendiefhorst 60" originalIdInSource="BAG:0546010000031696" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172668" lon="4.509523"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031696-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031696-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031698" name="Kiekendiefhorst 100" originalIdInSource="BAG:0546010000031698" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172691" lon="4.508306"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031698-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031698-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031699" name="Kiekendiefhorst 101" originalIdInSource="BAG:0546010000031699" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172695" lon="4.508169"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031699-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031699-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031700" name="Kiekendiefhorst 102" originalIdInSource="BAG:0546010000031700" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172699" lon="4.508036"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031700-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031700-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031701" name="Kiekendiefhorst 103" originalIdInSource="BAG:0546010000031701" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172703" lon="4.5079"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031701-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031701-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031707" name="Kiekendiefhorst 120" originalIdInSource="BAG:0546010000031707" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172669" lon="4.509582"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031707-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031707-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031710" name="Kiekendiefhorst 123" originalIdInSource="BAG:0546010000031710" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.17265" lon="4.509226"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031710-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031710-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031711" name="Kiekendiefhorst 124" originalIdInSource="BAG:0546010000031711" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172654" lon="4.509098"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031711-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031711-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031712" name="Kiekendiefhorst 125" originalIdInSource="BAG:0546010000031712" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172658" lon="4.508969"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031712-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031712-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031713" name="Kiekendiefhorst 126" originalIdInSource="BAG:0546010000031713" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172665" lon="4.508817"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031713-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031713-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031714" name="Kiekendiefhorst 127" originalIdInSource="BAG:0546010000031714" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.17267" lon="4.508712"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031714-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031714-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031717" name="Kiekendiefhorst 133" originalIdInSource="BAG:0546010000031717" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172634" lon="4.509226"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031717-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031717-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031718" name="Kiekendiefhorst 134" originalIdInSource="BAG:0546010000031718" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172639" lon="4.509095"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031718-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031718-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031719" name="Kiekendiefhorst 135" originalIdInSource="BAG:0546010000031719" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172643" lon="4.508969"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031719-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031719-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031720" name="Kiekendiefhorst 136" originalIdInSource="BAG:0546010000031720" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172647" lon="4.508816"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031720-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031720-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031721" name="Kiekendiefhorst 137" originalIdInSource="BAG:0546010000031721" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172652" lon="4.508707"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031721-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031721-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031722" name="Kiekendiefhorst 61" originalIdInSource="BAG:0546010000031722" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172679" lon="4.509481"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031722-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031722-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031723" name="Kiekendiefhorst 62" originalIdInSource="BAG:0546010000031723" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172683" lon="4.509354"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031723-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031723-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031724" name="Kiekendiefhorst 63" originalIdInSource="BAG:0546010000031724" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172687" lon="4.509225"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031724-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031724-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031725" name="Kiekendiefhorst 64" originalIdInSource="BAG:0546010000031725" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.17269" lon="4.509096"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031725-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031725-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031726" name="Kiekendiefhorst 65" originalIdInSource="BAG:0546010000031726" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172694" lon="4.508968"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031726-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031726-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031727" name="Kiekendiefhorst 66" originalIdInSource="BAG:0546010000031727" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172701" lon="4.508816"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031727-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031727-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031728" name="Kiekendiefhorst 67" originalIdInSource="BAG:0546010000031728" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172706" lon="4.508711"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031728-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031728-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031729" name="Kiekendiefhorst 68" originalIdInSource="BAG:0546010000031729" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172701" lon="4.508577"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031729-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031729-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031730" name="Kiekendiefhorst 69" originalIdInSource="BAG:0546010000031730" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172705" lon="4.508441"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031730-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031730-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031731" name="Kiekendiefhorst 70" originalIdInSource="BAG:0546010000031731" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172709" lon="4.508305"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031731-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031731-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031732" name="Kiekendiefhorst 71" originalIdInSource="BAG:0546010000031732" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172713" lon="4.508168"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031732-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031732-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031733" name="Kiekendiefhorst 72" originalIdInSource="BAG:0546010000031733" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172717" lon="4.508034"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031733-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031733-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031734" name="Kiekendiefhorst 73" originalIdInSource="BAG:0546010000031734" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172721" lon="4.507898"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031734-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031734-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031744" name="Kiekendiefhorst 90" originalIdInSource="BAG:0546010000031744" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172667" lon="4.509553"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031744-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031744-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031746" name="Kiekendiefhorst 92" originalIdInSource="BAG:0546010000031746" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172665" lon="4.509353"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031746-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031746-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031747" name="Kiekendiefhorst 93" originalIdInSource="BAG:0546010000031747" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172669" lon="4.509224"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031747-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031747-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031748" name="Kiekendiefhorst 94" originalIdInSource="BAG:0546010000031748" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172672" lon="4.509095"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031748-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031748-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031749" name="Kiekendiefhorst 95" originalIdInSource="BAG:0546010000031749" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172676" lon="4.508966"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031749-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031749-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031750" name="Kiekendiefhorst 96" originalIdInSource="BAG:0546010000031750" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172683" lon="4.508814"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031750-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031750-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031751" name="Kiekendiefhorst 97" originalIdInSource="BAG:0546010000031751" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172688" lon="4.50871"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031751-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031751-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031752" name="Kiekendiefhorst 98" originalIdInSource="BAG:0546010000031752" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172683" lon="4.508576"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031752-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031752-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000031753" name="Kiekendiefhorst 99" originalIdInSource="BAG:0546010000031753" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172687" lon="4.50844"/>
          <port xsi:type="esdl:InPort" id="W-0546010000031753-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000031753-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062119" name="Ravenhorst 51" originalIdInSource="BAG:0546010000062119" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172181" lon="4.507793"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062119-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062119-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062120" name="Ravenhorst 49" originalIdInSource="BAG:0546010000062120" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172132" lon="4.507786"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062120-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062120-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062121" name="Ravenhorst 55" originalIdInSource="BAG:0546010000062121" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172266" lon="4.507803"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062121-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062121-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062122" name="Ravenhorst 53" originalIdInSource="BAG:0546010000062122" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172229" lon="4.507801"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062122-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062122-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062123" name="Ravenhorst 47" originalIdInSource="BAG:0546010000062123" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.17209" lon="4.50778"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062123-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062123-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062124" name="Ravenhorst 41" originalIdInSource="BAG:0546010000062124" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.171954" lon="4.507765"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062124-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062124-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062125" name="Ravenhorst 39" originalIdInSource="BAG:0546010000062125" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.171912" lon="4.507762"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062125-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062125-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062126" name="Ravenhorst 45" originalIdInSource="BAG:0546010000062126" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172051" lon="4.507775"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062126-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062126-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062127" name="Ravenhorst 43" originalIdInSource="BAG:0546010000062127" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172002" lon="4.507764"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062127-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062127-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062128" name="Ravenhorst 57" originalIdInSource="BAG:0546010000062128" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172311" lon="4.507809"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062128-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062128-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062129" name="Ravenhorst 71" originalIdInSource="BAG:0546010000062129" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172246" lon="4.50785"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062129-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062129-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062130" name="Ravenhorst 69" originalIdInSource="BAG:0546010000062130" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172159" lon="4.507845"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062130-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062130-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062131" name="Ravenhorst 75" originalIdInSource="BAG:0546010000062131" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172386" lon="4.507867"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062131-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062131-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062132" name="Ravenhorst 73" originalIdInSource="BAG:0546010000062132" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172316" lon="4.50786"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062132-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062132-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062133" name="Ravenhorst 67" originalIdInSource="BAG:0546010000062133" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172052" lon="4.507828"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062133-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062133-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062134" name="Ravenhorst 61" originalIdInSource="BAG:0546010000062134" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172397" lon="4.507815"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062134-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062134-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062135" name="Ravenhorst 59" originalIdInSource="BAG:0546010000062135" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172354" lon="4.507812"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062135-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062135-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062136" name="Ravenhorst 65" originalIdInSource="BAG:0546010000062136" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.171955" lon="4.507809"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062136-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062136-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062137" name="Ravenhorst 63" originalIdInSource="BAG:0546010000062137" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.171913" lon="4.507808"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062137-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062137-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062138" name="Ravenhorst 13" originalIdInSource="BAG:0546010000062138" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172402" lon="4.507736"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062138-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062138-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062139" name="Ravenhorst 11" originalIdInSource="BAG:0546010000062139" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172358" lon="4.507732"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062139-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062139-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062140" name="Ravenhorst 17" originalIdInSource="BAG:0546010000062140" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.171931" lon="4.507722"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062140-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062140-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062141" name="Ravenhorst 15" originalIdInSource="BAG:0546010000062141" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.171892" lon="4.507719"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062141-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062141-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062142" name="Ravenhorst 9" originalIdInSource="BAG:0546010000062142" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172312" lon="4.507729"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062142-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062142-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062143" name="Ravenhorst 3" originalIdInSource="BAG:0546010000062143" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172185" lon="4.507718"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062143-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062143-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062144" name="Ravenhorst 1" originalIdInSource="BAG:0546010000062144" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172131" lon="4.507712"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062144-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062144-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062145" name="Ravenhorst 7" originalIdInSource="BAG:0546010000062145" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.17227" lon="4.507722"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062145-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062145-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062146" name="Ravenhorst 5" originalIdInSource="BAG:0546010000062146" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172232" lon="4.507721"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062146-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062146-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062147" name="Ravenhorst 19" originalIdInSource="BAG:0546010000062147" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.171974" lon="4.507723"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062147-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062147-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062148" name="Ravenhorst 33" originalIdInSource="BAG:0546010000062148" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172312" lon="4.507765"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062148-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062148-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062149" name="Ravenhorst 31" originalIdInSource="BAG:0546010000062149" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.17227" lon="4.507759"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062149-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062149-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062150" name="Ravenhorst 37" originalIdInSource="BAG:0546010000062150" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172399" lon="4.507775"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062150-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062150-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062151" name="Ravenhorst 35" originalIdInSource="BAG:0546010000062151" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172356" lon="4.507768"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062151-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062151-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062152" name="Ravenhorst 29" originalIdInSource="BAG:0546010000062152" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.17223" lon="4.50776"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062152-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062152-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062153" name="Ravenhorst 23" originalIdInSource="BAG:0546010000062153" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172073" lon="4.507732"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062153-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062153-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062154" name="Ravenhorst 21" originalIdInSource="BAG:0546010000062154" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172026" lon="4.507729"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062154-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062154-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062155" name="Ravenhorst 27" originalIdInSource="BAG:0546010000062155" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.172183" lon="4.507752"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062155-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062155-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062156" name="Ravenhorst 25" originalIdInSource="BAG:0546010000062156" power="1125.0">
          <geometry xsi:type="esdl:Point" lat="52.17213" lon="4.507745"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062156-in" name="InPort" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062156-p" multiplier="1125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S16-MS" name="S16 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17215566" lon="4.510632536"/>
          <port xsi:type="esdl:InPort" id="S16-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K16-uit"/>
          <port xsi:type="esdl:OutPort" id="S16-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S16-in K17-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S16" name="Slaaghwijk S16" description="Liander: capaciteit 250, gemeten piek 151 kW; 114 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002864-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17215566" lon="4.510632536"/>
          <port xsi:type="esdl:InPort" id="S16-in" name="InPort" carrier="elektriciteit" connectedTo="S16-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S16-uit" name="OutPort" carrier="elektriciteit" connectedTo="S16-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S16-LS" name="S16 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17215566" lon="4.510632536"/>
          <port xsi:type="esdl:InPort" id="S16-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S16-uit"/>
          <port xsi:type="esdl:OutPort" id="S16-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000035853-in W-0546010000035854-in W-0546010000035855-in W-0546010000035856-in W-0546010000035857-in W-0546010000035858-in W-0546010000035859-in W-0546010000035860-in W-0546010000035861-in W-0546010000035862-in W-0546010000035863-in W-0546010000035864-in W-0546010000035865-in W-0546010000035866-in W-0546010000035867-in W-0546010000035868-in W-0546010000035869-in W-0546010000035870-in W-0546010000035871-in W-0546010000035872-in W-0546010000035873-in W-0546010000035874-in W-0546010000035875-in W-0546010000035876-in W-0546010000035877-in W-0546010000035878-in W-0546010000035879-in W-0546010000035880-in W-0546010000035881-in W-0546010000035882-in W-0546010000035883-in W-0546010000035884-in W-0546010000035885-in W-0546010000035886-in W-0546010000035887-in W-0546010000035888-in W-0546010000035889-in W-0546010000035890-in W-0546010000035891-in W-0546010000035892-in W-0546010000035893-in W-0546010000035894-in W-0546010000035895-in W-0546010000035896-in W-0546010000035897-in W-0546010000035898-in W-0546010000035899-in W-0546010000035900-in W-0546010000035901-in W-0546010000035902-in W-0546010000035903-in W-0546010000035904-in W-0546010000035905-in W-0546010000035906-in W-0546010000035907-in W-0546010000035908-in W-0546010000035909-in W-0546010000035910-in W-0546010000035911-in W-0546010000035912-in W-0546010000035913-in W-0546010000035914-in W-0546010000035915-in W-0546010000035916-in W-0546010000035917-in W-0546010000035918-in W-0546010000035919-in W-0546010000035920-in W-0546010000035921-in W-0546010000035922-in W-0546010000035923-in W-0546010000035924-in W-0546010000035925-in W-0546010000035926-in W-0546010000035927-in W-0546010000035928-in W-0546010000035929-in W-0546010000035930-in W-0546010000035931-in W-0546010000035932-in W-0546010000035933-in W-0546010000035934-in W-0546010000035935-in W-0546010000035936-in W-0546010000035937-in W-0546010000035938-in W-0546010000035939-in W-0546010000035940-in W-0546010000035941-in W-0546010000035942-in W-0546010000035943-in W-0546010000035944-in W-0546010000035945-in W-0546010000035946-in W-0546010000035947-in W-0546010000035948-in W-0546010000035949-in W-0546010000035950-in W-0546010000035951-in W-0546010000035952-in W-0546010000035953-in W-0546010000035954-in W-0546010000035955-in W-0546010000035956-in W-0546010000035957-in W-0546010000035958-in W-0546010000035959-in W-0546010000035960-in W-0546010000035961-in W-0546010000035962-in W-0546010000035963-in W-0546010000035964-in W-0546010000035965-in W-0546010000035966-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035853" name="Merendonk 1" originalIdInSource="BAG:0546010000035853" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171721" lon="4.510834"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035853-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035853-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035854" name="Merendonk 11" originalIdInSource="BAG:0546010000035854" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171737" lon="4.510811"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035854-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035854-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035855" name="Merendonk 12" originalIdInSource="BAG:0546010000035855" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171814" lon="4.510777"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035855-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035855-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035856" name="Merendonk 13" originalIdInSource="BAG:0546010000035856" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171868" lon="4.510768"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035856-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035856-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035857" name="Merendonk 14" originalIdInSource="BAG:0546010000035857" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171943" lon="4.510733"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035857-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035857-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035858" name="Merendonk 15" originalIdInSource="BAG:0546010000035858" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172019" lon="4.510698"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035858-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035858-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035859" name="Merendonk 16" originalIdInSource="BAG:0546010000035859" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172095" lon="4.510663"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035859-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035859-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035860" name="Merendonk 17" originalIdInSource="BAG:0546010000035860" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172205" lon="4.510613"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035860-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035860-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035861" name="Merendonk 18" originalIdInSource="BAG:0546010000035861" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172254" lon="4.510591"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035861-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035861-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035862" name="Merendonk 19" originalIdInSource="BAG:0546010000035862" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172347" lon="4.51063"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035862-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035862-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035863" name="Merendonk 2" originalIdInSource="BAG:0546010000035863" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171795" lon="4.5108"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035863-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035863-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035864" name="Merendonk 20" originalIdInSource="BAG:0546010000035864" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172437" lon="4.510667"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035864-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035864-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035865" name="Merendonk 21" originalIdInSource="BAG:0546010000035865" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172533" lon="4.510706"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035865-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035865-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035866" name="Merendonk 22" originalIdInSource="BAG:0546010000035866" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172624" lon="4.510729"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035866-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035866-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035867" name="Merendonk 23" originalIdInSource="BAG:0546010000035867" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172714" lon="4.510782"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035867-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035867-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035868" name="Merendonk 24" originalIdInSource="BAG:0546010000035868" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172806" lon="4.51082"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035868-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035868-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035869" name="Merendonk 31" originalIdInSource="BAG:0546010000035869" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171712" lon="4.510808"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035869-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035869-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035870" name="Merendonk 32" originalIdInSource="BAG:0546010000035870" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171785" lon="4.510774"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035870-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035870-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035871" name="Merendonk 33" originalIdInSource="BAG:0546010000035871" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171886" lon="4.510743"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035871-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035871-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035872" name="Merendonk 34" originalIdInSource="BAG:0546010000035872" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171962" lon="4.510708"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035872-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035872-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035873" name="Merendonk 35" originalIdInSource="BAG:0546010000035873" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172037" lon="4.510675"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035873-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035873-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035874" name="Merendonk 36" originalIdInSource="BAG:0546010000035874" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172109" lon="4.510642"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035874-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035874-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035875" name="Merendonk 37" originalIdInSource="BAG:0546010000035875" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172183" lon="4.510607"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035875-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035875-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035876" name="Merendonk 38" originalIdInSource="BAG:0546010000035876" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172276" lon="4.510586"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035876-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035876-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035877" name="Merendonk 39" originalIdInSource="BAG:0546010000035877" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.17237" lon="4.510624"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035877-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035877-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035878" name="Merendonk 40" originalIdInSource="BAG:0546010000035878" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172461" lon="4.510662"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035878-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035878-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035879" name="Merendonk 41" originalIdInSource="BAG:0546010000035879" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172555" lon="4.5107"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035879-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035879-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035880" name="Merendonk 42" originalIdInSource="BAG:0546010000035880" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172648" lon="4.510723"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035880-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035880-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035881" name="Merendonk 43" originalIdInSource="BAG:0546010000035881" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172737" lon="4.510776"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035881-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035881-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035882" name="Merendonk 44" originalIdInSource="BAG:0546010000035882" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172829" lon="4.510814"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035882-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035882-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035883" name="Merendonk 51" originalIdInSource="BAG:0546010000035883" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171731" lon="4.510784"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035883-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035883-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035884" name="Merendonk 52" originalIdInSource="BAG:0546010000035884" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171808" lon="4.510749"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035884-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035884-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035885" name="Merendonk 53" originalIdInSource="BAG:0546010000035885" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171861" lon="4.510741"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035885-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035885-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035886" name="Merendonk 54" originalIdInSource="BAG:0546010000035886" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171937" lon="4.510705"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035886-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035886-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035887" name="Merendonk 55" originalIdInSource="BAG:0546010000035887" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172013" lon="4.51067"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035887-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035887-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035888" name="Merendonk 56" originalIdInSource="BAG:0546010000035888" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172088" lon="4.510636"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035888-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035888-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035889" name="Merendonk 57" originalIdInSource="BAG:0546010000035889" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172201" lon="4.510584"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035889-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035889-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035890" name="Merendonk 58" originalIdInSource="BAG:0546010000035890" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172258" lon="4.510562"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035890-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035890-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035891" name="Merendonk 59" originalIdInSource="BAG:0546010000035891" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172351" lon="4.510601"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035891-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035891-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035892" name="Merendonk 60" originalIdInSource="BAG:0546010000035892" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172442" lon="4.510639"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035892-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035892-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035893" name="Merendonk 61" originalIdInSource="BAG:0546010000035893" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172538" lon="4.510678"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035893-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035893-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035894" name="Merendonk 62" originalIdInSource="BAG:0546010000035894" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.17263" lon="4.510701"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035894-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035894-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035895" name="Merendonk 63" originalIdInSource="BAG:0546010000035895" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.17272" lon="4.510754"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035895-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035895-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035896" name="Merendonk 64" originalIdInSource="BAG:0546010000035896" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172811" lon="4.510792"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035896-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035896-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035897" name="Merendonk 71" originalIdInSource="BAG:0546010000035897" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171707" lon="4.510779"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035897-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035897-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035898" name="Merendonk 72" originalIdInSource="BAG:0546010000035898" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.17178" lon="4.510747"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035898-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035898-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035899" name="Merendonk 73" originalIdInSource="BAG:0546010000035899" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171883" lon="4.510715"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035899-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035899-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035900" name="Merendonk 74" originalIdInSource="BAG:0546010000035900" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171957" lon="4.510681"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035900-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035900-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035901" name="Merendonk 75" originalIdInSource="BAG:0546010000035901" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172033" lon="4.510646"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035901-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035901-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035902" name="Merendonk 76" originalIdInSource="BAG:0546010000035902" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172104" lon="4.510613"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035902-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035902-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035903" name="Merendonk 77" originalIdInSource="BAG:0546010000035903" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172178" lon="4.51058"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035903-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035903-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035904" name="Merendonk 78" originalIdInSource="BAG:0546010000035904" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172281" lon="4.510557"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035904-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035904-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035905" name="Merendonk 79" originalIdInSource="BAG:0546010000035905" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172375" lon="4.510596"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035905-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035905-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035906" name="Merendonk 80" originalIdInSource="BAG:0546010000035906" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172466" lon="4.510634"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035906-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035906-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035907" name="Merendonk 81" originalIdInSource="BAG:0546010000035907" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172559" lon="4.510673"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035907-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035907-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035908" name="Merendonk 82" originalIdInSource="BAG:0546010000035908" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172653" lon="4.510696"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035908-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035908-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035909" name="Merendonk 83" originalIdInSource="BAG:0546010000035909" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172742" lon="4.510749"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035909-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035909-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035910" name="Merendonk 84" originalIdInSource="BAG:0546010000035910" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172834" lon="4.510786"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035910-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035910-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035911" name="Merendonk 100" originalIdInSource="BAG:0546010000035911" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172443" lon="4.510609"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035911-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035911-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035912" name="Merendonk 101" originalIdInSource="BAG:0546010000035912" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172539" lon="4.510649"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035912-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035912-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035913" name="Merendonk 102" originalIdInSource="BAG:0546010000035913" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.17263" lon="4.510671"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035913-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035913-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035914" name="Merendonk 103" originalIdInSource="BAG:0546010000035914" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172719" lon="4.510724"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035914-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035914-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035915" name="Merendonk 104" originalIdInSource="BAG:0546010000035915" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.17281" lon="4.510761"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035915-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035915-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035916" name="Merendonk 91" originalIdInSource="BAG:0546010000035916" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171727" lon="4.510756"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035916-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035916-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035917" name="Merendonk 92" originalIdInSource="BAG:0546010000035917" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171802" lon="4.510721"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035917-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035917-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035918" name="Merendonk 93" originalIdInSource="BAG:0546010000035918" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171856" lon="4.510711"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035918-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035918-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035919" name="Merendonk 94" originalIdInSource="BAG:0546010000035919" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171932" lon="4.510676"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035919-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035919-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035920" name="Merendonk 95" originalIdInSource="BAG:0546010000035920" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172006" lon="4.510643"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035920-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035920-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035921" name="Merendonk 96" originalIdInSource="BAG:0546010000035921" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172083" lon="4.510608"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035921-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035921-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035922" name="Merendonk 97" originalIdInSource="BAG:0546010000035922" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172197" lon="4.510555"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035922-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035922-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035923" name="Merendonk 98" originalIdInSource="BAG:0546010000035923" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172263" lon="4.510535"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035923-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035923-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035924" name="Merendonk 99" originalIdInSource="BAG:0546010000035924" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172355" lon="4.510572"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035924-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035924-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035925" name="Merendonk 111" originalIdInSource="BAG:0546010000035925" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171699" lon="4.510753"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035925-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035925-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035926" name="Merendonk 112" originalIdInSource="BAG:0546010000035926" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171772" lon="4.510719"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035926-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035926-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035927" name="Merendonk 113" originalIdInSource="BAG:0546010000035927" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171878" lon="4.510686"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035927-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035927-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035928" name="Merendonk 114" originalIdInSource="BAG:0546010000035928" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171953" lon="4.510652"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035928-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035928-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035929" name="Merendonk 115" originalIdInSource="BAG:0546010000035929" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172028" lon="4.510617"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035929-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035929-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035930" name="Merendonk 116" originalIdInSource="BAG:0546010000035930" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.1721" lon="4.510585"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035930-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035930-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035931" name="Merendonk 117" originalIdInSource="BAG:0546010000035931" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172169" lon="4.510553"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035931-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035931-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035932" name="Merendonk 118" originalIdInSource="BAG:0546010000035932" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172288" lon="4.510529"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035932-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035932-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035933" name="Merendonk 119" originalIdInSource="BAG:0546010000035933" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172379" lon="4.510567"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035933-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035933-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035934" name="Merendonk 120" originalIdInSource="BAG:0546010000035934" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.17247" lon="4.510606"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035934-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035934-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035935" name="Merendonk 121" originalIdInSource="BAG:0546010000035935" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172563" lon="4.510644"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035935-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035935-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035936" name="Merendonk 122" originalIdInSource="BAG:0546010000035936" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172657" lon="4.510667"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035936-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035936-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035937" name="Merendonk 123" originalIdInSource="BAG:0546010000035937" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172747" lon="4.51072"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035937-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035937-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035938" name="Merendonk 124" originalIdInSource="BAG:0546010000035938" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172839" lon="4.510759"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035938-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035938-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035939" name="Merendonk 131" originalIdInSource="BAG:0546010000035939" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171721" lon="4.510727"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035939-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035939-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035940" name="Merendonk 132" originalIdInSource="BAG:0546010000035940" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171795" lon="4.510694"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035940-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035940-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035941" name="Merendonk 133" originalIdInSource="BAG:0546010000035941" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171847" lon="4.510685"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035941-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035941-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035942" name="Merendonk 134" originalIdInSource="BAG:0546010000035942" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171923" lon="4.510651"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035942-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035942-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035943" name="Merendonk 135" originalIdInSource="BAG:0546010000035943" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171996" lon="4.510617"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035943-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035943-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035944" name="Merendonk 136" originalIdInSource="BAG:0546010000035944" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172076" lon="4.51058"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035944-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035944-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035945" name="Merendonk 137" originalIdInSource="BAG:0546010000035945" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172192" lon="4.510527"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035945-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035945-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035946" name="Merendonk 138" originalIdInSource="BAG:0546010000035946" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172261" lon="4.510504"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035946-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035946-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035947" name="Merendonk 139" originalIdInSource="BAG:0546010000035947" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172354" lon="4.510542"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035947-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035947-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035948" name="Merendonk 140" originalIdInSource="BAG:0546010000035948" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172446" lon="4.51058"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035948-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035948-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035949" name="Merendonk 141" originalIdInSource="BAG:0546010000035949" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172542" lon="4.51062"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035949-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035949-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035950" name="Merendonk 142" originalIdInSource="BAG:0546010000035950" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172633" lon="4.510642"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035950-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035950-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035951" name="Merendonk 143" originalIdInSource="BAG:0546010000035951" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172723" lon="4.510695"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035951-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035951-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035952" name="Merendonk 144" originalIdInSource="BAG:0546010000035952" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172815" lon="4.510733"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035952-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035952-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035953" name="Merendonk 151" originalIdInSource="BAG:0546010000035953" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171694" lon="4.510728"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035953-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035953-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035954" name="Merendonk 152" originalIdInSource="BAG:0546010000035954" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171765" lon="4.510693"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035954-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035954-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035955" name="Merendonk 153" originalIdInSource="BAG:0546010000035955" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171872" lon="4.510659"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035955-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035955-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035956" name="Merendonk 154" originalIdInSource="BAG:0546010000035956" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.171948" lon="4.510624"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035956-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035956-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035957" name="Merendonk 155" originalIdInSource="BAG:0546010000035957" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172022" lon="4.51059"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035957-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035957-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035958" name="Merendonk 156" originalIdInSource="BAG:0546010000035958" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172093" lon="4.510557"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035958-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035958-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035959" name="Merendonk 157" originalIdInSource="BAG:0546010000035959" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172162" lon="4.510526"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035959-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035959-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035960" name="Merendonk 158" originalIdInSource="BAG:0546010000035960" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172291" lon="4.510501"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035960-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035960-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035961" name="Merendonk 159" originalIdInSource="BAG:0546010000035961" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172383" lon="4.510539"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035961-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035961-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035962" name="Merendonk 160" originalIdInSource="BAG:0546010000035962" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172475" lon="4.510577"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035962-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035962-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035963" name="Merendonk 161" originalIdInSource="BAG:0546010000035963" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172569" lon="4.510615"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035963-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035963-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035964" name="Merendonk 162" originalIdInSource="BAG:0546010000035964" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172661" lon="4.510638"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035964-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035964-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035965" name="Merendonk 163" originalIdInSource="BAG:0546010000035965" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172753" lon="4.510692"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035965-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035965-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035966" name="Merendonk 164" originalIdInSource="BAG:0546010000035966" power="1324.56">
          <geometry xsi:type="esdl:Point" lat="52.172843" lon="4.510729"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035966-in" name="InPort" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035966-p" multiplier="1324.56" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S17-MS" name="S17 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17388014" lon="4.510569835"/>
          <port xsi:type="esdl:InPort" id="S17-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K17-uit"/>
          <port xsi:type="esdl:OutPort" id="S17-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S17-in K18-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S17" name="Slaaghwijk S17" description="Liander: capaciteit 250, gemeten piek 116 kW; 130 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002863-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17388014" lon="4.510569835"/>
          <port xsi:type="esdl:InPort" id="S17-in" name="InPort" carrier="elektriciteit" connectedTo="S17-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S17-uit" name="OutPort" carrier="elektriciteit" connectedTo="S17-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S17-LS" name="S17 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17388014" lon="4.510569835"/>
          <port xsi:type="esdl:InPort" id="S17-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S17-uit"/>
          <port xsi:type="esdl:OutPort" id="S17-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000035967-in W-0546010000035968-in W-0546010000035969-in W-0546010000035970-in W-0546010000035971-in W-0546010000035972-in W-0546010000035973-in W-0546010000035974-in W-0546010000035975-in W-0546010000035976-in W-0546010000035977-in W-0546010000035978-in W-0546010000035979-in W-0546010000035980-in W-0546010000035981-in W-0546010000035982-in W-0546010000035983-in W-0546010000035984-in W-0546010000035986-in W-0546010000035987-in W-0546010000035988-in W-0546010000035989-in W-0546010000035990-in W-0546010000035991-in W-0546010000035992-in W-0546010000035993-in W-0546010000035994-in W-0546010000035995-in W-0546010000035996-in W-0546010000035997-in W-0546010000035998-in W-0546010000035999-in W-0546010000036000-in W-0546010000036001-in W-0546010000036002-in W-0546010000036003-in W-0546010000036004-in W-0546010000036005-in W-0546010000036006-in W-0546010000036007-in W-0546010000036008-in W-0546010000036009-in W-0546010000036010-in W-0546010000036011-in W-0546010000036012-in W-0546010000036013-in W-0546010000036014-in W-0546010000036015-in W-0546010000036016-in W-0546010000036017-in W-0546010000036018-in W-0546010000036019-in W-0546010000036020-in W-0546010000036021-in W-0546010000036022-in W-0546010000036023-in W-0546010000036024-in W-0546010000036025-in W-0546010000036026-in W-0546010000036027-in W-0546010000036028-in W-0546010000036029-in W-0546010000036030-in W-0546010000036031-in W-0546010000036032-in W-0546010000036033-in W-0546010000036034-in W-0546010000036035-in W-0546010000036036-in W-0546010000036037-in W-0546010000036038-in W-0546010000036039-in W-0546010000036040-in W-0546010000036041-in W-0546010000036042-in W-0546010000036043-in W-0546010000036044-in W-0546010000036045-in W-0546010000036046-in W-0546010000036047-in W-0546010000036048-in W-0546010000036049-in W-0546010000036050-in W-0546010000036051-in W-0546010000036052-in W-0546010000036053-in W-0546010000036054-in W-0546010000036055-in W-0546010000036056-in W-0546010000036057-in W-0546010000036058-in W-0546010000036059-in W-0546010000036060-in W-0546010000036061-in W-0546010000036062-in W-0546010000036063-in W-0546010000036064-in W-0546010000036065-in W-0546010000036066-in W-0546010000036067-in W-0546010000036068-in W-0546010000036069-in W-0546010000036070-in W-0546010000036071-in W-0546010000036072-in W-0546010000036073-in W-0546010000036074-in W-0546010000036075-in W-0546010000036076-in W-0546010000036077-in W-0546010000036078-in W-0546010000036079-in W-0546010000036080-in W-0546010000036081-in W-0546010000036082-in W-0546010000036083-in W-0546010000036084-in W-0546010000036085-in W-0546010000054733-in W-0546010000054734-in W-0546010000054735-in W-0546010000054736-in W-0546010000054737-in W-0546010000054738-in W-0546010000054739-in W-0546010000054740-in W-0546010000054741-in W-0546010000054742-in W-0546010000054743-in W-0546010000054744-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035967" name="Zijldonk 1" originalIdInSource="BAG:0546010000035967" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173398" lon="4.51078"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035967-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035967-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035968" name="Zijldonk 11" originalIdInSource="BAG:0546010000035968" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173373" lon="4.510777"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035968-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035968-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035969" name="Zijldonk 12" originalIdInSource="BAG:0546010000035969" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173448" lon="4.510743"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035969-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035969-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035970" name="Zijldonk 13" originalIdInSource="BAG:0546010000035970" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173525" lon="4.510708"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035970-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035970-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035971" name="Zijldonk 14" originalIdInSource="BAG:0546010000035971" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.1736" lon="4.510674"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035971-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035971-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035972" name="Zijldonk 15" originalIdInSource="BAG:0546010000035972" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173677" lon="4.51064"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035972-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035972-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035973" name="Zijldonk 16" originalIdInSource="BAG:0546010000035973" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173751" lon="4.510606"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035973-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035973-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035974" name="Zijldonk 17" originalIdInSource="BAG:0546010000035974" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173827" lon="4.510571"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035974-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035974-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035975" name="Zijldonk 18" originalIdInSource="BAG:0546010000035975" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173924" lon="4.510516"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035975-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035975-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035976" name="Zijldonk 19" originalIdInSource="BAG:0546010000035976" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174074" lon="4.51041"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035976-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035976-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035977" name="Zijldonk 2" originalIdInSource="BAG:0546010000035977" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173547" lon="4.510712"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035977-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035977-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035978" name="Zijldonk 20" originalIdInSource="BAG:0546010000035978" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174167" lon="4.510449"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035978-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035978-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035979" name="Zijldonk 21" originalIdInSource="BAG:0546010000035979" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174258" lon="4.510487"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035979-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035979-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035980" name="Zijldonk 22" originalIdInSource="BAG:0546010000035980" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174352" lon="4.510525"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035980-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035980-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035981" name="Zijldonk 23" originalIdInSource="BAG:0546010000035981" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174438" lon="4.51056"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035981-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035981-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035982" name="Zijldonk 24" originalIdInSource="BAG:0546010000035982" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174515" lon="4.510592"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035982-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035982-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035983" name="Zijldonk 25" originalIdInSource="BAG:0546010000035983" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174593" lon="4.510624"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035983-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035983-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035984" name="Zijldonk 26" originalIdInSource="BAG:0546010000035984" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174672" lon="4.510657"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035984-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035984-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035986" name="Zijldonk 31" originalIdInSource="BAG:0546010000035986" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173391" lon="4.510754"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035986-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035986-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035987" name="Zijldonk 32" originalIdInSource="BAG:0546010000035987" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173466" lon="4.51072"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035987-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035987-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035988" name="Zijldonk 33" originalIdInSource="BAG:0546010000035988" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173541" lon="4.510685"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035988-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035988-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035989" name="Zijldonk 34" originalIdInSource="BAG:0546010000035989" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173617" lon="4.510651"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035989-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035989-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035990" name="Zijldonk 35" originalIdInSource="BAG:0546010000035990" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173692" lon="4.510617"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035990-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035990-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035991" name="Zijldonk 36" originalIdInSource="BAG:0546010000035991" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.17377" lon="4.510582"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035991-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035991-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035992" name="Zijldonk 37" originalIdInSource="BAG:0546010000035992" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173847" lon="4.510547"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035992-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035992-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035993" name="Zijldonk 38" originalIdInSource="BAG:0546010000035993" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173943" lon="4.510492"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035993-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035993-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035994" name="Zijldonk 39" originalIdInSource="BAG:0546010000035994" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174046" lon="4.510414"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035994-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035994-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035995" name="Zijldonk 40" originalIdInSource="BAG:0546010000035995" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174144" lon="4.510455"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035995-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035995-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035996" name="Zijldonk 41" originalIdInSource="BAG:0546010000035996" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174235" lon="4.510492"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035996-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035996-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035997" name="Zijldonk 42" originalIdInSource="BAG:0546010000035997" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174327" lon="4.51053"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035997-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035997-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035998" name="Zijldonk 43" originalIdInSource="BAG:0546010000035998" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174414" lon="4.510565"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035998-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035998-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000035999" name="Zijldonk 44" originalIdInSource="BAG:0546010000035999" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174495" lon="4.510599"/>
          <port xsi:type="esdl:InPort" id="W-0546010000035999-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000035999-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036000" name="Zijldonk 45" originalIdInSource="BAG:0546010000036000" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174574" lon="4.510631"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036000-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036000-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036001" name="Zijldonk 46" originalIdInSource="BAG:0546010000036001" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174653" lon="4.510664"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036001-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036001-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036002" name="Zijldonk 63" originalIdInSource="BAG:0546010000036002" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174433" lon="4.510588"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036002-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036002-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036003" name="Zijldonk 64" originalIdInSource="BAG:0546010000036003" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.17451" lon="4.51062"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036003-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036003-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036004" name="Zijldonk 65" originalIdInSource="BAG:0546010000036004" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174588" lon="4.510653"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036004-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036004-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036005" name="Zijldonk 66" originalIdInSource="BAG:0546010000036005" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174668" lon="4.510686"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036005-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036005-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036006" name="Zijldonk 71" originalIdInSource="BAG:0546010000036006" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173386" lon="4.510726"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036006-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036006-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036007" name="Zijldonk 72" originalIdInSource="BAG:0546010000036007" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173461" lon="4.510691"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036007-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036007-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036008" name="Zijldonk 73" originalIdInSource="BAG:0546010000036008" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173538" lon="4.510657"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036008-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036008-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036009" name="Zijldonk 74" originalIdInSource="BAG:0546010000036009" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173612" lon="4.510623"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036009-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036009-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036010" name="Zijldonk 75" originalIdInSource="BAG:0546010000036010" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173688" lon="4.510588"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036010-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036010-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036011" name="Zijldonk 76" originalIdInSource="BAG:0546010000036011" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173765" lon="4.510554"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036011-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036011-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036012" name="Zijldonk 77" originalIdInSource="BAG:0546010000036012" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173843" lon="4.510519"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036012-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036012-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036013" name="Zijldonk 78" originalIdInSource="BAG:0546010000036013" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173938" lon="4.510465"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036013-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036013-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036014" name="Zijldonk 79" originalIdInSource="BAG:0546010000036014" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174042" lon="4.510442"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036014-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036014-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036015" name="Zijldonk 80" originalIdInSource="BAG:0546010000036015" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174139" lon="4.510483"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036015-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036015-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036016" name="Zijldonk 81" originalIdInSource="BAG:0546010000036016" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174231" lon="4.510521"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036016-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036016-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036017" name="Zijldonk 82" originalIdInSource="BAG:0546010000036017" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174322" lon="4.510559"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036017-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036017-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036018" name="Zijldonk 83" originalIdInSource="BAG:0546010000036018" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174409" lon="4.510593"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036018-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036018-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036019" name="Zijldonk 84" originalIdInSource="BAG:0546010000036019" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174489" lon="4.510627"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036019-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036019-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036020" name="Zijldonk 85" originalIdInSource="BAG:0546010000036020" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174569" lon="4.51066"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036020-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036020-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036021" name="Zijldonk 86" originalIdInSource="BAG:0546010000036021" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174648" lon="4.510692"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036021-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036021-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036022" name="Zijldonk 100" originalIdInSource="BAG:0546010000036022" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.17416" lon="4.510506"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036022-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036022-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036023" name="Zijldonk 101" originalIdInSource="BAG:0546010000036023" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.17425" lon="4.510544"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036023-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036023-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036024" name="Zijldonk 102" originalIdInSource="BAG:0546010000036024" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174344" lon="4.510583"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036024-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036024-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036025" name="Zijldonk 103" originalIdInSource="BAG:0546010000036025" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174429" lon="4.510616"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036025-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036025-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036026" name="Zijldonk 104" originalIdInSource="BAG:0546010000036026" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174508" lon="4.510649"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036026-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036026-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036027" name="Zijldonk 105" originalIdInSource="BAG:0546010000036027" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174586" lon="4.510682"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036027-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036027-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036028" name="Zijldonk 106" originalIdInSource="BAG:0546010000036028" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174667" lon="4.510715"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036028-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036028-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036029" name="Zijldonk 91" originalIdInSource="BAG:0546010000036029" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173362" lon="4.510722"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036029-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036029-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036030" name="Zijldonk 92" originalIdInSource="BAG:0546010000036030" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173435" lon="4.510689"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036030-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036030-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036031" name="Zijldonk 93" originalIdInSource="BAG:0546010000036031" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173513" lon="4.510653"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036031-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036031-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036032" name="Zijldonk 94" originalIdInSource="BAG:0546010000036032" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173589" lon="4.510619"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036032-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036032-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036033" name="Zijldonk 95" originalIdInSource="BAG:0546010000036033" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173665" lon="4.510584"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036033-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036033-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036034" name="Zijldonk 96" originalIdInSource="BAG:0546010000036034" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.17374" lon="4.51055"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036034-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036034-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036035" name="Zijldonk 97" originalIdInSource="BAG:0546010000036035" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173818" lon="4.510515"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036035-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036035-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036036" name="Zijldonk 98" originalIdInSource="BAG:0546010000036036" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173913" lon="4.51046"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036036-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036036-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036037" name="Zijldonk 99" originalIdInSource="BAG:0546010000036037" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174065" lon="4.510467"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036037-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036037-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036038" name="Zijldonk 111" originalIdInSource="BAG:0546010000036038" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173381" lon="4.510697"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036038-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036038-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036039" name="Zijldonk 112" originalIdInSource="BAG:0546010000036039" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173457" lon="4.510663"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036039-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036039-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036040" name="Zijldonk 113" originalIdInSource="BAG:0546010000036040" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173535" lon="4.510628"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036040-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036040-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036041" name="Zijldonk 114" originalIdInSource="BAG:0546010000036041" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173609" lon="4.510594"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036041-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036041-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036042" name="Zijldonk 115" originalIdInSource="BAG:0546010000036042" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173684" lon="4.51056"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036042-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036042-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036043" name="Zijldonk 116" originalIdInSource="BAG:0546010000036043" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173762" lon="4.510525"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036043-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036043-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036044" name="Zijldonk 117" originalIdInSource="BAG:0546010000036044" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173839" lon="4.51049"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036044-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036044-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036045" name="Zijldonk 118" originalIdInSource="BAG:0546010000036045" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173934" lon="4.510436"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036045-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036045-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036046" name="Zijldonk 119" originalIdInSource="BAG:0546010000036046" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174038" lon="4.510471"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036046-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036046-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036047" name="Zijldonk 120" originalIdInSource="BAG:0546010000036047" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174136" lon="4.510512"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036047-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036047-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036048" name="Zijldonk 121" originalIdInSource="BAG:0546010000036048" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174227" lon="4.51055"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036048-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036048-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036049" name="Zijldonk 122" originalIdInSource="BAG:0546010000036049" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.17432" lon="4.510588"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036049-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036049-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036050" name="Zijldonk 123" originalIdInSource="BAG:0546010000036050" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174405" lon="4.510622"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036050-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036050-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036051" name="Zijldonk 124" originalIdInSource="BAG:0546010000036051" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174486" lon="4.510656"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036051-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036051-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036052" name="Zijldonk 125" originalIdInSource="BAG:0546010000036052" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174564" lon="4.510688"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036052-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036052-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036053" name="Zijldonk 126" originalIdInSource="BAG:0546010000036053" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174645" lon="4.510721"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036053-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036053-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036054" name="Zijldonk 131" originalIdInSource="BAG:0546010000036054" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173353" lon="4.510695"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036054-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036054-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036055" name="Zijldonk 132" originalIdInSource="BAG:0546010000036055" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173424" lon="4.510663"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036055-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036055-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036056" name="Zijldonk 133" originalIdInSource="BAG:0546010000036056" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173503" lon="4.510627"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036056-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036056-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036057" name="Zijldonk 134" originalIdInSource="BAG:0546010000036057" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173578" lon="4.510593"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036057-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036057-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036058" name="Zijldonk 135" originalIdInSource="BAG:0546010000036058" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173654" lon="4.510558"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036058-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036058-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036059" name="Zijldonk 136" originalIdInSource="BAG:0546010000036059" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173731" lon="4.510524"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036059-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036059-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036060" name="Zijldonk 137" originalIdInSource="BAG:0546010000036060" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173808" lon="4.510489"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036060-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036060-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036061" name="Zijldonk 138" originalIdInSource="BAG:0546010000036061" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173904" lon="4.510435"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036061-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036061-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036062" name="Zijldonk 139" originalIdInSource="BAG:0546010000036062" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174063" lon="4.510496"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036062-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036062-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036063" name="Zijldonk 140" originalIdInSource="BAG:0546010000036063" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174157" lon="4.510536"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036063-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036063-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036064" name="Zijldonk 141" originalIdInSource="BAG:0546010000036064" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174247" lon="4.510573"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036064-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036064-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036065" name="Zijldonk 142" originalIdInSource="BAG:0546010000036065" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174341" lon="4.510611"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036065-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036065-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036066" name="Zijldonk 143" originalIdInSource="BAG:0546010000036066" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174426" lon="4.510646"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036066-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036066-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036067" name="Zijldonk 144" originalIdInSource="BAG:0546010000036067" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174505" lon="4.510678"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036067-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036067-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036068" name="Zijldonk 145" originalIdInSource="BAG:0546010000036068" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174582" lon="4.51071"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036068-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036068-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036069" name="Zijldonk 146" originalIdInSource="BAG:0546010000036069" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174663" lon="4.510744"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036069-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036069-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036070" name="Zijldonk 151" originalIdInSource="BAG:0546010000036070" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173376" lon="4.51067"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036070-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036070-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036071" name="Zijldonk 152" originalIdInSource="BAG:0546010000036071" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173451" lon="4.510636"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036071-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036071-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036072" name="Zijldonk 153" originalIdInSource="BAG:0546010000036072" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173529" lon="4.5106"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036072-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036072-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036073" name="Zijldonk 154" originalIdInSource="BAG:0546010000036073" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173603" lon="4.510566"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036073-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036073-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036074" name="Zijldonk 155" originalIdInSource="BAG:0546010000036074" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173678" lon="4.510531"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036074-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036074-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036075" name="Zijldonk 156" originalIdInSource="BAG:0546010000036075" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173756" lon="4.510496"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036075-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036075-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036076" name="Zijldonk 157" originalIdInSource="BAG:0546010000036076" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173832" lon="4.510463"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036076-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036076-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036077" name="Zijldonk 158" originalIdInSource="BAG:0546010000036077" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173929" lon="4.510407"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036077-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036077-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036078" name="Zijldonk 159" originalIdInSource="BAG:0546010000036078" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174035" lon="4.5105"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036078-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036078-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036079" name="Zijldonk 160" originalIdInSource="BAG:0546010000036079" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174132" lon="4.510541"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036079-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036079-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036080" name="Zijldonk 161" originalIdInSource="BAG:0546010000036080" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174222" lon="4.510578"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036080-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036080-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036081" name="Zijldonk 162" originalIdInSource="BAG:0546010000036081" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174315" lon="4.510616"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036081-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036081-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036082" name="Zijldonk 163" originalIdInSource="BAG:0546010000036082" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174401" lon="4.510651"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036082-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036082-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036083" name="Zijldonk 164" originalIdInSource="BAG:0546010000036083" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174481" lon="4.510684"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036083-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036083-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036084" name="Zijldonk 165" originalIdInSource="BAG:0546010000036084" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.17456" lon="4.510716"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036084-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036084-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000036085" name="Zijldonk 166" originalIdInSource="BAG:0546010000036085" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.17464" lon="4.51075"/>
          <port xsi:type="esdl:InPort" id="W-0546010000036085-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000036085-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054733" name="Zijldonk 51" originalIdInSource="BAG:0546010000054733" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173367" lon="4.51075"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054733-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054733-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054734" name="Zijldonk 52" originalIdInSource="BAG:0546010000054734" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173441" lon="4.510715"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054734-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054734-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054735" name="Zijldonk 53" originalIdInSource="BAG:0546010000054735" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173518" lon="4.510681"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054735-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054735-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054736" name="Zijldonk 54" originalIdInSource="BAG:0546010000054736" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173594" lon="4.510647"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054736-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054736-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054737" name="Zijldonk 55" originalIdInSource="BAG:0546010000054737" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173669" lon="4.510612"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054737-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054737-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054738" name="Zijldonk 56" originalIdInSource="BAG:0546010000054738" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173745" lon="4.510578"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054738-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054738-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054739" name="Zijldonk 57" originalIdInSource="BAG:0546010000054739" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173822" lon="4.510543"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054739-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054739-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054740" name="Zijldonk 58" originalIdInSource="BAG:0546010000054740" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.173918" lon="4.510489"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054740-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054740-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054741" name="Zijldonk 59" originalIdInSource="BAG:0546010000054741" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174069" lon="4.510439"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054741-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054741-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054742" name="Zijldonk 60" originalIdInSource="BAG:0546010000054742" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174163" lon="4.510478"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054742-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054742-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054743" name="Zijldonk 61" originalIdInSource="BAG:0546010000054743" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174253" lon="4.510515"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054743-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054743-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054744" name="Zijldonk 62" originalIdInSource="BAG:0546010000054744" power="892.31">
          <geometry xsi:type="esdl:Point" lat="52.174348" lon="4.510555"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054744-in" name="InPort" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054744-p" multiplier="892.31" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K01" name="Ringkabel 1" capacity="6928203.230275509" length="1817.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.167547" lon="4.493173"/>
            <point xsi:type="esdl:Point" lat="52.167369" lon="4.493482"/>
            <point xsi:type="esdl:Point" lat="52.167368" lon="4.493497"/>
            <point xsi:type="esdl:Point" lat="52.167333" lon="4.4936"/>
            <point xsi:type="esdl:Point" lat="52.16739" lon="4.493659"/>
            <point xsi:type="esdl:Point" lat="52.167446" lon="4.493677"/>
            <point xsi:type="esdl:Point" lat="52.167466" lon="4.493691"/>
            <point xsi:type="esdl:Point" lat="52.167467" lon="4.49371"/>
            <point xsi:type="esdl:Point" lat="52.167462" lon="4.493745"/>
            <point xsi:type="esdl:Point" lat="52.16746" lon="4.493764"/>
            <point xsi:type="esdl:Point" lat="52.167455" lon="4.493832"/>
            <point xsi:type="esdl:Point" lat="52.167404" lon="4.494251"/>
            <point xsi:type="esdl:Point" lat="52.167402" lon="4.494267"/>
            <point xsi:type="esdl:Point" lat="52.167528" lon="4.494328"/>
            <point xsi:type="esdl:Point" lat="52.167571" lon="4.494348"/>
            <point xsi:type="esdl:Point" lat="52.167793" lon="4.494447"/>
            <point xsi:type="esdl:Point" lat="52.167908" lon="4.494499"/>
            <point xsi:type="esdl:Point" lat="52.167941" lon="4.494515"/>
            <point xsi:type="esdl:Point" lat="52.168013" lon="4.49455"/>
            <point xsi:type="esdl:Point" lat="52.168032" lon="4.494556"/>
            <point xsi:type="esdl:Point" lat="52.168041" lon="4.494553"/>
            <point xsi:type="esdl:Point" lat="52.168053" lon="4.494515"/>
            <point xsi:type="esdl:Point" lat="52.168071" lon="4.494441"/>
            <point xsi:type="esdl:Point" lat="52.16809" lon="4.494364"/>
            <point xsi:type="esdl:Point" lat="52.168105" lon="4.494297"/>
            <point xsi:type="esdl:Point" lat="52.168137" lon="4.494321"/>
            <point xsi:type="esdl:Point" lat="52.168191" lon="4.494354"/>
            <point xsi:type="esdl:Point" lat="52.168213" lon="4.494382"/>
            <point xsi:type="esdl:Point" lat="52.168234" lon="4.494394"/>
            <point xsi:type="esdl:Point" lat="52.16854" lon="4.494614"/>
            <point xsi:type="esdl:Point" lat="52.1686" lon="4.494654"/>
            <point xsi:type="esdl:Point" lat="52.168647" lon="4.494685"/>
            <point xsi:type="esdl:Point" lat="52.168705" lon="4.494731"/>
            <point xsi:type="esdl:Point" lat="52.168775" lon="4.494761"/>
            <point xsi:type="esdl:Point" lat="52.168798" lon="4.494781"/>
            <point xsi:type="esdl:Point" lat="52.16887" lon="4.494831"/>
            <point xsi:type="esdl:Point" lat="52.168929" lon="4.494858"/>
            <point xsi:type="esdl:Point" lat="52.169006" lon="4.49493"/>
            <point xsi:type="esdl:Point" lat="52.169083" lon="4.494981"/>
            <point xsi:type="esdl:Point" lat="52.169171" lon="4.495044"/>
            <point xsi:type="esdl:Point" lat="52.169263" lon="4.495108"/>
            <point xsi:type="esdl:Point" lat="52.169353" lon="4.495171"/>
            <point xsi:type="esdl:Point" lat="52.169404" lon="4.495216"/>
            <point xsi:type="esdl:Point" lat="52.169453" lon="4.495256"/>
            <point xsi:type="esdl:Point" lat="52.169497" lon="4.495299"/>
            <point xsi:type="esdl:Point" lat="52.16956" lon="4.495369"/>
            <point xsi:type="esdl:Point" lat="52.169607" lon="4.495434"/>
            <point xsi:type="esdl:Point" lat="52.169653" lon="4.49551"/>
            <point xsi:type="esdl:Point" lat="52.169695" lon="4.49558"/>
            <point xsi:type="esdl:Point" lat="52.169846" lon="4.495524"/>
            <point xsi:type="esdl:Point" lat="52.169959" lon="4.495518"/>
            <point xsi:type="esdl:Point" lat="52.17009" lon="4.495511"/>
            <point xsi:type="esdl:Point" lat="52.17022" lon="4.495505"/>
            <point xsi:type="esdl:Point" lat="52.170335" lon="4.4955"/>
            <point xsi:type="esdl:Point" lat="52.170424" lon="4.495495"/>
            <point xsi:type="esdl:Point" lat="52.170522" lon="4.49549"/>
            <point xsi:type="esdl:Point" lat="52.170636" lon="4.495486"/>
            <point xsi:type="esdl:Point" lat="52.170659" lon="4.495483"/>
            <point xsi:type="esdl:Point" lat="52.170682" lon="4.495477"/>
            <point xsi:type="esdl:Point" lat="52.170725" lon="4.495481"/>
            <point xsi:type="esdl:Point" lat="52.17073" lon="4.495494"/>
            <point xsi:type="esdl:Point" lat="52.170731" lon="4.495641"/>
            <point xsi:type="esdl:Point" lat="52.170734" lon="4.495873"/>
            <point xsi:type="esdl:Point" lat="52.17073" lon="4.495943"/>
            <point xsi:type="esdl:Point" lat="52.170734" lon="4.496034"/>
            <point xsi:type="esdl:Point" lat="52.170733" lon="4.495965"/>
            <point xsi:type="esdl:Point" lat="52.170734" lon="4.495948"/>
            <point xsi:type="esdl:Point" lat="52.170734" lon="4.495908"/>
            <point xsi:type="esdl:Point" lat="52.170745" lon="4.495902"/>
            <point xsi:type="esdl:Point" lat="52.170835" lon="4.495895"/>
            <point xsi:type="esdl:Point" lat="52.170937" lon="4.495884"/>
            <point xsi:type="esdl:Point" lat="52.171012" lon="4.495881"/>
            <point xsi:type="esdl:Point" lat="52.171131" lon="4.49588"/>
            <point xsi:type="esdl:Point" lat="52.171229" lon="4.495878"/>
            <point xsi:type="esdl:Point" lat="52.171333" lon="4.495875"/>
            <point xsi:type="esdl:Point" lat="52.171404" lon="4.495897"/>
            <point xsi:type="esdl:Point" lat="52.17146" lon="4.495903"/>
            <point xsi:type="esdl:Point" lat="52.171473" lon="4.495906"/>
            <point xsi:type="esdl:Point" lat="52.171522" lon="4.495912"/>
            <point xsi:type="esdl:Point" lat="52.171565" lon="4.495926"/>
            <point xsi:type="esdl:Point" lat="52.171596" lon="4.495935"/>
            <point xsi:type="esdl:Point" lat="52.171613" lon="4.495934"/>
            <point xsi:type="esdl:Point" lat="52.171662" lon="4.495945"/>
            <point xsi:type="esdl:Point" lat="52.17167" lon="4.496068"/>
            <point xsi:type="esdl:Point" lat="52.171634" lon="4.496088"/>
            <point xsi:type="esdl:Point" lat="52.171503" lon="4.496127"/>
            <point xsi:type="esdl:Point" lat="52.171511" lon="4.496219"/>
            <point xsi:type="esdl:Point" lat="52.171518" lon="4.496393"/>
            <point xsi:type="esdl:Point" lat="52.171522" lon="4.496602"/>
            <point xsi:type="esdl:Point" lat="52.17152" lon="4.496662"/>
            <point xsi:type="esdl:Point" lat="52.171508" lon="4.496825"/>
            <point xsi:type="esdl:Point" lat="52.171506" lon="4.496846"/>
            <point xsi:type="esdl:Point" lat="52.171503" lon="4.496867"/>
            <point xsi:type="esdl:Point" lat="52.1715" lon="4.496889"/>
            <point xsi:type="esdl:Point" lat="52.171496" lon="4.496909"/>
            <point xsi:type="esdl:Point" lat="52.171492" lon="4.49693"/>
            <point xsi:type="esdl:Point" lat="52.171487" lon="4.496951"/>
            <point xsi:type="esdl:Point" lat="52.171482" lon="4.496971"/>
            <point xsi:type="esdl:Point" lat="52.171476" lon="4.496991"/>
            <point xsi:type="esdl:Point" lat="52.171437" lon="4.497125"/>
            <point xsi:type="esdl:Point" lat="52.171427" lon="4.497164"/>
            <point xsi:type="esdl:Point" lat="52.171316" lon="4.497333"/>
            <point xsi:type="esdl:Point" lat="52.1713" lon="4.497356"/>
            <point xsi:type="esdl:Point" lat="52.171285" lon="4.497378"/>
            <point xsi:type="esdl:Point" lat="52.171269" lon="4.4974"/>
            <point xsi:type="esdl:Point" lat="52.171253" lon="4.497422"/>
            <point xsi:type="esdl:Point" lat="52.171237" lon="4.497443"/>
            <point xsi:type="esdl:Point" lat="52.171221" lon="4.497464"/>
            <point xsi:type="esdl:Point" lat="52.171204" lon="4.497484"/>
            <point xsi:type="esdl:Point" lat="52.171188" lon="4.497505"/>
            <point xsi:type="esdl:Point" lat="52.171178" lon="4.497516"/>
            <point xsi:type="esdl:Point" lat="52.171167" lon="4.497527"/>
            <point xsi:type="esdl:Point" lat="52.171156" lon="4.497536"/>
            <point xsi:type="esdl:Point" lat="52.171145" lon="4.497545"/>
            <point xsi:type="esdl:Point" lat="52.171134" lon="4.497553"/>
            <point xsi:type="esdl:Point" lat="52.171122" lon="4.49756"/>
            <point xsi:type="esdl:Point" lat="52.171111" lon="4.497567"/>
            <point xsi:type="esdl:Point" lat="52.171099" lon="4.497572"/>
            <point xsi:type="esdl:Point" lat="52.171084" lon="4.497577"/>
            <point xsi:type="esdl:Point" lat="52.171068" lon="4.497582"/>
            <point xsi:type="esdl:Point" lat="52.171053" lon="4.497586"/>
            <point xsi:type="esdl:Point" lat="52.171037" lon="4.497588"/>
            <point xsi:type="esdl:Point" lat="52.171022" lon="4.49759"/>
            <point xsi:type="esdl:Point" lat="52.171007" lon="4.497591"/>
            <point xsi:type="esdl:Point" lat="52.170993" lon="4.497592"/>
            <point xsi:type="esdl:Point" lat="52.170978" lon="4.497592"/>
            <point xsi:type="esdl:Point" lat="52.170963" lon="4.497592"/>
            <point xsi:type="esdl:Point" lat="52.170948" lon="4.497591"/>
            <point xsi:type="esdl:Point" lat="52.170934" lon="4.49759"/>
            <point xsi:type="esdl:Point" lat="52.170919" lon="4.497588"/>
            <point xsi:type="esdl:Point" lat="52.170904" lon="4.497585"/>
            <point xsi:type="esdl:Point" lat="52.170889" lon="4.497582"/>
            <point xsi:type="esdl:Point" lat="52.170875" lon="4.497579"/>
            <point xsi:type="esdl:Point" lat="52.17086" lon="4.497575"/>
            <point xsi:type="esdl:Point" lat="52.170846" lon="4.49757"/>
            <point xsi:type="esdl:Point" lat="52.170831" lon="4.497565"/>
            <point xsi:type="esdl:Point" lat="52.170817" lon="4.497559"/>
            <point xsi:type="esdl:Point" lat="52.170803" lon="4.497553"/>
            <point xsi:type="esdl:Point" lat="52.170633" lon="4.497477"/>
            <point xsi:type="esdl:Point" lat="52.170581" lon="4.497546"/>
            <point xsi:type="esdl:Point" lat="52.1706" lon="4.497563"/>
            <point xsi:type="esdl:Point" lat="52.170617" lon="4.497513"/>
            <point xsi:type="esdl:Point" lat="52.170635" lon="4.497505"/>
            <point xsi:type="esdl:Point" lat="52.170665" lon="4.497518"/>
            <point xsi:type="esdl:Point" lat="52.170723" lon="4.497568"/>
            <point xsi:type="esdl:Point" lat="52.170803" lon="4.497635"/>
            <point xsi:type="esdl:Point" lat="52.170979" lon="4.497792"/>
            <point xsi:type="esdl:Point" lat="52.170998" lon="4.497792"/>
            <point xsi:type="esdl:Point" lat="52.171006" lon="4.497787"/>
            <point xsi:type="esdl:Point" lat="52.171036" lon="4.497796"/>
            <point xsi:type="esdl:Point" lat="52.171056" lon="4.497794"/>
            <point xsi:type="esdl:Point" lat="52.171142" lon="4.497874"/>
            <point xsi:type="esdl:Point" lat="52.171282" lon="4.498002"/>
            <point xsi:type="esdl:Point" lat="52.171436" lon="4.498146"/>
            <point xsi:type="esdl:Point" lat="52.171569" lon="4.49827"/>
            <point xsi:type="esdl:Point" lat="52.171716" lon="4.498404"/>
            <point xsi:type="esdl:Point" lat="52.171841" lon="4.498503"/>
            <point xsi:type="esdl:Point" lat="52.17201" lon="4.498616"/>
            <point xsi:type="esdl:Point" lat="52.172002" lon="4.498648"/>
            <point xsi:type="esdl:Point" lat="52.172086" lon="4.498696"/>
            <point xsi:type="esdl:Point" lat="52.172095" lon="4.498656"/>
            <point xsi:type="esdl:Point" lat="52.172278" lon="4.498749"/>
            <point xsi:type="esdl:Point" lat="52.172406" lon="4.498804"/>
            <point xsi:type="esdl:Point" lat="52.172408" lon="4.498837"/>
            <point xsi:type="esdl:Point" lat="52.172485" lon="4.498857"/>
            <point xsi:type="esdl:Point" lat="52.172602" lon="4.498886"/>
            <point xsi:type="esdl:Point" lat="52.172735" lon="4.498928"/>
            <point xsi:type="esdl:Point" lat="52.172868" lon="4.498966"/>
            <point xsi:type="esdl:Point" lat="52.173134" lon="4.499032"/>
            <point xsi:type="esdl:Point" lat="52.173669" lon="4.499154"/>
            <point xsi:type="esdl:Point" lat="52.173768" lon="4.499165"/>
            <point xsi:type="esdl:Point" lat="52.173829" lon="4.499188"/>
            <point xsi:type="esdl:Point" lat="52.173816" lon="4.499419"/>
            <point xsi:type="esdl:Point" lat="52.173808" lon="4.499523"/>
            <point xsi:type="esdl:Point" lat="52.173765" lon="4.499515"/>
            <point xsi:type="esdl:Point" lat="52.173755" lon="4.499513"/>
            <point xsi:type="esdl:Point" lat="52.173746" lon="4.499647"/>
            <point xsi:type="esdl:Point" lat="52.173741" lon="4.499714"/>
            <point xsi:type="esdl:Point" lat="52.173724" lon="4.499931"/>
            <point xsi:type="esdl:Point" lat="52.173722" lon="4.499971"/>
            <point xsi:type="esdl:Point" lat="52.173704" lon="4.500221"/>
            <point xsi:type="esdl:Point" lat="52.173701" lon="4.50027"/>
            <point xsi:type="esdl:Point" lat="52.173585" lon="4.500251"/>
            <point xsi:type="esdl:Point" lat="52.173579" lon="4.500331"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K01-in" name="InPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-uit"/>
          <port xsi:type="esdl:OutPort" id="K01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K02" name="Ringkabel 2" capacity="6928203.230275509" length="272.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.173579" lon="4.500331"/>
            <point xsi:type="esdl:Point" lat="52.173585" lon="4.500251"/>
            <point xsi:type="esdl:Point" lat="52.173701" lon="4.50027"/>
            <point xsi:type="esdl:Point" lat="52.173704" lon="4.500295"/>
            <point xsi:type="esdl:Point" lat="52.173697" lon="4.500388"/>
            <point xsi:type="esdl:Point" lat="52.173686" lon="4.500574"/>
            <point xsi:type="esdl:Point" lat="52.173889" lon="4.500608"/>
            <point xsi:type="esdl:Point" lat="52.173912" lon="4.500611"/>
            <point xsi:type="esdl:Point" lat="52.174313" lon="4.500677"/>
            <point xsi:type="esdl:Point" lat="52.174352" lon="4.500684"/>
            <point xsi:type="esdl:Point" lat="52.174336" lon="4.500928"/>
            <point xsi:type="esdl:Point" lat="52.174329" lon="4.50103"/>
            <point xsi:type="esdl:Point" lat="52.174709" lon="4.50109"/>
            <point xsi:type="esdl:Point" lat="52.174902" lon="4.50112"/>
            <point xsi:type="esdl:Point" lat="52.175033" lon="4.501141"/>
            <point xsi:type="esdl:Point" lat="52.175024" lon="4.501287"/>
            <point xsi:type="esdl:Point" lat="52.175023" lon="4.501316"/>
            <point xsi:type="esdl:Point" lat="52.175019" lon="4.501376"/>
            <point xsi:type="esdl:Point" lat="52.175031" lon="4.501449"/>
            <point xsi:type="esdl:Point" lat="52.175041" lon="4.501478"/>
            <point xsi:type="esdl:Point" lat="52.175082" lon="4.501557"/>
            <point xsi:type="esdl:Point" lat="52.175078" lon="4.501625"/>
            <point xsi:type="esdl:Point" lat="52.174988" lon="4.501613"/>
            <point xsi:type="esdl:Point" lat="52.174973" lon="4.50161"/>
            <point xsi:type="esdl:Point" lat="52.174974" lon="4.501595"/>
            <point xsi:type="esdl:Point" lat="52.17498" lon="4.501569"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K02-in" name="InPort" carrier="elektriciteit" connectedTo="S01-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K03" name="Ringkabel 3" capacity="6928203.230275509" length="204.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.17498" lon="4.501569"/>
            <point xsi:type="esdl:Point" lat="52.174974" lon="4.501595"/>
            <point xsi:type="esdl:Point" lat="52.174973" lon="4.50161"/>
            <point xsi:type="esdl:Point" lat="52.174988" lon="4.501613"/>
            <point xsi:type="esdl:Point" lat="52.175092" lon="4.50163"/>
            <point xsi:type="esdl:Point" lat="52.17508" lon="4.501818"/>
            <point xsi:type="esdl:Point" lat="52.17507" lon="4.501983"/>
            <point xsi:type="esdl:Point" lat="52.175038" lon="4.501977"/>
            <point xsi:type="esdl:Point" lat="52.175013" lon="4.502353"/>
            <point xsi:type="esdl:Point" lat="52.174993" lon="4.502657"/>
            <point xsi:type="esdl:Point" lat="52.174983" lon="4.502823"/>
            <point xsi:type="esdl:Point" lat="52.174981" lon="4.502852"/>
            <point xsi:type="esdl:Point" lat="52.174974" lon="4.502966"/>
            <point xsi:type="esdl:Point" lat="52.174971" lon="4.50301"/>
            <point xsi:type="esdl:Point" lat="52.174968" lon="4.503053"/>
            <point xsi:type="esdl:Point" lat="52.174975" lon="4.50308"/>
            <point xsi:type="esdl:Point" lat="52.175023" lon="4.503285"/>
            <point xsi:type="esdl:Point" lat="52.17503" lon="4.503322"/>
            <point xsi:type="esdl:Point" lat="52.175015" lon="4.503366"/>
            <point xsi:type="esdl:Point" lat="52.174968" lon="4.503501"/>
            <point xsi:type="esdl:Point" lat="52.174974" lon="4.503519"/>
            <point xsi:type="esdl:Point" lat="52.174969" lon="4.503548"/>
            <point xsi:type="esdl:Point" lat="52.17496" lon="4.503566"/>
            <point xsi:type="esdl:Point" lat="52.174955" lon="4.503584"/>
            <point xsi:type="esdl:Point" lat="52.174948" lon="4.503626"/>
            <point xsi:type="esdl:Point" lat="52.174929" lon="4.503769"/>
            <point xsi:type="esdl:Point" lat="52.174935" lon="4.503803"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K03-in" name="InPort" carrier="elektriciteit" connectedTo="S02-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K04" name="Ringkabel 4" capacity="6928203.230275509" length="332.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.174935" lon="4.503803"/>
            <point xsi:type="esdl:Point" lat="52.174929" lon="4.503769"/>
            <point xsi:type="esdl:Point" lat="52.174957" lon="4.503641"/>
            <point xsi:type="esdl:Point" lat="52.174999" lon="4.503655"/>
            <point xsi:type="esdl:Point" lat="52.175027" lon="4.503667"/>
            <point xsi:type="esdl:Point" lat="52.175146" lon="4.503712"/>
            <point xsi:type="esdl:Point" lat="52.175462" lon="4.503832"/>
            <point xsi:type="esdl:Point" lat="52.175524" lon="4.503855"/>
            <point xsi:type="esdl:Point" lat="52.175617" lon="4.503893"/>
            <point xsi:type="esdl:Point" lat="52.175732" lon="4.503948"/>
            <point xsi:type="esdl:Point" lat="52.175665" lon="4.504408"/>
            <point xsi:type="esdl:Point" lat="52.175392" lon="4.504337"/>
            <point xsi:type="esdl:Point" lat="52.175315" lon="4.504832"/>
            <point xsi:type="esdl:Point" lat="52.175289" lon="4.504965"/>
            <point xsi:type="esdl:Point" lat="52.175281" lon="4.505028"/>
            <point xsi:type="esdl:Point" lat="52.175247" lon="4.505318"/>
            <point xsi:type="esdl:Point" lat="52.175274" lon="4.505329"/>
            <point xsi:type="esdl:Point" lat="52.175301" lon="4.505302"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K04-in" name="InPort" carrier="elektriciteit" connectedTo="S03-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K05" name="Ringkabel 5" capacity="6928203.230275509" length="1134.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.175301" lon="4.505302"/>
            <point xsi:type="esdl:Point" lat="52.175281" lon="4.505324"/>
            <point xsi:type="esdl:Point" lat="52.175247" lon="4.505318"/>
            <point xsi:type="esdl:Point" lat="52.175281" lon="4.505028"/>
            <point xsi:type="esdl:Point" lat="52.175289" lon="4.504965"/>
            <point xsi:type="esdl:Point" lat="52.175315" lon="4.504832"/>
            <point xsi:type="esdl:Point" lat="52.175392" lon="4.504337"/>
            <point xsi:type="esdl:Point" lat="52.175665" lon="4.504408"/>
            <point xsi:type="esdl:Point" lat="52.175732" lon="4.503948"/>
            <point xsi:type="esdl:Point" lat="52.175617" lon="4.503893"/>
            <point xsi:type="esdl:Point" lat="52.175524" lon="4.503855"/>
            <point xsi:type="esdl:Point" lat="52.175462" lon="4.503832"/>
            <point xsi:type="esdl:Point" lat="52.175146" lon="4.503712"/>
            <point xsi:type="esdl:Point" lat="52.175033" lon="4.503669"/>
            <point xsi:type="esdl:Point" lat="52.174999" lon="4.503655"/>
            <point xsi:type="esdl:Point" lat="52.174966" lon="4.503642"/>
            <point xsi:type="esdl:Point" lat="52.174929" lon="4.503769"/>
            <point xsi:type="esdl:Point" lat="52.174948" lon="4.503626"/>
            <point xsi:type="esdl:Point" lat="52.174955" lon="4.503584"/>
            <point xsi:type="esdl:Point" lat="52.17496" lon="4.503566"/>
            <point xsi:type="esdl:Point" lat="52.174969" lon="4.503548"/>
            <point xsi:type="esdl:Point" lat="52.174974" lon="4.503519"/>
            <point xsi:type="esdl:Point" lat="52.174968" lon="4.503501"/>
            <point xsi:type="esdl:Point" lat="52.175015" lon="4.503366"/>
            <point xsi:type="esdl:Point" lat="52.17503" lon="4.503322"/>
            <point xsi:type="esdl:Point" lat="52.175023" lon="4.503285"/>
            <point xsi:type="esdl:Point" lat="52.174975" lon="4.50308"/>
            <point xsi:type="esdl:Point" lat="52.174968" lon="4.503053"/>
            <point xsi:type="esdl:Point" lat="52.174971" lon="4.50301"/>
            <point xsi:type="esdl:Point" lat="52.174974" lon="4.502966"/>
            <point xsi:type="esdl:Point" lat="52.174981" lon="4.502852"/>
            <point xsi:type="esdl:Point" lat="52.174983" lon="4.502823"/>
            <point xsi:type="esdl:Point" lat="52.174993" lon="4.502657"/>
            <point xsi:type="esdl:Point" lat="52.175013" lon="4.502353"/>
            <point xsi:type="esdl:Point" lat="52.175038" lon="4.501977"/>
            <point xsi:type="esdl:Point" lat="52.17507" lon="4.501983"/>
            <point xsi:type="esdl:Point" lat="52.17508" lon="4.501818"/>
            <point xsi:type="esdl:Point" lat="52.175092" lon="4.50163"/>
            <point xsi:type="esdl:Point" lat="52.174988" lon="4.501613"/>
            <point xsi:type="esdl:Point" lat="52.175069" lon="4.501624"/>
            <point xsi:type="esdl:Point" lat="52.175082" lon="4.501557"/>
            <point xsi:type="esdl:Point" lat="52.175041" lon="4.501478"/>
            <point xsi:type="esdl:Point" lat="52.175031" lon="4.501449"/>
            <point xsi:type="esdl:Point" lat="52.175019" lon="4.501376"/>
            <point xsi:type="esdl:Point" lat="52.175023" lon="4.501316"/>
            <point xsi:type="esdl:Point" lat="52.175024" lon="4.501287"/>
            <point xsi:type="esdl:Point" lat="52.175033" lon="4.501141"/>
            <point xsi:type="esdl:Point" lat="52.174902" lon="4.50112"/>
            <point xsi:type="esdl:Point" lat="52.174709" lon="4.50109"/>
            <point xsi:type="esdl:Point" lat="52.174329" lon="4.50103"/>
            <point xsi:type="esdl:Point" lat="52.174336" lon="4.500928"/>
            <point xsi:type="esdl:Point" lat="52.174352" lon="4.500684"/>
            <point xsi:type="esdl:Point" lat="52.174313" lon="4.500677"/>
            <point xsi:type="esdl:Point" lat="52.173912" lon="4.500611"/>
            <point xsi:type="esdl:Point" lat="52.173889" lon="4.500608"/>
            <point xsi:type="esdl:Point" lat="52.173686" lon="4.500574"/>
            <point xsi:type="esdl:Point" lat="52.173697" lon="4.500388"/>
            <point xsi:type="esdl:Point" lat="52.173686" lon="4.500559"/>
            <point xsi:type="esdl:Point" lat="52.173616" lon="4.500619"/>
            <point xsi:type="esdl:Point" lat="52.173609" lon="4.50072"/>
            <point xsi:type="esdl:Point" lat="52.173599" lon="4.500889"/>
            <point xsi:type="esdl:Point" lat="52.173587" lon="4.501074"/>
            <point xsi:type="esdl:Point" lat="52.17364" lon="4.501179"/>
            <point xsi:type="esdl:Point" lat="52.173625" lon="4.501426"/>
            <point xsi:type="esdl:Point" lat="52.173616" lon="4.501558"/>
            <point xsi:type="esdl:Point" lat="52.173608" lon="4.501697"/>
            <point xsi:type="esdl:Point" lat="52.173597" lon="4.50187"/>
            <point xsi:type="esdl:Point" lat="52.173554" lon="4.502558"/>
            <point xsi:type="esdl:Point" lat="52.173472" lon="4.502638"/>
            <point xsi:type="esdl:Point" lat="52.173399" lon="4.50271"/>
            <point xsi:type="esdl:Point" lat="52.173382" lon="4.502859"/>
            <point xsi:type="esdl:Point" lat="52.17335" lon="4.503154"/>
            <point xsi:type="esdl:Point" lat="52.17333" lon="4.503333"/>
            <point xsi:type="esdl:Point" lat="52.173309" lon="4.503343"/>
            <point xsi:type="esdl:Point" lat="52.173312" lon="4.503357"/>
            <point xsi:type="esdl:Point" lat="52.172296" lon="4.50488"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K05-in" name="InPort" carrier="elektriciteit" connectedTo="S04-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K06" name="Ringkabel 6" capacity="6928203.230275509" length="1184.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.172296" lon="4.50488"/>
            <point xsi:type="esdl:Point" lat="52.173312" lon="4.503357"/>
            <point xsi:type="esdl:Point" lat="52.173309" lon="4.503343"/>
            <point xsi:type="esdl:Point" lat="52.17333" lon="4.503333"/>
            <point xsi:type="esdl:Point" lat="52.17335" lon="4.503154"/>
            <point xsi:type="esdl:Point" lat="52.173382" lon="4.502859"/>
            <point xsi:type="esdl:Point" lat="52.173399" lon="4.50271"/>
            <point xsi:type="esdl:Point" lat="52.173472" lon="4.502638"/>
            <point xsi:type="esdl:Point" lat="52.173554" lon="4.502558"/>
            <point xsi:type="esdl:Point" lat="52.173597" lon="4.50187"/>
            <point xsi:type="esdl:Point" lat="52.173608" lon="4.501697"/>
            <point xsi:type="esdl:Point" lat="52.173616" lon="4.501558"/>
            <point xsi:type="esdl:Point" lat="52.173625" lon="4.501426"/>
            <point xsi:type="esdl:Point" lat="52.17364" lon="4.501179"/>
            <point xsi:type="esdl:Point" lat="52.173587" lon="4.501074"/>
            <point xsi:type="esdl:Point" lat="52.173599" lon="4.500889"/>
            <point xsi:type="esdl:Point" lat="52.173609" lon="4.50072"/>
            <point xsi:type="esdl:Point" lat="52.173616" lon="4.500619"/>
            <point xsi:type="esdl:Point" lat="52.173686" lon="4.500559"/>
            <point xsi:type="esdl:Point" lat="52.173697" lon="4.500388"/>
            <point xsi:type="esdl:Point" lat="52.173704" lon="4.500295"/>
            <point xsi:type="esdl:Point" lat="52.173706" lon="4.500273"/>
            <point xsi:type="esdl:Point" lat="52.173704" lon="4.500221"/>
            <point xsi:type="esdl:Point" lat="52.173722" lon="4.499971"/>
            <point xsi:type="esdl:Point" lat="52.173724" lon="4.499939"/>
            <point xsi:type="esdl:Point" lat="52.173741" lon="4.499714"/>
            <point xsi:type="esdl:Point" lat="52.173746" lon="4.499647"/>
            <point xsi:type="esdl:Point" lat="52.173755" lon="4.499524"/>
            <point xsi:type="esdl:Point" lat="52.173765" lon="4.499515"/>
            <point xsi:type="esdl:Point" lat="52.173808" lon="4.499523"/>
            <point xsi:type="esdl:Point" lat="52.173816" lon="4.499419"/>
            <point xsi:type="esdl:Point" lat="52.173831" lon="4.499266"/>
            <point xsi:type="esdl:Point" lat="52.174092" lon="4.499293"/>
            <point xsi:type="esdl:Point" lat="52.17463" lon="4.499423"/>
            <point xsi:type="esdl:Point" lat="52.174637" lon="4.499325"/>
            <point xsi:type="esdl:Point" lat="52.174666" lon="4.498873"/>
            <point xsi:type="esdl:Point" lat="52.174687" lon="4.498882"/>
            <point xsi:type="esdl:Point" lat="52.174843" lon="4.498909"/>
            <point xsi:type="esdl:Point" lat="52.17532" lon="4.499054"/>
            <point xsi:type="esdl:Point" lat="52.175726" lon="4.499148"/>
            <point xsi:type="esdl:Point" lat="52.175788" lon="4.499162"/>
            <point xsi:type="esdl:Point" lat="52.175808" lon="4.499166"/>
            <point xsi:type="esdl:Point" lat="52.175823" lon="4.499168"/>
            <point xsi:type="esdl:Point" lat="52.175838" lon="4.499169"/>
            <point xsi:type="esdl:Point" lat="52.175853" lon="4.499169"/>
            <point xsi:type="esdl:Point" lat="52.175868" lon="4.499169"/>
            <point xsi:type="esdl:Point" lat="52.175883" lon="4.499167"/>
            <point xsi:type="esdl:Point" lat="52.175898" lon="4.499166"/>
            <point xsi:type="esdl:Point" lat="52.175912" lon="4.499163"/>
            <point xsi:type="esdl:Point" lat="52.175927" lon="4.49916"/>
            <point xsi:type="esdl:Point" lat="52.175942" lon="4.499156"/>
            <point xsi:type="esdl:Point" lat="52.175957" lon="4.499151"/>
            <point xsi:type="esdl:Point" lat="52.175971" lon="4.499145"/>
            <point xsi:type="esdl:Point" lat="52.175986" lon="4.499139"/>
            <point xsi:type="esdl:Point" lat="52.176" lon="4.499132"/>
            <point xsi:type="esdl:Point" lat="52.176014" lon="4.499125"/>
            <point xsi:type="esdl:Point" lat="52.176028" lon="4.499116"/>
            <point xsi:type="esdl:Point" lat="52.176055" lon="4.499095"/>
            <point xsi:type="esdl:Point" lat="52.176078" lon="4.49907"/>
            <point xsi:type="esdl:Point" lat="52.176094" lon="4.499045"/>
            <point xsi:type="esdl:Point" lat="52.176109" lon="4.499018"/>
            <point xsi:type="esdl:Point" lat="52.176194" lon="4.498843"/>
            <point xsi:type="esdl:Point" lat="52.176224" lon="4.498887"/>
            <point xsi:type="esdl:Point" lat="52.176213" lon="4.498872"/>
            <point xsi:type="esdl:Point" lat="52.176247" lon="4.498803"/>
            <point xsi:type="esdl:Point" lat="52.176256" lon="4.498787"/>
            <point xsi:type="esdl:Point" lat="52.176102" lon="4.498585"/>
            <point xsi:type="esdl:Point" lat="52.176133" lon="4.498521"/>
            <point xsi:type="esdl:Point" lat="52.176163" lon="4.498467"/>
            <point xsi:type="esdl:Point" lat="52.176138" lon="4.498436"/>
            <point xsi:type="esdl:Point" lat="52.176059" lon="4.498331"/>
            <point xsi:type="esdl:Point" lat="52.176046" lon="4.498314"/>
            <point xsi:type="esdl:Point" lat="52.17594" lon="4.498526"/>
            <point xsi:type="esdl:Point" lat="52.17593" lon="4.498549"/>
            <point xsi:type="esdl:Point" lat="52.175921" lon="4.498562"/>
            <point xsi:type="esdl:Point" lat="52.175826" lon="4.498555"/>
            <point xsi:type="esdl:Point" lat="52.175792" lon="4.498546"/>
            <point xsi:type="esdl:Point" lat="52.17569" lon="4.49853"/>
            <point xsi:type="esdl:Point" lat="52.175551" lon="4.498503"/>
            <point xsi:type="esdl:Point" lat="52.175533" lon="4.498499"/>
            <point xsi:type="esdl:Point" lat="52.175489" lon="4.498548"/>
            <point xsi:type="esdl:Point" lat="52.175431" lon="4.498614"/>
            <point xsi:type="esdl:Point" lat="52.175415" lon="4.498632"/>
            <point xsi:type="esdl:Point" lat="52.175413" lon="4.49866"/>
            <point xsi:type="esdl:Point" lat="52.175414" lon="4.49868"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K06-in" name="InPort" carrier="elektriciteit" connectedTo="S05-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K06-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K07" name="Ringkabel 7" capacity="6928203.230275509" length="585.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.175414" lon="4.49868"/>
            <point xsi:type="esdl:Point" lat="52.175413" lon="4.49866"/>
            <point xsi:type="esdl:Point" lat="52.175415" lon="4.498632"/>
            <point xsi:type="esdl:Point" lat="52.175431" lon="4.498614"/>
            <point xsi:type="esdl:Point" lat="52.175489" lon="4.498548"/>
            <point xsi:type="esdl:Point" lat="52.175533" lon="4.498499"/>
            <point xsi:type="esdl:Point" lat="52.175551" lon="4.498503"/>
            <point xsi:type="esdl:Point" lat="52.17569" lon="4.49853"/>
            <point xsi:type="esdl:Point" lat="52.175792" lon="4.498546"/>
            <point xsi:type="esdl:Point" lat="52.175826" lon="4.498555"/>
            <point xsi:type="esdl:Point" lat="52.1759" lon="4.498566"/>
            <point xsi:type="esdl:Point" lat="52.17593" lon="4.498549"/>
            <point xsi:type="esdl:Point" lat="52.175935" lon="4.498537"/>
            <point xsi:type="esdl:Point" lat="52.176057" lon="4.498289"/>
            <point xsi:type="esdl:Point" lat="52.176117" lon="4.498169"/>
            <point xsi:type="esdl:Point" lat="52.17615" lon="4.498093"/>
            <point xsi:type="esdl:Point" lat="52.176218" lon="4.497966"/>
            <point xsi:type="esdl:Point" lat="52.176297" lon="4.497811"/>
            <point xsi:type="esdl:Point" lat="52.176332" lon="4.497744"/>
            <point xsi:type="esdl:Point" lat="52.176387" lon="4.497639"/>
            <point xsi:type="esdl:Point" lat="52.176429" lon="4.497598"/>
            <point xsi:type="esdl:Point" lat="52.176478" lon="4.49751"/>
            <point xsi:type="esdl:Point" lat="52.176498" lon="4.497474"/>
            <point xsi:type="esdl:Point" lat="52.176517" lon="4.497443"/>
            <point xsi:type="esdl:Point" lat="52.176536" lon="4.497408"/>
            <point xsi:type="esdl:Point" lat="52.176556" lon="4.497374"/>
            <point xsi:type="esdl:Point" lat="52.176576" lon="4.49734"/>
            <point xsi:type="esdl:Point" lat="52.176597" lon="4.49731"/>
            <point xsi:type="esdl:Point" lat="52.176618" lon="4.497283"/>
            <point xsi:type="esdl:Point" lat="52.176643" lon="4.497257"/>
            <point xsi:type="esdl:Point" lat="52.176661" lon="4.497236"/>
            <point xsi:type="esdl:Point" lat="52.176682" lon="4.497215"/>
            <point xsi:type="esdl:Point" lat="52.176703" lon="4.497194"/>
            <point xsi:type="esdl:Point" lat="52.176722" lon="4.497172"/>
            <point xsi:type="esdl:Point" lat="52.176746" lon="4.497145"/>
            <point xsi:type="esdl:Point" lat="52.176769" lon="4.497121"/>
            <point xsi:type="esdl:Point" lat="52.176791" lon="4.497101"/>
            <point xsi:type="esdl:Point" lat="52.176811" lon="4.497081"/>
            <point xsi:type="esdl:Point" lat="52.176856" lon="4.497035"/>
            <point xsi:type="esdl:Point" lat="52.176879" lon="4.497014"/>
            <point xsi:type="esdl:Point" lat="52.176901" lon="4.496996"/>
            <point xsi:type="esdl:Point" lat="52.176952" lon="4.496951"/>
            <point xsi:type="esdl:Point" lat="52.176974" lon="4.496935"/>
            <point xsi:type="esdl:Point" lat="52.176993" lon="4.496918"/>
            <point xsi:type="esdl:Point" lat="52.177017" lon="4.496894"/>
            <point xsi:type="esdl:Point" lat="52.177042" lon="4.496865"/>
            <point xsi:type="esdl:Point" lat="52.177062" lon="4.496845"/>
            <point xsi:type="esdl:Point" lat="52.177083" lon="4.49682"/>
            <point xsi:type="esdl:Point" lat="52.177104" lon="4.496792"/>
            <point xsi:type="esdl:Point" lat="52.177122" lon="4.496762"/>
            <point xsi:type="esdl:Point" lat="52.177142" lon="4.496734"/>
            <point xsi:type="esdl:Point" lat="52.177161" lon="4.496713"/>
            <point xsi:type="esdl:Point" lat="52.177179" lon="4.496688"/>
            <point xsi:type="esdl:Point" lat="52.177188" lon="4.496675"/>
            <point xsi:type="esdl:Point" lat="52.177197" lon="4.49666"/>
            <point xsi:type="esdl:Point" lat="52.177204" lon="4.496645"/>
            <point xsi:type="esdl:Point" lat="52.177212" lon="4.496628"/>
            <point xsi:type="esdl:Point" lat="52.177228" lon="4.496582"/>
            <point xsi:type="esdl:Point" lat="52.177179" lon="4.496621"/>
            <point xsi:type="esdl:Point" lat="52.177157" lon="4.496641"/>
            <point xsi:type="esdl:Point" lat="52.177126" lon="4.496687"/>
            <point xsi:type="esdl:Point" lat="52.177075" lon="4.496808"/>
            <point xsi:type="esdl:Point" lat="52.177065" lon="4.496822"/>
            <point xsi:type="esdl:Point" lat="52.177019" lon="4.496867"/>
            <point xsi:type="esdl:Point" lat="52.17687" lon="4.496973"/>
            <point xsi:type="esdl:Point" lat="52.176842" lon="4.496984"/>
            <point xsi:type="esdl:Point" lat="52.176785" lon="4.496987"/>
            <point xsi:type="esdl:Point" lat="52.176703" lon="4.496961"/>
            <point xsi:type="esdl:Point" lat="52.176632" lon="4.496893"/>
            <point xsi:type="esdl:Point" lat="52.176589" lon="4.496831"/>
            <point xsi:type="esdl:Point" lat="52.176571" lon="4.496797"/>
            <point xsi:type="esdl:Point" lat="52.176554" lon="4.496762"/>
            <point xsi:type="esdl:Point" lat="52.176536" lon="4.496727"/>
            <point xsi:type="esdl:Point" lat="52.176526" lon="4.496707"/>
            <point xsi:type="esdl:Point" lat="52.176516" lon="4.496687"/>
            <point xsi:type="esdl:Point" lat="52.176506" lon="4.496666"/>
            <point xsi:type="esdl:Point" lat="52.176499" lon="4.496653"/>
            <point xsi:type="esdl:Point" lat="52.176493" lon="4.496641"/>
            <point xsi:type="esdl:Point" lat="52.176487" lon="4.496628"/>
            <point xsi:type="esdl:Point" lat="52.176478" lon="4.496606"/>
            <point xsi:type="esdl:Point" lat="52.176469" lon="4.496585"/>
            <point xsi:type="esdl:Point" lat="52.176459" lon="4.496565"/>
            <point xsi:type="esdl:Point" lat="52.176437" lon="4.496526"/>
            <point xsi:type="esdl:Point" lat="52.1764" lon="4.496459"/>
            <point xsi:type="esdl:Point" lat="52.176361" lon="4.496353"/>
            <point xsi:type="esdl:Point" lat="52.176331" lon="4.496271"/>
            <point xsi:type="esdl:Point" lat="52.176289" lon="4.496154"/>
            <point xsi:type="esdl:Point" lat="52.176268" lon="4.496098"/>
            <point xsi:type="esdl:Point" lat="52.176133" lon="4.495764"/>
            <point xsi:type="esdl:Point" lat="52.176109" lon="4.495756"/>
            <point xsi:type="esdl:Point" lat="52.176073" lon="4.495746"/>
            <point xsi:type="esdl:Point" lat="52.176014" lon="4.495783"/>
            <point xsi:type="esdl:Point" lat="52.175872" lon="4.495889"/>
            <point xsi:type="esdl:Point" lat="52.175821" lon="4.495919"/>
            <point xsi:type="esdl:Point" lat="52.175792" lon="4.495943"/>
            <point xsi:type="esdl:Point" lat="52.175702" lon="4.496014"/>
            <point xsi:type="esdl:Point" lat="52.17568" lon="4.496031"/>
            <point xsi:type="esdl:Point" lat="52.175646" lon="4.496042"/>
            <point xsi:type="esdl:Point" lat="52.175631" lon="4.496053"/>
            <point xsi:type="esdl:Point" lat="52.175616" lon="4.496033"/>
            <point xsi:type="esdl:Point" lat="52.175582" lon="4.495913"/>
            <point xsi:type="esdl:Point" lat="52.175631" lon="4.495849"/>
            <point xsi:type="esdl:Point" lat="52.175641" lon="4.495841"/>
            <point xsi:type="esdl:Point" lat="52.175666" lon="4.495822"/>
            <point xsi:type="esdl:Point" lat="52.175692" lon="4.495802"/>
            <point xsi:type="esdl:Point" lat="52.175683" lon="4.495768"/>
            <point xsi:type="esdl:Point" lat="52.175669" lon="4.495779"/>
            <point xsi:type="esdl:Point" lat="52.175666" lon="4.495793"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K07-in" name="InPort" carrier="elektriciteit" connectedTo="S06-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K07-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K08" name="Ringkabel 8" capacity="6928203.230275509" length="602.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.175666" lon="4.495793"/>
            <point xsi:type="esdl:Point" lat="52.175669" lon="4.495779"/>
            <point xsi:type="esdl:Point" lat="52.175683" lon="4.495768"/>
            <point xsi:type="esdl:Point" lat="52.175692" lon="4.495802"/>
            <point xsi:type="esdl:Point" lat="52.175666" lon="4.495822"/>
            <point xsi:type="esdl:Point" lat="52.175648" lon="4.495835"/>
            <point xsi:type="esdl:Point" lat="52.175631" lon="4.495849"/>
            <point xsi:type="esdl:Point" lat="52.175579" lon="4.495901"/>
            <point xsi:type="esdl:Point" lat="52.175616" lon="4.496033"/>
            <point xsi:type="esdl:Point" lat="52.175623" lon="4.496064"/>
            <point xsi:type="esdl:Point" lat="52.175562" lon="4.496109"/>
            <point xsi:type="esdl:Point" lat="52.175491" lon="4.496163"/>
            <point xsi:type="esdl:Point" lat="52.175266" lon="4.496248"/>
            <point xsi:type="esdl:Point" lat="52.17509" lon="4.496294"/>
            <point xsi:type="esdl:Point" lat="52.175064" lon="4.496311"/>
            <point xsi:type="esdl:Point" lat="52.175059" lon="4.496284"/>
            <point xsi:type="esdl:Point" lat="52.175036" lon="4.496173"/>
            <point xsi:type="esdl:Point" lat="52.175032" lon="4.496153"/>
            <point xsi:type="esdl:Point" lat="52.175003" lon="4.496174"/>
            <point xsi:type="esdl:Point" lat="52.174872" lon="4.496268"/>
            <point xsi:type="esdl:Point" lat="52.174848" lon="4.496284"/>
            <point xsi:type="esdl:Point" lat="52.174817" lon="4.496307"/>
            <point xsi:type="esdl:Point" lat="52.174674" lon="4.496418"/>
            <point xsi:type="esdl:Point" lat="52.17447" lon="4.496571"/>
            <point xsi:type="esdl:Point" lat="52.174334" lon="4.496673"/>
            <point xsi:type="esdl:Point" lat="52.174248" lon="4.496738"/>
            <point xsi:type="esdl:Point" lat="52.174119" lon="4.496834"/>
            <point xsi:type="esdl:Point" lat="52.174038" lon="4.496894"/>
            <point xsi:type="esdl:Point" lat="52.173993" lon="4.496937"/>
            <point xsi:type="esdl:Point" lat="52.173963" lon="4.496982"/>
            <point xsi:type="esdl:Point" lat="52.173919" lon="4.497129"/>
            <point xsi:type="esdl:Point" lat="52.173713" lon="4.497081"/>
            <point xsi:type="esdl:Point" lat="52.17366" lon="4.496989"/>
            <point xsi:type="esdl:Point" lat="52.173648" lon="4.496954"/>
            <point xsi:type="esdl:Point" lat="52.173635" lon="4.496919"/>
            <point xsi:type="esdl:Point" lat="52.173624" lon="4.496883"/>
            <point xsi:type="esdl:Point" lat="52.173495" lon="4.496428"/>
            <point xsi:type="esdl:Point" lat="52.173459" lon="4.496356"/>
            <point xsi:type="esdl:Point" lat="52.173454" lon="4.496338"/>
            <point xsi:type="esdl:Point" lat="52.173449" lon="4.496323"/>
            <point xsi:type="esdl:Point" lat="52.173438" lon="4.496291"/>
            <point xsi:type="esdl:Point" lat="52.173426" lon="4.496258"/>
            <point xsi:type="esdl:Point" lat="52.173406" lon="4.496207"/>
            <point xsi:type="esdl:Point" lat="52.173377" lon="4.496144"/>
            <point xsi:type="esdl:Point" lat="52.173328" lon="4.49605"/>
            <point xsi:type="esdl:Point" lat="52.173306" lon="4.496003"/>
            <point xsi:type="esdl:Point" lat="52.173284" lon="4.495959"/>
            <point xsi:type="esdl:Point" lat="52.173249" lon="4.495862"/>
            <point xsi:type="esdl:Point" lat="52.173259" lon="4.495754"/>
            <point xsi:type="esdl:Point" lat="52.173231" lon="4.495686"/>
            <point xsi:type="esdl:Point" lat="52.173199" lon="4.495733"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K08-in" name="InPort" carrier="elektriciteit" connectedTo="S07-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K08-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K09" name="Ringkabel 9 (netopening)" capacity="6928203.230275509" length="429.0" state="DISABLED">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.173199" lon="4.495733"/>
            <point xsi:type="esdl:Point" lat="52.173231" lon="4.495686"/>
            <point xsi:type="esdl:Point" lat="52.173259" lon="4.495754"/>
            <point xsi:type="esdl:Point" lat="52.173249" lon="4.495862"/>
            <point xsi:type="esdl:Point" lat="52.173284" lon="4.495959"/>
            <point xsi:type="esdl:Point" lat="52.173306" lon="4.496003"/>
            <point xsi:type="esdl:Point" lat="52.173328" lon="4.49605"/>
            <point xsi:type="esdl:Point" lat="52.173377" lon="4.496144"/>
            <point xsi:type="esdl:Point" lat="52.173406" lon="4.496207"/>
            <point xsi:type="esdl:Point" lat="52.173426" lon="4.496258"/>
            <point xsi:type="esdl:Point" lat="52.173438" lon="4.496291"/>
            <point xsi:type="esdl:Point" lat="52.173449" lon="4.496323"/>
            <point xsi:type="esdl:Point" lat="52.173454" lon="4.496338"/>
            <point xsi:type="esdl:Point" lat="52.173459" lon="4.496356"/>
            <point xsi:type="esdl:Point" lat="52.173495" lon="4.496428"/>
            <point xsi:type="esdl:Point" lat="52.173624" lon="4.496883"/>
            <point xsi:type="esdl:Point" lat="52.173635" lon="4.496919"/>
            <point xsi:type="esdl:Point" lat="52.173648" lon="4.496954"/>
            <point xsi:type="esdl:Point" lat="52.17366" lon="4.496989"/>
            <point xsi:type="esdl:Point" lat="52.173681" lon="4.497044"/>
            <point xsi:type="esdl:Point" lat="52.173909" lon="4.497126"/>
            <point xsi:type="esdl:Point" lat="52.173928" lon="4.497134"/>
            <point xsi:type="esdl:Point" lat="52.174081" lon="4.497602"/>
            <point xsi:type="esdl:Point" lat="52.174105" lon="4.497687"/>
            <point xsi:type="esdl:Point" lat="52.17413" lon="4.497783"/>
            <point xsi:type="esdl:Point" lat="52.174141" lon="4.497819"/>
            <point xsi:type="esdl:Point" lat="52.17413" lon="4.497858"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K09-in" name="InPort" carrier="elektriciteit" connectedTo="S08-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K09-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K10" name="Ringkabel 10" capacity="6928203.230275509" length="4580.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.17413" lon="4.497858"/>
            <point xsi:type="esdl:Point" lat="52.174141" lon="4.497819"/>
            <point xsi:type="esdl:Point" lat="52.174147" lon="4.497848"/>
            <point xsi:type="esdl:Point" lat="52.174158" lon="4.497924"/>
            <point xsi:type="esdl:Point" lat="52.174162" lon="4.497995"/>
            <point xsi:type="esdl:Point" lat="52.17424" lon="4.49808"/>
            <point xsi:type="esdl:Point" lat="52.174227" lon="4.498223"/>
            <point xsi:type="esdl:Point" lat="52.174227" lon="4.49827"/>
            <point xsi:type="esdl:Point" lat="52.174214" lon="4.498412"/>
            <point xsi:type="esdl:Point" lat="52.174202" lon="4.498574"/>
            <point xsi:type="esdl:Point" lat="52.174197" lon="4.498638"/>
            <point xsi:type="esdl:Point" lat="52.174194" lon="4.498683"/>
            <point xsi:type="esdl:Point" lat="52.174205" lon="4.4987"/>
            <point xsi:type="esdl:Point" lat="52.17422" lon="4.498733"/>
            <point xsi:type="esdl:Point" lat="52.174666" lon="4.498873"/>
            <point xsi:type="esdl:Point" lat="52.174354" lon="4.498809"/>
            <point xsi:type="esdl:Point" lat="52.174343" lon="4.498794"/>
            <point xsi:type="esdl:Point" lat="52.17433" lon="4.498769"/>
            <point xsi:type="esdl:Point" lat="52.17432" lon="4.498761"/>
            <point xsi:type="esdl:Point" lat="52.174306" lon="4.498758"/>
            <point xsi:type="esdl:Point" lat="52.174283" lon="4.498747"/>
            <point xsi:type="esdl:Point" lat="52.174255" lon="4.498716"/>
            <point xsi:type="esdl:Point" lat="52.174226" lon="4.498698"/>
            <point xsi:type="esdl:Point" lat="52.174208" lon="4.498689"/>
            <point xsi:type="esdl:Point" lat="52.174196" lon="4.498674"/>
            <point xsi:type="esdl:Point" lat="52.174073" lon="4.498649"/>
            <point xsi:type="esdl:Point" lat="52.174025" lon="4.498682"/>
            <point xsi:type="esdl:Point" lat="52.173992" lon="4.498748"/>
            <point xsi:type="esdl:Point" lat="52.173903" lon="4.498731"/>
            <point xsi:type="esdl:Point" lat="52.173893" lon="4.498736"/>
            <point xsi:type="esdl:Point" lat="52.173771" lon="4.49871"/>
            <point xsi:type="esdl:Point" lat="52.173735" lon="4.498714"/>
            <point xsi:type="esdl:Point" lat="52.173695" lon="4.498709"/>
            <point xsi:type="esdl:Point" lat="52.173476" lon="4.498661"/>
            <point xsi:type="esdl:Point" lat="52.173312" lon="4.498628"/>
            <point xsi:type="esdl:Point" lat="52.173255" lon="4.498615"/>
            <point xsi:type="esdl:Point" lat="52.173207" lon="4.498605"/>
            <point xsi:type="esdl:Point" lat="52.173162" lon="4.498597"/>
            <point xsi:type="esdl:Point" lat="52.172943" lon="4.498551"/>
            <point xsi:type="esdl:Point" lat="52.172847" lon="4.498533"/>
            <point xsi:type="esdl:Point" lat="52.172524" lon="4.498465"/>
            <point xsi:type="esdl:Point" lat="52.172499" lon="4.498457"/>
            <point xsi:type="esdl:Point" lat="52.172383" lon="4.498409"/>
            <point xsi:type="esdl:Point" lat="52.172355" lon="4.498395"/>
            <point xsi:type="esdl:Point" lat="52.172332" lon="4.498382"/>
            <point xsi:type="esdl:Point" lat="52.172309" lon="4.498369"/>
            <point xsi:type="esdl:Point" lat="52.172286" lon="4.498356"/>
            <point xsi:type="esdl:Point" lat="52.172264" lon="4.498343"/>
            <point xsi:type="esdl:Point" lat="52.172241" lon="4.498329"/>
            <point xsi:type="esdl:Point" lat="52.172219" lon="4.498314"/>
            <point xsi:type="esdl:Point" lat="52.172197" lon="4.4983"/>
            <point xsi:type="esdl:Point" lat="52.172124" lon="4.49825"/>
            <point xsi:type="esdl:Point" lat="52.172086" lon="4.498226"/>
            <point xsi:type="esdl:Point" lat="52.172047" lon="4.498204"/>
            <point xsi:type="esdl:Point" lat="52.172019" lon="4.498181"/>
            <point xsi:type="esdl:Point" lat="52.171834" lon="4.498034"/>
            <point xsi:type="esdl:Point" lat="52.171644" lon="4.497856"/>
            <point xsi:type="esdl:Point" lat="52.171583" lon="4.497801"/>
            <point xsi:type="esdl:Point" lat="52.171541" lon="4.497762"/>
            <point xsi:type="esdl:Point" lat="52.171531" lon="4.497753"/>
            <point xsi:type="esdl:Point" lat="52.171544" lon="4.497719"/>
            <point xsi:type="esdl:Point" lat="52.171561" lon="4.497668"/>
            <point xsi:type="esdl:Point" lat="52.171569" lon="4.497646"/>
            <point xsi:type="esdl:Point" lat="52.171576" lon="4.497626"/>
            <point xsi:type="esdl:Point" lat="52.171581" lon="4.497609"/>
            <point xsi:type="esdl:Point" lat="52.171574" lon="4.497569"/>
            <point xsi:type="esdl:Point" lat="52.171563" lon="4.497518"/>
            <point xsi:type="esdl:Point" lat="52.171559" lon="4.497503"/>
            <point xsi:type="esdl:Point" lat="52.171357" lon="4.497357"/>
            <point xsi:type="esdl:Point" lat="52.171322" lon="4.497355"/>
            <point xsi:type="esdl:Point" lat="52.171294" lon="4.49737"/>
            <point xsi:type="esdl:Point" lat="52.17127" lon="4.497376"/>
            <point xsi:type="esdl:Point" lat="52.171261" lon="4.497373"/>
            <point xsi:type="esdl:Point" lat="52.171203" lon="4.497316"/>
            <point xsi:type="esdl:Point" lat="52.171144" lon="4.497262"/>
            <point xsi:type="esdl:Point" lat="52.171127" lon="4.497245"/>
            <point xsi:type="esdl:Point" lat="52.171064" lon="4.497183"/>
            <point xsi:type="esdl:Point" lat="52.171015" lon="4.497117"/>
            <point xsi:type="esdl:Point" lat="52.170967" lon="4.497015"/>
            <point xsi:type="esdl:Point" lat="52.170888" lon="4.496812"/>
            <point xsi:type="esdl:Point" lat="52.170854" lon="4.496733"/>
            <point xsi:type="esdl:Point" lat="52.17079" lon="4.496627"/>
            <point xsi:type="esdl:Point" lat="52.170743" lon="4.496586"/>
            <point xsi:type="esdl:Point" lat="52.170704" lon="4.496558"/>
            <point xsi:type="esdl:Point" lat="52.17066" lon="4.496531"/>
            <point xsi:type="esdl:Point" lat="52.170611" lon="4.496509"/>
            <point xsi:type="esdl:Point" lat="52.170581" lon="4.496507"/>
            <point xsi:type="esdl:Point" lat="52.170489" lon="4.496513"/>
            <point xsi:type="esdl:Point" lat="52.170419" lon="4.496514"/>
            <point xsi:type="esdl:Point" lat="52.170277" lon="4.496519"/>
            <point xsi:type="esdl:Point" lat="52.170259" lon="4.496517"/>
            <point xsi:type="esdl:Point" lat="52.170237" lon="4.4965"/>
            <point xsi:type="esdl:Point" lat="52.170152" lon="4.496404"/>
            <point xsi:type="esdl:Point" lat="52.170021" lon="4.496258"/>
            <point xsi:type="esdl:Point" lat="52.169998" lon="4.496209"/>
            <point xsi:type="esdl:Point" lat="52.16994" lon="4.496084"/>
            <point xsi:type="esdl:Point" lat="52.1699" lon="4.495995"/>
            <point xsi:type="esdl:Point" lat="52.169805" lon="4.495793"/>
            <point xsi:type="esdl:Point" lat="52.169781" lon="4.495743"/>
            <point xsi:type="esdl:Point" lat="52.169733" lon="4.495641"/>
            <point xsi:type="esdl:Point" lat="52.169703" lon="4.495596"/>
            <point xsi:type="esdl:Point" lat="52.169653" lon="4.49551"/>
            <point xsi:type="esdl:Point" lat="52.169607" lon="4.495434"/>
            <point xsi:type="esdl:Point" lat="52.16956" lon="4.495369"/>
            <point xsi:type="esdl:Point" lat="52.169497" lon="4.495299"/>
            <point xsi:type="esdl:Point" lat="52.169453" lon="4.495256"/>
            <point xsi:type="esdl:Point" lat="52.169404" lon="4.495216"/>
            <point xsi:type="esdl:Point" lat="52.169353" lon="4.495171"/>
            <point xsi:type="esdl:Point" lat="52.169263" lon="4.495108"/>
            <point xsi:type="esdl:Point" lat="52.169171" lon="4.495044"/>
            <point xsi:type="esdl:Point" lat="52.169083" lon="4.494981"/>
            <point xsi:type="esdl:Point" lat="52.169006" lon="4.49493"/>
            <point xsi:type="esdl:Point" lat="52.168929" lon="4.494858"/>
            <point xsi:type="esdl:Point" lat="52.16887" lon="4.494831"/>
            <point xsi:type="esdl:Point" lat="52.168798" lon="4.494781"/>
            <point xsi:type="esdl:Point" lat="52.168775" lon="4.494761"/>
            <point xsi:type="esdl:Point" lat="52.168705" lon="4.494731"/>
            <point xsi:type="esdl:Point" lat="52.168647" lon="4.494685"/>
            <point xsi:type="esdl:Point" lat="52.1686" lon="4.494654"/>
            <point xsi:type="esdl:Point" lat="52.16854" lon="4.494614"/>
            <point xsi:type="esdl:Point" lat="52.168234" lon="4.494394"/>
            <point xsi:type="esdl:Point" lat="52.168213" lon="4.494382"/>
            <point xsi:type="esdl:Point" lat="52.168191" lon="4.494354"/>
            <point xsi:type="esdl:Point" lat="52.168137" lon="4.494321"/>
            <point xsi:type="esdl:Point" lat="52.168105" lon="4.494297"/>
            <point xsi:type="esdl:Point" lat="52.16809" lon="4.494364"/>
            <point xsi:type="esdl:Point" lat="52.168071" lon="4.494441"/>
            <point xsi:type="esdl:Point" lat="52.168053" lon="4.494515"/>
            <point xsi:type="esdl:Point" lat="52.168045" lon="4.494546"/>
            <point xsi:type="esdl:Point" lat="52.168032" lon="4.494556"/>
            <point xsi:type="esdl:Point" lat="52.168013" lon="4.49455"/>
            <point xsi:type="esdl:Point" lat="52.168021" lon="4.494561"/>
            <point xsi:type="esdl:Point" lat="52.168031" lon="4.494594"/>
            <point xsi:type="esdl:Point" lat="52.168029" lon="4.494632"/>
            <point xsi:type="esdl:Point" lat="52.168006" lon="4.494787"/>
            <point xsi:type="esdl:Point" lat="52.167987" lon="4.494897"/>
            <point xsi:type="esdl:Point" lat="52.167962" lon="4.495047"/>
            <point xsi:type="esdl:Point" lat="52.16794" lon="4.49518"/>
            <point xsi:type="esdl:Point" lat="52.167921" lon="4.495305"/>
            <point xsi:type="esdl:Point" lat="52.167906" lon="4.495409"/>
            <point xsi:type="esdl:Point" lat="52.167888" lon="4.495555"/>
            <point xsi:type="esdl:Point" lat="52.167895" lon="4.49557"/>
            <point xsi:type="esdl:Point" lat="52.1679" lon="4.495618"/>
            <point xsi:type="esdl:Point" lat="52.167898" lon="4.495652"/>
            <point xsi:type="esdl:Point" lat="52.167888" lon="4.495797"/>
            <point xsi:type="esdl:Point" lat="52.167885" lon="4.49583"/>
            <point xsi:type="esdl:Point" lat="52.167884" lon="4.495846"/>
            <point xsi:type="esdl:Point" lat="52.167882" lon="4.495869"/>
            <point xsi:type="esdl:Point" lat="52.167879" lon="4.495896"/>
            <point xsi:type="esdl:Point" lat="52.167876" lon="4.495921"/>
            <point xsi:type="esdl:Point" lat="52.167874" lon="4.495943"/>
            <point xsi:type="esdl:Point" lat="52.16787" lon="4.495973"/>
            <point xsi:type="esdl:Point" lat="52.167866" lon="4.496004"/>
            <point xsi:type="esdl:Point" lat="52.167856" lon="4.496089"/>
            <point xsi:type="esdl:Point" lat="52.167847" lon="4.496162"/>
            <point xsi:type="esdl:Point" lat="52.167842" lon="4.496208"/>
            <point xsi:type="esdl:Point" lat="52.167836" lon="4.496257"/>
            <point xsi:type="esdl:Point" lat="52.167832" lon="4.496306"/>
            <point xsi:type="esdl:Point" lat="52.167827" lon="4.496355"/>
            <point xsi:type="esdl:Point" lat="52.167824" lon="4.496394"/>
            <point xsi:type="esdl:Point" lat="52.16782" lon="4.496447"/>
            <point xsi:type="esdl:Point" lat="52.167819" lon="4.496473"/>
            <point xsi:type="esdl:Point" lat="52.167817" lon="4.496507"/>
            <point xsi:type="esdl:Point" lat="52.167815" lon="4.496542"/>
            <point xsi:type="esdl:Point" lat="52.167813" lon="4.496576"/>
            <point xsi:type="esdl:Point" lat="52.167812" lon="4.49661"/>
            <point xsi:type="esdl:Point" lat="52.167811" lon="4.496645"/>
            <point xsi:type="esdl:Point" lat="52.167811" lon="4.496688"/>
            <point xsi:type="esdl:Point" lat="52.167811" lon="4.496722"/>
            <point xsi:type="esdl:Point" lat="52.167811" lon="4.49676"/>
            <point xsi:type="esdl:Point" lat="52.167812" lon="4.496796"/>
            <point xsi:type="esdl:Point" lat="52.167814" lon="4.496843"/>
            <point xsi:type="esdl:Point" lat="52.167819" lon="4.496935"/>
            <point xsi:type="esdl:Point" lat="52.167823" lon="4.496986"/>
            <point xsi:type="esdl:Point" lat="52.167826" lon="4.497019"/>
            <point xsi:type="esdl:Point" lat="52.16783" lon="4.497053"/>
            <point xsi:type="esdl:Point" lat="52.167836" lon="4.497107"/>
            <point xsi:type="esdl:Point" lat="52.167842" lon="4.497159"/>
            <point xsi:type="esdl:Point" lat="52.167849" lon="4.497208"/>
            <point xsi:type="esdl:Point" lat="52.167852" lon="4.497232"/>
            <point xsi:type="esdl:Point" lat="52.167863" lon="4.497298"/>
            <point xsi:type="esdl:Point" lat="52.167883" lon="4.497411"/>
            <point xsi:type="esdl:Point" lat="52.167893" lon="4.497476"/>
            <point xsi:type="esdl:Point" lat="52.16791" lon="4.49761"/>
            <point xsi:type="esdl:Point" lat="52.167923" lon="4.497727"/>
            <point xsi:type="esdl:Point" lat="52.167929" lon="4.497796"/>
            <point xsi:type="esdl:Point" lat="52.167936" lon="4.497899"/>
            <point xsi:type="esdl:Point" lat="52.167939" lon="4.497989"/>
            <point xsi:type="esdl:Point" lat="52.16794" lon="4.498071"/>
            <point xsi:type="esdl:Point" lat="52.167941" lon="4.498109"/>
            <point xsi:type="esdl:Point" lat="52.16794" lon="4.498155"/>
            <point xsi:type="esdl:Point" lat="52.16794" lon="4.498194"/>
            <point xsi:type="esdl:Point" lat="52.167939" lon="4.498241"/>
            <point xsi:type="esdl:Point" lat="52.167938" lon="4.498286"/>
            <point xsi:type="esdl:Point" lat="52.167935" lon="4.498353"/>
            <point xsi:type="esdl:Point" lat="52.167934" lon="4.498391"/>
            <point xsi:type="esdl:Point" lat="52.167932" lon="4.498452"/>
            <point xsi:type="esdl:Point" lat="52.16793" lon="4.498502"/>
            <point xsi:type="esdl:Point" lat="52.167928" lon="4.498545"/>
            <point xsi:type="esdl:Point" lat="52.167926" lon="4.498577"/>
            <point xsi:type="esdl:Point" lat="52.167924" lon="4.498644"/>
            <point xsi:type="esdl:Point" lat="52.167923" lon="4.49867"/>
            <point xsi:type="esdl:Point" lat="52.167919" lon="4.498757"/>
            <point xsi:type="esdl:Point" lat="52.167916" lon="4.498843"/>
            <point xsi:type="esdl:Point" lat="52.167913" lon="4.498936"/>
            <point xsi:type="esdl:Point" lat="52.167909" lon="4.499023"/>
            <point xsi:type="esdl:Point" lat="52.167907" lon="4.499116"/>
            <point xsi:type="esdl:Point" lat="52.167924" lon="4.49889"/>
            <point xsi:type="esdl:Point" lat="52.167928" lon="4.498841"/>
            <point xsi:type="esdl:Point" lat="52.167932" lon="4.498792"/>
            <point xsi:type="esdl:Point" lat="52.167886" lon="4.498787"/>
            <point xsi:type="esdl:Point" lat="52.167871" lon="4.498792"/>
            <point xsi:type="esdl:Point" lat="52.16777" lon="4.498828"/>
            <point xsi:type="esdl:Point" lat="52.16759" lon="4.498871"/>
            <point xsi:type="esdl:Point" lat="52.167558" lon="4.498878"/>
            <point xsi:type="esdl:Point" lat="52.167386" lon="4.498914"/>
            <point xsi:type="esdl:Point" lat="52.16725" lon="4.498948"/>
            <point xsi:type="esdl:Point" lat="52.167146" lon="4.498973"/>
            <point xsi:type="esdl:Point" lat="52.167112" lon="4.498981"/>
            <point xsi:type="esdl:Point" lat="52.16709" lon="4.498982"/>
            <point xsi:type="esdl:Point" lat="52.167071" lon="4.498973"/>
            <point xsi:type="esdl:Point" lat="52.166999" lon="4.498937"/>
            <point xsi:type="esdl:Point" lat="52.166987" lon="4.498931"/>
            <point xsi:type="esdl:Point" lat="52.166946" lon="4.49894"/>
            <point xsi:type="esdl:Point" lat="52.166907" lon="4.498951"/>
            <point xsi:type="esdl:Point" lat="52.166851" lon="4.498964"/>
            <point xsi:type="esdl:Point" lat="52.166737" lon="4.498989"/>
            <point xsi:type="esdl:Point" lat="52.166672" lon="4.499006"/>
            <point xsi:type="esdl:Point" lat="52.166425" lon="4.499063"/>
            <point xsi:type="esdl:Point" lat="52.166288" lon="4.499094"/>
            <point xsi:type="esdl:Point" lat="52.16626" lon="4.4991"/>
            <point xsi:type="esdl:Point" lat="52.16624" lon="4.499095"/>
            <point xsi:type="esdl:Point" lat="52.166154" lon="4.499075"/>
            <point xsi:type="esdl:Point" lat="52.166107" lon="4.499065"/>
            <point xsi:type="esdl:Point" lat="52.165981" lon="4.499032"/>
            <point xsi:type="esdl:Point" lat="52.165778" lon="4.498999"/>
            <point xsi:type="esdl:Point" lat="52.165555" lon="4.498953"/>
            <point xsi:type="esdl:Point" lat="52.165156" lon="4.498867"/>
            <point xsi:type="esdl:Point" lat="52.165123" lon="4.49886"/>
            <point xsi:type="esdl:Point" lat="52.165111" lon="4.498858"/>
            <point xsi:type="esdl:Point" lat="52.165077" lon="4.49885"/>
            <point xsi:type="esdl:Point" lat="52.165068" lon="4.498848"/>
            <point xsi:type="esdl:Point" lat="52.16502" lon="4.498839"/>
            <point xsi:type="esdl:Point" lat="52.164904" lon="4.498821"/>
            <point xsi:type="esdl:Point" lat="52.164876" lon="4.498819"/>
            <point xsi:type="esdl:Point" lat="52.164776" lon="4.498818"/>
            <point xsi:type="esdl:Point" lat="52.164741" lon="4.498819"/>
            <point xsi:type="esdl:Point" lat="52.164707" lon="4.498821"/>
            <point xsi:type="esdl:Point" lat="52.164709" lon="4.498845"/>
            <point xsi:type="esdl:Point" lat="52.164712" lon="4.498905"/>
            <point xsi:type="esdl:Point" lat="52.16472" lon="4.499063"/>
            <point xsi:type="esdl:Point" lat="52.16472" lon="4.499104"/>
            <point xsi:type="esdl:Point" lat="52.164633" lon="4.49916"/>
            <point xsi:type="esdl:Point" lat="52.164616" lon="4.499174"/>
            <point xsi:type="esdl:Point" lat="52.164604" lon="4.49919"/>
            <point xsi:type="esdl:Point" lat="52.164541" lon="4.499228"/>
            <point xsi:type="esdl:Point" lat="52.164524" lon="4.49924"/>
            <point xsi:type="esdl:Point" lat="52.16451" lon="4.499247"/>
            <point xsi:type="esdl:Point" lat="52.164408" lon="4.499325"/>
            <point xsi:type="esdl:Point" lat="52.164312" lon="4.4994"/>
            <point xsi:type="esdl:Point" lat="52.164233" lon="4.499466"/>
            <point xsi:type="esdl:Point" lat="52.16411" lon="4.499585"/>
            <point xsi:type="esdl:Point" lat="52.164034" lon="4.499658"/>
            <point xsi:type="esdl:Point" lat="52.163999" lon="4.499692"/>
            <point xsi:type="esdl:Point" lat="52.163985" lon="4.499706"/>
            <point xsi:type="esdl:Point" lat="52.163957" lon="4.499828"/>
            <point xsi:type="esdl:Point" lat="52.163937" lon="4.499918"/>
            <point xsi:type="esdl:Point" lat="52.163904" lon="4.500078"/>
            <point xsi:type="esdl:Point" lat="52.163885" lon="4.500174"/>
            <point xsi:type="esdl:Point" lat="52.163877" lon="4.500184"/>
            <point xsi:type="esdl:Point" lat="52.163874" lon="4.500198"/>
            <point xsi:type="esdl:Point" lat="52.163866" lon="4.50024"/>
            <point xsi:type="esdl:Point" lat="52.163863" lon="4.500254"/>
            <point xsi:type="esdl:Point" lat="52.163844" lon="4.500376"/>
            <point xsi:type="esdl:Point" lat="52.163792" lon="4.500668"/>
            <point xsi:type="esdl:Point" lat="52.16376" lon="4.500776"/>
            <point xsi:type="esdl:Point" lat="52.163755" lon="4.5008"/>
            <point xsi:type="esdl:Point" lat="52.163744" lon="4.500844"/>
            <point xsi:type="esdl:Point" lat="52.163739" lon="4.500867"/>
            <point xsi:type="esdl:Point" lat="52.163731" lon="4.500911"/>
            <point xsi:type="esdl:Point" lat="52.163663" lon="4.501236"/>
            <point xsi:type="esdl:Point" lat="52.16364" lon="4.501349"/>
            <point xsi:type="esdl:Point" lat="52.16356" lon="4.501735"/>
            <point xsi:type="esdl:Point" lat="52.163452" lon="4.502269"/>
            <point xsi:type="esdl:Point" lat="52.163449" lon="4.502283"/>
            <point xsi:type="esdl:Point" lat="52.163442" lon="4.502385"/>
            <point xsi:type="esdl:Point" lat="52.163434" lon="4.502655"/>
            <point xsi:type="esdl:Point" lat="52.163434" lon="4.502689"/>
            <point xsi:type="esdl:Point" lat="52.163439" lon="4.502711"/>
            <point xsi:type="esdl:Point" lat="52.163434" lon="4.502802"/>
            <point xsi:type="esdl:Point" lat="52.163425" lon="4.502816"/>
            <point xsi:type="esdl:Point" lat="52.163424" lon="4.502833"/>
            <point xsi:type="esdl:Point" lat="52.163422" lon="4.502902"/>
            <point xsi:type="esdl:Point" lat="52.163421" lon="4.502946"/>
            <point xsi:type="esdl:Point" lat="52.163428" lon="4.502964"/>
            <point xsi:type="esdl:Point" lat="52.163425" lon="4.503132"/>
            <point xsi:type="esdl:Point" lat="52.163416" lon="4.503795"/>
            <point xsi:type="esdl:Point" lat="52.163414" lon="4.503891"/>
            <point xsi:type="esdl:Point" lat="52.163406" lon="4.503928"/>
            <point xsi:type="esdl:Point" lat="52.163404" lon="4.504076"/>
            <point xsi:type="esdl:Point" lat="52.163419" lon="4.504098"/>
            <point xsi:type="esdl:Point" lat="52.163419" lon="4.504237"/>
            <point xsi:type="esdl:Point" lat="52.163413" lon="4.504634"/>
            <point xsi:type="esdl:Point" lat="52.163414" lon="4.504756"/>
            <point xsi:type="esdl:Point" lat="52.163419" lon="4.504844"/>
            <point xsi:type="esdl:Point" lat="52.163416" lon="4.505014"/>
            <point xsi:type="esdl:Point" lat="52.163381" lon="4.505013"/>
            <point xsi:type="esdl:Point" lat="52.163376" lon="4.505448"/>
            <point xsi:type="esdl:Point" lat="52.163375" lon="4.505464"/>
            <point xsi:type="esdl:Point" lat="52.163367" lon="4.505833"/>
            <point xsi:type="esdl:Point" lat="52.163359" lon="4.506028"/>
            <point xsi:type="esdl:Point" lat="52.163357" lon="4.506229"/>
            <point xsi:type="esdl:Point" lat="52.163387" lon="4.506301"/>
            <point xsi:type="esdl:Point" lat="52.163478" lon="4.506302"/>
            <point xsi:type="esdl:Point" lat="52.163534" lon="4.506303"/>
            <point xsi:type="esdl:Point" lat="52.163535" lon="4.506334"/>
            <point xsi:type="esdl:Point" lat="52.163537" lon="4.50648"/>
            <point xsi:type="esdl:Point" lat="52.163533" lon="4.506674"/>
            <point xsi:type="esdl:Point" lat="52.163533" lon="4.506695"/>
            <point xsi:type="esdl:Point" lat="52.163533" lon="4.506787"/>
            <point xsi:type="esdl:Point" lat="52.163527" lon="4.506969"/>
            <point xsi:type="esdl:Point" lat="52.16353" lon="4.507071"/>
            <point xsi:type="esdl:Point" lat="52.163529" lon="4.507197"/>
            <point xsi:type="esdl:Point" lat="52.16353" lon="4.507242"/>
            <point xsi:type="esdl:Point" lat="52.163525" lon="4.507465"/>
            <point xsi:type="esdl:Point" lat="52.163517" lon="4.507657"/>
            <point xsi:type="esdl:Point" lat="52.163517" lon="4.507757"/>
            <point xsi:type="esdl:Point" lat="52.163514" lon="4.507773"/>
            <point xsi:type="esdl:Point" lat="52.163513" lon="4.507801"/>
            <point xsi:type="esdl:Point" lat="52.163508" lon="4.508007"/>
            <point xsi:type="esdl:Point" lat="52.163494" lon="4.508241"/>
            <point xsi:type="esdl:Point" lat="52.163489" lon="4.508348"/>
            <point xsi:type="esdl:Point" lat="52.163486" lon="4.508406"/>
            <point xsi:type="esdl:Point" lat="52.163473" lon="4.50873"/>
            <point xsi:type="esdl:Point" lat="52.163516" lon="4.508733"/>
            <point xsi:type="esdl:Point" lat="52.163647" lon="4.508744"/>
            <point xsi:type="esdl:Point" lat="52.163712" lon="4.508751"/>
            <point xsi:type="esdl:Point" lat="52.163994" lon="4.508765"/>
            <point xsi:type="esdl:Point" lat="52.164193" lon="4.508782"/>
            <point xsi:type="esdl:Point" lat="52.164298" lon="4.508789"/>
            <point xsi:type="esdl:Point" lat="52.16435" lon="4.508791"/>
            <point xsi:type="esdl:Point" lat="52.164504" lon="4.508801"/>
            <point xsi:type="esdl:Point" lat="52.164628" lon="4.508802"/>
            <point xsi:type="esdl:Point" lat="52.164665" lon="4.508802"/>
            <point xsi:type="esdl:Point" lat="52.164765" lon="4.508805"/>
            <point xsi:type="esdl:Point" lat="52.164818" lon="4.50891"/>
            <point xsi:type="esdl:Point" lat="52.164862" lon="4.508996"/>
            <point xsi:type="esdl:Point" lat="52.164915" lon="4.508996"/>
            <point xsi:type="esdl:Point" lat="52.165035" lon="4.508995"/>
            <point xsi:type="esdl:Point" lat="52.16527" lon="4.508992"/>
            <point xsi:type="esdl:Point" lat="52.165461" lon="4.508996"/>
            <point xsi:type="esdl:Point" lat="52.165589" lon="4.508997"/>
            <point xsi:type="esdl:Point" lat="52.165687" lon="4.508997"/>
            <point xsi:type="esdl:Point" lat="52.165808" lon="4.508991"/>
            <point xsi:type="esdl:Point" lat="52.165941" lon="4.50899"/>
            <point xsi:type="esdl:Point" lat="52.165941" lon="4.509168"/>
            <point xsi:type="esdl:Point" lat="52.165935" lon="4.509214"/>
            <point xsi:type="esdl:Point" lat="52.165923" lon="4.509299"/>
            <point xsi:type="esdl:Point" lat="52.165908" lon="4.509404"/>
            <point xsi:type="esdl:Point" lat="52.16587" lon="4.509689"/>
            <point xsi:type="esdl:Point" lat="52.165846" lon="4.5099"/>
            <point xsi:type="esdl:Point" lat="52.165845" lon="4.509977"/>
            <point xsi:type="esdl:Point" lat="52.165845" lon="4.51012"/>
            <point xsi:type="esdl:Point" lat="52.165844" lon="4.510214"/>
            <point xsi:type="esdl:Point" lat="52.165842" lon="4.510433"/>
            <point xsi:type="esdl:Point" lat="52.165842" lon="4.510469"/>
            <point xsi:type="esdl:Point" lat="52.165842" lon="4.510497"/>
            <point xsi:type="esdl:Point" lat="52.165896" lon="4.510512"/>
            <point xsi:type="esdl:Point" lat="52.16591" lon="4.510599"/>
            <point xsi:type="esdl:Point" lat="52.165909" lon="4.510648"/>
            <point xsi:type="esdl:Point" lat="52.165917" lon="4.510674"/>
            <point xsi:type="esdl:Point" lat="52.165916" lon="4.510739"/>
            <point xsi:type="esdl:Point" lat="52.165911" lon="4.511149"/>
            <point xsi:type="esdl:Point" lat="52.165911" lon="4.511584"/>
            <point xsi:type="esdl:Point" lat="52.165911" lon="4.511676"/>
            <point xsi:type="esdl:Point" lat="52.16591" lon="4.511899"/>
            <point xsi:type="esdl:Point" lat="52.16591" lon="4.511996"/>
            <point xsi:type="esdl:Point" lat="52.16591" lon="4.512077"/>
            <point xsi:type="esdl:Point" lat="52.165958" lon="4.51206"/>
            <point xsi:type="esdl:Point" lat="52.165982" lon="4.512136"/>
            <point xsi:type="esdl:Point" lat="52.166026" lon="4.512279"/>
            <point xsi:type="esdl:Point" lat="52.166055" lon="4.512371"/>
            <point xsi:type="esdl:Point" lat="52.166116" lon="4.512349"/>
            <point xsi:type="esdl:Point" lat="52.166151" lon="4.512336"/>
            <point xsi:type="esdl:Point" lat="52.166252" lon="4.512305"/>
            <point xsi:type="esdl:Point" lat="52.16635" lon="4.512273"/>
            <point xsi:type="esdl:Point" lat="52.166385" lon="4.512262"/>
            <point xsi:type="esdl:Point" lat="52.166417" lon="4.512249"/>
            <point xsi:type="esdl:Point" lat="52.166449" lon="4.512229"/>
            <point xsi:type="esdl:Point" lat="52.166487" lon="4.512217"/>
            <point xsi:type="esdl:Point" lat="52.166582" lon="4.512183"/>
            <point xsi:type="esdl:Point" lat="52.16665" lon="4.512154"/>
            <point xsi:type="esdl:Point" lat="52.166675" lon="4.512141"/>
            <point xsi:type="esdl:Point" lat="52.166719" lon="4.512126"/>
            <point xsi:type="esdl:Point" lat="52.166855" lon="4.512066"/>
            <point xsi:type="esdl:Point" lat="52.166887" lon="4.512049"/>
            <point xsi:type="esdl:Point" lat="52.166941" lon="4.512022"/>
            <point xsi:type="esdl:Point" lat="52.167064" lon="4.511954"/>
            <point xsi:type="esdl:Point" lat="52.167076" lon="4.51195"/>
            <point xsi:type="esdl:Point" lat="52.167118" lon="4.511925"/>
            <point xsi:type="esdl:Point" lat="52.167192" lon="4.511881"/>
            <point xsi:type="esdl:Point" lat="52.167257" lon="4.511841"/>
            <point xsi:type="esdl:Point" lat="52.167277" lon="4.511826"/>
            <point xsi:type="esdl:Point" lat="52.167324" lon="4.511802"/>
            <point xsi:type="esdl:Point" lat="52.167361" lon="4.511779"/>
            <point xsi:type="esdl:Point" lat="52.167392" lon="4.51177"/>
            <point xsi:type="esdl:Point" lat="52.167453" lon="4.511726"/>
            <point xsi:type="esdl:Point" lat="52.167503" lon="4.511681"/>
            <point xsi:type="esdl:Point" lat="52.167649" lon="4.511586"/>
            <point xsi:type="esdl:Point" lat="52.167659" lon="4.511579"/>
            <point xsi:type="esdl:Point" lat="52.16781" lon="4.511476"/>
            <point xsi:type="esdl:Point" lat="52.167863" lon="4.511439"/>
            <point xsi:type="esdl:Point" lat="52.16804" lon="4.511322"/>
            <point xsi:type="esdl:Point" lat="52.168115" lon="4.511276"/>
            <point xsi:type="esdl:Point" lat="52.168321" lon="4.511138"/>
            <point xsi:type="esdl:Point" lat="52.168511" lon="4.511019"/>
            <point xsi:type="esdl:Point" lat="52.16853" lon="4.511077"/>
            <point xsi:type="esdl:Point" lat="52.168594" lon="4.511042"/>
            <point xsi:type="esdl:Point" lat="52.168659" lon="4.510999"/>
            <point xsi:type="esdl:Point" lat="52.168725" lon="4.510954"/>
            <point xsi:type="esdl:Point" lat="52.168775" lon="4.510921"/>
            <point xsi:type="esdl:Point" lat="52.1689" lon="4.510837"/>
            <point xsi:type="esdl:Point" lat="52.168932" lon="4.510816"/>
            <point xsi:type="esdl:Point" lat="52.168971" lon="4.51079"/>
            <point xsi:type="esdl:Point" lat="52.168957" lon="4.510715"/>
            <point xsi:type="esdl:Point" lat="52.168926" lon="4.510593"/>
            <point xsi:type="esdl:Point" lat="52.168913" lon="4.510544"/>
            <point xsi:type="esdl:Point" lat="52.168858" lon="4.510328"/>
            <point xsi:type="esdl:Point" lat="52.168853" lon="4.510309"/>
            <point xsi:type="esdl:Point" lat="52.16884" lon="4.510258"/>
            <point xsi:type="esdl:Point" lat="52.168874" lon="4.510227"/>
            <point xsi:type="esdl:Point" lat="52.168934" lon="4.510186"/>
            <point xsi:type="esdl:Point" lat="52.169165" lon="4.510031"/>
            <point xsi:type="esdl:Point" lat="52.169255" lon="4.509972"/>
            <point xsi:type="esdl:Point" lat="52.169291" lon="4.509946"/>
            <point xsi:type="esdl:Point" lat="52.16939" lon="4.50988"/>
            <point xsi:type="esdl:Point" lat="52.169459" lon="4.509837"/>
            <point xsi:type="esdl:Point" lat="52.169483" lon="4.509915"/>
            <point xsi:type="esdl:Point" lat="52.169588" lon="4.509888"/>
            <point xsi:type="esdl:Point" lat="52.169686" lon="4.509866"/>
            <point xsi:type="esdl:Point" lat="52.169782" lon="4.509854"/>
            <point xsi:type="esdl:Point" lat="52.169887" lon="4.509846"/>
            <point xsi:type="esdl:Point" lat="52.169909" lon="4.509844"/>
            <point xsi:type="esdl:Point" lat="52.169997" lon="4.509838"/>
            <point xsi:type="esdl:Point" lat="52.170113" lon="4.509832"/>
            <point xsi:type="esdl:Point" lat="52.170319" lon="4.509822"/>
            <point xsi:type="esdl:Point" lat="52.170491" lon="4.509812"/>
            <point xsi:type="esdl:Point" lat="52.170692" lon="4.509804"/>
            <point xsi:type="esdl:Point" lat="52.170846" lon="4.509797"/>
            <point xsi:type="esdl:Point" lat="52.170976" lon="4.50979"/>
            <point xsi:type="esdl:Point" lat="52.171008" lon="4.509789"/>
            <point xsi:type="esdl:Point" lat="52.171039" lon="4.509788"/>
            <point xsi:type="esdl:Point" lat="52.171079" lon="4.509789"/>
            <point xsi:type="esdl:Point" lat="52.171125" lon="4.509791"/>
            <point xsi:type="esdl:Point" lat="52.171165" lon="4.509792"/>
            <point xsi:type="esdl:Point" lat="52.171208" lon="4.509793"/>
            <point xsi:type="esdl:Point" lat="52.17127" lon="4.509796"/>
            <point xsi:type="esdl:Point" lat="52.171309" lon="4.509795"/>
            <point xsi:type="esdl:Point" lat="52.171401" lon="4.509794"/>
            <point xsi:type="esdl:Point" lat="52.171439" lon="4.509791"/>
            <point xsi:type="esdl:Point" lat="52.171563" lon="4.509781"/>
            <point xsi:type="esdl:Point" lat="52.17163" lon="4.509773"/>
            <point xsi:type="esdl:Point" lat="52.171655" lon="4.509769"/>
            <point xsi:type="esdl:Point" lat="52.171654" lon="4.50975"/>
            <point xsi:type="esdl:Point" lat="52.171723" lon="4.509745"/>
            <point xsi:type="esdl:Point" lat="52.171736" lon="4.509744"/>
            <point xsi:type="esdl:Point" lat="52.171759" lon="4.509744"/>
            <point xsi:type="esdl:Point" lat="52.172134" lon="4.509732"/>
            <point xsi:type="esdl:Point" lat="52.172203" lon="4.509724"/>
            <point xsi:type="esdl:Point" lat="52.172204" lon="4.509691"/>
            <point xsi:type="esdl:Point" lat="52.172222" lon="4.50958"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K10-in" name="InPort" carrier="elektriciteit" connectedTo="S09-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K10-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K11" name="Ringkabel 11" capacity="6928203.230275509" length="302.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.172222" lon="4.50958"/>
            <point xsi:type="esdl:Point" lat="52.172204" lon="4.509691"/>
            <point xsi:type="esdl:Point" lat="52.172203" lon="4.509724"/>
            <point xsi:type="esdl:Point" lat="52.172233" lon="4.509723"/>
            <point xsi:type="esdl:Point" lat="52.172245" lon="4.509723"/>
            <point xsi:type="esdl:Point" lat="52.172318" lon="4.509719"/>
            <point xsi:type="esdl:Point" lat="52.172375" lon="4.509719"/>
            <point xsi:type="esdl:Point" lat="52.172524" lon="4.509713"/>
            <point xsi:type="esdl:Point" lat="52.172533" lon="4.509713"/>
            <point xsi:type="esdl:Point" lat="52.172619" lon="4.509709"/>
            <point xsi:type="esdl:Point" lat="52.1727" lon="4.509706"/>
            <point xsi:type="esdl:Point" lat="52.172755" lon="4.509662"/>
            <point xsi:type="esdl:Point" lat="52.172758" lon="4.509542"/>
            <point xsi:type="esdl:Point" lat="52.172732" lon="4.509541"/>
            <point xsi:type="esdl:Point" lat="52.172732" lon="4.509521"/>
            <point xsi:type="esdl:Point" lat="52.172733" lon="4.509477"/>
            <point xsi:type="esdl:Point" lat="52.172734" lon="4.509439"/>
            <point xsi:type="esdl:Point" lat="52.172745" lon="4.509065"/>
            <point xsi:type="esdl:Point" lat="52.172749" lon="4.508928"/>
            <point xsi:type="esdl:Point" lat="52.172776" lon="4.50893"/>
            <point xsi:type="esdl:Point" lat="52.172789" lon="4.508931"/>
            <point xsi:type="esdl:Point" lat="52.17283" lon="4.508935"/>
            <point xsi:type="esdl:Point" lat="52.172841" lon="4.508935"/>
            <point xsi:type="esdl:Point" lat="52.172844" lon="4.508914"/>
            <point xsi:type="esdl:Point" lat="52.172848" lon="4.508896"/>
            <point xsi:type="esdl:Point" lat="52.172852" lon="4.508878"/>
            <point xsi:type="esdl:Point" lat="52.172858" lon="4.50886"/>
            <point xsi:type="esdl:Point" lat="52.172684" lon="4.506517"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K11-in" name="InPort" carrier="elektriciteit" connectedTo="S10-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K11-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K12" name="Ringkabel 12" capacity="6928203.230275509" length="638.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.172684" lon="4.506517"/>
            <point xsi:type="esdl:Point" lat="52.172875" lon="4.508838"/>
            <point xsi:type="esdl:Point" lat="52.172978" lon="4.508843"/>
            <point xsi:type="esdl:Point" lat="52.173086" lon="4.508849"/>
            <point xsi:type="esdl:Point" lat="52.173098" lon="4.508865"/>
            <point xsi:type="esdl:Point" lat="52.173156" lon="4.50917"/>
            <point xsi:type="esdl:Point" lat="52.17317" lon="4.509226"/>
            <point xsi:type="esdl:Point" lat="52.17319" lon="4.509274"/>
            <point xsi:type="esdl:Point" lat="52.173205" lon="4.509289"/>
            <point xsi:type="esdl:Point" lat="52.173232" lon="4.509305"/>
            <point xsi:type="esdl:Point" lat="52.173241" lon="4.509308"/>
            <point xsi:type="esdl:Point" lat="52.173268" lon="4.509315"/>
            <point xsi:type="esdl:Point" lat="52.173314" lon="4.509326"/>
            <point xsi:type="esdl:Point" lat="52.173435" lon="4.509356"/>
            <point xsi:type="esdl:Point" lat="52.173584" lon="4.509393"/>
            <point xsi:type="esdl:Point" lat="52.173636" lon="4.509384"/>
            <point xsi:type="esdl:Point" lat="52.173724" lon="4.509362"/>
            <point xsi:type="esdl:Point" lat="52.173842" lon="4.509337"/>
            <point xsi:type="esdl:Point" lat="52.173874" lon="4.509314"/>
            <point xsi:type="esdl:Point" lat="52.173896" lon="4.509374"/>
            <point xsi:type="esdl:Point" lat="52.173905" lon="4.509489"/>
            <point xsi:type="esdl:Point" lat="52.173909" lon="4.509514"/>
            <point xsi:type="esdl:Point" lat="52.173913" lon="4.5096"/>
            <point xsi:type="esdl:Point" lat="52.174275" lon="4.509525"/>
            <point xsi:type="esdl:Point" lat="52.174407" lon="4.509497"/>
            <point xsi:type="esdl:Point" lat="52.174473" lon="4.509487"/>
            <point xsi:type="esdl:Point" lat="52.174493" lon="4.509508"/>
            <point xsi:type="esdl:Point" lat="52.174526" lon="4.509525"/>
            <point xsi:type="esdl:Point" lat="52.174663" lon="4.509496"/>
            <point xsi:type="esdl:Point" lat="52.174707" lon="4.509458"/>
            <point xsi:type="esdl:Point" lat="52.174705" lon="4.509439"/>
            <point xsi:type="esdl:Point" lat="52.174703" lon="4.509385"/>
            <point xsi:type="esdl:Point" lat="52.174702" lon="4.509364"/>
            <point xsi:type="esdl:Point" lat="52.174698" lon="4.509307"/>
            <point xsi:type="esdl:Point" lat="52.17472" lon="4.509254"/>
            <point xsi:type="esdl:Point" lat="52.174717" lon="4.509236"/>
            <point xsi:type="esdl:Point" lat="52.174715" lon="4.5092"/>
            <point xsi:type="esdl:Point" lat="52.174703" lon="4.509042"/>
            <point xsi:type="esdl:Point" lat="52.174696" lon="4.508952"/>
            <point xsi:type="esdl:Point" lat="52.174659" lon="4.508929"/>
            <point xsi:type="esdl:Point" lat="52.174623" lon="4.50847"/>
            <point xsi:type="esdl:Point" lat="52.174606" lon="4.508256"/>
            <point xsi:type="esdl:Point" lat="52.174599" lon="4.508172"/>
            <point xsi:type="esdl:Point" lat="52.174626" lon="4.508166"/>
            <point xsi:type="esdl:Point" lat="52.17462" lon="4.508097"/>
            <point xsi:type="esdl:Point" lat="52.174633" lon="4.508094"/>
            <point xsi:type="esdl:Point" lat="52.174628" lon="4.508053"/>
            <point xsi:type="esdl:Point" lat="52.174624" lon="4.507996"/>
            <point xsi:type="esdl:Point" lat="52.174616" lon="4.507881"/>
            <point xsi:type="esdl:Point" lat="52.173604" lon="4.507202"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K12-in" name="InPort" carrier="elektriciteit" connectedTo="S11-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K12-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K13" name="Ringkabel 13" capacity="6928203.230275509" length="205.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.173604" lon="4.507202"/>
            <point xsi:type="esdl:Point" lat="52.174616" lon="4.507881"/>
            <point xsi:type="esdl:Point" lat="52.174665" lon="4.507856"/>
            <point xsi:type="esdl:Point" lat="52.174817" lon="4.507875"/>
            <point xsi:type="esdl:Point" lat="52.174843" lon="4.507867"/>
            <point xsi:type="esdl:Point" lat="52.174859" lon="4.50786"/>
            <point xsi:type="esdl:Point" lat="52.174884" lon="4.507708"/>
            <point xsi:type="esdl:Point" lat="52.174906" lon="4.507579"/>
            <point xsi:type="esdl:Point" lat="52.17496" lon="4.507607"/>
            <point xsi:type="esdl:Point" lat="52.175054" lon="4.507593"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K13-in" name="InPort" carrier="elektriciteit" connectedTo="S12-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K13-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K14" name="Ringkabel 14" capacity="6928203.230275509" length="292.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.175054" lon="4.507593"/>
            <point xsi:type="esdl:Point" lat="52.17496" lon="4.507607"/>
            <point xsi:type="esdl:Point" lat="52.174906" lon="4.507579"/>
            <point xsi:type="esdl:Point" lat="52.174884" lon="4.507708"/>
            <point xsi:type="esdl:Point" lat="52.174859" lon="4.50786"/>
            <point xsi:type="esdl:Point" lat="52.174843" lon="4.507867"/>
            <point xsi:type="esdl:Point" lat="52.174825" lon="4.507876"/>
            <point xsi:type="esdl:Point" lat="52.174665" lon="4.507856"/>
            <point xsi:type="esdl:Point" lat="52.174616" lon="4.507881"/>
            <point xsi:type="esdl:Point" lat="52.174624" lon="4.507996"/>
            <point xsi:type="esdl:Point" lat="52.174628" lon="4.508053"/>
            <point xsi:type="esdl:Point" lat="52.174633" lon="4.508094"/>
            <point xsi:type="esdl:Point" lat="52.17462" lon="4.508097"/>
            <point xsi:type="esdl:Point" lat="52.174626" lon="4.508166"/>
            <point xsi:type="esdl:Point" lat="52.174599" lon="4.508172"/>
            <point xsi:type="esdl:Point" lat="52.174606" lon="4.508256"/>
            <point xsi:type="esdl:Point" lat="52.174623" lon="4.50847"/>
            <point xsi:type="esdl:Point" lat="52.174658" lon="4.508916"/>
            <point xsi:type="esdl:Point" lat="52.174696" lon="4.508952"/>
            <point xsi:type="esdl:Point" lat="52.174703" lon="4.509042"/>
            <point xsi:type="esdl:Point" lat="52.174715" lon="4.5092"/>
            <point xsi:type="esdl:Point" lat="52.174717" lon="4.509236"/>
            <point xsi:type="esdl:Point" lat="52.17472" lon="4.509254"/>
            <point xsi:type="esdl:Point" lat="52.174698" lon="4.509307"/>
            <point xsi:type="esdl:Point" lat="52.174702" lon="4.509364"/>
            <point xsi:type="esdl:Point" lat="52.174703" lon="4.509385"/>
            <point xsi:type="esdl:Point" lat="52.174705" lon="4.509439"/>
            <point xsi:type="esdl:Point" lat="52.174707" lon="4.509458"/>
            <point xsi:type="esdl:Point" lat="52.174663" lon="4.509496"/>
            <point xsi:type="esdl:Point" lat="52.174526" lon="4.509525"/>
            <point xsi:type="esdl:Point" lat="52.174493" lon="4.509508"/>
            <point xsi:type="esdl:Point" lat="52.174473" lon="4.509487"/>
            <point xsi:type="esdl:Point" lat="52.174407" lon="4.509497"/>
            <point xsi:type="esdl:Point" lat="52.174275" lon="4.509525"/>
            <point xsi:type="esdl:Point" lat="52.173913" lon="4.5096"/>
            <point xsi:type="esdl:Point" lat="52.173907" lon="4.509518"/>
            <point xsi:type="esdl:Point" lat="52.173909" lon="4.509514"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K14-in" name="InPort" carrier="elektriciteit" connectedTo="S13-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K14-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K15" name="Ringkabel 15" capacity="6928203.230275509" length="168.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.173909" lon="4.509514"/>
            <point xsi:type="esdl:Point" lat="52.173905" lon="4.509489"/>
            <point xsi:type="esdl:Point" lat="52.173896" lon="4.509374"/>
            <point xsi:type="esdl:Point" lat="52.173882" lon="4.509309"/>
            <point xsi:type="esdl:Point" lat="52.173842" lon="4.509337"/>
            <point xsi:type="esdl:Point" lat="52.173724" lon="4.509362"/>
            <point xsi:type="esdl:Point" lat="52.173636" lon="4.509384"/>
            <point xsi:type="esdl:Point" lat="52.173584" lon="4.509393"/>
            <point xsi:type="esdl:Point" lat="52.173435" lon="4.509356"/>
            <point xsi:type="esdl:Point" lat="52.173314" lon="4.509326"/>
            <point xsi:type="esdl:Point" lat="52.173268" lon="4.509315"/>
            <point xsi:type="esdl:Point" lat="52.173241" lon="4.509308"/>
            <point xsi:type="esdl:Point" lat="52.173232" lon="4.509305"/>
            <point xsi:type="esdl:Point" lat="52.17322" lon="4.5093"/>
            <point xsi:type="esdl:Point" lat="52.17319" lon="4.509274"/>
            <point xsi:type="esdl:Point" lat="52.17317" lon="4.509226"/>
            <point xsi:type="esdl:Point" lat="52.173156" lon="4.50917"/>
            <point xsi:type="esdl:Point" lat="52.173098" lon="4.508865"/>
            <point xsi:type="esdl:Point" lat="52.173095" lon="4.50885"/>
            <point xsi:type="esdl:Point" lat="52.172978" lon="4.508843"/>
            <point xsi:type="esdl:Point" lat="52.172875" lon="4.508838"/>
            <point xsi:type="esdl:Point" lat="52.172852" lon="4.508878"/>
            <point xsi:type="esdl:Point" lat="52.172848" lon="4.508896"/>
            <point xsi:type="esdl:Point" lat="52.172844" lon="4.508914"/>
            <point xsi:type="esdl:Point" lat="52.172841" lon="4.508935"/>
            <point xsi:type="esdl:Point" lat="52.17283" lon="4.508935"/>
            <point xsi:type="esdl:Point" lat="52.172789" lon="4.508931"/>
            <point xsi:type="esdl:Point" lat="52.172776" lon="4.50893"/>
            <point xsi:type="esdl:Point" lat="52.172749" lon="4.508928"/>
            <point xsi:type="esdl:Point" lat="52.172726" lon="4.508934"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K15-in" name="InPort" carrier="elektriciteit" connectedTo="S14-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K15-uit" name="OutPort" carrier="elektriciteit" connectedTo="S15-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K16" name="Ringkabel 16" capacity="6928203.230275509" length="188.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.172726" lon="4.508934"/>
            <point xsi:type="esdl:Point" lat="52.172749" lon="4.508928"/>
            <point xsi:type="esdl:Point" lat="52.172745" lon="4.509065"/>
            <point xsi:type="esdl:Point" lat="52.172734" lon="4.509439"/>
            <point xsi:type="esdl:Point" lat="52.172733" lon="4.509477"/>
            <point xsi:type="esdl:Point" lat="52.172732" lon="4.509521"/>
            <point xsi:type="esdl:Point" lat="52.172732" lon="4.509541"/>
            <point xsi:type="esdl:Point" lat="52.172758" lon="4.509542"/>
            <point xsi:type="esdl:Point" lat="52.172755" lon="4.509654"/>
            <point xsi:type="esdl:Point" lat="52.1727" lon="4.509706"/>
            <point xsi:type="esdl:Point" lat="52.172619" lon="4.509709"/>
            <point xsi:type="esdl:Point" lat="52.172533" lon="4.509713"/>
            <point xsi:type="esdl:Point" lat="52.172524" lon="4.509713"/>
            <point xsi:type="esdl:Point" lat="52.172375" lon="4.509719"/>
            <point xsi:type="esdl:Point" lat="52.172318" lon="4.509719"/>
            <point xsi:type="esdl:Point" lat="52.172245" lon="4.509723"/>
            <point xsi:type="esdl:Point" lat="52.172233" lon="4.509723"/>
            <point xsi:type="esdl:Point" lat="52.172203" lon="4.509724"/>
            <point xsi:type="esdl:Point" lat="52.172211" lon="4.509792"/>
            <point xsi:type="esdl:Point" lat="52.172223" lon="4.510142"/>
            <point xsi:type="esdl:Point" lat="52.172226" lon="4.510231"/>
            <point xsi:type="esdl:Point" lat="52.17216" lon="4.510233"/>
            <point xsi:type="esdl:Point" lat="52.172173" lon="4.510439"/>
            <point xsi:type="esdl:Point" lat="52.172139" lon="4.510454"/>
            <point xsi:type="esdl:Point" lat="52.172122" lon="4.510462"/>
            <point xsi:type="esdl:Point" lat="52.172149" lon="4.510619"/>
            <point xsi:type="esdl:Point" lat="52.172156" lon="4.510633"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K16-in" name="InPort" carrier="elektriciteit" connectedTo="S15-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K16-uit" name="OutPort" carrier="elektriciteit" connectedTo="S16-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K17" name="Ringkabel 17" capacity="6928203.230275509" length="204.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.172156" lon="4.510633"/>
            <point xsi:type="esdl:Point" lat="52.172154" lon="4.510647"/>
            <point xsi:type="esdl:Point" lat="52.17216" lon="4.51066"/>
            <point xsi:type="esdl:Point" lat="52.172208" lon="4.510636"/>
            <point xsi:type="esdl:Point" lat="52.172231" lon="4.510625"/>
            <point xsi:type="esdl:Point" lat="52.172296" lon="4.510652"/>
            <point xsi:type="esdl:Point" lat="52.172706" lon="4.510822"/>
            <point xsi:type="esdl:Point" lat="52.172782" lon="4.510854"/>
            <point xsi:type="esdl:Point" lat="52.173014" lon="4.51095"/>
            <point xsi:type="esdl:Point" lat="52.173114" lon="4.510933"/>
            <point xsi:type="esdl:Point" lat="52.173247" lon="4.51091"/>
            <point xsi:type="esdl:Point" lat="52.173261" lon="4.510907"/>
            <point xsi:type="esdl:Point" lat="52.173266" lon="4.510872"/>
            <point xsi:type="esdl:Point" lat="52.173412" lon="4.510806"/>
            <point xsi:type="esdl:Point" lat="52.173812" lon="4.510624"/>
            <point xsi:type="esdl:Point" lat="52.173881" lon="4.510594"/>
            <point xsi:type="esdl:Point" lat="52.173878" lon="4.510575"/>
            <point xsi:type="esdl:Point" lat="52.17388" lon="4.51057"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K17-in" name="InPort" carrier="elektriciteit" connectedTo="S16-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K17-uit" name="OutPort" carrier="elektriciteit" connectedTo="S17-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K18" name="Ringkabel 18" capacity="6928203.230275509" length="3506.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.17388" lon="4.51057"/>
            <point xsi:type="esdl:Point" lat="52.173881" lon="4.510594"/>
            <point xsi:type="esdl:Point" lat="52.173812" lon="4.510624"/>
            <point xsi:type="esdl:Point" lat="52.173412" lon="4.510806"/>
            <point xsi:type="esdl:Point" lat="52.173266" lon="4.510872"/>
            <point xsi:type="esdl:Point" lat="52.173261" lon="4.510907"/>
            <point xsi:type="esdl:Point" lat="52.173247" lon="4.51091"/>
            <point xsi:type="esdl:Point" lat="52.173114" lon="4.510933"/>
            <point xsi:type="esdl:Point" lat="52.173014" lon="4.51095"/>
            <point xsi:type="esdl:Point" lat="52.172782" lon="4.510854"/>
            <point xsi:type="esdl:Point" lat="52.172706" lon="4.510822"/>
            <point xsi:type="esdl:Point" lat="52.172296" lon="4.510652"/>
            <point xsi:type="esdl:Point" lat="52.172231" lon="4.510625"/>
            <point xsi:type="esdl:Point" lat="52.172208" lon="4.510636"/>
            <point xsi:type="esdl:Point" lat="52.17216" lon="4.51066"/>
            <point xsi:type="esdl:Point" lat="52.172154" lon="4.510647"/>
            <point xsi:type="esdl:Point" lat="52.172156" lon="4.510633"/>
            <point xsi:type="esdl:Point" lat="52.172149" lon="4.510619"/>
            <point xsi:type="esdl:Point" lat="52.172122" lon="4.510462"/>
            <point xsi:type="esdl:Point" lat="52.172139" lon="4.510454"/>
            <point xsi:type="esdl:Point" lat="52.172173" lon="4.510439"/>
            <point xsi:type="esdl:Point" lat="52.17216" lon="4.510233"/>
            <point xsi:type="esdl:Point" lat="52.172226" lon="4.510231"/>
            <point xsi:type="esdl:Point" lat="52.172223" lon="4.510142"/>
            <point xsi:type="esdl:Point" lat="52.172211" lon="4.509792"/>
            <point xsi:type="esdl:Point" lat="52.172203" lon="4.509724"/>
            <point xsi:type="esdl:Point" lat="52.172134" lon="4.509732"/>
            <point xsi:type="esdl:Point" lat="52.171759" lon="4.509744"/>
            <point xsi:type="esdl:Point" lat="52.171736" lon="4.509744"/>
            <point xsi:type="esdl:Point" lat="52.171723" lon="4.509745"/>
            <point xsi:type="esdl:Point" lat="52.171662" lon="4.509749"/>
            <point xsi:type="esdl:Point" lat="52.171655" lon="4.509769"/>
            <point xsi:type="esdl:Point" lat="52.17163" lon="4.509773"/>
            <point xsi:type="esdl:Point" lat="52.171563" lon="4.509781"/>
            <point xsi:type="esdl:Point" lat="52.171439" lon="4.509791"/>
            <point xsi:type="esdl:Point" lat="52.171401" lon="4.509794"/>
            <point xsi:type="esdl:Point" lat="52.171309" lon="4.509795"/>
            <point xsi:type="esdl:Point" lat="52.17127" lon="4.509796"/>
            <point xsi:type="esdl:Point" lat="52.171208" lon="4.509793"/>
            <point xsi:type="esdl:Point" lat="52.171165" lon="4.509792"/>
            <point xsi:type="esdl:Point" lat="52.171125" lon="4.509791"/>
            <point xsi:type="esdl:Point" lat="52.171079" lon="4.509789"/>
            <point xsi:type="esdl:Point" lat="52.171039" lon="4.509788"/>
            <point xsi:type="esdl:Point" lat="52.171008" lon="4.509789"/>
            <point xsi:type="esdl:Point" lat="52.170976" lon="4.50979"/>
            <point xsi:type="esdl:Point" lat="52.170846" lon="4.509797"/>
            <point xsi:type="esdl:Point" lat="52.170692" lon="4.509804"/>
            <point xsi:type="esdl:Point" lat="52.170491" lon="4.509812"/>
            <point xsi:type="esdl:Point" lat="52.170319" lon="4.509822"/>
            <point xsi:type="esdl:Point" lat="52.170113" lon="4.509832"/>
            <point xsi:type="esdl:Point" lat="52.169997" lon="4.509838"/>
            <point xsi:type="esdl:Point" lat="52.169909" lon="4.509844"/>
            <point xsi:type="esdl:Point" lat="52.169887" lon="4.509846"/>
            <point xsi:type="esdl:Point" lat="52.169782" lon="4.509854"/>
            <point xsi:type="esdl:Point" lat="52.169686" lon="4.509866"/>
            <point xsi:type="esdl:Point" lat="52.169588" lon="4.509888"/>
            <point xsi:type="esdl:Point" lat="52.169483" lon="4.509915"/>
            <point xsi:type="esdl:Point" lat="52.169459" lon="4.509837"/>
            <point xsi:type="esdl:Point" lat="52.16939" lon="4.50988"/>
            <point xsi:type="esdl:Point" lat="52.169291" lon="4.509946"/>
            <point xsi:type="esdl:Point" lat="52.169255" lon="4.509972"/>
            <point xsi:type="esdl:Point" lat="52.169165" lon="4.510031"/>
            <point xsi:type="esdl:Point" lat="52.168934" lon="4.510186"/>
            <point xsi:type="esdl:Point" lat="52.168874" lon="4.510227"/>
            <point xsi:type="esdl:Point" lat="52.16884" lon="4.510258"/>
            <point xsi:type="esdl:Point" lat="52.168853" lon="4.510309"/>
            <point xsi:type="esdl:Point" lat="52.168858" lon="4.510328"/>
            <point xsi:type="esdl:Point" lat="52.168913" lon="4.510544"/>
            <point xsi:type="esdl:Point" lat="52.168926" lon="4.510593"/>
            <point xsi:type="esdl:Point" lat="52.168957" lon="4.510715"/>
            <point xsi:type="esdl:Point" lat="52.168971" lon="4.51079"/>
            <point xsi:type="esdl:Point" lat="52.168932" lon="4.510816"/>
            <point xsi:type="esdl:Point" lat="52.1689" lon="4.510837"/>
            <point xsi:type="esdl:Point" lat="52.168775" lon="4.510921"/>
            <point xsi:type="esdl:Point" lat="52.168725" lon="4.510954"/>
            <point xsi:type="esdl:Point" lat="52.168659" lon="4.510999"/>
            <point xsi:type="esdl:Point" lat="52.168594" lon="4.511042"/>
            <point xsi:type="esdl:Point" lat="52.16853" lon="4.511077"/>
            <point xsi:type="esdl:Point" lat="52.168511" lon="4.511019"/>
            <point xsi:type="esdl:Point" lat="52.168321" lon="4.511138"/>
            <point xsi:type="esdl:Point" lat="52.168115" lon="4.511276"/>
            <point xsi:type="esdl:Point" lat="52.16804" lon="4.511322"/>
            <point xsi:type="esdl:Point" lat="52.167863" lon="4.511439"/>
            <point xsi:type="esdl:Point" lat="52.16781" lon="4.511476"/>
            <point xsi:type="esdl:Point" lat="52.167659" lon="4.511579"/>
            <point xsi:type="esdl:Point" lat="52.167649" lon="4.511586"/>
            <point xsi:type="esdl:Point" lat="52.167503" lon="4.511681"/>
            <point xsi:type="esdl:Point" lat="52.167456" lon="4.511716"/>
            <point xsi:type="esdl:Point" lat="52.167392" lon="4.51177"/>
            <point xsi:type="esdl:Point" lat="52.167361" lon="4.511779"/>
            <point xsi:type="esdl:Point" lat="52.167324" lon="4.511802"/>
            <point xsi:type="esdl:Point" lat="52.167277" lon="4.511826"/>
            <point xsi:type="esdl:Point" lat="52.167257" lon="4.511841"/>
            <point xsi:type="esdl:Point" lat="52.167192" lon="4.511881"/>
            <point xsi:type="esdl:Point" lat="52.167118" lon="4.511925"/>
            <point xsi:type="esdl:Point" lat="52.167076" lon="4.51195"/>
            <point xsi:type="esdl:Point" lat="52.167064" lon="4.511954"/>
            <point xsi:type="esdl:Point" lat="52.166941" lon="4.512022"/>
            <point xsi:type="esdl:Point" lat="52.166887" lon="4.512049"/>
            <point xsi:type="esdl:Point" lat="52.166855" lon="4.512066"/>
            <point xsi:type="esdl:Point" lat="52.166719" lon="4.512126"/>
            <point xsi:type="esdl:Point" lat="52.166675" lon="4.512141"/>
            <point xsi:type="esdl:Point" lat="52.16665" lon="4.512154"/>
            <point xsi:type="esdl:Point" lat="52.166582" lon="4.512183"/>
            <point xsi:type="esdl:Point" lat="52.166487" lon="4.512217"/>
            <point xsi:type="esdl:Point" lat="52.166449" lon="4.512229"/>
            <point xsi:type="esdl:Point" lat="52.166417" lon="4.512249"/>
            <point xsi:type="esdl:Point" lat="52.166385" lon="4.512262"/>
            <point xsi:type="esdl:Point" lat="52.16635" lon="4.512273"/>
            <point xsi:type="esdl:Point" lat="52.166252" lon="4.512305"/>
            <point xsi:type="esdl:Point" lat="52.166151" lon="4.512336"/>
            <point xsi:type="esdl:Point" lat="52.166116" lon="4.512349"/>
            <point xsi:type="esdl:Point" lat="52.166055" lon="4.512371"/>
            <point xsi:type="esdl:Point" lat="52.166026" lon="4.512279"/>
            <point xsi:type="esdl:Point" lat="52.165982" lon="4.512136"/>
            <point xsi:type="esdl:Point" lat="52.165958" lon="4.51206"/>
            <point xsi:type="esdl:Point" lat="52.16591" lon="4.512077"/>
            <point xsi:type="esdl:Point" lat="52.16591" lon="4.511996"/>
            <point xsi:type="esdl:Point" lat="52.16591" lon="4.511899"/>
            <point xsi:type="esdl:Point" lat="52.165911" lon="4.511676"/>
            <point xsi:type="esdl:Point" lat="52.165911" lon="4.511584"/>
            <point xsi:type="esdl:Point" lat="52.165911" lon="4.511149"/>
            <point xsi:type="esdl:Point" lat="52.165916" lon="4.510739"/>
            <point xsi:type="esdl:Point" lat="52.165917" lon="4.510674"/>
            <point xsi:type="esdl:Point" lat="52.165909" lon="4.510648"/>
            <point xsi:type="esdl:Point" lat="52.16591" lon="4.510599"/>
            <point xsi:type="esdl:Point" lat="52.165896" lon="4.510512"/>
            <point xsi:type="esdl:Point" lat="52.165842" lon="4.510497"/>
            <point xsi:type="esdl:Point" lat="52.165842" lon="4.510469"/>
            <point xsi:type="esdl:Point" lat="52.165842" lon="4.510433"/>
            <point xsi:type="esdl:Point" lat="52.165844" lon="4.510214"/>
            <point xsi:type="esdl:Point" lat="52.165845" lon="4.51012"/>
            <point xsi:type="esdl:Point" lat="52.165845" lon="4.509977"/>
            <point xsi:type="esdl:Point" lat="52.165846" lon="4.5099"/>
            <point xsi:type="esdl:Point" lat="52.16587" lon="4.509689"/>
            <point xsi:type="esdl:Point" lat="52.165908" lon="4.509404"/>
            <point xsi:type="esdl:Point" lat="52.165923" lon="4.509299"/>
            <point xsi:type="esdl:Point" lat="52.165935" lon="4.509214"/>
            <point xsi:type="esdl:Point" lat="52.165941" lon="4.509168"/>
            <point xsi:type="esdl:Point" lat="52.165941" lon="4.50899"/>
            <point xsi:type="esdl:Point" lat="52.165808" lon="4.508991"/>
            <point xsi:type="esdl:Point" lat="52.165687" lon="4.508997"/>
            <point xsi:type="esdl:Point" lat="52.165589" lon="4.508997"/>
            <point xsi:type="esdl:Point" lat="52.165461" lon="4.508996"/>
            <point xsi:type="esdl:Point" lat="52.16527" lon="4.508992"/>
            <point xsi:type="esdl:Point" lat="52.165035" lon="4.508995"/>
            <point xsi:type="esdl:Point" lat="52.164915" lon="4.508996"/>
            <point xsi:type="esdl:Point" lat="52.164862" lon="4.508996"/>
            <point xsi:type="esdl:Point" lat="52.164818" lon="4.50891"/>
            <point xsi:type="esdl:Point" lat="52.164765" lon="4.508805"/>
            <point xsi:type="esdl:Point" lat="52.164665" lon="4.508802"/>
            <point xsi:type="esdl:Point" lat="52.164628" lon="4.508802"/>
            <point xsi:type="esdl:Point" lat="52.164504" lon="4.508801"/>
            <point xsi:type="esdl:Point" lat="52.16435" lon="4.508791"/>
            <point xsi:type="esdl:Point" lat="52.164298" lon="4.508789"/>
            <point xsi:type="esdl:Point" lat="52.164193" lon="4.508782"/>
            <point xsi:type="esdl:Point" lat="52.163994" lon="4.508765"/>
            <point xsi:type="esdl:Point" lat="52.163712" lon="4.508751"/>
            <point xsi:type="esdl:Point" lat="52.163647" lon="4.508744"/>
            <point xsi:type="esdl:Point" lat="52.163516" lon="4.508733"/>
            <point xsi:type="esdl:Point" lat="52.163473" lon="4.50873"/>
            <point xsi:type="esdl:Point" lat="52.163486" lon="4.508406"/>
            <point xsi:type="esdl:Point" lat="52.163489" lon="4.508348"/>
            <point xsi:type="esdl:Point" lat="52.163494" lon="4.508241"/>
            <point xsi:type="esdl:Point" lat="52.163508" lon="4.508007"/>
            <point xsi:type="esdl:Point" lat="52.163513" lon="4.507801"/>
            <point xsi:type="esdl:Point" lat="52.163514" lon="4.507773"/>
            <point xsi:type="esdl:Point" lat="52.163517" lon="4.507757"/>
            <point xsi:type="esdl:Point" lat="52.163517" lon="4.507657"/>
            <point xsi:type="esdl:Point" lat="52.163525" lon="4.507465"/>
            <point xsi:type="esdl:Point" lat="52.16353" lon="4.507242"/>
            <point xsi:type="esdl:Point" lat="52.163529" lon="4.507197"/>
            <point xsi:type="esdl:Point" lat="52.16353" lon="4.507071"/>
            <point xsi:type="esdl:Point" lat="52.163527" lon="4.506969"/>
            <point xsi:type="esdl:Point" lat="52.163533" lon="4.506787"/>
            <point xsi:type="esdl:Point" lat="52.163533" lon="4.506695"/>
            <point xsi:type="esdl:Point" lat="52.163533" lon="4.506674"/>
            <point xsi:type="esdl:Point" lat="52.163537" lon="4.50648"/>
            <point xsi:type="esdl:Point" lat="52.163535" lon="4.506334"/>
            <point xsi:type="esdl:Point" lat="52.163534" lon="4.506303"/>
            <point xsi:type="esdl:Point" lat="52.163478" lon="4.506302"/>
            <point xsi:type="esdl:Point" lat="52.163387" lon="4.506301"/>
            <point xsi:type="esdl:Point" lat="52.163357" lon="4.506229"/>
            <point xsi:type="esdl:Point" lat="52.163359" lon="4.506028"/>
            <point xsi:type="esdl:Point" lat="52.163361" lon="4.50584"/>
            <point xsi:type="esdl:Point" lat="52.163375" lon="4.505464"/>
            <point xsi:type="esdl:Point" lat="52.163376" lon="4.505448"/>
            <point xsi:type="esdl:Point" lat="52.163381" lon="4.505013"/>
            <point xsi:type="esdl:Point" lat="52.163416" lon="4.505014"/>
            <point xsi:type="esdl:Point" lat="52.163419" lon="4.504844"/>
            <point xsi:type="esdl:Point" lat="52.16342" lon="4.504763"/>
            <point xsi:type="esdl:Point" lat="52.163413" lon="4.504634"/>
            <point xsi:type="esdl:Point" lat="52.163419" lon="4.504237"/>
            <point xsi:type="esdl:Point" lat="52.163419" lon="4.504098"/>
            <point xsi:type="esdl:Point" lat="52.163404" lon="4.504076"/>
            <point xsi:type="esdl:Point" lat="52.163406" lon="4.503928"/>
            <point xsi:type="esdl:Point" lat="52.163414" lon="4.503891"/>
            <point xsi:type="esdl:Point" lat="52.163416" lon="4.503795"/>
            <point xsi:type="esdl:Point" lat="52.163425" lon="4.503132"/>
            <point xsi:type="esdl:Point" lat="52.163428" lon="4.502964"/>
            <point xsi:type="esdl:Point" lat="52.163421" lon="4.502946"/>
            <point xsi:type="esdl:Point" lat="52.163422" lon="4.502902"/>
            <point xsi:type="esdl:Point" lat="52.163424" lon="4.502833"/>
            <point xsi:type="esdl:Point" lat="52.163425" lon="4.502816"/>
            <point xsi:type="esdl:Point" lat="52.163434" lon="4.502802"/>
            <point xsi:type="esdl:Point" lat="52.163439" lon="4.502711"/>
            <point xsi:type="esdl:Point" lat="52.163434" lon="4.502689"/>
            <point xsi:type="esdl:Point" lat="52.163434" lon="4.502655"/>
            <point xsi:type="esdl:Point" lat="52.163442" lon="4.502385"/>
            <point xsi:type="esdl:Point" lat="52.163449" lon="4.502283"/>
            <point xsi:type="esdl:Point" lat="52.163452" lon="4.502269"/>
            <point xsi:type="esdl:Point" lat="52.16356" lon="4.501735"/>
            <point xsi:type="esdl:Point" lat="52.16364" lon="4.501349"/>
            <point xsi:type="esdl:Point" lat="52.163663" lon="4.501236"/>
            <point xsi:type="esdl:Point" lat="52.163731" lon="4.500911"/>
            <point xsi:type="esdl:Point" lat="52.163739" lon="4.500867"/>
            <point xsi:type="esdl:Point" lat="52.163742" lon="4.500853"/>
            <point xsi:type="esdl:Point" lat="52.163755" lon="4.5008"/>
            <point xsi:type="esdl:Point" lat="52.163773" lon="4.500712"/>
            <point xsi:type="esdl:Point" lat="52.163777" lon="4.500696"/>
            <point xsi:type="esdl:Point" lat="52.16378" lon="4.500679"/>
            <point xsi:type="esdl:Point" lat="52.163789" lon="4.500623"/>
            <point xsi:type="esdl:Point" lat="52.163798" lon="4.500575"/>
            <point xsi:type="esdl:Point" lat="52.163831" lon="4.50039"/>
            <point xsi:type="esdl:Point" lat="52.163872" lon="4.500157"/>
            <point xsi:type="esdl:Point" lat="52.163896" lon="4.500041"/>
            <point xsi:type="esdl:Point" lat="52.163906" lon="4.5"/>
            <point xsi:type="esdl:Point" lat="52.163918" lon="4.499946"/>
            <point xsi:type="esdl:Point" lat="52.163928" lon="4.499899"/>
            <point xsi:type="esdl:Point" lat="52.163932" lon="4.499877"/>
            <point xsi:type="esdl:Point" lat="52.16399" lon="4.499689"/>
            <point xsi:type="esdl:Point" lat="52.164266" lon="4.499436"/>
            <point xsi:type="esdl:Point" lat="52.164392" lon="4.499321"/>
            <point xsi:type="esdl:Point" lat="52.164429" lon="4.499283"/>
            <point xsi:type="esdl:Point" lat="52.164467" lon="4.499246"/>
            <point xsi:type="esdl:Point" lat="52.164539" lon="4.499197"/>
            <point xsi:type="esdl:Point" lat="52.164576" lon="4.499169"/>
            <point xsi:type="esdl:Point" lat="52.164619" lon="4.499084"/>
            <point xsi:type="esdl:Point" lat="52.16466" lon="4.498958"/>
            <point xsi:type="esdl:Point" lat="52.164702" lon="4.498808"/>
            <point xsi:type="esdl:Point" lat="52.16471" lon="4.498658"/>
            <point xsi:type="esdl:Point" lat="52.164692" lon="4.498523"/>
            <point xsi:type="esdl:Point" lat="52.164657" lon="4.498386"/>
            <point xsi:type="esdl:Point" lat="52.1646" lon="4.498227"/>
            <point xsi:type="esdl:Point" lat="52.164596" lon="4.498213"/>
            <point xsi:type="esdl:Point" lat="52.164589" lon="4.498188"/>
            <point xsi:type="esdl:Point" lat="52.164583" lon="4.498174"/>
            <point xsi:type="esdl:Point" lat="52.164572" lon="4.498161"/>
            <point xsi:type="esdl:Point" lat="52.164562" lon="4.498142"/>
            <point xsi:type="esdl:Point" lat="52.164536" lon="4.49807"/>
            <point xsi:type="esdl:Point" lat="52.164533" lon="4.498033"/>
            <point xsi:type="esdl:Point" lat="52.164527" lon="4.498002"/>
            <point xsi:type="esdl:Point" lat="52.164512" lon="4.497955"/>
            <point xsi:type="esdl:Point" lat="52.164481" lon="4.497874"/>
            <point xsi:type="esdl:Point" lat="52.164453" lon="4.497803"/>
            <point xsi:type="esdl:Point" lat="52.164446" lon="4.497784"/>
            <point xsi:type="esdl:Point" lat="52.1644" lon="4.497682"/>
            <point xsi:type="esdl:Point" lat="52.164373" lon="4.497613"/>
            <point xsi:type="esdl:Point" lat="52.164304" lon="4.497447"/>
            <point xsi:type="esdl:Point" lat="52.164248" lon="4.49731"/>
            <point xsi:type="esdl:Point" lat="52.16427" lon="4.49706"/>
            <point xsi:type="esdl:Point" lat="52.164377" lon="4.496016"/>
            <point xsi:type="esdl:Point" lat="52.16438" lon="4.495991"/>
            <point xsi:type="esdl:Point" lat="52.164414" lon="4.495995"/>
            <point xsi:type="esdl:Point" lat="52.164474" lon="4.495995"/>
            <point xsi:type="esdl:Point" lat="52.164557" lon="4.495998"/>
            <point xsi:type="esdl:Point" lat="52.164634" lon="4.496003"/>
            <point xsi:type="esdl:Point" lat="52.164742" lon="4.496014"/>
            <point xsi:type="esdl:Point" lat="52.164927" lon="4.496011"/>
            <point xsi:type="esdl:Point" lat="52.164962" lon="4.496005"/>
            <point xsi:type="esdl:Point" lat="52.16507" lon="4.495983"/>
            <point xsi:type="esdl:Point" lat="52.165086" lon="4.495984"/>
            <point xsi:type="esdl:Point" lat="52.165289" lon="4.495899"/>
            <point xsi:type="esdl:Point" lat="52.165325" lon="4.495883"/>
            <point xsi:type="esdl:Point" lat="52.165513" lon="4.495786"/>
            <point xsi:type="esdl:Point" lat="52.165523" lon="4.495778"/>
            <point xsi:type="esdl:Point" lat="52.165538" lon="4.495752"/>
            <point xsi:type="esdl:Point" lat="52.165589" lon="4.495733"/>
            <point xsi:type="esdl:Point" lat="52.165601" lon="4.495728"/>
            <point xsi:type="esdl:Point" lat="52.16561" lon="4.495721"/>
            <point xsi:type="esdl:Point" lat="52.165668" lon="4.495721"/>
            <point xsi:type="esdl:Point" lat="52.165734" lon="4.495679"/>
            <point xsi:type="esdl:Point" lat="52.165842" lon="4.494538"/>
            <point xsi:type="esdl:Point" lat="52.165842" lon="4.494451"/>
            <point xsi:type="esdl:Point" lat="52.165838" lon="4.494416"/>
            <point xsi:type="esdl:Point" lat="52.165842" lon="4.4944"/>
            <point xsi:type="esdl:Point" lat="52.165842" lon="4.494372"/>
            <point xsi:type="esdl:Point" lat="52.165841" lon="4.494319"/>
            <point xsi:type="esdl:Point" lat="52.165837" lon="4.494243"/>
            <point xsi:type="esdl:Point" lat="52.165835" lon="4.494172"/>
            <point xsi:type="esdl:Point" lat="52.165838" lon="4.494104"/>
            <point xsi:type="esdl:Point" lat="52.165838" lon="4.494067"/>
            <point xsi:type="esdl:Point" lat="52.165834" lon="4.494051"/>
            <point xsi:type="esdl:Point" lat="52.165856" lon="4.493964"/>
            <point xsi:type="esdl:Point" lat="52.165875" lon="4.493957"/>
            <point xsi:type="esdl:Point" lat="52.165903" lon="4.493956"/>
            <point xsi:type="esdl:Point" lat="52.165912" lon="4.493962"/>
            <point xsi:type="esdl:Point" lat="52.165938" lon="4.493957"/>
            <point xsi:type="esdl:Point" lat="52.165985" lon="4.493957"/>
            <point xsi:type="esdl:Point" lat="52.165999" lon="4.493958"/>
            <point xsi:type="esdl:Point" lat="52.166009" lon="4.493952"/>
            <point xsi:type="esdl:Point" lat="52.166025" lon="4.493955"/>
            <point xsi:type="esdl:Point" lat="52.166038" lon="4.493956"/>
            <point xsi:type="esdl:Point" lat="52.166048" lon="4.493954"/>
            <point xsi:type="esdl:Point" lat="52.166093" lon="4.493954"/>
            <point xsi:type="esdl:Point" lat="52.166116" lon="4.493948"/>
            <point xsi:type="esdl:Point" lat="52.166132" lon="4.493947"/>
            <point xsi:type="esdl:Point" lat="52.166142" lon="4.493951"/>
            <point xsi:type="esdl:Point" lat="52.166157" lon="4.493946"/>
            <point xsi:type="esdl:Point" lat="52.166174" lon="4.493945"/>
            <point xsi:type="esdl:Point" lat="52.166184" lon="4.493943"/>
            <point xsi:type="esdl:Point" lat="52.16621" lon="4.493944"/>
            <point xsi:type="esdl:Point" lat="52.166257" lon="4.493948"/>
            <point xsi:type="esdl:Point" lat="52.166278" lon="4.493945"/>
            <point xsi:type="esdl:Point" lat="52.166301" lon="4.493944"/>
            <point xsi:type="esdl:Point" lat="52.166329" lon="4.493943"/>
            <point xsi:type="esdl:Point" lat="52.166348" lon="4.493945"/>
            <point xsi:type="esdl:Point" lat="52.166455" lon="4.493942"/>
            <point xsi:type="esdl:Point" lat="52.166479" lon="4.493933"/>
            <point xsi:type="esdl:Point" lat="52.166496" lon="4.493932"/>
            <point xsi:type="esdl:Point" lat="52.166514" lon="4.49393"/>
            <point xsi:type="esdl:Point" lat="52.166527" lon="4.493929"/>
            <point xsi:type="esdl:Point" lat="52.166547" lon="4.493937"/>
            <point xsi:type="esdl:Point" lat="52.166585" lon="4.493935"/>
            <point xsi:type="esdl:Point" lat="52.166623" lon="4.493933"/>
            <point xsi:type="esdl:Point" lat="52.166667" lon="4.49393"/>
            <point xsi:type="esdl:Point" lat="52.166699" lon="4.493927"/>
            <point xsi:type="esdl:Point" lat="52.166711" lon="4.493926"/>
            <point xsi:type="esdl:Point" lat="52.166731" lon="4.493922"/>
            <point xsi:type="esdl:Point" lat="52.166751" lon="4.493921"/>
            <point xsi:type="esdl:Point" lat="52.16678" lon="4.493919"/>
            <point xsi:type="esdl:Point" lat="52.166808" lon="4.493916"/>
            <point xsi:type="esdl:Point" lat="52.166822" lon="4.493923"/>
            <point xsi:type="esdl:Point" lat="52.166838" lon="4.493922"/>
            <point xsi:type="esdl:Point" lat="52.166855" lon="4.493919"/>
            <point xsi:type="esdl:Point" lat="52.166874" lon="4.49392"/>
            <point xsi:type="esdl:Point" lat="52.166908" lon="4.493921"/>
            <point xsi:type="esdl:Point" lat="52.167011" lon="4.493935"/>
            <point xsi:type="esdl:Point" lat="52.167248" lon="4.49388"/>
            <point xsi:type="esdl:Point" lat="52.167247" lon="4.493852"/>
            <point xsi:type="esdl:Point" lat="52.16725" lon="4.493825"/>
            <point xsi:type="esdl:Point" lat="52.16726" lon="4.493768"/>
            <point xsi:type="esdl:Point" lat="52.167264" lon="4.493722"/>
            <point xsi:type="esdl:Point" lat="52.167333" lon="4.4936"/>
            <point xsi:type="esdl:Point" lat="52.167368" lon="4.493497"/>
            <point xsi:type="esdl:Point" lat="52.167369" lon="4.493482"/>
            <point xsi:type="esdl:Point" lat="52.167547" lon="4.493173"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K18-in" name="InPort" carrier="elektriciteit" connectedTo="S17-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K18-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
      </area>
      <asset xsi:type="esdl:Import" id="NET-HS" name="Net 50 kV" power="40000000.0">
        <geometry xsi:type="esdl:Point" lat="52.1679465" lon="4.4931732"/>
        <port xsi:type="esdl:OutPort" id="NET-HS-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-T1-in OS-T2-in"/>
      </asset>
      <asset xsi:type="esdl:Bus" id="OS-MS-RAIL" name="OS Leiden Noord 10 kV-rail" voltage="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1675465" lon="4.4931732"/>
        <port xsi:type="esdl:InPort" id="OS-MS-RAIL-in" name="InPort" carrier="elektriciteit" connectedTo="OS-T1-uit OS-T2-uit K18-uit"/>
        <port xsi:type="esdl:OutPort" id="OS-MS-RAIL-uit" name="OutPort" carrier="elektriciteit" connectedTo="K01-in"/>
      </asset>
      <asset xsi:type="esdl:Transformer" id="OS-T1" name="OS Leiden Noord trafo 1 (aanname 20 MVA)" capacity="20000000.0" voltagePrimary="50000.0" voltageSecundary="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1677465" lon="4.4929732"/>
        <port xsi:type="esdl:InPort" id="OS-T1-in" name="InPort" carrier="elektriciteit" connectedTo="NET-HS-uit"/>
        <port xsi:type="esdl:OutPort" id="OS-T1-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
      </asset>
      <asset xsi:type="esdl:Transformer" id="OS-T2" name="OS Leiden Noord trafo 2 (aanname 20 MVA)" capacity="20000000.0" voltagePrimary="50000.0" voltageSecundary="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1677465" lon="4.493373200000001"/>
        <port xsi:type="esdl:InPort" id="OS-T2-in" name="InPort" carrier="elektriciteit" connectedTo="NET-HS-uit"/>
        <port xsi:type="esdl:OutPort" id="OS-T2-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
      </asset>
    </area>
  </instance>
  <energySystemInformation xsi:type="esdl:EnergySystemInformation" id="esi">
    <carriers xsi:type="esdl:Carriers" id="carriers">
      <carrier xsi:type="esdl:ElectricityCommodity" name="Elektriciteit" id="elektriciteit"/>
    </carriers>
    <profiles xsi:type="esdl:Profiles" id="profielen">
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Slaaghwijk, kwartier, 1 = jaarpiek" id="vorm-afname" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.4179 0.4018 0.3946 0.3786 0.3714 0.3571 0.3464 0.3429 0.3393 0.3304 0.3179 0.3179 0.3089 0.2875 0.2893 0.2857 0.2893 0.2768 0.2679 0.2625 0.2768 0.2786 0.275 0.2893 0.2982 0.3089 0.325 0.3286 0.3607 0.375 0.3821 0.3893 0.4054 0.425 0.4143 0.4446 0.4732 0.5107 0.5071 0.5107 0.5143 0.5232 0.5625 0.5304 0.5339 0.5375 0.5339 0.5411 0.5393 0.5304 0.5214 0.5196 0.5161 0.5196 0.5179 0.5161 0.5054 0.4964 0.5214 0.5321 0.5214 0.5268 0.5286 0.5196 0.5089 0.5089 0.5429 0.5375 0.5643 0.6179 0.6357 0.65 0.6464 0.6554 0.6357 0.6393 0.6196 0.6107 0.6125 0.6089 0.6125 0.6161 0.6268 0.6339 0.6286 0.6304 0.6214 0.6018 0.5857 0.5714 0.5518 0.5286 0.5036 0.5018 0.4786 0.4625 0.4554 0.45 0.4464 0.4286 0.4107 0.3893 0.3768 0.3732 0.3661 0.3607 0.3446 0.3571 0.3393 0.3429 0.3464 0.3286 0.3196 0.3125 0.3125 0.3036 0.2982 0.3071 0.3071 0.325 0.3268 0.3429 0.3482 0.3696 0.3893 0.4107 0.4357 0.4393 0.4679 0.4679 0.4679 0.4714 0.4821 0.4875 0.4893 0.4946 0.4893 0.5036 0.5161 0.5321 0.5304 0.5321 0.5196 0.5054 0.5143 0.5143 0.5 0.5 0.5054 0.5089 0.5036 0.5 0.4786 0.4482 0.4482 0.4732 0.4857 0.4911 0.4964 0.5018 0.4946 0.4929 0.4857 0.4946 0.5107 0.5286 0.5536 0.5857 0.5839 0.5804 0.5911 0.5911 0.5875 0.6 0.5893 0.6036 0.6089 0.6089 0.6036 0.6 0.5732 0.5679 0.5679 0.5643 0.5696 0.5518 0.5429 0.5339 0.5196 0.4946 0.4643 0.4321 0.4107 0.4107 0.4 0.3929 0.3786 0.3625 0.3339 0.3268 0.3429 0.3232 0.3071 0.3036 0.2893 0.2821 0.2661 0.2679 0.2571 0.2643 0.2732 0.2821 0.2643 0.2643 0.2696 0.2821 0.2893 0.2893 0.3071 0.3232 0.3339 0.3589 0.3857 0.3982 0.4107 0.4036 0.4196 0.4393 0.4446 0.4518 0.4571 0.4589 0.4696 0.4768 0.4946 0.5125 0.5232 0.5286 0.5268 0.525 0.5179 0.5125 0.5018 0.5018 0.5 0.5125 0.5089 0.5089 0.4857 0.4482 0.4482 0.475 0.4911 0.5036 0.5125 0.5 0.5054 0.4875 0.4821 0.4804 0.4857 0.5214 0.5571 0.5946 0.5946 0.5821 0.5768 0.5679 0.575 0.575 0.5821 0.5875 0.6018 0.6071 0.5982 0.6018 0.5893 0.5804 0.5732 0.5696 0.5714 0.55 0.5446 0.5339 0.5232 0.5071 0.4768 0.4357 0.425 0.4036 0.3946 0.3661 0.3607 0.3536 0.3446 0.3429 0.3143 0.3036 0.2964 0.3054 0.2946 0.2786 0.2768 0.2643 0.2821 0.2714 0.2821 0.2732 0.2661 0.2625 0.2679 0.2857 0.2821 0.2821 0.2911 0.3125 0.3464 0.3661 0.3929 0.4071 0.4268 0.4179 0.4232 0.4446 0.4429 0.4482 0.4571 0.4446 0.4554 0.4589 0.4696 0.475 0.4875 0.4839 0.4911 0.5018 0.5036 0.4946 0.4875 0.4804 0.475 0.4696 0.4679 0.4696 0.4679 0.4321 0.45 0.475 0.5071 0.5179 0.5125 0.4857 0.4714 0.4625 0.4589 0.4696 0.4893 0.5018 0.5357 0.5607 0.5661 0.5607 0.5607 0.5661 0.5643 0.5589 0.5625 0.5589 0.5786 0.5982 0.6054 0.6107 0.5893 0.5786 0.5625 0.5482 0.5375 0.5304 0.5268 0.5107 0.4875 0.4696 0.4839 0.4714 0.4661 0.4429 0.4071 0.3929 0.3696 0.35 0.3214 0.3179 0.3214 0.2964 0.2875 0.2786 0.2821 0.2839 0.2786 0.2768 0.2679 0.2661 0.2536 0.2589 0.2696 0.2643 0.2607 0.2643 0.2839 0.2839 0.2893 0.3036 0.3339 0.3464 0.3536 0.3732 0.3839 0.4071 0.4089 0.4107 0.4446 0.4464 0.4464 0.4518 0.4589 0.4661 0.4696 0.4875 0.4893 0.5071 0.5286 0.5375 0.5446 0.5268 0.5161 0.5089 0.4964 0.5 0.4946 0.4946 0.4946 0.4518 0.4607 0.4929 0.5125 0.5125 0.5036 0.5036 0.4839 0.4857 0.4964 0.4982 0.5036 0.5179 0.5393 0.5643 0.5625 0.5643 0.5589 0.5661 0.5607 0.55 0.5518 0.5786 0.6 0.5929 0.5679 0.5661 0.5696 0.5679 0.5554 0.5393 0.5268 0.5268 0.5125 0.4893 0.4732 0.4804 0.4839 0.4714 0.4482 0.4089 0.3946 0.3929 0.3768 0.3607 0.3375 0.3411 0.3375 0.3286 0.3107 0.2982 0.3018 0.2964 0.2982 0.2929 0.2786 0.2857 0.2839 0.2786 0.2714 0.2607 0.2768 0.2821 0.2821 0.2714 0.2839 0.2786 0.2911 0.2893 0.3071 0.3196 0.3268 0.3464 0.3643 0.3804 0.3982 0.3982 0.4089 0.4196 0.4375 0.4393 0.4411 0.4393 0.45 0.4571 0.4696 0.4875 0.5018 0.5214 0.5232 0.5339 0.5214 0.5179 0.4982 0.5018 0.4911 0.4571 0.4696 0.4875 0.5018 0.5089 0.5 0.5018 0.4821 0.4732 0.4696 0.475 0.475 0.4804 0.4821 0.5071 0.5143 0.525 0.5286 0.5286 0.5268 0.5268 0.5268 0.5268 0.5339 0.5321 0.5232 0.5018 0.4964 0.4946 0.5143 0.5143 0.5107 0.4911 0.475 0.4661 0.4589 0.4304 0.4125 0.3982 0.3911 0.3714 0.3732 0.3625 0.3554 0.3571 0.3304 0.3214 0.2982 0.3018 0.3036 0.2946 0.2786 0.2804 0.2982 0.2929 0.2839 0.2804 0.2786 0.2661 0.2571 0.2643 0.2786 0.2821 0.2857 0.2714 0.275 0.2661 0.2875 0.2893 0.2929 0.2946 0.2857 0.3036 0.325 0.3339 0.3536 0.3643 0.3786 0.3946 0.4089 0.4054 0.4107 0.4196 0.4304 0.4357 0.4482 0.4554 0.4625 0.4696 0.4821 0.5018 0.5089 0.5143 0.5125 0.5 0.4911 0.4357 0.4446 0.4679 0.4625 0.4696 0.4786 0.4893 0.4875 0.4929 0.4929 0.4982 0.4982 0.5232 0.5339 0.5482 0.5554 0.5268 0.5071 0.5054 0.5179 0.5286 0.5214 0.5214 0.5179 0.5339 0.5393 0.5446 0.5339 0.5393 0.5268 0.5107 0.4857 0.4768 0.4786 0.4696 0.4446 0.4214 0.4143 0.4107">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid" id="vorm-zon" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.0051 0.0146 0.0241 0.0336 0.0431 0.0623 0.0814 0.1005 0.1197 0.1402 0.1607 0.1812 0.2018 0.2364 0.2711 0.3058 0.3405 0.3391 0.3377 0.3363 0.3349 0.361 0.387 0.4131 0.4392 0.4194 0.3996 0.3799 0.3601 0.3834 0.4068 0.4301 0.4534 0.4343 0.4152 0.3961 0.3771 0.3761 0.3751 0.3742 0.3732 0.3605 0.3478 0.3351 0.3224 0.299 0.2756 0.2522 0.2288 0.1919 0.1551 0.1182 0.0813 0.0666 0.0518 0.037 0.0222 0.0167 0.0111 0.0056 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0025 0.0111 0.0197 0.0284 0.037 0.0768 0.1166 0.1564 0.1962 0.241 0.2858 0.3306 0.3755 0.4164 0.4572 0.4981 0.539 0.5723 0.6056 0.6389 0.6722 0.6936 0.7149 0.7363 0.7577 0.7653 0.7729 0.7805 0.7881 0.7844 0.7807 0.7771 0.7734 0.7582 0.743 0.7278 0.7126 0.6843 0.656 0.6277 0.5994 0.5621 0.5248 0.4875 0.4502 0.4058 0.3613 0.3169 0.2724 0.2279 0.1833 0.1388 0.0942 0.0737 0.0532 0.0327 0.0123 0.0092 0.0061 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0056 0.0075 0.0171 0.0267 0.0362 0.0458 0.0864 0.1269 0.1675 0.2081 0.2539 0.2998 0.3457 0.3916 0.4323 0.4731 0.5139 0.5547 0.5855 0.6163 0.6471 0.6779 0.6987 0.7195 0.7403 0.7611 0.7682 0.7752 0.7823 0.7894 0.783 0.7767 0.7704 0.7641 0.7492 0.7342 0.7193 0.7044 0.6772 0.65 0.6228 0.5956 0.558 0.5205 0.4829 0.4453 0.4022 0.359 0.3158 0.2727 0.2285 0.1843 0.1401 0.0958 0.075 0.0542 0.0333 0.0125 0.0094 0.0063 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0128 0.0207 0.0285 0.0363 0.0742 0.112 0.1498 0.1876 0.2415 0.2955 0.3494 0.4034 0.4429 0.4824 0.5219 0.5614 0.5925 0.6236 0.6547 0.6858 0.7055 0.7251 0.7448 0.7645 0.7745 0.7846 0.7947 0.8047 0.8002 0.7957 0.7912 0.7867 0.7695 0.7522 0.735 0.7178 0.6919 0.6661 0.6403 0.6144 0.5769 0.5393 0.5017 0.4641 0.4197 0.3752 0.3308 0.2864 0.2405 0.1946 0.1487 0.1028 0.081 0.0592 0.0373 0.0155 0.0116 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0057 0.0076 0.0163 0.025 0.0336 0.0423 0.0705 0.0987 0.1269 0.1551 0.1944 0.2337 0.2729 0.3122 0.374 0.4358 0.4976 0.5595 0.5877 0.6159 0.6441 0.6723 0.6937 0.7151 0.7365 0.7579 0.7704 0.783 0.7955 0.808 0.8014 0.7948 0.7881 0.7815 0.7676 0.7536 0.7396 0.7256 0.7 0.6743 0.6486 0.6229 0.5835 0.5441 0.5047 0.4654 0.4205 0.3756 0.3307 0.2858 0.2404 0.195 0.1496 0.1042 0.082 0.0599 0.0377 0.0155 0.0117 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0101 0.0152 0.0203 0.0254 0.0505 0.0756 0.1007 0.1257 0.1964 0.267 0.3377 0.4083 0.4471 0.486 0.5248 0.5637 0.5966 0.6295 0.6624 0.6954 0.7159 0.7364 0.7569 0.7774 0.7853 0.7931 0.801 0.8089 0.8052 0.8015 0.7978 0.7941 0.7784 0.7627 0.747 0.7313 0.704 0.6767 0.6494 0.6222 0.5834 0.5446 0.5058 0.467 0.4198 0.3726 0.3253 0.2781 0.2326 0.1871 0.1417 0.0962 0.0753 0.0543 0.0334 0.0125 0.0094 0.0062 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.005 0.0075 0.01 0.0168 0.0236 0.0304 0.0372 0.0663 0.0954 0.1245 0.1536 0.206 0.2585 0.3109 0.3634 0.3958 0.4282 0.4606 0.4931 0.5274 0.5617 0.596 0.6304 0.658 0.6857 0.7134 0.7411 0.7499 0.7587 0.7675 0.7763 0.7726 0.769 0.7654 0.7617 0.7413 0.7208 0.7003 0.6798 0.6473 0.6147 0.5822 0.5496 0.5227 0.4958 0.4689 0.442 0.3986 0.3551 0.3117 0.2683 0.2212 0.174 0.1268 0.0796 0.064 0.0484 0.0328 0.0172 0.0129 0.0086 0.0043 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Slaaghwijk x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 1848 woningen" id="vorm-warmtepomp" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="47.9455 47.9455 47.9455 47.9455 42.8084 42.8084 42.8084 42.8084 46.2331 46.2331 46.2331 46.2331 54.7948 54.7948 54.7948 54.7948 70.2058 70.2058 70.2058 70.2058 104.4526 104.4526 104.4526 104.4526 181.5078 181.5078 181.5078 181.5078 241.4396 241.4396 241.4396 241.4396 205.4805 205.4805 205.4805 205.4805 162.6721 162.6721 162.6721 162.6721 140.4117 140.4117 140.4117 140.4117 131.85 131.85 131.85 131.85 118.1513 118.1513 118.1513 118.1513 97.6032 97.6032 97.6032 97.6032 97.6032 97.6032 97.6032 97.6032 101.0279 101.0279 101.0279 101.0279 106.1649 106.1649 106.1649 106.1649 136.987 136.987 136.987 136.987 142.124 142.124 142.124 142.124 142.124 142.124 142.124 142.124 155.8227 155.8227 155.8227 155.8227 140.4117 140.4117 140.4117 140.4117 109.5896 109.5896 109.5896 109.5896 73.6305 73.6305 73.6305 73.6305 58.2195 58.2195 58.2195 58.2195 58.2195 58.2195 58.2195 58.2195 59.9318 59.9318 59.9318 59.9318 66.7812 66.7812 66.7812 66.7812 83.9045 83.9045 83.9045 83.9045 125.0006 125.0006 125.0006 125.0006 212.3299 212.3299 212.3299 212.3299 267.1247 267.1247 267.1247 267.1247 217.4669 217.4669 217.4669 217.4669 162.6721 162.6721 162.6721 162.6721 125.0006 125.0006 125.0006 125.0006 102.7403 102.7403 102.7403 102.7403 92.4662 92.4662 92.4662 92.4662 80.4799 80.4799 80.4799 80.4799 68.4935 68.4935 68.4935 68.4935 66.7812 66.7812 66.7812 66.7812 78.7675 78.7675 78.7675 78.7675 101.0279 101.0279 101.0279 101.0279 114.7266 114.7266 114.7266 114.7266 116.439 116.439 116.439 116.439 119.8636 119.8636 119.8636 119.8636 119.8636 119.8636 119.8636 119.8636 95.8909 95.8909 95.8909 95.8909 65.0688 65.0688 65.0688 65.0688 49.6578 49.6578 49.6578 49.6578 47.9455 47.9455 47.9455 47.9455 53.0825 53.0825 53.0825 53.0825 61.6442 61.6442 61.6442 61.6442 78.7675 78.7675 78.7675 78.7675 116.439 116.439 116.439 116.439 196.9188 196.9188 196.9188 196.9188 244.8643 244.8643 244.8643 244.8643 196.9188 196.9188 196.9188 196.9188 142.124 142.124 142.124 142.124 102.7403 102.7403 102.7403 102.7403 82.1922 82.1922 82.1922 82.1922 71.9182 71.9182 71.9182 71.9182 61.6442 61.6442 61.6442 61.6442 54.7948 54.7948 54.7948 54.7948 54.7948 54.7948 54.7948 54.7948 63.3565 63.3565 63.3565 63.3565 85.6169 85.6169 85.6169 85.6169 99.3156 99.3156 99.3156 99.3156 99.3156 99.3156 99.3156 99.3156 101.0279 101.0279 101.0279 101.0279 97.6032 97.6032 97.6032 97.6032 80.4799 80.4799 80.4799 80.4799 53.0825 53.0825 53.0825 53.0825 39.3838 39.3838 39.3838 39.3838 39.3838 39.3838 39.3838 39.3838 42.8084 42.8084 42.8084 42.8084 47.9455 47.9455 47.9455 47.9455 58.2195 58.2195 58.2195 58.2195 87.3292 87.3292 87.3292 87.3292 155.8227 155.8227 155.8227 155.8227 210.6175 210.6175 210.6175 210.6175 184.9325 184.9325 184.9325 184.9325 136.987 136.987 136.987 136.987 102.7403 102.7403 102.7403 102.7403 87.3292 87.3292 87.3292 87.3292 78.7675 78.7675 78.7675 78.7675 68.4935 68.4935 68.4935 68.4935 61.6442 61.6442 61.6442 61.6442 63.3565 63.3565 63.3565 63.3565 73.6305 73.6305 73.6305 73.6305 94.1786 94.1786 94.1786 94.1786 107.8773 107.8773 107.8773 107.8773 107.8773 107.8773 107.8773 107.8773 111.3019 111.3019 111.3019 111.3019 109.5896 109.5896 109.5896 109.5896 89.0416 89.0416 89.0416 89.0416 63.3565 63.3565 63.3565 63.3565 49.6578 49.6578 49.6578 49.6578 47.9455 47.9455 47.9455 47.9455 51.3701 51.3701 51.3701 51.3701 59.9318 59.9318 59.9318 59.9318 75.3429 75.3429 75.3429 75.3429 107.8773 107.8773 107.8773 107.8773 179.7955 179.7955 179.7955 179.7955 226.0286 226.0286 226.0286 226.0286 207.1929 207.1929 207.1929 207.1929 166.0968 166.0968 166.0968 166.0968 114.7266 114.7266 114.7266 114.7266 92.4662 92.4662 92.4662 92.4662 83.9045 83.9045 83.9045 83.9045 78.7675 78.7675 78.7675 78.7675 70.2058 70.2058 70.2058 70.2058 70.2058 70.2058 70.2058 70.2058 80.4799 80.4799 80.4799 80.4799 99.3156 99.3156 99.3156 99.3156 111.3019 111.3019 111.3019 111.3019 116.439 116.439 116.439 116.439 119.8636 119.8636 119.8636 119.8636 118.1513 118.1513 118.1513 118.1513 97.6032 97.6032 97.6032 97.6032 73.6305 73.6305 73.6305 73.6305 63.3565 63.3565 63.3565 63.3565 61.6442 61.6442 61.6442 61.6442 65.0688 65.0688 65.0688 65.0688 68.4935 68.4935 68.4935 68.4935 73.6305 73.6305 73.6305 73.6305 92.4662 92.4662 92.4662 92.4662 138.6994 138.6994 138.6994 138.6994 198.6312 198.6312 198.6312 198.6312 226.0286 226.0286 226.0286 226.0286 195.2065 195.2065 195.2065 195.2065 138.6994 138.6994 138.6994 138.6994 107.8773 107.8773 107.8773 107.8773 94.1786 94.1786 94.1786 94.1786 82.1922 82.1922 82.1922 82.1922 70.2058 70.2058 70.2058 70.2058 68.4935 68.4935 68.4935 68.4935 70.2058 70.2058 70.2058 70.2058 80.4799 80.4799 80.4799 80.4799 94.1786 94.1786 94.1786 94.1786 101.0279 101.0279 101.0279 101.0279 104.4526 104.4526 104.4526 104.4526 101.0279 101.0279 101.0279 101.0279 82.1922 82.1922 82.1922 82.1922 63.3565 63.3565 63.3565 63.3565 51.3701 51.3701 51.3701 51.3701 47.9455 47.9455 47.9455 47.9455 51.3701 51.3701 51.3701 51.3701 54.7948 54.7948 54.7948 54.7948 63.3565 63.3565 63.3565 63.3565 78.7675 78.7675 78.7675 78.7675 113.0143 113.0143 113.0143 113.0143 159.2474 159.2474 159.2474 159.2474 172.9461 172.9461 172.9461 172.9461 157.5351 157.5351 157.5351 157.5351 131.85 131.85 131.85 131.85 106.1649 106.1649 106.1649 106.1649 89.0416 89.0416 89.0416 89.0416 77.0552 77.0552 77.0552 77.0552 65.0688 65.0688 65.0688 65.0688 61.6442 61.6442 61.6442 61.6442 61.6442 61.6442 61.6442 61.6442 75.3429 75.3429 75.3429 75.3429 85.6169 85.6169 85.6169 85.6169 90.7539 90.7539 90.7539 90.7539 92.4662 92.4662 92.4662 92.4662 90.7539 90.7539 90.7539 90.7539 77.0552 77.0552 77.0552 77.0552 58.2195 58.2195 58.2195 58.2195">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-warmtepomp-qau"/>
      </profile>
    </profiles>
  </energySystemInformation>
</esdl:EnergySystem>

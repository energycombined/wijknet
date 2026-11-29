<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="Marewijk Leiden (net, zomerweek 1-7 juni 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (PVGIS). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="2e6d1913-581c-40c0-a416-30e3bce9cf11">
  <instance xsi:type="esdl:Instance" id="432390a5-2934-4a20-b195-545d4fe42dd2" name="Instance">
    <area xsi:type="esdl:Area" id="bae0822b-0201-4aaa-bd36-1dc70ea86f46" name="Leiden">
      <area xsi:type="esdl:Area" id="BU05460101" name="Marewijk" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16088342" lon="4.493707063"/>
          <port xsi:type="esdl:InPort" id="S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-in K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S01" name="Marewijk S01" description="Liander: capaciteit 400, gemeten piek 147 kW; 268 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002881-EL-T02" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16088342" lon="4.493707063"/>
          <port xsi:type="esdl:InPort" id="S01-in" name="InPort" carrier="elektriciteit" connectedTo="S01-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16088342" lon="4.493707063"/>
          <port xsi:type="esdl:InPort" id="S01-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S01-VRAAG" name="Bestaande vraag S01 (268 woningen)" power="147000.0">
          <geometry xsi:type="esdl:Point" lat="52.160763419999995" lon="4.493707063"/>
          <port xsi:type="esdl:InPort" id="S01-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S01-VRAAG-p" multiplier="147000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-MS" name="S02 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16088339" lon="4.493704141"/>
          <port xsi:type="esdl:InPort" id="S02-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K02-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-in K03-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S02" name="Marewijk S02" description="Liander: capaciteit 400, gemeten piek 145 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002881-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16088339" lon="4.493704141"/>
          <port xsi:type="esdl:InPort" id="S02-in" name="InPort" carrier="elektriciteit" connectedTo="S02-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16088339" lon="4.493704141"/>
          <port xsi:type="esdl:InPort" id="S02-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S02-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S02-VRAAG" name="Bestaande vraag S02 (0 woningen)" power="145000.0">
          <geometry xsi:type="esdl:Point" lat="52.16076339" lon="4.493704141"/>
          <port xsi:type="esdl:InPort" id="S02-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S02-VRAAG-p" multiplier="145000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-MS" name="S03 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16122252" lon="4.496386996"/>
          <port xsi:type="esdl:InPort" id="S03-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K03-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-in K04-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S03" name="Marewijk S03" description="Liander: capaciteit 400, gemeten piek 146 kW; 208 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002839-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16122252" lon="4.496386996"/>
          <port xsi:type="esdl:InPort" id="S03-in" name="InPort" carrier="elektriciteit" connectedTo="S03-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16122252" lon="4.496386996"/>
          <port xsi:type="esdl:InPort" id="S03-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S03-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S03-VRAAG" name="Bestaande vraag S03 (208 woningen)" power="146000.0">
          <geometry xsi:type="esdl:Point" lat="52.16110252" lon="4.496386996"/>
          <port xsi:type="esdl:InPort" id="S03-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S03-VRAAG-p" multiplier="146000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-MS" name="S04 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.15999994" lon="4.494174074"/>
          <port xsi:type="esdl:InPort" id="S04-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K04-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-in K05-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S04" name="Marewijk S04" description="Liander: capaciteit 400, gemeten piek 151 kW; 143 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002872-EL-T02" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.15999994" lon="4.494174074"/>
          <port xsi:type="esdl:InPort" id="S04-in" name="InPort" carrier="elektriciteit" connectedTo="S04-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15999994" lon="4.494174074"/>
          <port xsi:type="esdl:InPort" id="S04-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S04-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S04-VRAAG" name="Bestaande vraag S04 (143 woningen)" power="151000.0">
          <geometry xsi:type="esdl:Point" lat="52.159879939999996" lon="4.494174074"/>
          <port xsi:type="esdl:InPort" id="S04-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S04-VRAAG-p" multiplier="151000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-MS" name="S05 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.15999988" lon="4.494165306"/>
          <port xsi:type="esdl:InPort" id="S05-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K05-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-in K06-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S05" name="Marewijk S05" description="Liander: capaciteit 250, gemeten piek 91 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002872-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.15999988" lon="4.494165306"/>
          <port xsi:type="esdl:InPort" id="S05-in" name="InPort" carrier="elektriciteit" connectedTo="S05-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15999988" lon="4.494165306"/>
          <port xsi:type="esdl:InPort" id="S05-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S05-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S05-VRAAG" name="Bestaande vraag S05 (0 woningen)" power="91000.0">
          <geometry xsi:type="esdl:Point" lat="52.15987988" lon="4.494165306"/>
          <port xsi:type="esdl:InPort" id="S05-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S05-VRAAG-p" multiplier="91000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-MS" name="S06 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16112317" lon="4.492703234"/>
          <port xsi:type="esdl:InPort" id="S06-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K06-uit"/>
          <port xsi:type="esdl:OutPort" id="S06-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-in K07-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S06" name="Marewijk S06" description="Liander: capaciteit 250, gemeten piek 77 kW; 134 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002882-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16112317" lon="4.492703234"/>
          <port xsi:type="esdl:InPort" id="S06-in" name="InPort" carrier="elektriciteit" connectedTo="S06-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S06-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-LS" name="S06 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16112317" lon="4.492703234"/>
          <port xsi:type="esdl:InPort" id="S06-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S06-uit"/>
          <port xsi:type="esdl:OutPort" id="S06-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S06-VRAAG" name="Bestaande vraag S06 (134 woningen)" power="77000.0">
          <geometry xsi:type="esdl:Point" lat="52.16100317" lon="4.492703234"/>
          <port xsi:type="esdl:InPort" id="S06-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S06-VRAAG-p" multiplier="77000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-MS" name="S07 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16117213" lon="4.491217964"/>
          <port xsi:type="esdl:InPort" id="S07-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K07-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-in K08-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S07" name="Marewijk S07" description="Liander: capaciteit 250, gemeten piek 74 kW; 156 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002877-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16117213" lon="4.491217964"/>
          <port xsi:type="esdl:InPort" id="S07-in" name="InPort" carrier="elektriciteit" connectedTo="S07-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-LS" name="S07 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16117213" lon="4.491217964"/>
          <port xsi:type="esdl:InPort" id="S07-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S07-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S07-VRAAG" name="Bestaande vraag S07 (156 woningen)" power="74000.0">
          <geometry xsi:type="esdl:Point" lat="52.161052129999995" lon="4.491217964"/>
          <port xsi:type="esdl:InPort" id="S07-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S07-VRAAG-p" multiplier="74000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-MS" name="S08 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16089502" lon="4.490648697"/>
          <port xsi:type="esdl:InPort" id="S08-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K08-uit"/>
          <port xsi:type="esdl:OutPort" id="S08-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-in K09-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S08" name="Marewijk S08" description="Liander: capaciteit 630, gemeten piek 222 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2007183-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16089502" lon="4.490648697"/>
          <port xsi:type="esdl:InPort" id="S08-in" name="InPort" carrier="elektriciteit" connectedTo="S08-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S08-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-LS" name="S08 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16089502" lon="4.490648697"/>
          <port xsi:type="esdl:InPort" id="S08-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S08-uit"/>
          <port xsi:type="esdl:OutPort" id="S08-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S08-VRAAG" name="Bestaande vraag S08 (0 woningen)" power="222000.0">
          <geometry xsi:type="esdl:Point" lat="52.160775019999996" lon="4.490648697"/>
          <port xsi:type="esdl:InPort" id="S08-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S08-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S08-VRAAG-p" multiplier="222000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S09-MS" name="S09 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16091031" lon="4.490275306"/>
          <port xsi:type="esdl:InPort" id="S09-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K09-uit"/>
          <port xsi:type="esdl:OutPort" id="S09-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-in K10-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S09" name="Marewijk S09" description="Liander: capaciteit 250, gemeten piek 151 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002878-EL-T02" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16091031" lon="4.490275306"/>
          <port xsi:type="esdl:InPort" id="S09-in" name="InPort" carrier="elektriciteit" connectedTo="S09-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S09-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S09-LS" name="S09 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16091031" lon="4.490275306"/>
          <port xsi:type="esdl:InPort" id="S09-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S09-uit"/>
          <port xsi:type="esdl:OutPort" id="S09-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S09-VRAAG" name="Bestaande vraag S09 (0 woningen)" power="151000.0">
          <geometry xsi:type="esdl:Point" lat="52.160790309999996" lon="4.490275306"/>
          <port xsi:type="esdl:InPort" id="S09-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S09-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S09-VRAAG-p" multiplier="151000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S10-MS" name="S10 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16091024" lon="4.490266538"/>
          <port xsi:type="esdl:InPort" id="S10-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K10-uit"/>
          <port xsi:type="esdl:OutPort" id="S10-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-in K11-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S10" name="Marewijk S10" description="Liander: capaciteit 250, gemeten piek 165 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002878-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16091024" lon="4.490266538"/>
          <port xsi:type="esdl:InPort" id="S10-in" name="InPort" carrier="elektriciteit" connectedTo="S10-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S10-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S10-LS" name="S10 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16091024" lon="4.490266538"/>
          <port xsi:type="esdl:InPort" id="S10-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S10-uit"/>
          <port xsi:type="esdl:OutPort" id="S10-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S10-VRAAG" name="Bestaande vraag S10 (0 woningen)" power="165000.0">
          <geometry xsi:type="esdl:Point" lat="52.16079024" lon="4.490266538"/>
          <port xsi:type="esdl:InPort" id="S10-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S10-VRAAG-p" multiplier="165000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-MS" name="S11 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16065046" lon="4.492178292"/>
          <port xsi:type="esdl:InPort" id="S11-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K11-uit"/>
          <port xsi:type="esdl:OutPort" id="S11-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-in K12-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S11" name="Marewijk S11" description="Liander: capaciteit 400, gemeten piek 115 kW; 18 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002873-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16065046" lon="4.492178292"/>
          <port xsi:type="esdl:InPort" id="S11-in" name="InPort" carrier="elektriciteit" connectedTo="S11-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S11-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-LS" name="S11 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16065046" lon="4.492178292"/>
          <port xsi:type="esdl:InPort" id="S11-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S11-uit"/>
          <port xsi:type="esdl:OutPort" id="S11-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S11-VRAAG" name="Bestaande vraag S11 (18 woningen)" power="115000.0">
          <geometry xsi:type="esdl:Point" lat="52.16053046" lon="4.492178292"/>
          <port xsi:type="esdl:InPort" id="S11-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S11-VRAAG-p" multiplier="115000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-MS" name="S12 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.15986619" lon="4.492208402"/>
          <port xsi:type="esdl:InPort" id="S12-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K12-uit"/>
          <port xsi:type="esdl:OutPort" id="S12-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-in K13-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S12" name="Marewijk S12" description="Liander: capaciteit 400, gemeten piek 204 kW; 41 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002875-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.15986619" lon="4.492208402"/>
          <port xsi:type="esdl:InPort" id="S12-in" name="InPort" carrier="elektriciteit" connectedTo="S12-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S12-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-LS" name="S12 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15986619" lon="4.492208402"/>
          <port xsi:type="esdl:InPort" id="S12-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S12-uit"/>
          <port xsi:type="esdl:OutPort" id="S12-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S12-VRAAG" name="Bestaande vraag S12 (41 woningen)" power="204000.0">
          <geometry xsi:type="esdl:Point" lat="52.15974619" lon="4.492208402"/>
          <port xsi:type="esdl:InPort" id="S12-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S12-VRAAG-p" multiplier="204000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S13-MS" name="S13 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.15998727" lon="4.492197"/>
          <port xsi:type="esdl:InPort" id="S13-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K13-uit"/>
          <port xsi:type="esdl:OutPort" id="S13-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-in K14-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S13" name="Marewijk S13" description="Liander: capaciteit 400, gemeten piek 206 kW; 15 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002874-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.15998727" lon="4.492197"/>
          <port xsi:type="esdl:InPort" id="S13-in" name="InPort" carrier="elektriciteit" connectedTo="S13-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S13-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S13-LS" name="S13 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15998727" lon="4.492197"/>
          <port xsi:type="esdl:InPort" id="S13-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S13-uit"/>
          <port xsi:type="esdl:OutPort" id="S13-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S13-VRAAG" name="Bestaande vraag S13 (15 woningen)" power="206000.0">
          <geometry xsi:type="esdl:Point" lat="52.15986727" lon="4.492197"/>
          <port xsi:type="esdl:InPort" id="S13-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S13-VRAAG-p" multiplier="206000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S14-MS" name="S14 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16065053" lon="4.492187059"/>
          <port xsi:type="esdl:InPort" id="S14-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K14-uit"/>
          <port xsi:type="esdl:OutPort" id="S14-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-in K15-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S14" name="Marewijk S14" description="Liander: capaciteit 400, gemeten piek 117 kW; 41 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002873-EL-T02" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16065053" lon="4.492187059"/>
          <port xsi:type="esdl:InPort" id="S14-in" name="InPort" carrier="elektriciteit" connectedTo="S14-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S14-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S14-LS" name="S14 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16065053" lon="4.492187059"/>
          <port xsi:type="esdl:InPort" id="S14-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S14-uit"/>
          <port xsi:type="esdl:OutPort" id="S14-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S14-VRAAG" name="Bestaande vraag S14 (41 woningen)" power="117000.0">
          <geometry xsi:type="esdl:Point" lat="52.160530529999996" lon="4.492187059"/>
          <port xsi:type="esdl:InPort" id="S14-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S14-VRAAG-p" multiplier="117000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K01" name="Ringkabel 1" capacity="6928203.230275509" length="1476.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.167547" lon="4.493173"/>
            <point xsi:type="esdl:Point" lat="52.167369" lon="4.493482"/>
            <point xsi:type="esdl:Point" lat="52.167368" lon="4.493497"/>
            <point xsi:type="esdl:Point" lat="52.167333" lon="4.4936"/>
            <point xsi:type="esdl:Point" lat="52.167264" lon="4.493722"/>
            <point xsi:type="esdl:Point" lat="52.16726" lon="4.493768"/>
            <point xsi:type="esdl:Point" lat="52.16725" lon="4.493825"/>
            <point xsi:type="esdl:Point" lat="52.167247" lon="4.493852"/>
            <point xsi:type="esdl:Point" lat="52.167248" lon="4.49388"/>
            <point xsi:type="esdl:Point" lat="52.167011" lon="4.493935"/>
            <point xsi:type="esdl:Point" lat="52.166917" lon="4.493921"/>
            <point xsi:type="esdl:Point" lat="52.166874" lon="4.49392"/>
            <point xsi:type="esdl:Point" lat="52.166855" lon="4.493919"/>
            <point xsi:type="esdl:Point" lat="52.166838" lon="4.493922"/>
            <point xsi:type="esdl:Point" lat="52.166822" lon="4.493923"/>
            <point xsi:type="esdl:Point" lat="52.166808" lon="4.493916"/>
            <point xsi:type="esdl:Point" lat="52.166795" lon="4.493917"/>
            <point xsi:type="esdl:Point" lat="52.166751" lon="4.493921"/>
            <point xsi:type="esdl:Point" lat="52.166731" lon="4.493922"/>
            <point xsi:type="esdl:Point" lat="52.166711" lon="4.493926"/>
            <point xsi:type="esdl:Point" lat="52.166699" lon="4.493927"/>
            <point xsi:type="esdl:Point" lat="52.166667" lon="4.49393"/>
            <point xsi:type="esdl:Point" lat="52.166623" lon="4.493933"/>
            <point xsi:type="esdl:Point" lat="52.166585" lon="4.493935"/>
            <point xsi:type="esdl:Point" lat="52.166547" lon="4.493937"/>
            <point xsi:type="esdl:Point" lat="52.166527" lon="4.493929"/>
            <point xsi:type="esdl:Point" lat="52.166514" lon="4.49393"/>
            <point xsi:type="esdl:Point" lat="52.166496" lon="4.493932"/>
            <point xsi:type="esdl:Point" lat="52.166479" lon="4.493933"/>
            <point xsi:type="esdl:Point" lat="52.166455" lon="4.493942"/>
            <point xsi:type="esdl:Point" lat="52.166348" lon="4.493945"/>
            <point xsi:type="esdl:Point" lat="52.166329" lon="4.493943"/>
            <point xsi:type="esdl:Point" lat="52.166301" lon="4.493944"/>
            <point xsi:type="esdl:Point" lat="52.166278" lon="4.493945"/>
            <point xsi:type="esdl:Point" lat="52.166257" lon="4.493948"/>
            <point xsi:type="esdl:Point" lat="52.16621" lon="4.493944"/>
            <point xsi:type="esdl:Point" lat="52.166184" lon="4.493943"/>
            <point xsi:type="esdl:Point" lat="52.166174" lon="4.493945"/>
            <point xsi:type="esdl:Point" lat="52.166163" lon="4.493944"/>
            <point xsi:type="esdl:Point" lat="52.166148" lon="4.493945"/>
            <point xsi:type="esdl:Point" lat="52.166132" lon="4.493947"/>
            <point xsi:type="esdl:Point" lat="52.166116" lon="4.493948"/>
            <point xsi:type="esdl:Point" lat="52.166093" lon="4.493954"/>
            <point xsi:type="esdl:Point" lat="52.166048" lon="4.493954"/>
            <point xsi:type="esdl:Point" lat="52.166038" lon="4.493956"/>
            <point xsi:type="esdl:Point" lat="52.166025" lon="4.493955"/>
            <point xsi:type="esdl:Point" lat="52.166009" lon="4.493952"/>
            <point xsi:type="esdl:Point" lat="52.165999" lon="4.493958"/>
            <point xsi:type="esdl:Point" lat="52.165985" lon="4.493957"/>
            <point xsi:type="esdl:Point" lat="52.165938" lon="4.493957"/>
            <point xsi:type="esdl:Point" lat="52.165912" lon="4.493962"/>
            <point xsi:type="esdl:Point" lat="52.165903" lon="4.493956"/>
            <point xsi:type="esdl:Point" lat="52.165875" lon="4.493957"/>
            <point xsi:type="esdl:Point" lat="52.165856" lon="4.493964"/>
            <point xsi:type="esdl:Point" lat="52.165834" lon="4.494051"/>
            <point xsi:type="esdl:Point" lat="52.165838" lon="4.494067"/>
            <point xsi:type="esdl:Point" lat="52.165838" lon="4.494104"/>
            <point xsi:type="esdl:Point" lat="52.165835" lon="4.494172"/>
            <point xsi:type="esdl:Point" lat="52.165837" lon="4.494243"/>
            <point xsi:type="esdl:Point" lat="52.165841" lon="4.494319"/>
            <point xsi:type="esdl:Point" lat="52.165842" lon="4.494372"/>
            <point xsi:type="esdl:Point" lat="52.165842" lon="4.494391"/>
            <point xsi:type="esdl:Point" lat="52.165838" lon="4.494416"/>
            <point xsi:type="esdl:Point" lat="52.165842" lon="4.494451"/>
            <point xsi:type="esdl:Point" lat="52.165842" lon="4.494538"/>
            <point xsi:type="esdl:Point" lat="52.165734" lon="4.495679"/>
            <point xsi:type="esdl:Point" lat="52.165636" lon="4.495551"/>
            <point xsi:type="esdl:Point" lat="52.16562" lon="4.495566"/>
            <point xsi:type="esdl:Point" lat="52.165596" lon="4.495579"/>
            <point xsi:type="esdl:Point" lat="52.165559" lon="4.495598"/>
            <point xsi:type="esdl:Point" lat="52.165517" lon="4.495617"/>
            <point xsi:type="esdl:Point" lat="52.165508" lon="4.495611"/>
            <point xsi:type="esdl:Point" lat="52.165495" lon="4.495622"/>
            <point xsi:type="esdl:Point" lat="52.165356" lon="4.495691"/>
            <point xsi:type="esdl:Point" lat="52.165288" lon="4.495727"/>
            <point xsi:type="esdl:Point" lat="52.165213" lon="4.495764"/>
            <point xsi:type="esdl:Point" lat="52.1652" lon="4.495769"/>
            <point xsi:type="esdl:Point" lat="52.165184" lon="4.495775"/>
            <point xsi:type="esdl:Point" lat="52.165142" lon="4.495792"/>
            <point xsi:type="esdl:Point" lat="52.165083" lon="4.495816"/>
            <point xsi:type="esdl:Point" lat="52.16506" lon="4.495825"/>
            <point xsi:type="esdl:Point" lat="52.165041" lon="4.495844"/>
            <point xsi:type="esdl:Point" lat="52.165018" lon="4.495845"/>
            <point xsi:type="esdl:Point" lat="52.165" lon="4.495848"/>
            <point xsi:type="esdl:Point" lat="52.164948" lon="4.495855"/>
            <point xsi:type="esdl:Point" lat="52.164899" lon="4.49586"/>
            <point xsi:type="esdl:Point" lat="52.16485" lon="4.495862"/>
            <point xsi:type="esdl:Point" lat="52.164803" lon="4.495862"/>
            <point xsi:type="esdl:Point" lat="52.16478" lon="4.495863"/>
            <point xsi:type="esdl:Point" lat="52.164764" lon="4.495865"/>
            <point xsi:type="esdl:Point" lat="52.1647" lon="4.49586"/>
            <point xsi:type="esdl:Point" lat="52.164672" lon="4.495858"/>
            <point xsi:type="esdl:Point" lat="52.164656" lon="4.49586"/>
            <point xsi:type="esdl:Point" lat="52.1646" lon="4.495854"/>
            <point xsi:type="esdl:Point" lat="52.164545" lon="4.495849"/>
            <point xsi:type="esdl:Point" lat="52.164497" lon="4.495845"/>
            <point xsi:type="esdl:Point" lat="52.164482" lon="4.495847"/>
            <point xsi:type="esdl:Point" lat="52.164473" lon="4.495858"/>
            <point xsi:type="esdl:Point" lat="52.164385" lon="4.495851"/>
            <point xsi:type="esdl:Point" lat="52.163587" lon="4.495582"/>
            <point xsi:type="esdl:Point" lat="52.163549" lon="4.495576"/>
            <point xsi:type="esdl:Point" lat="52.163408" lon="4.495533"/>
            <point xsi:type="esdl:Point" lat="52.163396" lon="4.495525"/>
            <point xsi:type="esdl:Point" lat="52.163308" lon="4.495501"/>
            <point xsi:type="esdl:Point" lat="52.163277" lon="4.495472"/>
            <point xsi:type="esdl:Point" lat="52.16334" lon="4.494894"/>
            <point xsi:type="esdl:Point" lat="52.16334" lon="4.494836"/>
            <point xsi:type="esdl:Point" lat="52.163312" lon="4.494824"/>
            <point xsi:type="esdl:Point" lat="52.16334" lon="4.494591"/>
            <point xsi:type="esdl:Point" lat="52.163378" lon="4.494214"/>
            <point xsi:type="esdl:Point" lat="52.163383" lon="4.494128"/>
            <point xsi:type="esdl:Point" lat="52.16319" lon="4.494086"/>
            <point xsi:type="esdl:Point" lat="52.16317" lon="4.49408"/>
            <point xsi:type="esdl:Point" lat="52.163174" lon="4.49405"/>
            <point xsi:type="esdl:Point" lat="52.163179" lon="4.494017"/>
            <point xsi:type="esdl:Point" lat="52.163198" lon="4.493854"/>
            <point xsi:type="esdl:Point" lat="52.163205" lon="4.493832"/>
            <point xsi:type="esdl:Point" lat="52.163212" lon="4.493771"/>
            <point xsi:type="esdl:Point" lat="52.16322" lon="4.493691"/>
            <point xsi:type="esdl:Point" lat="52.163183" lon="4.493675"/>
            <point xsi:type="esdl:Point" lat="52.163128" lon="4.493647"/>
            <point xsi:type="esdl:Point" lat="52.163058" lon="4.493616"/>
            <point xsi:type="esdl:Point" lat="52.163021" lon="4.493601"/>
            <point xsi:type="esdl:Point" lat="52.162976" lon="4.493583"/>
            <point xsi:type="esdl:Point" lat="52.162839" lon="4.493521"/>
            <point xsi:type="esdl:Point" lat="52.162779" lon="4.493499"/>
            <point xsi:type="esdl:Point" lat="52.162755" lon="4.493489"/>
            <point xsi:type="esdl:Point" lat="52.162737" lon="4.493482"/>
            <point xsi:type="esdl:Point" lat="52.162683" lon="4.493461"/>
            <point xsi:type="esdl:Point" lat="52.162633" lon="4.493441"/>
            <point xsi:type="esdl:Point" lat="52.162625" lon="4.493436"/>
            <point xsi:type="esdl:Point" lat="52.162613" lon="4.493425"/>
            <point xsi:type="esdl:Point" lat="52.162573" lon="4.493407"/>
            <point xsi:type="esdl:Point" lat="52.16255" lon="4.493389"/>
            <point xsi:type="esdl:Point" lat="52.162528" lon="4.493379"/>
            <point xsi:type="esdl:Point" lat="52.162482" lon="4.493358"/>
            <point xsi:type="esdl:Point" lat="52.162487" lon="4.493293"/>
            <point xsi:type="esdl:Point" lat="52.162496" lon="4.493188"/>
            <point xsi:type="esdl:Point" lat="52.162484" lon="4.493174"/>
            <point xsi:type="esdl:Point" lat="52.162429" lon="4.493108"/>
            <point xsi:type="esdl:Point" lat="52.162419" lon="4.493121"/>
            <point xsi:type="esdl:Point" lat="52.162392" lon="4.493141"/>
            <point xsi:type="esdl:Point" lat="52.162377" lon="4.493146"/>
            <point xsi:type="esdl:Point" lat="52.162361" lon="4.493146"/>
            <point xsi:type="esdl:Point" lat="52.162266" lon="4.493121"/>
            <point xsi:type="esdl:Point" lat="52.162253" lon="4.493118"/>
            <point xsi:type="esdl:Point" lat="52.162177" lon="4.493037"/>
            <point xsi:type="esdl:Point" lat="52.162151" lon="4.493009"/>
            <point xsi:type="esdl:Point" lat="52.162152" lon="4.492851"/>
            <point xsi:type="esdl:Point" lat="52.162136" lon="4.493034"/>
            <point xsi:type="esdl:Point" lat="52.162133" lon="4.49307"/>
            <point xsi:type="esdl:Point" lat="52.162085" lon="4.493077"/>
            <point xsi:type="esdl:Point" lat="52.161989" lon="4.493092"/>
            <point xsi:type="esdl:Point" lat="52.161901" lon="4.493105"/>
            <point xsi:type="esdl:Point" lat="52.161854" lon="4.493111"/>
            <point xsi:type="esdl:Point" lat="52.161814" lon="4.493116"/>
            <point xsi:type="esdl:Point" lat="52.161756" lon="4.493123"/>
            <point xsi:type="esdl:Point" lat="52.16172" lon="4.493129"/>
            <point xsi:type="esdl:Point" lat="52.161686" lon="4.493131"/>
            <point xsi:type="esdl:Point" lat="52.161632" lon="4.49314"/>
            <point xsi:type="esdl:Point" lat="52.161565" lon="4.493147"/>
            <point xsi:type="esdl:Point" lat="52.161536" lon="4.493151"/>
            <point xsi:type="esdl:Point" lat="52.161476" lon="4.493161"/>
            <point xsi:type="esdl:Point" lat="52.161439" lon="4.493166"/>
            <point xsi:type="esdl:Point" lat="52.161411" lon="4.493171"/>
            <point xsi:type="esdl:Point" lat="52.161361" lon="4.493178"/>
            <point xsi:type="esdl:Point" lat="52.161316" lon="4.493185"/>
            <point xsi:type="esdl:Point" lat="52.161267" lon="4.493191"/>
            <point xsi:type="esdl:Point" lat="52.161231" lon="4.493199"/>
            <point xsi:type="esdl:Point" lat="52.161217" lon="4.493206"/>
            <point xsi:type="esdl:Point" lat="52.161201" lon="4.493209"/>
            <point xsi:type="esdl:Point" lat="52.16115" lon="4.493213"/>
            <point xsi:type="esdl:Point" lat="52.161136" lon="4.493213"/>
            <point xsi:type="esdl:Point" lat="52.160903" lon="4.493244"/>
            <point xsi:type="esdl:Point" lat="52.160842" lon="4.493253"/>
            <point xsi:type="esdl:Point" lat="52.160774" lon="4.49326"/>
            <point xsi:type="esdl:Point" lat="52.160755" lon="4.493262"/>
            <point xsi:type="esdl:Point" lat="52.160756" lon="4.493278"/>
            <point xsi:type="esdl:Point" lat="52.160763" lon="4.493428"/>
            <point xsi:type="esdl:Point" lat="52.160747" lon="4.493455"/>
            <point xsi:type="esdl:Point" lat="52.160758" lon="4.493602"/>
            <point xsi:type="esdl:Point" lat="52.160767" lon="4.493715"/>
            <point xsi:type="esdl:Point" lat="52.160774" lon="4.49381"/>
            <point xsi:type="esdl:Point" lat="52.160828" lon="4.4938"/>
            <point xsi:type="esdl:Point" lat="52.160853" lon="4.493796"/>
            <point xsi:type="esdl:Point" lat="52.160885" lon="4.49375"/>
            <point xsi:type="esdl:Point" lat="52.160883" lon="4.493707"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K01-in" name="InPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-uit"/>
          <port xsi:type="esdl:OutPort" id="K01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K02" name="Ringkabel 2" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.160883" lon="4.493707"/>
            <point xsi:type="esdl:Point" lat="52.160884" lon="4.493738"/>
            <point xsi:type="esdl:Point" lat="52.160883" lon="4.493704"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K02-in" name="InPort" carrier="elektriciteit" connectedTo="S01-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K03" name="Ringkabel 3" capacity="6928203.230275509" length="212.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.160883" lon="4.493704"/>
            <point xsi:type="esdl:Point" lat="52.160884" lon="4.493738"/>
            <point xsi:type="esdl:Point" lat="52.160853" lon="4.493796"/>
            <point xsi:type="esdl:Point" lat="52.160828" lon="4.4938"/>
            <point xsi:type="esdl:Point" lat="52.160774" lon="4.49381"/>
            <point xsi:type="esdl:Point" lat="52.160779" lon="4.493856"/>
            <point xsi:type="esdl:Point" lat="52.16079" lon="4.493943"/>
            <point xsi:type="esdl:Point" lat="52.160802" lon="4.494046"/>
            <point xsi:type="esdl:Point" lat="52.160805" lon="4.494068"/>
            <point xsi:type="esdl:Point" lat="52.160828" lon="4.494206"/>
            <point xsi:type="esdl:Point" lat="52.160831" lon="4.494225"/>
            <point xsi:type="esdl:Point" lat="52.160848" lon="4.49433"/>
            <point xsi:type="esdl:Point" lat="52.160868" lon="4.494476"/>
            <point xsi:type="esdl:Point" lat="52.160878" lon="4.494555"/>
            <point xsi:type="esdl:Point" lat="52.160893" lon="4.494669"/>
            <point xsi:type="esdl:Point" lat="52.160896" lon="4.49469"/>
            <point xsi:type="esdl:Point" lat="52.1609" lon="4.494723"/>
            <point xsi:type="esdl:Point" lat="52.160911" lon="4.494809"/>
            <point xsi:type="esdl:Point" lat="52.160927" lon="4.494926"/>
            <point xsi:type="esdl:Point" lat="52.160973" lon="4.495207"/>
            <point xsi:type="esdl:Point" lat="52.161036" lon="4.495554"/>
            <point xsi:type="esdl:Point" lat="52.16104" lon="4.495587"/>
            <point xsi:type="esdl:Point" lat="52.161056" lon="4.495694"/>
            <point xsi:type="esdl:Point" lat="52.161062" lon="4.495742"/>
            <point xsi:type="esdl:Point" lat="52.161087" lon="4.495888"/>
            <point xsi:type="esdl:Point" lat="52.161084" lon="4.495907"/>
            <point xsi:type="esdl:Point" lat="52.161103" lon="4.49602"/>
            <point xsi:type="esdl:Point" lat="52.161156" lon="4.496345"/>
            <point xsi:type="esdl:Point" lat="52.161164" lon="4.496396"/>
            <point xsi:type="esdl:Point" lat="52.161223" lon="4.496387"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K03-in" name="InPort" carrier="elektriciteit" connectedTo="S02-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K04" name="Ringkabel 4" capacity="6928203.230275509" length="430.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.161223" lon="4.496387"/>
            <point xsi:type="esdl:Point" lat="52.161164" lon="4.496396"/>
            <point xsi:type="esdl:Point" lat="52.161156" lon="4.496345"/>
            <point xsi:type="esdl:Point" lat="52.161103" lon="4.49602"/>
            <point xsi:type="esdl:Point" lat="52.161084" lon="4.495907"/>
            <point xsi:type="esdl:Point" lat="52.161087" lon="4.495888"/>
            <point xsi:type="esdl:Point" lat="52.161062" lon="4.495742"/>
            <point xsi:type="esdl:Point" lat="52.161056" lon="4.495694"/>
            <point xsi:type="esdl:Point" lat="52.16104" lon="4.495587"/>
            <point xsi:type="esdl:Point" lat="52.161036" lon="4.495554"/>
            <point xsi:type="esdl:Point" lat="52.160978" lon="4.495217"/>
            <point xsi:type="esdl:Point" lat="52.160927" lon="4.494926"/>
            <point xsi:type="esdl:Point" lat="52.160911" lon="4.494809"/>
            <point xsi:type="esdl:Point" lat="52.1609" lon="4.494723"/>
            <point xsi:type="esdl:Point" lat="52.160896" lon="4.49469"/>
            <point xsi:type="esdl:Point" lat="52.160893" lon="4.494669"/>
            <point xsi:type="esdl:Point" lat="52.160878" lon="4.494555"/>
            <point xsi:type="esdl:Point" lat="52.160868" lon="4.494476"/>
            <point xsi:type="esdl:Point" lat="52.160848" lon="4.49433"/>
            <point xsi:type="esdl:Point" lat="52.160831" lon="4.494225"/>
            <point xsi:type="esdl:Point" lat="52.160828" lon="4.494206"/>
            <point xsi:type="esdl:Point" lat="52.160805" lon="4.494068"/>
            <point xsi:type="esdl:Point" lat="52.16079" lon="4.494071"/>
            <point xsi:type="esdl:Point" lat="52.160781" lon="4.494074"/>
            <point xsi:type="esdl:Point" lat="52.160715" lon="4.494095"/>
            <point xsi:type="esdl:Point" lat="52.160705" lon="4.4941"/>
            <point xsi:type="esdl:Point" lat="52.160657" lon="4.494111"/>
            <point xsi:type="esdl:Point" lat="52.160615" lon="4.494123"/>
            <point xsi:type="esdl:Point" lat="52.160591" lon="4.494125"/>
            <point xsi:type="esdl:Point" lat="52.160533" lon="4.494142"/>
            <point xsi:type="esdl:Point" lat="52.160514" lon="4.494146"/>
            <point xsi:type="esdl:Point" lat="52.160501" lon="4.49415"/>
            <point xsi:type="esdl:Point" lat="52.160411" lon="4.494171"/>
            <point xsi:type="esdl:Point" lat="52.160389" lon="4.494176"/>
            <point xsi:type="esdl:Point" lat="52.16037" lon="4.494179"/>
            <point xsi:type="esdl:Point" lat="52.160356" lon="4.494189"/>
            <point xsi:type="esdl:Point" lat="52.160349" lon="4.494126"/>
            <point xsi:type="esdl:Point" lat="52.160339" lon="4.494034"/>
            <point xsi:type="esdl:Point" lat="52.160329" lon="4.493941"/>
            <point xsi:type="esdl:Point" lat="52.160318" lon="4.493943"/>
            <point xsi:type="esdl:Point" lat="52.160269" lon="4.493958"/>
            <point xsi:type="esdl:Point" lat="52.160265" lon="4.494003"/>
            <point xsi:type="esdl:Point" lat="52.160271" lon="4.494044"/>
            <point xsi:type="esdl:Point" lat="52.160285" lon="4.494147"/>
            <point xsi:type="esdl:Point" lat="52.160249" lon="4.49416"/>
            <point xsi:type="esdl:Point" lat="52.16018" lon="4.494181"/>
            <point xsi:type="esdl:Point" lat="52.160022" lon="4.494236"/>
            <point xsi:type="esdl:Point" lat="52.16" lon="4.494243"/>
            <point xsi:type="esdl:Point" lat="52.159994" lon="4.494196"/>
            <point xsi:type="esdl:Point" lat="52.16" lon="4.494174"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K04-in" name="InPort" carrier="elektriciteit" connectedTo="S03-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K05" name="Ringkabel 5" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.16" lon="4.494174"/>
            <point xsi:type="esdl:Point" lat="52.159994" lon="4.494196"/>
            <point xsi:type="esdl:Point" lat="52.16" lon="4.494165"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K05-in" name="InPort" carrier="elektriciteit" connectedTo="S04-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K06" name="Ringkabel 6 (netopening)" capacity="6928203.230275509" length="589.0" state="DISABLED">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.16" lon="4.494165"/>
            <point xsi:type="esdl:Point" lat="52.159994" lon="4.494196"/>
            <point xsi:type="esdl:Point" lat="52.16" lon="4.494243"/>
            <point xsi:type="esdl:Point" lat="52.160022" lon="4.494236"/>
            <point xsi:type="esdl:Point" lat="52.16018" lon="4.494181"/>
            <point xsi:type="esdl:Point" lat="52.160249" lon="4.49416"/>
            <point xsi:type="esdl:Point" lat="52.160285" lon="4.494147"/>
            <point xsi:type="esdl:Point" lat="52.160271" lon="4.494044"/>
            <point xsi:type="esdl:Point" lat="52.160265" lon="4.494003"/>
            <point xsi:type="esdl:Point" lat="52.16026" lon="4.49396"/>
            <point xsi:type="esdl:Point" lat="52.160318" lon="4.493943"/>
            <point xsi:type="esdl:Point" lat="52.160329" lon="4.493941"/>
            <point xsi:type="esdl:Point" lat="52.160339" lon="4.494034"/>
            <point xsi:type="esdl:Point" lat="52.160349" lon="4.494126"/>
            <point xsi:type="esdl:Point" lat="52.160356" lon="4.494189"/>
            <point xsi:type="esdl:Point" lat="52.16037" lon="4.494179"/>
            <point xsi:type="esdl:Point" lat="52.160389" lon="4.494176"/>
            <point xsi:type="esdl:Point" lat="52.160411" lon="4.494171"/>
            <point xsi:type="esdl:Point" lat="52.160501" lon="4.49415"/>
            <point xsi:type="esdl:Point" lat="52.160514" lon="4.494146"/>
            <point xsi:type="esdl:Point" lat="52.160533" lon="4.494142"/>
            <point xsi:type="esdl:Point" lat="52.160591" lon="4.494125"/>
            <point xsi:type="esdl:Point" lat="52.160615" lon="4.494123"/>
            <point xsi:type="esdl:Point" lat="52.160657" lon="4.494111"/>
            <point xsi:type="esdl:Point" lat="52.160705" lon="4.4941"/>
            <point xsi:type="esdl:Point" lat="52.160715" lon="4.494095"/>
            <point xsi:type="esdl:Point" lat="52.160781" lon="4.494074"/>
            <point xsi:type="esdl:Point" lat="52.16079" lon="4.494071"/>
            <point xsi:type="esdl:Point" lat="52.160805" lon="4.494068"/>
            <point xsi:type="esdl:Point" lat="52.160802" lon="4.494046"/>
            <point xsi:type="esdl:Point" lat="52.16079" lon="4.493955"/>
            <point xsi:type="esdl:Point" lat="52.160779" lon="4.493856"/>
            <point xsi:type="esdl:Point" lat="52.160774" lon="4.49381"/>
            <point xsi:type="esdl:Point" lat="52.160767" lon="4.493715"/>
            <point xsi:type="esdl:Point" lat="52.160758" lon="4.493602"/>
            <point xsi:type="esdl:Point" lat="52.160747" lon="4.493455"/>
            <point xsi:type="esdl:Point" lat="52.160763" lon="4.493428"/>
            <point xsi:type="esdl:Point" lat="52.160756" lon="4.493278"/>
            <point xsi:type="esdl:Point" lat="52.160755" lon="4.493262"/>
            <point xsi:type="esdl:Point" lat="52.160767" lon="4.49326"/>
            <point xsi:type="esdl:Point" lat="52.160842" lon="4.493253"/>
            <point xsi:type="esdl:Point" lat="52.160903" lon="4.493244"/>
            <point xsi:type="esdl:Point" lat="52.161127" lon="4.493215"/>
            <point xsi:type="esdl:Point" lat="52.16115" lon="4.493213"/>
            <point xsi:type="esdl:Point" lat="52.161201" lon="4.493209"/>
            <point xsi:type="esdl:Point" lat="52.161185" lon="4.493089"/>
            <point xsi:type="esdl:Point" lat="52.161185" lon="4.493044"/>
            <point xsi:type="esdl:Point" lat="52.161169" lon="4.492712"/>
            <point xsi:type="esdl:Point" lat="52.16111" lon="4.492725"/>
            <point xsi:type="esdl:Point" lat="52.161123" lon="4.492703"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K06-in" name="InPort" carrier="elektriciteit" connectedTo="S05-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K06-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K07" name="Ringkabel 7" capacity="6928203.230275509" length="739.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.161123" lon="4.492703"/>
            <point xsi:type="esdl:Point" lat="52.16111" lon="4.492725"/>
            <point xsi:type="esdl:Point" lat="52.161169" lon="4.492712"/>
            <point xsi:type="esdl:Point" lat="52.161185" lon="4.493044"/>
            <point xsi:type="esdl:Point" lat="52.161185" lon="4.493089"/>
            <point xsi:type="esdl:Point" lat="52.161201" lon="4.493209"/>
            <point xsi:type="esdl:Point" lat="52.161217" lon="4.493206"/>
            <point xsi:type="esdl:Point" lat="52.161231" lon="4.493199"/>
            <point xsi:type="esdl:Point" lat="52.161267" lon="4.493191"/>
            <point xsi:type="esdl:Point" lat="52.161316" lon="4.493185"/>
            <point xsi:type="esdl:Point" lat="52.161361" lon="4.493178"/>
            <point xsi:type="esdl:Point" lat="52.161411" lon="4.493171"/>
            <point xsi:type="esdl:Point" lat="52.161439" lon="4.493166"/>
            <point xsi:type="esdl:Point" lat="52.161476" lon="4.493161"/>
            <point xsi:type="esdl:Point" lat="52.161531" lon="4.493152"/>
            <point xsi:type="esdl:Point" lat="52.161565" lon="4.493147"/>
            <point xsi:type="esdl:Point" lat="52.161632" lon="4.49314"/>
            <point xsi:type="esdl:Point" lat="52.161686" lon="4.493131"/>
            <point xsi:type="esdl:Point" lat="52.16172" lon="4.493129"/>
            <point xsi:type="esdl:Point" lat="52.161756" lon="4.493123"/>
            <point xsi:type="esdl:Point" lat="52.161814" lon="4.493116"/>
            <point xsi:type="esdl:Point" lat="52.161854" lon="4.493111"/>
            <point xsi:type="esdl:Point" lat="52.161901" lon="4.493105"/>
            <point xsi:type="esdl:Point" lat="52.161989" lon="4.493092"/>
            <point xsi:type="esdl:Point" lat="52.162085" lon="4.493077"/>
            <point xsi:type="esdl:Point" lat="52.162133" lon="4.49307"/>
            <point xsi:type="esdl:Point" lat="52.162136" lon="4.493034"/>
            <point xsi:type="esdl:Point" lat="52.162152" lon="4.492851"/>
            <point xsi:type="esdl:Point" lat="52.162153" lon="4.492829"/>
            <point xsi:type="esdl:Point" lat="52.162151" lon="4.492812"/>
            <point xsi:type="esdl:Point" lat="52.162153" lon="4.492779"/>
            <point xsi:type="esdl:Point" lat="52.162504" lon="4.492867"/>
            <point xsi:type="esdl:Point" lat="52.16254" lon="4.492489"/>
            <point xsi:type="esdl:Point" lat="52.162614" lon="4.491619"/>
            <point xsi:type="esdl:Point" lat="52.16264" lon="4.491279"/>
            <point xsi:type="esdl:Point" lat="52.16265" lon="4.491162"/>
            <point xsi:type="esdl:Point" lat="52.162638" lon="4.491158"/>
            <point xsi:type="esdl:Point" lat="52.162315" lon="4.491086"/>
            <point xsi:type="esdl:Point" lat="52.162305" lon="4.491084"/>
            <point xsi:type="esdl:Point" lat="52.162307" lon="4.491061"/>
            <point xsi:type="esdl:Point" lat="52.162263" lon="4.491051"/>
            <point xsi:type="esdl:Point" lat="52.162145" lon="4.49105"/>
            <point xsi:type="esdl:Point" lat="52.162024" lon="4.491055"/>
            <point xsi:type="esdl:Point" lat="52.162002" lon="4.491055"/>
            <point xsi:type="esdl:Point" lat="52.161922" lon="4.491061"/>
            <point xsi:type="esdl:Point" lat="52.161881" lon="4.491062"/>
            <point xsi:type="esdl:Point" lat="52.161867" lon="4.491063"/>
            <point xsi:type="esdl:Point" lat="52.161792" lon="4.491068"/>
            <point xsi:type="esdl:Point" lat="52.161783" lon="4.491065"/>
            <point xsi:type="esdl:Point" lat="52.161765" lon="4.491061"/>
            <point xsi:type="esdl:Point" lat="52.161725" lon="4.491069"/>
            <point xsi:type="esdl:Point" lat="52.161671" lon="4.491072"/>
            <point xsi:type="esdl:Point" lat="52.161577" lon="4.491079"/>
            <point xsi:type="esdl:Point" lat="52.161426" lon="4.491089"/>
            <point xsi:type="esdl:Point" lat="52.161374" lon="4.491095"/>
            <point xsi:type="esdl:Point" lat="52.161308" lon="4.491094"/>
            <point xsi:type="esdl:Point" lat="52.161282" lon="4.491094"/>
            <point xsi:type="esdl:Point" lat="52.161273" lon="4.491101"/>
            <point xsi:type="esdl:Point" lat="52.161237" lon="4.491103"/>
            <point xsi:type="esdl:Point" lat="52.161211" lon="4.491104"/>
            <point xsi:type="esdl:Point" lat="52.161202" lon="4.490997"/>
            <point xsi:type="esdl:Point" lat="52.161197" lon="4.49094"/>
            <point xsi:type="esdl:Point" lat="52.161194" lon="4.490914"/>
            <point xsi:type="esdl:Point" lat="52.161191" lon="4.490862"/>
            <point xsi:type="esdl:Point" lat="52.161186" lon="4.49076"/>
            <point xsi:type="esdl:Point" lat="52.161184" lon="4.490723"/>
            <point xsi:type="esdl:Point" lat="52.161173" lon="4.490648"/>
            <point xsi:type="esdl:Point" lat="52.161148" lon="4.490678"/>
            <point xsi:type="esdl:Point" lat="52.161179" lon="4.491015"/>
            <point xsi:type="esdl:Point" lat="52.161185" lon="4.491108"/>
            <point xsi:type="esdl:Point" lat="52.161192" lon="4.491202"/>
            <point xsi:type="esdl:Point" lat="52.161177" lon="4.491212"/>
            <point xsi:type="esdl:Point" lat="52.161172" lon="4.491218"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K07-in" name="InPort" carrier="elektriciteit" connectedTo="S06-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K07-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K08" name="Ringkabel 8" capacity="6928203.230275509" length="103.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.161172" lon="4.491218"/>
            <point xsi:type="esdl:Point" lat="52.161192" lon="4.491202"/>
            <point xsi:type="esdl:Point" lat="52.161185" lon="4.491108"/>
            <point xsi:type="esdl:Point" lat="52.161179" lon="4.491015"/>
            <point xsi:type="esdl:Point" lat="52.161143" lon="4.490682"/>
            <point xsi:type="esdl:Point" lat="52.161126" lon="4.490706"/>
            <point xsi:type="esdl:Point" lat="52.161078" lon="4.490698"/>
            <point xsi:type="esdl:Point" lat="52.161018" lon="4.490573"/>
            <point xsi:type="esdl:Point" lat="52.161009" lon="4.490624"/>
            <point xsi:type="esdl:Point" lat="52.160972" lon="4.490669"/>
            <point xsi:type="esdl:Point" lat="52.160895" lon="4.490649"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K08-in" name="InPort" carrier="elektriciteit" connectedTo="S07-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K08-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K09" name="Ringkabel 9" capacity="6928203.230275509" length="93.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.160895" lon="4.490649"/>
            <point xsi:type="esdl:Point" lat="52.160972" lon="4.490669"/>
            <point xsi:type="esdl:Point" lat="52.161009" lon="4.490624"/>
            <point xsi:type="esdl:Point" lat="52.160943" lon="4.490315"/>
            <point xsi:type="esdl:Point" lat="52.160911" lon="4.490315"/>
            <point xsi:type="esdl:Point" lat="52.1609" lon="4.490292"/>
            <point xsi:type="esdl:Point" lat="52.16091" lon="4.490275"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K09-in" name="InPort" carrier="elektriciteit" connectedTo="S08-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K09-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K10" name="Ringkabel 10" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.16091" lon="4.490275"/>
            <point xsi:type="esdl:Point" lat="52.1609" lon="4.490292"/>
            <point xsi:type="esdl:Point" lat="52.16091" lon="4.490267"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K10-in" name="InPort" carrier="elektriciteit" connectedTo="S09-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K10-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K11" name="Ringkabel 11" capacity="6928203.230275509" length="304.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.16091" lon="4.490267"/>
            <point xsi:type="esdl:Point" lat="52.1609" lon="4.490292"/>
            <point xsi:type="esdl:Point" lat="52.160911" lon="4.490315"/>
            <point xsi:type="esdl:Point" lat="52.160943" lon="4.490315"/>
            <point xsi:type="esdl:Point" lat="52.161009" lon="4.490624"/>
            <point xsi:type="esdl:Point" lat="52.161018" lon="4.490573"/>
            <point xsi:type="esdl:Point" lat="52.161078" lon="4.490698"/>
            <point xsi:type="esdl:Point" lat="52.161073" lon="4.490754"/>
            <point xsi:type="esdl:Point" lat="52.161011" lon="4.490814"/>
            <point xsi:type="esdl:Point" lat="52.16098" lon="4.49085"/>
            <point xsi:type="esdl:Point" lat="52.160846" lon="4.491003"/>
            <point xsi:type="esdl:Point" lat="52.160758" lon="4.491099"/>
            <point xsi:type="esdl:Point" lat="52.160691" lon="4.491171"/>
            <point xsi:type="esdl:Point" lat="52.160652" lon="4.491205"/>
            <point xsi:type="esdl:Point" lat="52.160626" lon="4.491224"/>
            <point xsi:type="esdl:Point" lat="52.160614" lon="4.491233"/>
            <point xsi:type="esdl:Point" lat="52.160563" lon="4.491261"/>
            <point xsi:type="esdl:Point" lat="52.160565" lon="4.491294"/>
            <point xsi:type="esdl:Point" lat="52.160577" lon="4.491482"/>
            <point xsi:type="esdl:Point" lat="52.160578" lon="4.491662"/>
            <point xsi:type="esdl:Point" lat="52.160579" lon="4.491718"/>
            <point xsi:type="esdl:Point" lat="52.160579" lon="4.491816"/>
            <point xsi:type="esdl:Point" lat="52.160583" lon="4.491924"/>
            <point xsi:type="esdl:Point" lat="52.160583" lon="4.491957"/>
            <point xsi:type="esdl:Point" lat="52.160589" lon="4.491999"/>
            <point xsi:type="esdl:Point" lat="52.16059" lon="4.492042"/>
            <point xsi:type="esdl:Point" lat="52.160592" lon="4.49212"/>
            <point xsi:type="esdl:Point" lat="52.16065" lon="4.492178"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K11-in" name="InPort" carrier="elektriciteit" connectedTo="S10-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K11-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K12" name="Ringkabel 12" capacity="6928203.230275509" length="169.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.16065" lon="4.492178"/>
            <point xsi:type="esdl:Point" lat="52.160605" lon="4.492246"/>
            <point xsi:type="esdl:Point" lat="52.160608" lon="4.49232"/>
            <point xsi:type="esdl:Point" lat="52.160615" lon="4.492423"/>
            <point xsi:type="esdl:Point" lat="52.160618" lon="4.492458"/>
            <point xsi:type="esdl:Point" lat="52.160615" lon="4.492473"/>
            <point xsi:type="esdl:Point" lat="52.160616" lon="4.492496"/>
            <point xsi:type="esdl:Point" lat="52.16062" lon="4.492547"/>
            <point xsi:type="esdl:Point" lat="52.160587" lon="4.492552"/>
            <point xsi:type="esdl:Point" lat="52.160496" lon="4.492564"/>
            <point xsi:type="esdl:Point" lat="52.160476" lon="4.492567"/>
            <point xsi:type="esdl:Point" lat="52.160433" lon="4.492572"/>
            <point xsi:type="esdl:Point" lat="52.160397" lon="4.492576"/>
            <point xsi:type="esdl:Point" lat="52.160377" lon="4.492578"/>
            <point xsi:type="esdl:Point" lat="52.160264" lon="4.49259"/>
            <point xsi:type="esdl:Point" lat="52.160249" lon="4.492596"/>
            <point xsi:type="esdl:Point" lat="52.160249" lon="4.49262"/>
            <point xsi:type="esdl:Point" lat="52.16025" lon="4.492642"/>
            <point xsi:type="esdl:Point" lat="52.160237" lon="4.492659"/>
            <point xsi:type="esdl:Point" lat="52.160173" lon="4.492665"/>
            <point xsi:type="esdl:Point" lat="52.160169" lon="4.492624"/>
            <point xsi:type="esdl:Point" lat="52.160162" lon="4.492427"/>
            <point xsi:type="esdl:Point" lat="52.160155" lon="4.492131"/>
            <point xsi:type="esdl:Point" lat="52.160029" lon="4.492151"/>
            <point xsi:type="esdl:Point" lat="52.160017" lon="4.492152"/>
            <point xsi:type="esdl:Point" lat="52.159989" lon="4.492155"/>
            <point xsi:type="esdl:Point" lat="52.159975" lon="4.492159"/>
            <point xsi:type="esdl:Point" lat="52.159886" lon="4.492171"/>
            <point xsi:type="esdl:Point" lat="52.159873" lon="4.492173"/>
            <point xsi:type="esdl:Point" lat="52.159874" lon="4.492188"/>
            <point xsi:type="esdl:Point" lat="52.159866" lon="4.492208"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K12-in" name="InPort" carrier="elektriciteit" connectedTo="S11-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K12-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K13" name="Ringkabel 13" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.159866" lon="4.492208"/>
            <point xsi:type="esdl:Point" lat="52.159874" lon="4.492188"/>
            <point xsi:type="esdl:Point" lat="52.159873" lon="4.492173"/>
            <point xsi:type="esdl:Point" lat="52.159886" lon="4.492171"/>
            <point xsi:type="esdl:Point" lat="52.159975" lon="4.492159"/>
            <point xsi:type="esdl:Point" lat="52.159987" lon="4.492197"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K13-in" name="InPort" carrier="elektriciteit" connectedTo="S12-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K13-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K14" name="Ringkabel 14" capacity="6928203.230275509" length="152.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.159987" lon="4.492197"/>
            <point xsi:type="esdl:Point" lat="52.160017" lon="4.492152"/>
            <point xsi:type="esdl:Point" lat="52.160029" lon="4.492151"/>
            <point xsi:type="esdl:Point" lat="52.160155" lon="4.492131"/>
            <point xsi:type="esdl:Point" lat="52.160162" lon="4.492427"/>
            <point xsi:type="esdl:Point" lat="52.160169" lon="4.492624"/>
            <point xsi:type="esdl:Point" lat="52.160173" lon="4.492665"/>
            <point xsi:type="esdl:Point" lat="52.160229" lon="4.49266"/>
            <point xsi:type="esdl:Point" lat="52.16025" lon="4.492642"/>
            <point xsi:type="esdl:Point" lat="52.160249" lon="4.49262"/>
            <point xsi:type="esdl:Point" lat="52.160249" lon="4.492596"/>
            <point xsi:type="esdl:Point" lat="52.16026" lon="4.492595"/>
            <point xsi:type="esdl:Point" lat="52.160377" lon="4.492578"/>
            <point xsi:type="esdl:Point" lat="52.160397" lon="4.492576"/>
            <point xsi:type="esdl:Point" lat="52.160433" lon="4.492572"/>
            <point xsi:type="esdl:Point" lat="52.160476" lon="4.492567"/>
            <point xsi:type="esdl:Point" lat="52.160496" lon="4.492564"/>
            <point xsi:type="esdl:Point" lat="52.160587" lon="4.492552"/>
            <point xsi:type="esdl:Point" lat="52.16062" lon="4.492547"/>
            <point xsi:type="esdl:Point" lat="52.160616" lon="4.492496"/>
            <point xsi:type="esdl:Point" lat="52.160615" lon="4.492473"/>
            <point xsi:type="esdl:Point" lat="52.160618" lon="4.492458"/>
            <point xsi:type="esdl:Point" lat="52.160615" lon="4.492423"/>
            <point xsi:type="esdl:Point" lat="52.160608" lon="4.49232"/>
            <point xsi:type="esdl:Point" lat="52.160605" lon="4.492246"/>
            <point xsi:type="esdl:Point" lat="52.160651" lon="4.492187"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K14-in" name="InPort" carrier="elektriciteit" connectedTo="S13-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K14-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K15" name="Ringkabel 15" capacity="6928203.230275509" length="1718.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.160651" lon="4.492187"/>
            <point xsi:type="esdl:Point" lat="52.160592" lon="4.49212"/>
            <point xsi:type="esdl:Point" lat="52.16059" lon="4.492042"/>
            <point xsi:type="esdl:Point" lat="52.160589" lon="4.491999"/>
            <point xsi:type="esdl:Point" lat="52.160588" lon="4.491963"/>
            <point xsi:type="esdl:Point" lat="52.160583" lon="4.491924"/>
            <point xsi:type="esdl:Point" lat="52.160579" lon="4.491816"/>
            <point xsi:type="esdl:Point" lat="52.160579" lon="4.491718"/>
            <point xsi:type="esdl:Point" lat="52.160578" lon="4.491662"/>
            <point xsi:type="esdl:Point" lat="52.160577" lon="4.491482"/>
            <point xsi:type="esdl:Point" lat="52.160565" lon="4.491294"/>
            <point xsi:type="esdl:Point" lat="52.160563" lon="4.491261"/>
            <point xsi:type="esdl:Point" lat="52.160614" lon="4.491233"/>
            <point xsi:type="esdl:Point" lat="52.160626" lon="4.491224"/>
            <point xsi:type="esdl:Point" lat="52.160652" lon="4.491205"/>
            <point xsi:type="esdl:Point" lat="52.160691" lon="4.491171"/>
            <point xsi:type="esdl:Point" lat="52.160752" lon="4.491106"/>
            <point xsi:type="esdl:Point" lat="52.160846" lon="4.491003"/>
            <point xsi:type="esdl:Point" lat="52.16098" lon="4.49085"/>
            <point xsi:type="esdl:Point" lat="52.161011" lon="4.490814"/>
            <point xsi:type="esdl:Point" lat="52.161073" lon="4.490754"/>
            <point xsi:type="esdl:Point" lat="52.161078" lon="4.490698"/>
            <point xsi:type="esdl:Point" lat="52.161126" lon="4.490706"/>
            <point xsi:type="esdl:Point" lat="52.161148" lon="4.490678"/>
            <point xsi:type="esdl:Point" lat="52.161173" lon="4.490648"/>
            <point xsi:type="esdl:Point" lat="52.161184" lon="4.490723"/>
            <point xsi:type="esdl:Point" lat="52.161186" lon="4.49076"/>
            <point xsi:type="esdl:Point" lat="52.161191" lon="4.490862"/>
            <point xsi:type="esdl:Point" lat="52.161194" lon="4.4909"/>
            <point xsi:type="esdl:Point" lat="52.161197" lon="4.49094"/>
            <point xsi:type="esdl:Point" lat="52.161202" lon="4.490997"/>
            <point xsi:type="esdl:Point" lat="52.161211" lon="4.491104"/>
            <point xsi:type="esdl:Point" lat="52.161237" lon="4.491103"/>
            <point xsi:type="esdl:Point" lat="52.161273" lon="4.491101"/>
            <point xsi:type="esdl:Point" lat="52.161282" lon="4.491094"/>
            <point xsi:type="esdl:Point" lat="52.161308" lon="4.491094"/>
            <point xsi:type="esdl:Point" lat="52.161374" lon="4.491095"/>
            <point xsi:type="esdl:Point" lat="52.161426" lon="4.491089"/>
            <point xsi:type="esdl:Point" lat="52.161577" lon="4.491079"/>
            <point xsi:type="esdl:Point" lat="52.161671" lon="4.491072"/>
            <point xsi:type="esdl:Point" lat="52.161725" lon="4.491069"/>
            <point xsi:type="esdl:Point" lat="52.161756" lon="4.491067"/>
            <point xsi:type="esdl:Point" lat="52.161783" lon="4.491065"/>
            <point xsi:type="esdl:Point" lat="52.161792" lon="4.491068"/>
            <point xsi:type="esdl:Point" lat="52.161867" lon="4.491063"/>
            <point xsi:type="esdl:Point" lat="52.161881" lon="4.491062"/>
            <point xsi:type="esdl:Point" lat="52.161922" lon="4.491061"/>
            <point xsi:type="esdl:Point" lat="52.162002" lon="4.491055"/>
            <point xsi:type="esdl:Point" lat="52.162024" lon="4.491055"/>
            <point xsi:type="esdl:Point" lat="52.162145" lon="4.49105"/>
            <point xsi:type="esdl:Point" lat="52.162252" lon="4.491045"/>
            <point xsi:type="esdl:Point" lat="52.162308" lon="4.491049"/>
            <point xsi:type="esdl:Point" lat="52.162305" lon="4.491084"/>
            <point xsi:type="esdl:Point" lat="52.162315" lon="4.491086"/>
            <point xsi:type="esdl:Point" lat="52.162638" lon="4.491158"/>
            <point xsi:type="esdl:Point" lat="52.162508" lon="4.492743"/>
            <point xsi:type="esdl:Point" lat="52.162497" lon="4.492876"/>
            <point xsi:type="esdl:Point" lat="52.162494" lon="4.492989"/>
            <point xsi:type="esdl:Point" lat="52.162656" lon="4.493088"/>
            <point xsi:type="esdl:Point" lat="52.162921" lon="4.4932"/>
            <point xsi:type="esdl:Point" lat="52.16299" lon="4.49323"/>
            <point xsi:type="esdl:Point" lat="52.163109" lon="4.493284"/>
            <point xsi:type="esdl:Point" lat="52.163236" lon="4.493344"/>
            <point xsi:type="esdl:Point" lat="52.163279" lon="4.493363"/>
            <point xsi:type="esdl:Point" lat="52.163276" lon="4.493399"/>
            <point xsi:type="esdl:Point" lat="52.163249" lon="4.493713"/>
            <point xsi:type="esdl:Point" lat="52.163236" lon="4.493848"/>
            <point xsi:type="esdl:Point" lat="52.163213" lon="4.494047"/>
            <point xsi:type="esdl:Point" lat="52.163207" lon="4.494109"/>
            <point xsi:type="esdl:Point" lat="52.163197" lon="4.494188"/>
            <point xsi:type="esdl:Point" lat="52.163187" lon="4.494299"/>
            <point xsi:type="esdl:Point" lat="52.163177" lon="4.494393"/>
            <point xsi:type="esdl:Point" lat="52.16317" lon="4.494463"/>
            <point xsi:type="esdl:Point" lat="52.163165" lon="4.494537"/>
            <point xsi:type="esdl:Point" lat="52.16334" lon="4.494591"/>
            <point xsi:type="esdl:Point" lat="52.163312" lon="4.494824"/>
            <point xsi:type="esdl:Point" lat="52.16334" lon="4.494836"/>
            <point xsi:type="esdl:Point" lat="52.16334" lon="4.494894"/>
            <point xsi:type="esdl:Point" lat="52.163277" lon="4.495472"/>
            <point xsi:type="esdl:Point" lat="52.163308" lon="4.495501"/>
            <point xsi:type="esdl:Point" lat="52.163396" lon="4.495525"/>
            <point xsi:type="esdl:Point" lat="52.163408" lon="4.495533"/>
            <point xsi:type="esdl:Point" lat="52.163549" lon="4.495576"/>
            <point xsi:type="esdl:Point" lat="52.163587" lon="4.495582"/>
            <point xsi:type="esdl:Point" lat="52.164385" lon="4.495851"/>
            <point xsi:type="esdl:Point" lat="52.164464" lon="4.495855"/>
            <point xsi:type="esdl:Point" lat="52.164482" lon="4.495847"/>
            <point xsi:type="esdl:Point" lat="52.164497" lon="4.495845"/>
            <point xsi:type="esdl:Point" lat="52.164545" lon="4.495849"/>
            <point xsi:type="esdl:Point" lat="52.1646" lon="4.495854"/>
            <point xsi:type="esdl:Point" lat="52.164656" lon="4.49586"/>
            <point xsi:type="esdl:Point" lat="52.164672" lon="4.495858"/>
            <point xsi:type="esdl:Point" lat="52.1647" lon="4.49586"/>
            <point xsi:type="esdl:Point" lat="52.164764" lon="4.495865"/>
            <point xsi:type="esdl:Point" lat="52.16478" lon="4.495863"/>
            <point xsi:type="esdl:Point" lat="52.164803" lon="4.495862"/>
            <point xsi:type="esdl:Point" lat="52.16485" lon="4.495862"/>
            <point xsi:type="esdl:Point" lat="52.164899" lon="4.49586"/>
            <point xsi:type="esdl:Point" lat="52.164948" lon="4.495855"/>
            <point xsi:type="esdl:Point" lat="52.165" lon="4.495848"/>
            <point xsi:type="esdl:Point" lat="52.165018" lon="4.495845"/>
            <point xsi:type="esdl:Point" lat="52.165041" lon="4.495844"/>
            <point xsi:type="esdl:Point" lat="52.16506" lon="4.495825"/>
            <point xsi:type="esdl:Point" lat="52.165083" lon="4.495816"/>
            <point xsi:type="esdl:Point" lat="52.165142" lon="4.495792"/>
            <point xsi:type="esdl:Point" lat="52.165184" lon="4.495775"/>
            <point xsi:type="esdl:Point" lat="52.1652" lon="4.495769"/>
            <point xsi:type="esdl:Point" lat="52.165213" lon="4.495764"/>
            <point xsi:type="esdl:Point" lat="52.165288" lon="4.495727"/>
            <point xsi:type="esdl:Point" lat="52.165356" lon="4.495691"/>
            <point xsi:type="esdl:Point" lat="52.165495" lon="4.495622"/>
            <point xsi:type="esdl:Point" lat="52.165508" lon="4.495611"/>
            <point xsi:type="esdl:Point" lat="52.165517" lon="4.495617"/>
            <point xsi:type="esdl:Point" lat="52.165559" lon="4.495598"/>
            <point xsi:type="esdl:Point" lat="52.165596" lon="4.495579"/>
            <point xsi:type="esdl:Point" lat="52.16562" lon="4.495566"/>
            <point xsi:type="esdl:Point" lat="52.165636" lon="4.495551"/>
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
          <port xsi:type="esdl:InPort" id="K15-in" name="InPort" carrier="elektriciteit" connectedTo="S14-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K15-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
      </area>
      <asset xsi:type="esdl:Import" id="NET-HS" name="Net 50 kV" power="40000000.0">
        <geometry xsi:type="esdl:Point" lat="52.1679465" lon="4.4931732"/>
        <port xsi:type="esdl:OutPort" id="NET-HS-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-T1-in OS-T2-in"/>
      </asset>
      <asset xsi:type="esdl:Bus" id="OS-MS-RAIL" name="OS Leiden Noord 10 kV-rail" voltage="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1675465" lon="4.4931732"/>
        <port xsi:type="esdl:InPort" id="OS-MS-RAIL-in" name="InPort" carrier="elektriciteit" connectedTo="OS-T1-uit OS-T2-uit K15-uit"/>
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
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Marewijk, kwartier, 1 = jaarpiek" id="vorm-afname" startDateTime="2026-06-01T00:00:00.000000" timestep="900" values="0.3377 0.3221 0.3117 0.3013 0.2935 0.2805 0.2727 0.2675 0.2649 0.2597 0.2571 0.2519 0.2519 0.2468 0.2468 0.2442 0.2442 0.2416 0.2416 0.2416 0.2416 0.2442 0.2442 0.2442 0.2649 0.2805 0.2831 0.3065 0.3818 0.3974 0.4078 0.4364 0.4727 0.4701 0.4883 0.5143 0.5195 0.5481 0.5429 0.5506 0.5558 0.5506 0.5688 0.5662 0.5922 0.5636 0.5792 0.5948 0.5974 0.613 0.5922 0.6104 0.5896 0.6026 0.5948 0.6052 0.5896 0.5896 0.5922 0.5922 0.6026 0.5922 0.6156 0.5948 0.6104 0.6 0.6208 0.6208 0.6468 0.6649 0.6805 0.6805 0.6675 0.6286 0.6026 0.6052 0.5688 0.5766 0.5506 0.5558 0.5455 0.5325 0.5351 0.5117 0.4649 0.4727 0.4571 0.4545 0.4494 0.4338 0.4416 0.4234 0.4052 0.3974 0.3792 0.3636 0.3377 0.3221 0.3143 0.3039 0.2909 0.2831 0.2753 0.2701 0.2649 0.2623 0.2571 0.2545 0.2519 0.2494 0.2468 0.2468 0.2442 0.2442 0.2442 0.2442 0.2442 0.2468 0.2468 0.2494 0.2623 0.2727 0.2883 0.3065 0.3844 0.4078 0.4182 0.4312 0.4675 0.4649 0.4883 0.5169 0.5273 0.5403 0.5481 0.5714 0.5896 0.5688 0.5818 0.5922 0.5844 0.5896 0.5844 0.5948 0.6026 0.5974 0.6156 0.5974 0.6104 0.5896 0.5974 0.6078 0.6078 0.5974 0.6052 0.6104 0.5922 0.587 0.5974 0.5896 0.6078 0.6052 0.6052 0.626 0.6442 0.6571 0.6779 0.6987 0.6675 0.639 0.6312 0.5974 0.587 0.5766 0.5636 0.5558 0.5506 0.5429 0.5247 0.5221 0.4753 0.4494 0.4442 0.4468 0.4416 0.4338 0.426 0.4208 0.4078 0.3896 0.374 0.3558 0.3351 0.3195 0.3039 0.2935 0.2857 0.2779 0.2701 0.2649 0.2597 0.2545 0.2494 0.2442 0.2416 0.2416 0.2416 0.239 0.239 0.2364 0.2364 0.2364 0.2364 0.239 0.2364 0.2416 0.2519 0.2649 0.2753 0.3013 0.3844 0.4026 0.4156 0.4286 0.4675 0.4779 0.4909 0.5091 0.5325 0.5455 0.5481 0.561 0.561 0.5636 0.5792 0.5662 0.5714 0.5974 0.5818 0.587 0.5948 0.5844 0.6052 0.6026 0.5922 0.6078 0.5922 0.6 0.6078 0.5792 0.587 0.5844 0.5844 0.5948 0.5896 0.6026 0.6 0.5948 0.6182 0.6312 0.6519 0.6753 0.6883 0.6883 0.6753 0.6208 0.6 0.5948 0.5818 0.574 0.5558 0.5506 0.5532 0.5455 0.5377 0.5195 0.4675 0.4649 0.4494 0.4442 0.439 0.4519 0.426 0.4182 0.4 0.3896 0.374 0.3662 0.3377 0.3221 0.3169 0.3039 0.2883 0.2779 0.2727 0.2649 0.2597 0.2545 0.2494 0.2442 0.2416 0.2416 0.239 0.2338 0.2338 0.2338 0.2312 0.2312 0.2338 0.2338 0.2338 0.239 0.2545 0.2727 0.2805 0.3065 0.3584 0.387 0.4 0.4078 0.4519 0.4701 0.4987 0.5117 0.5195 0.5325 0.5403 0.5662 0.574 0.5818 0.5792 0.574 0.5714 0.587 0.5792 0.5818 0.5922 0.5922 0.5922 0.6 0.5896 0.5844 0.5922 0.574 0.5818 0.5792 0.5766 0.5714 0.5844 0.5844 0.5714 0.5818 0.5766 0.587 0.5974 0.6052 0.626 0.6468 0.6597 0.6701 0.6623 0.6545 0.6519 0.6442 0.6286 0.6156 0.6208 0.5948 0.587 0.5922 0.5792 0.5766 0.5195 0.4935 0.4649 0.439 0.4364 0.4286 0.439 0.4156 0.4026 0.387 0.3714 0.3636 0.3351 0.3221 0.3143 0.3013 0.2883 0.2805 0.2727 0.2649 0.2623 0.2545 0.2519 0.2442 0.2416 0.239 0.2416 0.2364 0.2338 0.2338 0.2338 0.2338 0.2364 0.2364 0.2364 0.239 0.2519 0.2623 0.2805 0.3013 0.361 0.3766 0.3948 0.413 0.4442 0.4571 0.4961 0.5169 0.5455 0.5351 0.5455 0.5584 0.574 0.5818 0.5792 0.5948 0.587 0.5922 0.6 0.6 0.6078 0.6078 0.6078 0.6182 0.5974 0.5896 0.5948 0.5922 0.6052 0.5922 0.5792 0.6 0.5818 0.5948 0.5974 0.5948 0.6078 0.6 0.6156 0.6026 0.6286 0.6338 0.6364 0.6519 0.6208 0.5948 0.5844 0.561 0.5506 0.5351 0.5195 0.5195 0.5065 0.4961 0.5013 0.4779 0.4338 0.439 0.4338 0.426 0.4208 0.4234 0.4156 0.4104 0.4 0.3792 0.3714 0.3558 0.3377 0.3221 0.3143 0.3065 0.2961 0.2831 0.2805 0.2779 0.2701 0.2649 0.2545 0.2468 0.2468 0.2416 0.239 0.2364 0.2364 0.2338 0.2364 0.2312 0.2338 0.2286 0.2286 0.2286 0.239 0.2442 0.2468 0.2649 0.2987 0.2935 0.3065 0.3195 0.3532 0.3584 0.3818 0.4156 0.4545 0.4597 0.4675 0.5039 0.5065 0.5195 0.5169 0.5169 0.5377 0.5273 0.5506 0.5532 0.561 0.5766 0.5636 0.5766 0.5558 0.5662 0.5506 0.5688 0.5636 0.5688 0.5558 0.5403 0.561 0.5481 0.5481 0.5532 0.5403 0.5455 0.561 0.5481 0.5455 0.5818 0.5714 0.5688 0.5662 0.5273 0.5117 0.5065 0.4883 0.4701 0.4753 0.4571 0.4519 0.4545 0.4338 0.4338 0.4286 0.426 0.4156 0.4156 0.4052 0.3974 0.4052 0.3844 0.3792 0.3636 0.3506 0.3506 0.3221 0.3117 0.2987 0.2909 0.2831 0.2779 0.2701 0.2675 0.2597 0.2571 0.2571 0.2519 0.2494 0.2442 0.239 0.2364 0.2338 0.2312 0.2312 0.2286 0.2312 0.2286 0.226 0.226 0.2286 0.2286 0.2312 0.2312 0.2416 0.2494 0.2597 0.2727 0.3039 0.3065 0.3247 0.3429 0.3636 0.3714 0.3922 0.4286 0.4649 0.4597 0.4571 0.4571 0.4753 0.4727 0.4883 0.5221 0.5247 0.5351 0.5351 0.5377 0.5351 0.5351 0.5299 0.5429 0.5351 0.5351 0.5325 0.5169 0.5403 0.5377 0.5221 0.5299 0.5195 0.5169 0.5377 0.5221 0.5403 0.5325 0.5273 0.5403 0.5351 0.5169 0.5221 0.5091 0.5143 0.5039 0.4753 0.4805 0.4805 0.4623 0.4623 0.4519 0.4442 0.4364 0.439 0.4234 0.4156 0.4156 0.4052 0.3922 0.3818 0.3662 0.3429 0.3299">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, PVGIS Leiden weerjaar 2023, kwartier" id="vorm-zon" startDateTime="2026-06-01T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0086 0.0172 0.0259 0.0345 0.0513 0.0681 0.0849 0.1017 0.1301 0.1584 0.1868 0.2151 0.2654 0.3157 0.3659 0.4162 0.4865 0.5568 0.627 0.6973 0.721 0.7446 0.7682 0.7919 0.807 0.8221 0.8373 0.8524 0.849 0.8456 0.8421 0.8387 0.7264 0.6141 0.5017 0.3894 0.3333 0.2772 0.2212 0.1651 0.1901 0.2152 0.2403 0.2654 0.2458 0.2263 0.2068 0.1872 0.1639 0.1405 0.1172 0.0938 0.0781 0.0624 0.0466 0.0309 0.0234 0.0159 0.0084 0.0009 0.0007 0.0004 0.0002 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0055 0.011 0.0166 0.0221 0.0347 0.0472 0.0598 0.0724 0.097 0.1216 0.1463 0.1709 0.1982 0.2256 0.2529 0.2803 0.2555 0.2307 0.2059 0.1811 0.1932 0.2054 0.2175 0.2297 0.2249 0.2201 0.2153 0.2105 0.212 0.2135 0.215 0.2165 0.248 0.2796 0.3111 0.3427 0.3488 0.355 0.3611 0.3672 0.3674 0.3675 0.3677 0.3679 0.3422 0.3165 0.2909 0.2652 0.2367 0.2081 0.1796 0.151 0.1221 0.0931 0.0642 0.0353 0.0285 0.0218 0.015 0.0083 0.0062 0.0041 0.0021 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.005 0.0075 0.01 0.0131 0.0161 0.0192 0.0222 0.0565 0.0909 0.1252 0.1596 0.2119 0.2642 0.3165 0.3688 0.4121 0.4554 0.4987 0.5421 0.5781 0.6141 0.6501 0.6862 0.711 0.7358 0.7607 0.7855 0.7974 0.8093 0.8211 0.833 0.8334 0.8338 0.8342 0.8346 0.8195 0.8045 0.7894 0.7744 0.7486 0.7228 0.697 0.6713 0.6364 0.6015 0.5666 0.5317 0.4857 0.4398 0.3938 0.3478 0.2982 0.2486 0.199 0.1493 0.1204 0.0914 0.0625 0.0335 0.0273 0.0211 0.0149 0.0087 0.0065 0.0044 0.0022 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.0051 0.0076 0.0102 0.0149 0.0197 0.0244 0.0291 0.0618 0.0945 0.1271 0.1598 0.2108 0.2618 0.3129 0.3639 0.4069 0.4499 0.4929 0.5359 0.5717 0.6075 0.6433 0.6791 0.7036 0.7281 0.7526 0.7771 0.7876 0.7982 0.8088 0.8194 0.8203 0.8212 0.8221 0.8229 0.809 0.795 0.7811 0.7671 0.7424 0.7177 0.6929 0.6682 0.634 0.5999 0.5657 0.5315 0.4847 0.4379 0.3911 0.3442 0.2962 0.2482 0.2002 0.1522 0.1258 0.0994 0.0729 0.0465 0.0375 0.0285 0.0196 0.0106 0.0079 0.0053 0.0026 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0005 0.0011 0.0016 0.0022 0.0147 0.0273 0.0398 0.0524 0.077 0.1017 0.1263 0.151 0.2002 0.2494 0.2987 0.3479 0.3946 0.4413 0.4881 0.5348 0.5709 0.607 0.6431 0.6793 0.7042 0.7292 0.7541 0.7791 0.7908 0.8025 0.8142 0.8259 0.8264 0.827 0.8275 0.828 0.8151 0.8021 0.7891 0.7761 0.7511 0.726 0.701 0.6759 0.6402 0.6044 0.5686 0.5328 0.4866 0.4405 0.3943 0.3481 0.2994 0.2506 0.2019 0.1531 0.1261 0.0992 0.0722 0.0452 0.0366 0.0279 0.0193 0.0106 0.008 0.0053 0.0027 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.003 0.006 0.009 0.012 0.0213 0.0305 0.0398 0.049 0.0767 0.1043 0.132 0.1596 0.1197 0.0798 0.0399 0.0 0.1329 0.2658 0.3987 0.5316 0.5685 0.6054 0.6423 0.6792 0.7037 0.7282 0.7526 0.7771 0.7892 0.8012 0.8133 0.8254 0.8258 0.8261 0.8265 0.8269 0.8137 0.8005 0.7873 0.7741 0.7488 0.7235 0.6983 0.673 0.6387 0.6044 0.5701 0.5358 0.4898 0.4438 0.3978 0.3518 0.3021 0.2524 0.2027 0.1529 0.1279 0.1029 0.0778 0.0528 0.0421 0.0314 0.0207 0.01 0.0075 0.005 0.0025 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0007 0.0013 0.002 0.0026 0.0129 0.0232 0.0335 0.0438 0.0719 0.1 0.1282 0.1563 0.2059 0.2556 0.3052 0.3549 0.3912 0.4276 0.464 0.5004 0.5423 0.5842 0.6261 0.668 0.6919 0.7158 0.7397 0.7635 0.7745 0.7855 0.7964 0.8074 0.807 0.8066 0.8062 0.8059 0.792 0.7782 0.7644 0.7505 0.7272 0.7038 0.6805 0.6571 0.624 0.591 0.5579 0.5248 0.479 0.4333 0.3875 0.3417 0.2942 0.2467 0.1992 0.1517 0.1243 0.0969 0.0695 0.042 0.0345 0.0269 0.0193 0.0117 0.0088 0.0058 0.0029 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Marewijk x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 1477 woningen" id="vorm-warmtepomp" startDateTime="2026-06-01T00:00:00.000000" timestep="900" values="27.8519 27.8519 27.8519 27.8519 19.2821 19.2821 19.2821 19.2821 17.1396 17.1396 17.1396 17.1396 19.2821 19.2821 19.2821 19.2821 21.4245 21.4245 21.4245 21.4245 34.2792 34.2792 34.2792 34.2792 81.4131 81.4131 81.4131 81.4131 107.1225 107.1225 107.1225 107.1225 89.9829 89.9829 89.9829 89.9829 79.2707 79.2707 79.2707 79.2707 68.5584 68.5584 68.5584 68.5584 66.416 66.416 66.416 66.416 66.416 66.416 66.416 66.416 59.9886 59.9886 59.9886 59.9886 55.7037 55.7037 55.7037 55.7037 55.7037 55.7037 55.7037 55.7037 68.5584 68.5584 68.5584 68.5584 100.6952 100.6952 100.6952 100.6952 122.1197 122.1197 122.1197 122.1197 109.265 109.265 109.265 109.265 94.2678 94.2678 94.2678 94.2678 83.5556 83.5556 83.5556 83.5556 79.2707 79.2707 79.2707 79.2707 51.4188 51.4188 51.4188 51.4188 32.1368 32.1368 32.1368 32.1368 21.4245 21.4245 21.4245 21.4245 21.4245 21.4245 21.4245 21.4245 21.4245 21.4245 21.4245 21.4245 23.567 23.567 23.567 23.567 36.4217 36.4217 36.4217 36.4217 77.1282 77.1282 77.1282 77.1282 104.9801 104.9801 104.9801 104.9801 85.698 85.698 85.698 85.698 79.2707 79.2707 79.2707 79.2707 72.8433 72.8433 72.8433 72.8433 70.7009 70.7009 70.7009 70.7009 68.5584 68.5584 68.5584 68.5584 62.1311 62.1311 62.1311 62.1311 64.2735 64.2735 64.2735 64.2735 68.5584 68.5584 68.5584 68.5584 79.2707 79.2707 79.2707 79.2707 117.8348 117.8348 117.8348 117.8348 130.6895 130.6895 130.6895 130.6895 115.6923 115.6923 115.6923 115.6923 96.4103 96.4103 96.4103 96.4103 89.9829 89.9829 89.9829 89.9829 79.2707 79.2707 79.2707 79.2707 55.7037 55.7037 55.7037 55.7037 34.2792 34.2792 34.2792 34.2792 27.8519 27.8519 27.8519 27.8519 25.7094 25.7094 25.7094 25.7094 27.8519 27.8519 27.8519 27.8519 29.9943 29.9943 29.9943 29.9943 42.849 42.849 42.849 42.849 83.5556 83.5556 83.5556 83.5556 117.8348 117.8348 117.8348 117.8348 102.8376 102.8376 102.8376 102.8376 92.1254 92.1254 92.1254 92.1254 81.4131 81.4131 81.4131 81.4131 74.9858 74.9858 74.9858 74.9858 74.9858 74.9858 74.9858 74.9858 72.8433 72.8433 72.8433 72.8433 64.2735 64.2735 64.2735 64.2735 66.416 66.416 66.416 66.416 83.5556 83.5556 83.5556 83.5556 124.2622 124.2622 124.2622 124.2622 141.4018 141.4018 141.4018 141.4018 128.5471 128.5471 128.5471 128.5471 111.4074 111.4074 111.4074 111.4074 89.9829 89.9829 89.9829 89.9829 79.2707 79.2707 79.2707 79.2707 55.7037 55.7037 55.7037 55.7037 38.5641 38.5641 38.5641 38.5641 27.8519 27.8519 27.8519 27.8519 25.7094 25.7094 25.7094 25.7094 27.8519 27.8519 27.8519 27.8519 29.9943 29.9943 29.9943 29.9943 44.9915 44.9915 44.9915 44.9915 92.1254 92.1254 92.1254 92.1254 132.832 132.832 132.832 132.832 109.265 109.265 109.265 109.265 100.6952 100.6952 100.6952 100.6952 85.698 85.698 85.698 85.698 79.2707 79.2707 79.2707 79.2707 74.9858 74.9858 74.9858 74.9858 77.1282 77.1282 77.1282 77.1282 72.8433 72.8433 72.8433 72.8433 68.5584 68.5584 68.5584 68.5584 83.5556 83.5556 83.5556 83.5556 115.6923 115.6923 115.6923 115.6923 132.832 132.832 132.832 132.832 122.1197 122.1197 122.1197 122.1197 109.265 109.265 109.265 109.265 98.5527 98.5527 98.5527 98.5527 89.9829 89.9829 89.9829 89.9829 64.2735 64.2735 64.2735 64.2735 40.7066 40.7066 40.7066 40.7066 29.9943 29.9943 29.9943 29.9943 25.7094 25.7094 25.7094 25.7094 27.8519 27.8519 27.8519 27.8519 29.9943 29.9943 29.9943 29.9943 42.849 42.849 42.849 42.849 83.5556 83.5556 83.5556 83.5556 128.5471 128.5471 128.5471 128.5471 113.5499 113.5499 113.5499 113.5499 100.6952 100.6952 100.6952 100.6952 87.8405 87.8405 87.8405 87.8405 81.4131 81.4131 81.4131 81.4131 81.4131 81.4131 81.4131 81.4131 79.2707 79.2707 79.2707 79.2707 70.7009 70.7009 70.7009 70.7009 72.8433 72.8433 72.8433 72.8433 79.2707 79.2707 79.2707 79.2707 104.9801 104.9801 104.9801 104.9801 115.6923 115.6923 115.6923 115.6923 107.1225 107.1225 107.1225 107.1225 87.8405 87.8405 87.8405 87.8405 77.1282 77.1282 77.1282 77.1282 70.7009 70.7009 70.7009 70.7009 57.8462 57.8462 57.8462 57.8462 44.9915 44.9915 44.9915 44.9915 34.2792 34.2792 34.2792 34.2792 32.1368 32.1368 32.1368 32.1368 29.9943 29.9943 29.9943 29.9943 29.9943 29.9943 29.9943 29.9943 32.1368 32.1368 32.1368 32.1368 49.2764 49.2764 49.2764 49.2764 77.1282 77.1282 77.1282 77.1282 111.4074 111.4074 111.4074 111.4074 122.1197 122.1197 122.1197 122.1197 113.5499 113.5499 113.5499 113.5499 102.8376 102.8376 102.8376 102.8376 98.5527 98.5527 98.5527 98.5527 83.5556 83.5556 83.5556 83.5556 79.2707 79.2707 79.2707 79.2707 79.2707 79.2707 79.2707 79.2707 85.698 85.698 85.698 85.698 104.9801 104.9801 104.9801 104.9801 115.6923 115.6923 115.6923 115.6923 107.1225 107.1225 107.1225 107.1225 89.9829 89.9829 89.9829 89.9829 79.2707 79.2707 79.2707 79.2707 74.9858 74.9858 74.9858 74.9858 64.2735 64.2735 64.2735 64.2735 53.5613 53.5613 53.5613 53.5613 44.9915 44.9915 44.9915 44.9915 38.5641 38.5641 38.5641 38.5641 38.5641 38.5641 38.5641 38.5641 36.4217 36.4217 36.4217 36.4217 40.7066 40.7066 40.7066 40.7066 55.7037 55.7037 55.7037 55.7037 81.4131 81.4131 81.4131 81.4131 115.6923 115.6923 115.6923 115.6923 147.8291 147.8291 147.8291 147.8291 149.9716 149.9716 149.9716 149.9716 130.6895 130.6895 130.6895 130.6895 113.5499 113.5499 113.5499 113.5499 100.6952 100.6952 100.6952 100.6952 81.4131 81.4131 81.4131 81.4131 77.1282 77.1282 77.1282 77.1282 79.2707 79.2707 79.2707 79.2707 100.6952 100.6952 100.6952 100.6952 122.1197 122.1197 122.1197 122.1197 117.8348 117.8348 117.8348 117.8348 98.5527 98.5527 98.5527 98.5527 85.698 85.698 85.698 85.698 77.1282 77.1282 77.1282 77.1282 59.9886 59.9886 59.9886 59.9886">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-warmtepomp-qau"/>
      </profile>
    </profiles>
  </energySystemInformation>
</esdl:EnergySystem>

<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="Marewijk Leiden (net, zonnigste week 20-26 april 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (straling KNMI, zelfde jaar). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="5f62bbb2-bbdc-47d5-a60c-7dfd220d43d1">
  <instance xsi:type="esdl:Instance" id="70fd7320-ab45-4c80-875f-3d39ea7e3818" name="Instance">
    <area xsi:type="esdl:Area" id="ae9a298f-b025-4a3c-bf6d-ad114ac6e0a3" name="Leiden">
      <area xsi:type="esdl:Area" id="BU05460101" name="Marewijk" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16088342" lon="4.493707063"/>
          <port xsi:type="esdl:InPort" id="S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-in K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S01" name="Marewijk S01" description="Liander: capaciteit 400, gemeten piek 147 kW; 268 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002881-EL-T02" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16088342" lon="4.493707063"/>
          <port xsi:type="esdl:InPort" id="S01-in" name="InPort" connectedTo="S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16088342" lon="4.493707063"/>
          <port xsi:type="esdl:InPort" id="S01-LS-in" name="InPort" connectedTo="S01-uit NIEUW-001-S01-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-VRAAG-in NIEUW-002-S01-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S01-VRAAG" name="Bestaande vraag S01 (268 woningen)" power="147000.0">
          <geometry xsi:type="esdl:Point" lat="52.160763419999995" lon="4.493707063"/>
          <port xsi:type="esdl:InPort" id="S01-VRAAG-in" name="InPort" connectedTo="S01-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S02-in" name="InPort" connectedTo="S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16088339" lon="4.493704141"/>
          <port xsi:type="esdl:InPort" id="S02-LS-in" name="InPort" connectedTo="S02-uit NIEUW-003-S02-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-VRAAG-in NIEUW-004-S02-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S02-VRAAG" name="Bestaande vraag S02 (0 woningen)" power="145000.0">
          <geometry xsi:type="esdl:Point" lat="52.16076339" lon="4.493704141"/>
          <port xsi:type="esdl:InPort" id="S02-VRAAG-in" name="InPort" connectedTo="S02-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S03-in" name="InPort" connectedTo="S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16122252" lon="4.496386996"/>
          <port xsi:type="esdl:InPort" id="S03-LS-in" name="InPort" connectedTo="S03-uit NIEUW-005-S03-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-VRAAG-in NIEUW-006-S03-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S03-VRAAG" name="Bestaande vraag S03 (208 woningen)" power="146000.0">
          <geometry xsi:type="esdl:Point" lat="52.16110252" lon="4.496386996"/>
          <port xsi:type="esdl:InPort" id="S03-VRAAG-in" name="InPort" connectedTo="S03-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S04-in" name="InPort" connectedTo="S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15999994" lon="4.494174074"/>
          <port xsi:type="esdl:InPort" id="S04-LS-in" name="InPort" connectedTo="S04-uit NIEUW-007-S04-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-VRAAG-in NIEUW-008-S04-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S04-VRAAG" name="Bestaande vraag S04 (143 woningen)" power="151000.0">
          <geometry xsi:type="esdl:Point" lat="52.159879939999996" lon="4.494174074"/>
          <port xsi:type="esdl:InPort" id="S04-VRAAG-in" name="InPort" connectedTo="S04-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S05-in" name="InPort" connectedTo="S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15999988" lon="4.494165306"/>
          <port xsi:type="esdl:InPort" id="S05-LS-in" name="InPort" connectedTo="S05-uit NIEUW-009-S05-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-VRAAG-in NIEUW-010-S05-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S05-VRAAG" name="Bestaande vraag S05 (0 woningen)" power="91000.0">
          <geometry xsi:type="esdl:Point" lat="52.15987988" lon="4.494165306"/>
          <port xsi:type="esdl:InPort" id="S05-VRAAG-in" name="InPort" connectedTo="S05-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S06-in" name="InPort" connectedTo="S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S06-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-LS" name="S06 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16112317" lon="4.492703234"/>
          <port xsi:type="esdl:InPort" id="S06-LS-in" name="InPort" connectedTo="S06-uit NIEUW-011-S06-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S06-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-VRAAG-in NIEUW-012-S06-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S06-VRAAG" name="Bestaande vraag S06 (134 woningen)" power="77000.0">
          <geometry xsi:type="esdl:Point" lat="52.16100317" lon="4.492703234"/>
          <port xsi:type="esdl:InPort" id="S06-VRAAG-in" name="InPort" connectedTo="S06-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S07-in" name="InPort" connectedTo="S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S07-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-LS" name="S07 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16117213" lon="4.491217964"/>
          <port xsi:type="esdl:InPort" id="S07-LS-in" name="InPort" connectedTo="S07-uit NIEUW-013-S07-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S07-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-VRAAG-in NIEUW-014-S07-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S07-VRAAG" name="Bestaande vraag S07 (156 woningen)" power="74000.0">
          <geometry xsi:type="esdl:Point" lat="52.161052129999995" lon="4.491217964"/>
          <port xsi:type="esdl:InPort" id="S07-VRAAG-in" name="InPort" connectedTo="S07-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S08-in" name="InPort" connectedTo="S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S08-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-LS" name="S08 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16089502" lon="4.490648697"/>
          <port xsi:type="esdl:InPort" id="S08-LS-in" name="InPort" connectedTo="S08-uit NIEUW-015-S08-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S08-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-VRAAG-in NIEUW-016-S08-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S08-VRAAG" name="Bestaande vraag S08 (0 woningen)" power="222000.0">
          <geometry xsi:type="esdl:Point" lat="52.160775019999996" lon="4.490648697"/>
          <port xsi:type="esdl:InPort" id="S08-VRAAG-in" name="InPort" connectedTo="S08-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S09-in" name="InPort" connectedTo="S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S09-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S09-LS" name="S09 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16091031" lon="4.490275306"/>
          <port xsi:type="esdl:InPort" id="S09-LS-in" name="InPort" connectedTo="S09-uit NIEUW-017-S09-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S09-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-VRAAG-in NIEUW-018-S09-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S09-VRAAG" name="Bestaande vraag S09 (0 woningen)" power="151000.0">
          <geometry xsi:type="esdl:Point" lat="52.160790309999996" lon="4.490275306"/>
          <port xsi:type="esdl:InPort" id="S09-VRAAG-in" name="InPort" connectedTo="S09-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S10-in" name="InPort" connectedTo="S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S10-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S10-LS" name="S10 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16091024" lon="4.490266538"/>
          <port xsi:type="esdl:InPort" id="S10-LS-in" name="InPort" connectedTo="S10-uit NIEUW-019-S10-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S10-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-VRAAG-in NIEUW-020-S10-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S10-VRAAG" name="Bestaande vraag S10 (0 woningen)" power="165000.0">
          <geometry xsi:type="esdl:Point" lat="52.16079024" lon="4.490266538"/>
          <port xsi:type="esdl:InPort" id="S10-VRAAG-in" name="InPort" connectedTo="S10-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S11-in" name="InPort" connectedTo="S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S11-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-LS" name="S11 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16065046" lon="4.492178292"/>
          <port xsi:type="esdl:InPort" id="S11-LS-in" name="InPort" connectedTo="S11-uit NIEUW-021-S11-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S11-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-VRAAG-in NIEUW-022-S11-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S11-VRAAG" name="Bestaande vraag S11 (18 woningen)" power="115000.0">
          <geometry xsi:type="esdl:Point" lat="52.16053046" lon="4.492178292"/>
          <port xsi:type="esdl:InPort" id="S11-VRAAG-in" name="InPort" connectedTo="S11-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S12-in" name="InPort" connectedTo="S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S12-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-LS" name="S12 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15986619" lon="4.492208402"/>
          <port xsi:type="esdl:InPort" id="S12-LS-in" name="InPort" connectedTo="S12-uit NIEUW-023-S12-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S12-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-VRAAG-in NIEUW-024-S12-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S12-VRAAG" name="Bestaande vraag S12 (41 woningen)" power="204000.0">
          <geometry xsi:type="esdl:Point" lat="52.15974619" lon="4.492208402"/>
          <port xsi:type="esdl:InPort" id="S12-VRAAG-in" name="InPort" connectedTo="S12-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S13-in" name="InPort" connectedTo="S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S13-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S13-LS" name="S13 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15998727" lon="4.492197"/>
          <port xsi:type="esdl:InPort" id="S13-LS-in" name="InPort" connectedTo="S13-uit NIEUW-025-S13-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S13-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-VRAAG-in NIEUW-026-S13-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S13-VRAAG" name="Bestaande vraag S13 (15 woningen)" power="206000.0">
          <geometry xsi:type="esdl:Point" lat="52.15986727" lon="4.492197"/>
          <port xsi:type="esdl:InPort" id="S13-VRAAG-in" name="InPort" connectedTo="S13-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S14-in" name="InPort" connectedTo="S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S14-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S14-LS" name="S14 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16065053" lon="4.492187059"/>
          <port xsi:type="esdl:InPort" id="S14-LS-in" name="InPort" connectedTo="S14-uit NIEUW-027-S14-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S14-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-VRAAG-in NIEUW-028-S14-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S14-VRAAG" name="Bestaande vraag S14 (41 woningen)" power="117000.0">
          <geometry xsi:type="esdl:Point" lat="52.160530529999996" lon="4.492187059"/>
          <port xsi:type="esdl:InPort" id="S14-VRAAG-in" name="InPort" connectedTo="S14-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:OutPort" id="K01-uit" name="OutPort" connectedTo="S01-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K02" name="Ringkabel 2" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.160883" lon="4.493707"/>
            <point xsi:type="esdl:Point" lat="52.160884" lon="4.493738"/>
            <point xsi:type="esdl:Point" lat="52.160883" lon="4.493704"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K02-in" name="InPort" connectedTo="S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K02-uit" name="OutPort" connectedTo="S02-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K03-in" name="InPort" connectedTo="S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K03-uit" name="OutPort" connectedTo="S03-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K04-in" name="InPort" connectedTo="S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K04-uit" name="OutPort" connectedTo="S04-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K05" name="Ringkabel 5" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.16" lon="4.494174"/>
            <point xsi:type="esdl:Point" lat="52.159994" lon="4.494196"/>
            <point xsi:type="esdl:Point" lat="52.16" lon="4.494165"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K05-in" name="InPort" connectedTo="S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K05-uit" name="OutPort" connectedTo="S05-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K06-in" name="InPort" connectedTo="S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K06-uit" name="OutPort" connectedTo="S06-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K07-in" name="InPort" connectedTo="S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K07-uit" name="OutPort" connectedTo="S07-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K08-in" name="InPort" connectedTo="S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K08-uit" name="OutPort" connectedTo="S08-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K09-in" name="InPort" connectedTo="S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K09-uit" name="OutPort" connectedTo="S09-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K10" name="Ringkabel 10" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.16091" lon="4.490275"/>
            <point xsi:type="esdl:Point" lat="52.1609" lon="4.490292"/>
            <point xsi:type="esdl:Point" lat="52.16091" lon="4.490267"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K10-in" name="InPort" connectedTo="S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K10-uit" name="OutPort" connectedTo="S10-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K11-in" name="InPort" connectedTo="S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K11-uit" name="OutPort" connectedTo="S11-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K12-in" name="InPort" connectedTo="S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K12-uit" name="OutPort" connectedTo="S12-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K13-in" name="InPort" connectedTo="S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K13-uit" name="OutPort" connectedTo="S13-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K14-in" name="InPort" connectedTo="S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K14-uit" name="OutPort" connectedTo="S14-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K15-in" name="InPort" connectedTo="S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K15-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 596 kWp bij S01" power="596300.0000000001" id="NIEUW-001-S01">
          <geometry xsi:type="esdl:Point" lat="52.160763419999995" lon="4.493907063"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-001-S01-uit" carrier="elektriciteit" connectedTo="S01-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-001-S01-uit-p" multiplier="596300.0000000001" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="268 warmtepompen bij S01" power="351683.335" COP="2.5" id="NIEUW-002-S01">
          <geometry xsi:type="esdl:Point" lat="52.16088342" lon="4.493907063"/>
          <port xsi:type="esdl:InPort" id="NIEUW-002-S01-in" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-002-S01-in-p" multiplier="268.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S02" id="NIEUW-003-S02">
          <geometry xsi:type="esdl:Point" lat="52.161003390000005" lon="4.493904141000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-003-S02-uit" carrier="elektriciteit" connectedTo="S02-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-003-S02-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S02" COP="2.5" id="NIEUW-004-S02">
          <geometry xsi:type="esdl:Point" lat="52.16112339" lon="4.493904141000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-004-S02-in" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-004-S02-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 463 kWp bij S03" power="462800.0" id="NIEUW-005-S03">
          <geometry xsi:type="esdl:Point" lat="52.160982520000005" lon="4.4965869960000004"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-005-S03-uit" carrier="elektriciteit" connectedTo="S03-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-005-S03-uit-p" multiplier="462800.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="208 warmtepompen bij S03" power="272948.25999999995" COP="2.5" id="NIEUW-006-S03">
          <geometry xsi:type="esdl:Point" lat="52.16110252" lon="4.4965869960000004"/>
          <port xsi:type="esdl:InPort" id="NIEUW-006-S03-in" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-006-S03-in-p" multiplier="208.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 318 kWp bij S04" power="318175.0" id="NIEUW-007-S04">
          <geometry xsi:type="esdl:Point" lat="52.15999994" lon="4.494374074"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-007-S04-uit" carrier="elektriciteit" connectedTo="S04-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-007-S04-uit-p" multiplier="318175.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="143 warmtepompen bij S04" power="187651.92874999996" COP="2.5" id="NIEUW-008-S04">
          <geometry xsi:type="esdl:Point" lat="52.16011994" lon="4.494374074"/>
          <port xsi:type="esdl:InPort" id="NIEUW-008-S04-in" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-008-S04-in-p" multiplier="143.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S05" id="NIEUW-009-S05">
          <geometry xsi:type="esdl:Point" lat="52.16023988" lon="4.494365306000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-009-S05-uit" carrier="elektriciteit" connectedTo="S05-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-009-S05-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S05" COP="2.5" id="NIEUW-010-S05">
          <geometry xsi:type="esdl:Point" lat="52.15975988" lon="4.494365306000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-010-S05-in" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-010-S05-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 298 kWp bij S06" power="298150.00000000006" id="NIEUW-011-S06">
          <geometry xsi:type="esdl:Point" lat="52.16100317" lon="4.492903234000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-011-S06-uit" carrier="elektriciteit" connectedTo="S06-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-011-S06-uit-p" multiplier="298150.00000000006" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="134 warmtepompen bij S06" power="175841.6675" COP="2.5" id="NIEUW-012-S06">
          <geometry xsi:type="esdl:Point" lat="52.16112317" lon="4.492903234000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-012-S06-in" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-012-S06-in-p" multiplier="134.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 347 kWp bij S07" power="347100.0" id="NIEUW-013-S07">
          <geometry xsi:type="esdl:Point" lat="52.16129213" lon="4.491417964"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-013-S07-uit" carrier="elektriciteit" connectedTo="S07-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-013-S07-uit-p" multiplier="347100.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="156 warmtepompen bij S07" power="204711.19499999998" COP="2.5" id="NIEUW-014-S07">
          <geometry xsi:type="esdl:Point" lat="52.161412129999995" lon="4.491417964"/>
          <port xsi:type="esdl:InPort" id="NIEUW-014-S07-in" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-014-S07-in-p" multiplier="156.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S08" id="NIEUW-015-S08">
          <geometry xsi:type="esdl:Point" lat="52.16065502" lon="4.4908486970000006"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-015-S08-uit" carrier="elektriciteit" connectedTo="S08-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-015-S08-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S08" COP="2.5" id="NIEUW-016-S08">
          <geometry xsi:type="esdl:Point" lat="52.160775019999996" lon="4.4908486970000006"/>
          <port xsi:type="esdl:InPort" id="NIEUW-016-S08-in" carrier="elektriciteit" connectedTo="S08-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-016-S08-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S09" id="NIEUW-017-S09">
          <geometry xsi:type="esdl:Point" lat="52.16091031" lon="4.490475306"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-017-S09-uit" carrier="elektriciteit" connectedTo="S09-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-017-S09-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S09" COP="2.5" id="NIEUW-018-S09">
          <geometry xsi:type="esdl:Point" lat="52.16103031" lon="4.490475306"/>
          <port xsi:type="esdl:InPort" id="NIEUW-018-S09-in" carrier="elektriciteit" connectedTo="S09-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-018-S09-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S10" id="NIEUW-019-S10">
          <geometry xsi:type="esdl:Point" lat="52.16115024" lon="4.490466538000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-019-S10-uit" carrier="elektriciteit" connectedTo="S10-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-019-S10-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S10" COP="2.5" id="NIEUW-020-S10">
          <geometry xsi:type="esdl:Point" lat="52.16067024" lon="4.490466538000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-020-S10-in" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-020-S10-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 40 kWp bij S11" power="40050.00000000001" id="NIEUW-021-S11">
          <geometry xsi:type="esdl:Point" lat="52.16053046" lon="4.492378292000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-021-S11-uit" carrier="elektriciteit" connectedTo="S11-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-021-S11-uit-p" multiplier="40050.00000000001" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="18 warmtepompen bij S11" power="23620.5225" COP="2.5" id="NIEUW-022-S11">
          <geometry xsi:type="esdl:Point" lat="52.16065046" lon="4.492378292000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-022-S11-in" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-022-S11-in-p" multiplier="18.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 91 kWp bij S12" power="91225.00000000001" id="NIEUW-023-S12">
          <geometry xsi:type="esdl:Point" lat="52.159986190000005" lon="4.492408402000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-023-S12-uit" carrier="elektriciteit" connectedTo="S12-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-023-S12-uit-p" multiplier="91225.00000000001" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="41 warmtepompen bij S12" power="53802.301250000004" COP="2.5" id="NIEUW-024-S12">
          <geometry xsi:type="esdl:Point" lat="52.16010619" lon="4.492408402000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-024-S12-in" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-024-S12-in-p" multiplier="41.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 33 kWp bij S13" power="33375.0" id="NIEUW-025-S13">
          <geometry xsi:type="esdl:Point" lat="52.159747270000004" lon="4.492397"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-025-S13-uit" carrier="elektriciteit" connectedTo="S13-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-025-S13-uit-p" multiplier="33375.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="15 warmtepompen bij S13" power="19683.76875" COP="2.5" id="NIEUW-026-S13">
          <geometry xsi:type="esdl:Point" lat="52.15986727" lon="4.492397"/>
          <port xsi:type="esdl:InPort" id="NIEUW-026-S13-in" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-026-S13-in-p" multiplier="15.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 91 kWp bij S14" power="91225.00000000001" id="NIEUW-027-S14">
          <geometry xsi:type="esdl:Point" lat="52.16065053" lon="4.492387059"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-027-S14-uit" carrier="elektriciteit" connectedTo="S14-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-027-S14-uit-p" multiplier="91225.00000000001" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="41 warmtepompen bij S14" power="53802.301250000004" COP="2.5" id="NIEUW-028-S14">
          <geometry xsi:type="esdl:Point" lat="52.16077053" lon="4.492387059"/>
          <port xsi:type="esdl:InPort" id="NIEUW-028-S14-in" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-028-S14-in-p" multiplier="41.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
      </area>
      <asset xsi:type="esdl:Import" id="NET-HS" name="Net 50 kV" power="40000000.0">
        <geometry xsi:type="esdl:Point" lat="52.1679465" lon="4.4931732"/>
        <port xsi:type="esdl:OutPort" id="NET-HS-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-T1-in OS-T2-in"/>
      </asset>
      <asset xsi:type="esdl:Bus" id="OS-MS-RAIL" name="OS Leiden Noord 10 kV-rail" voltage="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1675465" lon="4.4931732"/>
        <port xsi:type="esdl:InPort" id="OS-MS-RAIL-in" name="InPort" connectedTo="K15-uit OS-T1-uit OS-T2-uit" carrier="elektriciteit"/>
        <port xsi:type="esdl:OutPort" id="OS-MS-RAIL-uit" name="OutPort" connectedTo="K01-in" carrier="elektriciteit"/>
      </asset>
      <asset xsi:type="esdl:Transformer" id="OS-T1" name="OS Leiden Noord trafo 1 (aanname 20 MVA)" capacity="20000000.0" voltagePrimary="50000.0" voltageSecundary="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1677465" lon="4.4929732"/>
        <port xsi:type="esdl:InPort" id="OS-T1-in" name="InPort" connectedTo="NET-HS-uit" carrier="elektriciteit"/>
        <port xsi:type="esdl:OutPort" id="OS-T1-uit" name="OutPort" connectedTo="OS-MS-RAIL-in" carrier="elektriciteit"/>
      </asset>
      <asset xsi:type="esdl:Transformer" id="OS-T2" name="OS Leiden Noord trafo 2 (aanname 20 MVA)" capacity="20000000.0" voltagePrimary="50000.0" voltageSecundary="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1677465" lon="4.493373200000001"/>
        <port xsi:type="esdl:InPort" id="OS-T2-in" name="InPort" connectedTo="NET-HS-uit" carrier="elektriciteit"/>
        <port xsi:type="esdl:OutPort" id="OS-T2-uit" name="OutPort" connectedTo="OS-MS-RAIL-in" carrier="elektriciteit"/>
      </asset>
    </area>
  </instance>
  <energySystemInformation xsi:type="esdl:EnergySystemInformation" id="esi">
    <carriers xsi:type="esdl:Carriers" id="carriers">
      <carrier xsi:type="esdl:ElectricityCommodity" name="Elektriciteit" id="elektriciteit"/>
    </carriers>
    <profiles xsi:type="esdl:Profiles" id="profielen">
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Marewijk, kwartier, 1 = jaarpiek" id="vorm-afname" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.3273 0.3039 0.2909 0.2805 0.2675 0.2649 0.2545 0.2519 0.2494 0.2442 0.239 0.2338 0.2364 0.2338 0.2338 0.2338 0.2338 0.2312 0.2364 0.2364 0.239 0.2416 0.2468 0.2545 0.2857 0.3091 0.3247 0.3532 0.4338 0.4442 0.4519 0.4649 0.4935 0.5013 0.5195 0.5403 0.5455 0.5532 0.5532 0.5558 0.5584 0.5481 0.5455 0.5481 0.5558 0.561 0.5662 0.5818 0.5948 0.5896 0.587 0.5766 0.5818 0.587 0.5662 0.5558 0.5636 0.5714 0.5766 0.5792 0.5584 0.5636 0.561 0.574 0.561 0.5792 0.5974 0.6026 0.6234 0.6675 0.6961 0.7221 0.6961 0.6597 0.6234 0.6156 0.6052 0.587 0.5792 0.5766 0.5662 0.5766 0.5714 0.5688 0.5169 0.5143 0.5013 0.4857 0.4597 0.4494 0.439 0.426 0.3974 0.3844 0.3662 0.3481 0.3351 0.3247 0.3039 0.2935 0.2831 0.2805 0.2649 0.2597 0.2545 0.2519 0.2468 0.2468 0.2416 0.2416 0.2364 0.2364 0.2364 0.2364 0.239 0.2416 0.2442 0.2442 0.2494 0.2597 0.2805 0.2987 0.3143 0.3429 0.4234 0.4519 0.4701 0.4805 0.4935 0.5117 0.5299 0.5351 0.5403 0.5481 0.5506 0.5844 0.587 0.5714 0.5714 0.5714 0.5662 0.5688 0.5662 0.5636 0.5714 0.5766 0.5558 0.561 0.5558 0.5532 0.5532 0.5506 0.5429 0.5429 0.5455 0.5351 0.5377 0.5403 0.5455 0.5558 0.5455 0.5506 0.5584 0.574 0.6078 0.6234 0.6597 0.6805 0.6753 0.6338 0.626 0.6026 0.5922 0.5844 0.5818 0.5844 0.5818 0.5714 0.5636 0.5636 0.5039 0.5065 0.4987 0.4831 0.4623 0.4442 0.439 0.4208 0.4052 0.3844 0.3688 0.3506 0.3325 0.3169 0.3013 0.2883 0.2779 0.2675 0.2623 0.2545 0.2545 0.2442 0.2442 0.2416 0.239 0.2364 0.2338 0.2312 0.2338 0.2338 0.2364 0.2416 0.2442 0.2468 0.2494 0.2597 0.2935 0.3065 0.3221 0.3481 0.4364 0.4442 0.4701 0.4831 0.5117 0.5273 0.5532 0.5481 0.5714 0.5792 0.5792 0.5766 0.5688 0.5792 0.574 0.5714 0.5662 0.5714 0.574 0.5792 0.5844 0.5792 0.587 0.5844 0.5844 0.5662 0.5584 0.574 0.5558 0.5532 0.5558 0.5481 0.5429 0.5558 0.5481 0.5403 0.5584 0.5558 0.5662 0.5896 0.6 0.6312 0.6701 0.6727 0.6623 0.6571 0.6234 0.6026 0.5896 0.5714 0.5584 0.5506 0.5455 0.5455 0.5429 0.5403 0.4935 0.4935 0.4883 0.4857 0.4779 0.4519 0.4338 0.413 0.3974 0.387 0.3688 0.3481 0.3377 0.3169 0.3065 0.2935 0.2831 0.2701 0.2597 0.2545 0.2494 0.2442 0.2416 0.239 0.2364 0.2338 0.2312 0.2286 0.2312 0.2286 0.2312 0.239 0.239 0.2442 0.2494 0.2571 0.2805 0.3039 0.3221 0.3403 0.4156 0.4182 0.4416 0.4623 0.4883 0.4935 0.5091 0.5273 0.5325 0.5351 0.5299 0.5558 0.5688 0.561 0.5532 0.5584 0.5532 0.5584 0.5636 0.5584 0.5558 0.5636 0.5662 0.5532 0.5636 0.5532 0.5506 0.5558 0.5584 0.5429 0.5403 0.5299 0.5351 0.5403 0.5506 0.5429 0.5584 0.5481 0.5584 0.5766 0.5948 0.626 0.6494 0.6701 0.6753 0.6753 0.6545 0.6519 0.6468 0.6286 0.6286 0.6286 0.6234 0.6182 0.613 0.6078 0.5558 0.5351 0.5065 0.4883 0.4649 0.4519 0.4442 0.4312 0.4208 0.4026 0.3818 0.3584 0.3429 0.3273 0.3117 0.2987 0.2909 0.2779 0.2675 0.2597 0.2571 0.2519 0.2468 0.2442 0.239 0.2416 0.239 0.239 0.239 0.2416 0.2416 0.2468 0.2468 0.2494 0.2519 0.2649 0.2857 0.3065 0.3221 0.3403 0.4208 0.4234 0.4364 0.4597 0.5039 0.5195 0.5403 0.5558 0.5896 0.5792 0.5844 0.5844 0.5792 0.587 0.5818 0.5766 0.5818 0.5766 0.5844 0.574 0.5818 0.5896 0.587 0.5792 0.5844 0.5714 0.5662 0.5662 0.5662 0.5688 0.5688 0.5532 0.5481 0.5429 0.5481 0.5506 0.5636 0.5506 0.561 0.5688 0.5844 0.6078 0.639 0.6494 0.6442 0.6156 0.5974 0.5844 0.574 0.561 0.5506 0.5481 0.5429 0.5403 0.5351 0.5351 0.4909 0.4909 0.4857 0.4753 0.4545 0.4494 0.4364 0.426 0.413 0.3948 0.3792 0.3714 0.3532 0.3429 0.3299 0.3143 0.3013 0.2961 0.2883 0.2805 0.2701 0.2675 0.2623 0.2545 0.2494 0.2442 0.2442 0.2442 0.2442 0.239 0.2416 0.2468 0.2442 0.2468 0.2468 0.2494 0.2701 0.2805 0.2909 0.3117 0.3403 0.3455 0.3506 0.374 0.3922 0.4026 0.4364 0.4623 0.4857 0.4935 0.5039 0.5195 0.5351 0.5351 0.5325 0.5299 0.5377 0.5351 0.5351 0.5351 0.5377 0.5481 0.5455 0.5429 0.5325 0.5299 0.5221 0.5221 0.5273 0.5117 0.5013 0.5039 0.4935 0.4987 0.5091 0.4961 0.4857 0.4909 0.5013 0.5013 0.5065 0.5221 0.5429 0.5688 0.5584 0.5325 0.5195 0.4987 0.5065 0.4935 0.4779 0.4805 0.4805 0.4831 0.4857 0.4701 0.4727 0.4649 0.4545 0.4519 0.4442 0.4286 0.4208 0.4078 0.3948 0.3766 0.361 0.3506 0.3299 0.3117 0.3013 0.2935 0.2831 0.2753 0.2701 0.2623 0.2623 0.2597 0.2545 0.2442 0.2468 0.239 0.2364 0.2364 0.2338 0.2364 0.239 0.239 0.2338 0.2364 0.239 0.239 0.2494 0.2545 0.2545 0.2571 0.2675 0.2727 0.2909 0.3117 0.3455 0.3584 0.3688 0.4 0.4156 0.4312 0.4286 0.4675 0.4935 0.4961 0.4883 0.4831 0.4831 0.4909 0.4857 0.5143 0.5143 0.5169 0.5169 0.5195 0.5065 0.5013 0.4935 0.4883 0.5013 0.5039 0.4805 0.4727 0.4805 0.4779 0.4909 0.4675 0.4701 0.4753 0.4753 0.4935 0.4935 0.4883 0.5013 0.5143 0.5195 0.5195 0.5013 0.4961 0.4935 0.4909 0.4857 0.4831 0.4779 0.4779 0.4675 0.4597 0.4649 0.4649 0.4545 0.4416 0.4312 0.4182 0.4156 0.3922 0.3792 0.3662 0.3558 0.3455">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid" id="vorm-zon" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.0051 0.0146 0.0241 0.0336 0.0431 0.0623 0.0814 0.1005 0.1197 0.1402 0.1607 0.1812 0.2018 0.2364 0.2711 0.3058 0.3405 0.3391 0.3377 0.3363 0.3349 0.361 0.387 0.4131 0.4392 0.4194 0.3996 0.3799 0.3601 0.3834 0.4068 0.4301 0.4534 0.4343 0.4152 0.3961 0.3771 0.3761 0.3751 0.3742 0.3732 0.3605 0.3478 0.3351 0.3224 0.299 0.2756 0.2522 0.2288 0.1919 0.1551 0.1182 0.0813 0.0666 0.0518 0.037 0.0222 0.0167 0.0111 0.0056 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0025 0.0111 0.0197 0.0284 0.037 0.0768 0.1166 0.1564 0.1962 0.241 0.2858 0.3306 0.3755 0.4164 0.4572 0.4981 0.539 0.5723 0.6056 0.6389 0.6722 0.6936 0.7149 0.7363 0.7577 0.7653 0.7729 0.7805 0.7881 0.7844 0.7807 0.7771 0.7734 0.7582 0.743 0.7278 0.7126 0.6843 0.656 0.6277 0.5994 0.5621 0.5248 0.4875 0.4502 0.4058 0.3613 0.3169 0.2724 0.2279 0.1833 0.1388 0.0942 0.0737 0.0532 0.0327 0.0123 0.0092 0.0061 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0056 0.0075 0.0171 0.0267 0.0362 0.0458 0.0864 0.1269 0.1675 0.2081 0.2539 0.2998 0.3457 0.3916 0.4323 0.4731 0.5139 0.5547 0.5855 0.6163 0.6471 0.6779 0.6987 0.7195 0.7403 0.7611 0.7682 0.7752 0.7823 0.7894 0.783 0.7767 0.7704 0.7641 0.7492 0.7342 0.7193 0.7044 0.6772 0.65 0.6228 0.5956 0.558 0.5205 0.4829 0.4453 0.4022 0.359 0.3158 0.2727 0.2285 0.1843 0.1401 0.0958 0.075 0.0542 0.0333 0.0125 0.0094 0.0063 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0128 0.0207 0.0285 0.0363 0.0742 0.112 0.1498 0.1876 0.2415 0.2955 0.3494 0.4034 0.4429 0.4824 0.5219 0.5614 0.5925 0.6236 0.6547 0.6858 0.7055 0.7251 0.7448 0.7645 0.7745 0.7846 0.7947 0.8047 0.8002 0.7957 0.7912 0.7867 0.7695 0.7522 0.735 0.7178 0.6919 0.6661 0.6403 0.6144 0.5769 0.5393 0.5017 0.4641 0.4197 0.3752 0.3308 0.2864 0.2405 0.1946 0.1487 0.1028 0.081 0.0592 0.0373 0.0155 0.0116 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0057 0.0076 0.0163 0.025 0.0336 0.0423 0.0705 0.0987 0.1269 0.1551 0.1944 0.2337 0.2729 0.3122 0.374 0.4358 0.4976 0.5595 0.5877 0.6159 0.6441 0.6723 0.6937 0.7151 0.7365 0.7579 0.7704 0.783 0.7955 0.808 0.8014 0.7948 0.7881 0.7815 0.7676 0.7536 0.7396 0.7256 0.7 0.6743 0.6486 0.6229 0.5835 0.5441 0.5047 0.4654 0.4205 0.3756 0.3307 0.2858 0.2404 0.195 0.1496 0.1042 0.082 0.0599 0.0377 0.0155 0.0117 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0101 0.0152 0.0203 0.0254 0.0505 0.0756 0.1007 0.1257 0.1964 0.267 0.3377 0.4083 0.4471 0.486 0.5248 0.5637 0.5966 0.6295 0.6624 0.6954 0.7159 0.7364 0.7569 0.7774 0.7853 0.7931 0.801 0.8089 0.8052 0.8015 0.7978 0.7941 0.7784 0.7627 0.747 0.7313 0.704 0.6767 0.6494 0.6222 0.5834 0.5446 0.5058 0.467 0.4198 0.3726 0.3253 0.2781 0.2326 0.1871 0.1417 0.0962 0.0753 0.0543 0.0334 0.0125 0.0094 0.0062 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.005 0.0075 0.01 0.0168 0.0236 0.0304 0.0372 0.0663 0.0954 0.1245 0.1536 0.206 0.2585 0.3109 0.3634 0.3958 0.4282 0.4606 0.4931 0.5274 0.5617 0.596 0.6304 0.658 0.6857 0.7134 0.7411 0.7499 0.7587 0.7675 0.7763 0.7726 0.769 0.7654 0.7617 0.7413 0.7208 0.7003 0.6798 0.6473 0.6147 0.5822 0.5496 0.5227 0.4958 0.4689 0.442 0.3986 0.3551 0.3117 0.2683 0.2212 0.174 0.1268 0.0796 0.064 0.0484 0.0328 0.0172 0.0129 0.0086 0.0043 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Marewijk x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 1477 woningen" id="vorm-warmtepomp" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="92.1254 92.1254 92.1254 92.1254 83.5556 83.5556 83.5556 83.5556 89.9829 89.9829 89.9829 89.9829 107.1225 107.1225 107.1225 107.1225 134.9744 134.9744 134.9744 134.9744 203.5328 203.5328 203.5328 203.5328 355.6469 355.6469 355.6469 355.6469 471.3392 471.3392 471.3392 471.3392 404.9232 404.9232 404.9232 404.9232 319.2252 319.2252 319.2252 319.2252 269.9488 269.9488 269.9488 269.9488 252.8092 252.8092 252.8092 252.8092 222.8149 222.8149 222.8149 222.8149 182.1083 182.1083 182.1083 182.1083 179.9659 179.9659 179.9659 179.9659 190.6781 190.6781 190.6781 190.6781 209.9602 209.9602 209.9602 209.9602 272.0913 272.0913 272.0913 272.0913 282.8035 282.8035 282.8035 282.8035 280.6611 280.6611 280.6611 280.6611 306.3705 306.3705 306.3705 306.3705 274.2337 274.2337 274.2337 274.2337 212.1026 212.1026 212.1026 212.1026 139.2593 139.2593 139.2593 139.2593 111.4074 111.4074 111.4074 111.4074 111.4074 111.4074 111.4074 111.4074 117.8348 117.8348 117.8348 117.8348 128.5471 128.5471 128.5471 128.5471 162.8263 162.8263 162.8263 162.8263 244.2394 244.2394 244.2394 244.2394 415.6355 415.6355 415.6355 415.6355 524.9005 524.9005 524.9005 524.9005 428.4902 428.4902 428.4902 428.4902 319.2252 319.2252 319.2252 319.2252 242.097 242.097 242.097 242.097 190.6781 190.6781 190.6781 190.6781 171.3961 171.3961 171.3961 171.3961 149.9716 149.9716 149.9716 149.9716 128.5471 128.5471 128.5471 128.5471 126.4046 126.4046 126.4046 126.4046 152.114 152.114 152.114 152.114 203.5328 203.5328 203.5328 203.5328 227.0998 227.0998 227.0998 227.0998 229.2422 229.2422 229.2422 229.2422 237.8121 237.8121 237.8121 237.8121 233.5271 233.5271 233.5271 233.5271 184.2508 184.2508 184.2508 184.2508 122.1197 122.1197 122.1197 122.1197 94.2678 94.2678 94.2678 94.2678 94.2678 94.2678 94.2678 94.2678 102.8376 102.8376 102.8376 102.8376 119.9773 119.9773 119.9773 119.9773 152.114 152.114 152.114 152.114 224.9573 224.9573 224.9573 224.9573 387.7836 387.7836 387.7836 387.7836 479.909 479.909 479.909 479.909 387.7836 387.7836 387.7836 387.7836 276.3762 276.3762 276.3762 276.3762 192.8206 192.8206 192.8206 192.8206 154.2565 154.2565 154.2565 154.2565 137.1169 137.1169 137.1169 137.1169 117.8348 117.8348 117.8348 117.8348 102.8376 102.8376 102.8376 102.8376 104.9801 104.9801 104.9801 104.9801 122.1197 122.1197 122.1197 122.1197 169.2536 169.2536 169.2536 169.2536 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 190.6781 190.6781 190.6781 190.6781 156.3989 156.3989 156.3989 156.3989 102.8376 102.8376 102.8376 102.8376 74.9858 74.9858 74.9858 74.9858 74.9858 74.9858 74.9858 74.9858 81.4131 81.4131 81.4131 81.4131 92.1254 92.1254 92.1254 92.1254 113.5499 113.5499 113.5499 113.5499 171.3961 171.3961 171.3961 171.3961 306.3705 306.3705 306.3705 306.3705 413.493 413.493 413.493 413.493 366.3591 366.3591 366.3591 366.3591 267.8064 267.8064 267.8064 267.8064 190.6781 190.6781 190.6781 190.6781 164.9687 164.9687 164.9687 164.9687 147.8291 147.8291 147.8291 147.8291 130.6895 130.6895 130.6895 130.6895 117.8348 117.8348 117.8348 117.8348 122.1197 122.1197 122.1197 122.1197 143.5442 143.5442 143.5442 143.5442 188.5357 188.5357 188.5357 188.5357 214.2451 214.2451 214.2451 214.2451 214.2451 214.2451 214.2451 214.2451 218.53 218.53 218.53 218.53 214.2451 214.2451 214.2451 214.2451 173.5385 173.5385 173.5385 173.5385 119.9773 119.9773 119.9773 119.9773 94.2678 94.2678 94.2678 94.2678 92.1254 92.1254 92.1254 92.1254 98.5527 98.5527 98.5527 98.5527 115.6923 115.6923 115.6923 115.6923 145.6867 145.6867 145.6867 145.6867 212.1026 212.1026 212.1026 212.1026 351.3619 351.3619 351.3619 351.3619 443.4873 443.4873 443.4873 443.4873 409.2081 409.2081 409.2081 409.2081 327.795 327.795 327.795 327.795 216.3875 216.3875 216.3875 216.3875 173.5385 173.5385 173.5385 173.5385 158.5414 158.5414 158.5414 158.5414 147.8291 147.8291 147.8291 147.8291 132.832 132.832 132.832 132.832 137.1169 137.1169 137.1169 137.1169 160.6838 160.6838 160.6838 160.6838 197.1055 197.1055 197.1055 197.1055 220.6724 220.6724 220.6724 220.6724 231.3847 231.3847 231.3847 231.3847 237.8121 237.8121 237.8121 237.8121 231.3847 231.3847 231.3847 231.3847 188.5357 188.5357 188.5357 188.5357 141.4018 141.4018 141.4018 141.4018 122.1197 122.1197 122.1197 122.1197 117.8348 117.8348 117.8348 117.8348 126.4046 126.4046 126.4046 126.4046 132.832 132.832 132.832 132.832 145.6867 145.6867 145.6867 145.6867 179.9659 179.9659 179.9659 179.9659 272.0913 272.0913 272.0913 272.0913 396.3534 396.3534 396.3534 396.3534 454.1996 454.1996 454.1996 454.1996 387.7836 387.7836 387.7836 387.7836 267.8064 267.8064 267.8064 267.8064 203.5328 203.5328 203.5328 203.5328 179.9659 179.9659 179.9659 179.9659 156.3989 156.3989 156.3989 156.3989 132.832 132.832 132.832 132.832 132.832 132.832 132.832 132.832 134.9744 134.9744 134.9744 134.9744 160.6838 160.6838 160.6838 160.6838 186.3932 186.3932 186.3932 186.3932 203.5328 203.5328 203.5328 203.5328 207.8177 207.8177 207.8177 207.8177 197.1055 197.1055 197.1055 197.1055 160.6838 160.6838 160.6838 160.6838 122.1197 122.1197 122.1197 122.1197 100.6952 100.6952 100.6952 100.6952 92.1254 92.1254 92.1254 92.1254 98.5527 98.5527 98.5527 98.5527 107.1225 107.1225 107.1225 107.1225 124.2622 124.2622 124.2622 124.2622 154.2565 154.2565 154.2565 154.2565 222.8149 222.8149 222.8149 222.8149 317.0827 317.0827 317.0827 317.0827 349.2195 349.2195 349.2195 349.2195 317.0827 317.0827 317.0827 317.0827 261.379 261.379 261.379 261.379 203.5328 203.5328 203.5328 203.5328 169.2536 169.2536 169.2536 169.2536 145.6867 145.6867 145.6867 145.6867 119.9773 119.9773 119.9773 119.9773 117.8348 117.8348 117.8348 117.8348 117.8348 117.8348 117.8348 117.8348 143.5442 143.5442 143.5442 143.5442 167.1112 167.1112 167.1112 167.1112 177.8234 177.8234 177.8234 177.8234 182.1083 182.1083 182.1083 182.1083 175.681 175.681 175.681 175.681 147.8291 147.8291 147.8291 147.8291 111.4074 111.4074 111.4074 111.4074">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-warmtepomp-qau"/>
      </profile>
    </profiles>
  </energySystemInformation>
</esdl:EnergySystem>

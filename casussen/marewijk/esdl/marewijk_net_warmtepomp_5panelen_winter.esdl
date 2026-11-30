<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="Marewijk Leiden (net, winterweek 5-11 januari 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (straling KNMI, zelfde jaar). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="2f874227-5622-4d80-891e-a0573bb02cc9">
  <instance xsi:type="esdl:Instance" id="bbddabe4-35ac-42fd-be02-7a382ba5872c" name="Instance">
    <area xsi:type="esdl:Area" id="77dbf76b-b192-4b6c-ae8d-589d3c904ab3" name="Leiden">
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
        <asset xsi:type="esdl:HeatPump" name="268 warmtepompen bij S01" power="1200029.63" COP="2.5" id="NIEUW-002-S01">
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
        <asset xsi:type="esdl:HeatPump" name="208 warmtepompen bij S03" power="931366.28" COP="2.5" id="NIEUW-006-S03">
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
        <asset xsi:type="esdl:HeatPump" name="143 warmtepompen bij S04" power="640314.3175" COP="2.5" id="NIEUW-008-S04">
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
        <asset xsi:type="esdl:HeatPump" name="134 warmtepompen bij S06" power="600014.815" COP="2.5" id="NIEUW-012-S06">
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
        <asset xsi:type="esdl:HeatPump" name="156 warmtepompen bij S07" power="698524.71" COP="2.5" id="NIEUW-014-S07">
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
        <asset xsi:type="esdl:HeatPump" name="18 warmtepompen bij S11" power="80599.005" COP="2.5" id="NIEUW-022-S11">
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
        <asset xsi:type="esdl:HeatPump" name="41 warmtepompen bij S12" power="183586.6225" COP="2.5" id="NIEUW-024-S12">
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
        <asset xsi:type="esdl:HeatPump" name="15 warmtepompen bij S13" power="67165.8375" COP="2.5" id="NIEUW-026-S13">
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
        <asset xsi:type="esdl:HeatPump" name="41 warmtepompen bij S14" power="183586.6225" COP="2.5" id="NIEUW-028-S14">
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
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Marewijk, kwartier, 1 = jaarpiek" id="vorm-afname" startDateTime="2026-01-05T00:00:00.000000" timestep="900" values="0.387 0.374 0.361 0.3455 0.3351 0.3273 0.3247 0.3221 0.3195 0.3143 0.3013 0.2987 0.2987 0.2987 0.2935 0.2961 0.2935 0.2909 0.2935 0.2987 0.3013 0.3039 0.3117 0.3221 0.3429 0.3636 0.3766 0.413 0.5325 0.5532 0.5792 0.6156 0.639 0.6494 0.6805 0.6961 0.7169 0.7403 0.7455 0.7584 0.7688 0.7714 0.7792 0.7584 0.7662 0.7532 0.7636 0.7818 0.774 0.7714 0.7766 0.7636 0.7662 0.7636 0.7584 0.7532 0.761 0.7455 0.7403 0.7429 0.7584 0.7584 0.774 0.7922 0.7844 0.7896 0.8052 0.8494 0.8857 0.9221 0.961 0.961 0.9221 0.8805 0.8571 0.8364 0.8286 0.8052 0.7818 0.7714 0.7532 0.7429 0.7221 0.7039 0.6156 0.6052 0.5922 0.5766 0.5532 0.5299 0.5117 0.4935 0.4701 0.4416 0.426 0.4104 0.3896 0.3766 0.3636 0.3532 0.3429 0.3377 0.3299 0.3221 0.3169 0.3143 0.3091 0.3039 0.3065 0.3065 0.3039 0.3039 0.3065 0.3065 0.3065 0.3039 0.3091 0.3091 0.3143 0.3169 0.3455 0.3636 0.3896 0.4208 0.5429 0.5714 0.587 0.626 0.6597 0.6779 0.7065 0.7247 0.7325 0.7455 0.7662 0.7948 0.7922 0.787 0.7818 0.7818 0.7766 0.7896 0.787 0.787 0.8 0.7974 0.813 0.7922 0.7792 0.7688 0.7714 0.7584 0.7636 0.7558 0.7584 0.7481 0.7455 0.7429 0.7532 0.7558 0.7584 0.7688 0.7922 0.8338 0.8805 0.9273 0.9506 0.9584 0.9299 0.8909 0.8805 0.8701 0.8597 0.8234 0.8052 0.7948 0.787 0.774 0.7558 0.7299 0.6338 0.6182 0.6026 0.5844 0.561 0.5403 0.5221 0.5065 0.4909 0.4649 0.4416 0.4338 0.4078 0.3948 0.3766 0.361 0.3558 0.3429 0.3351 0.3273 0.3247 0.3169 0.3117 0.3117 0.3091 0.3065 0.3065 0.3065 0.3065 0.3065 0.3065 0.3065 0.3091 0.3117 0.3169 0.3221 0.3481 0.3792 0.4026 0.4312 0.5506 0.5818 0.6 0.6234 0.6727 0.7039 0.7169 0.7532 0.7974 0.8182 0.8286 0.8364 0.8416 0.8571 0.8545 0.8571 0.8519 0.8597 0.8623 0.8701 0.8779 0.8675 0.8623 0.8753 0.8701 0.8623 0.8442 0.8623 0.8571 0.8571 0.839 0.8494 0.8519 0.8649 0.8442 0.8468 0.8468 0.8494 0.8494 0.8727 0.9143 0.9558 0.9818 1.0 0.9558 0.9039 0.8727 0.8545 0.8364 0.8078 0.7844 0.7792 0.7532 0.7403 0.7221 0.7013 0.6156 0.6078 0.5922 0.5766 0.5506 0.5325 0.5143 0.4961 0.4675 0.4442 0.4312 0.4156 0.3948 0.3766 0.3558 0.3506 0.3403 0.3325 0.3169 0.3065 0.3013 0.3013 0.2987 0.2961 0.2909 0.2935 0.2883 0.2909 0.2883 0.2883 0.2857 0.2883 0.2909 0.2935 0.3013 0.3091 0.3351 0.361 0.3844 0.4156 0.5117 0.5403 0.5688 0.6 0.626 0.6442 0.6649 0.7091 0.7273 0.7351 0.7481 0.7532 0.7636 0.7584 0.7558 0.7532 0.7377 0.7636 0.7714 0.7688 0.7688 0.7792 0.774 0.7714 0.7662 0.7584 0.7558 0.7377 0.7377 0.7403 0.7403 0.7351 0.7558 0.7688 0.7584 0.7688 0.7922 0.8052 0.8286 0.8571 0.8701 0.9169 0.9506 0.9636 0.9481 0.9273 0.9247 0.9091 0.8987 0.8597 0.8519 0.8494 0.8416 0.8156 0.7844 0.7766 0.6675 0.6156 0.5948 0.5714 0.5403 0.5351 0.5221 0.4987 0.4701 0.4623 0.4442 0.4208 0.4052 0.3896 0.3714 0.361 0.3455 0.3377 0.3273 0.3195 0.3143 0.3117 0.3065 0.3039 0.3013 0.2987 0.2987 0.2961 0.2961 0.2961 0.2961 0.2961 0.3013 0.3065 0.3117 0.3169 0.3403 0.3688 0.3974 0.4286 0.5351 0.5714 0.5844 0.613 0.6545 0.6701 0.6961 0.7117 0.7221 0.7584 0.7636 0.7974 0.7948 0.7922 0.7922 0.7948 0.7922 0.8104 0.8078 0.8104 0.8156 0.8104 0.8208 0.8104 0.813 0.8078 0.7974 0.8026 0.8052 0.8078 0.8026 0.8078 0.8182 0.8234 0.8208 0.8338 0.839 0.8442 0.8416 0.8779 0.9039 0.9377 0.9766 0.9844 0.9506 0.9065 0.8701 0.8416 0.8182 0.7948 0.7766 0.774 0.7636 0.7506 0.7325 0.7117 0.626 0.613 0.6026 0.5948 0.5662 0.5506 0.5429 0.5273 0.5091 0.4935 0.4701 0.4571 0.439 0.4182 0.4078 0.4 0.387 0.374 0.3688 0.3532 0.3481 0.3403 0.3403 0.3325 0.3325 0.3273 0.3247 0.3273 0.3351 0.3299 0.3221 0.3195 0.3221 0.3195 0.3247 0.3299 0.3506 0.3688 0.3818 0.3948 0.4571 0.4597 0.4494 0.4727 0.5221 0.5351 0.574 0.6104 0.6286 0.6675 0.7065 0.7195 0.7351 0.7584 0.761 0.7532 0.761 0.774 0.7922 0.8078 0.8026 0.7974 0.8026 0.8026 0.8078 0.7974 0.8 0.7974 0.7896 0.7844 0.7844 0.761 0.7636 0.7766 0.774 0.7636 0.7636 0.7766 0.7818 0.8 0.8208 0.8416 0.8701 0.8753 0.8468 0.813 0.7714 0.7481 0.7455 0.7273 0.7065 0.6987 0.6883 0.6753 0.6597 0.6364 0.6338 0.6156 0.6 0.587 0.5688 0.561 0.5584 0.5325 0.5117 0.4909 0.4753 0.4623 0.4468 0.4286 0.4156 0.4052 0.3948 0.3792 0.374 0.3636 0.3558 0.3481 0.3455 0.3403 0.3377 0.3325 0.3325 0.3273 0.3377 0.3325 0.3351 0.3273 0.3299 0.3299 0.3351 0.3325 0.3506 0.3662 0.374 0.3792 0.3948 0.4104 0.4104 0.4156 0.4468 0.4779 0.4961 0.5325 0.561 0.5792 0.5974 0.6571 0.6753 0.6597 0.6623 0.6909 0.7013 0.7091 0.7143 0.7403 0.7558 0.7351 0.7455 0.7532 0.7584 0.7558 0.7584 0.7584 0.761 0.7506 0.7247 0.7247 0.7351 0.7299 0.7429 0.7455 0.7506 0.7584 0.7506 0.7766 0.7922 0.8 0.8182 0.826 0.8156 0.8 0.7844 0.7714 0.7506 0.7351 0.7299 0.7195 0.7039 0.7013 0.6779 0.6571 0.639 0.626 0.6052 0.6 0.5688 0.5481 0.5299 0.5117 0.4935 0.4701 0.4442 0.4286">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid" id="vorm-zon" startDateTime="2026-01-05T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0021 0.0042 0.0063 0.0085 0.012 0.0155 0.0189 0.0224 0.0373 0.0521 0.067 0.0818 0.1626 0.2435 0.3243 0.4051 0.4243 0.4436 0.4629 0.4821 0.4566 0.431 0.4055 0.3799 0.3096 0.2393 0.169 0.0987 0.0766 0.0544 0.0323 0.0101 0.0076 0.0051 0.0025 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0026 0.0127 0.0228 0.0329 0.043 0.0512 0.0595 0.0678 0.0761 0.1521 0.2282 0.3042 0.3803 0.3729 0.3656 0.3582 0.3509 0.3768 0.4028 0.4287 0.4547 0.4306 0.4065 0.3825 0.3584 0.3195 0.2806 0.2418 0.2029 0.1553 0.1078 0.0602 0.0127 0.0095 0.0063 0.0032 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0058 0.0077 0.0111 0.0145 0.0179 0.0213 0.0313 0.0413 0.0512 0.0612 0.0618 0.0624 0.0629 0.0635 0.0629 0.0624 0.0618 0.0613 0.0592 0.0572 0.0551 0.0531 0.0472 0.0412 0.0353 0.0294 0.0233 0.0173 0.0112 0.0051 0.0038 0.0025 0.0013 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0051 0.0101 0.0152 0.0202 0.034 0.0477 0.0614 0.0752 0.0748 0.0745 0.0741 0.0738 0.1087 0.1435 0.1784 0.2132 0.2158 0.2184 0.221 0.2236 0.1945 0.1653 0.1362 0.107 0.0915 0.0759 0.0604 0.0448 0.0355 0.0262 0.0169 0.0076 0.0057 0.0038 0.0019 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0032 0.0063 0.0095 0.0126 0.017 0.0214 0.0258 0.0303 0.041 0.0517 0.0624 0.0732 0.0735 0.0739 0.0743 0.0746 0.0709 0.0671 0.0634 0.0596 0.0588 0.058 0.0571 0.0563 0.046 0.0358 0.0255 0.0153 0.0121 0.0089 0.0057 0.0026 0.0019 0.0013 0.0006 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0029 0.0058 0.0087 0.0116 0.0171 0.0225 0.0279 0.0333 0.0357 0.0381 0.0405 0.0429 0.0455 0.0482 0.0509 0.0535 0.0554 0.0572 0.0591 0.0609 0.057 0.0531 0.0491 0.0452 0.0538 0.0623 0.0709 0.0795 0.0628 0.0462 0.0295 0.0128 0.0096 0.0064 0.0032 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0007 0.0013 0.002 0.0026 0.0166 0.0306 0.0445 0.0585 0.0594 0.0602 0.0611 0.062 0.0589 0.0558 0.0527 0.0496 0.0574 0.0652 0.073 0.0808 0.0789 0.0769 0.075 0.0731 0.0726 0.0721 0.0717 0.0712 0.0721 0.073 0.0739 0.0748 0.0587 0.0425 0.0264 0.0102 0.0077 0.0051 0.0026 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Marewijk x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 1477 woningen" id="vorm-warmtepomp" startDateTime="2026-01-05T00:00:00.000000" timestep="900" values="467.0543 467.0543 467.0543 467.0543 482.0515 482.0515 482.0515 482.0515 512.0458 512.0458 512.0458 512.0458 550.6099 550.6099 550.6099 550.6099 621.3108 621.3108 621.3108 621.3108 775.5672 775.5672 775.5672 775.5672 1041.2311 1041.2311 1041.2311 1041.2311 1281.1856 1281.1856 1281.1856 1281.1856 1373.311 1373.311 1373.311 1373.311 1420.445 1420.445 1420.445 1420.445 1379.7384 1379.7384 1379.7384 1379.7384 1270.4734 1270.4734 1270.4734 1270.4734 1064.7981 1064.7981 1064.7981 1064.7981 884.8322 884.8322 884.8322 884.8322 908.3992 908.3992 908.3992 908.3992 1081.9377 1081.9377 1081.9377 1081.9377 1281.1856 1281.1856 1281.1856 1281.1856 1366.8837 1366.8837 1366.8837 1366.8837 1289.7555 1289.7555 1289.7555 1289.7555 1219.0546 1219.0546 1219.0546 1219.0546 1101.2198 1101.2198 1101.2198 1101.2198 934.1086 934.1086 934.1086 934.1086 692.0116 692.0116 692.0116 692.0116 499.1911 499.1911 499.1911 499.1911 452.0571 452.0571 452.0571 452.0571 475.6241 475.6241 475.6241 475.6241 518.4731 518.4731 518.4731 518.4731 576.3193 576.3193 576.3193 576.3193 644.8777 644.8777 644.8777 644.8777 771.2823 771.2823 771.2823 771.2823 1039.0887 1039.0887 1039.0887 1039.0887 1298.3253 1298.3253 1298.3253 1298.3253 1411.8752 1411.8752 1411.8752 1411.8752 1418.3025 1418.3025 1418.3025 1418.3025 1319.7498 1319.7498 1319.7498 1319.7498 1148.3537 1148.3537 1148.3537 1148.3537 1026.234 1026.234 1026.234 1026.234 884.8322 884.8322 884.8322 884.8322 841.9832 841.9832 841.9832 841.9832 968.3878 968.3878 968.3878 968.3878 1219.0546 1219.0546 1219.0546 1219.0546 1347.6016 1347.6016 1347.6016 1347.6016 1281.1856 1281.1856 1281.1856 1281.1856 1249.0489 1249.0489 1249.0489 1249.0489 1141.9263 1141.9263 1141.9263 1141.9263 996.2397 996.2397 996.2397 996.2397 762.7125 762.7125 762.7125 762.7125 552.7523 552.7523 552.7523 552.7523 499.1911 499.1911 499.1911 499.1911 518.4731 518.4731 518.4731 518.4731 548.4674 548.4674 548.4674 548.4674 589.174 589.174 589.174 589.174 677.0145 677.0145 677.0145 677.0145 831.271 831.271 831.271 831.271 1116.2169 1116.2169 1116.2169 1116.2169 1394.7355 1394.7355 1394.7355 1394.7355 1563.9892 1563.9892 1563.9892 1563.9892 1641.1174 1641.1174 1641.1174 1641.1174 1600.4108 1600.4108 1600.4108 1600.4108 1512.5703 1512.5703 1512.5703 1512.5703 1444.0119 1444.0119 1444.0119 1444.0119 1381.8808 1381.8808 1381.8808 1381.8808 1354.029 1354.029 1354.029 1354.029 1371.1686 1371.1686 1371.1686 1371.1686 1403.3053 1403.3053 1403.3053 1403.3053 1377.5959 1377.5959 1377.5959 1377.5959 1253.3338 1253.3338 1253.3338 1253.3338 1159.0659 1159.0659 1159.0659 1159.0659 1030.5189 1030.5189 1030.5189 1030.5189 859.1228 859.1228 859.1228 859.1228 636.3079 636.3079 636.3079 636.3079 443.4873 443.4873 443.4873 443.4873 383.4987 383.4987 383.4987 383.4987 385.6412 385.6412 385.6412 385.6412 402.7808 402.7808 402.7808 402.7808 439.2024 439.2024 439.2024 439.2024 499.1911 499.1911 499.1911 499.1911 640.5928 640.5928 640.5928 640.5928 899.8294 899.8294 899.8294 899.8294 1146.2112 1146.2112 1146.2112 1146.2112 1223.3395 1223.3395 1223.3395 1223.3395 1238.3366 1238.3366 1238.3366 1238.3366 1178.348 1178.348 1178.348 1178.348 1114.0745 1114.0745 1114.0745 1114.0745 1047.6585 1047.6585 1047.6585 1047.6585 949.1058 949.1058 949.1058 949.1058 929.8237 929.8237 929.8237 929.8237 1058.3708 1058.3708 1058.3708 1058.3708 1219.0546 1219.0546 1219.0546 1219.0546 1291.8979 1291.8979 1291.8979 1291.8979 1223.3395 1223.3395 1223.3395 1223.3395 1165.4933 1165.4933 1165.4933 1165.4933 1071.2255 1071.2255 1071.2255 1071.2255 912.6841 912.6841 912.6841 912.6841 685.5843 685.5843 685.5843 685.5843 505.6184 505.6184 505.6184 505.6184 452.0571 452.0571 452.0571 452.0571 458.4845 458.4845 458.4845 458.4845 475.6241 475.6241 475.6241 475.6241 501.3335 501.3335 501.3335 501.3335 563.4646 563.4646 563.4646 563.4646 694.1541 694.1541 694.1541 694.1541 942.6784 942.6784 942.6784 942.6784 1174.0631 1174.0631 1174.0631 1174.0631 1261.9036 1261.9036 1261.9036 1261.9036 1283.3281 1283.3281 1283.3281 1283.3281 1221.197 1221.197 1221.197 1221.197 1139.7839 1139.7839 1139.7839 1139.7839 1090.5075 1090.5075 1090.5075 1090.5075 1088.3651 1088.3651 1088.3651 1088.3651 1133.3565 1133.3565 1133.3565 1133.3565 1219.0546 1219.0546 1219.0546 1219.0546 1302.6102 1302.6102 1302.6102 1302.6102 1319.7498 1319.7498 1319.7498 1319.7498 1246.9064 1246.9064 1246.9064 1246.9064 1197.6301 1197.6301 1197.6301 1197.6301 1111.932 1111.932 1111.932 1111.932 989.8123 989.8123 989.8123 989.8123 784.137 784.137 784.137 784.137 595.6014 595.6014 595.6014 595.6014 533.4703 533.4703 533.4703 533.4703 535.6127 535.6127 535.6127 535.6127 574.1768 574.1768 574.1768 574.1768 621.3108 621.3108 621.3108 621.3108 687.7267 687.7267 687.7267 687.7267 799.1342 799.1342 799.1342 799.1342 1004.8095 1004.8095 1004.8095 1004.8095 1264.046 1264.046 1264.046 1264.046 1508.2854 1508.2854 1508.2854 1508.2854 1662.5419 1662.5419 1662.5419 1662.5419 1649.6872 1649.6872 1649.6872 1649.6872 1602.5533 1602.5533 1602.5533 1602.5533 1504.0005 1504.0005 1504.0005 1504.0005 1454.7242 1454.7242 1454.7242 1454.7242 1418.3025 1418.3025 1418.3025 1418.3025 1405.4478 1405.4478 1405.4478 1405.4478 1426.8723 1426.8723 1426.8723 1426.8723 1461.1515 1461.1515 1461.1515 1461.1515 1392.5931 1392.5931 1392.5931 1392.5931 1334.7469 1334.7469 1334.7469 1334.7469 1246.9064 1246.9064 1246.9064 1246.9064 1107.6471 1107.6471 1107.6471 1107.6471 914.8265 914.8265 914.8265 914.8265 713.4362 713.4362 713.4362 713.4362 640.5928 640.5928 640.5928 640.5928 632.023 632.023 632.023 632.023 664.1598 664.1598 664.1598 664.1598 728.4333 728.4333 728.4333 728.4333 805.5615 805.5615 805.5615 805.5615 944.8209 944.8209 944.8209 944.8209 1150.4961 1150.4961 1150.4961 1150.4961 1401.1629 1401.1629 1401.1629 1401.1629 1647.5448 1647.5448 1647.5448 1647.5448 1791.089 1791.089 1791.089 1791.089 1763.2371 1763.2371 1763.2371 1763.2371 1722.5305 1722.5305 1722.5305 1722.5305 1619.6929 1619.6929 1619.6929 1619.6929 1497.5732 1497.5732 1497.5732 1497.5732 1450.4393 1450.4393 1450.4393 1450.4393 1416.1601 1416.1601 1416.1601 1416.1601 1461.1515 1461.1515 1461.1515 1461.1515 1471.8638 1471.8638 1471.8638 1471.8638 1396.878 1396.878 1396.878 1396.878 1336.8894 1336.8894 1336.8894 1336.8894 1225.4819 1225.4819 1225.4819 1225.4819 1054.0858 1054.0858 1054.0858 1054.0858 801.2766 801.2766 801.2766 801.2766 597.7438 597.7438 597.7438 597.7438">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-warmtepomp-qau"/>
      </profile>
    </profiles>
  </energySystemInformation>
</esdl:EnergySystem>

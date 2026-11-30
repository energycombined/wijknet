<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="De Camp Leiden (net, winterweek 5-11 januari 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (straling KNMI, zelfde jaar). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="e3fc62eb-9dcb-44c8-bc18-a506ded68d60">
  <instance xsi:type="esdl:Instance" id="c6bc15de-406e-4c05-8dc5-13fb26abb174" name="Instance">
    <area xsi:type="esdl:Area" id="5f2f830a-8343-4c79-b042-85fb2ce412a4" name="Leiden">
      <area xsi:type="esdl:Area" id="BU05460100" name="De Camp" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16107225" lon="4.485633581"/>
          <port xsi:type="esdl:InPort" id="S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-in K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S01" name="De Camp S01" description="Liander: capaciteit 250, gemeten piek 122 kW; 73 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002904-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16107225" lon="4.485633581"/>
          <port xsi:type="esdl:InPort" id="S01-in" name="InPort" connectedTo="S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16107225" lon="4.485633581"/>
          <port xsi:type="esdl:InPort" id="S01-LS-in" name="InPort" connectedTo="S01-uit NIEUW-001-S01-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-VRAAG-in NIEUW-002-S01-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S01-VRAAG" name="Bestaande vraag S01 (73 woningen)" power="122000.0">
          <geometry xsi:type="esdl:Point" lat="52.160952249999994" lon="4.485633581"/>
          <port xsi:type="esdl:InPort" id="S01-VRAAG-in" name="InPort" connectedTo="S01-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S01-VRAAG-p" multiplier="122000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-MS" name="S02 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16203846" lon="4.485647164"/>
          <port xsi:type="esdl:InPort" id="S02-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K02-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-in K03-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S02" name="De Camp S02" description="Liander: capaciteit 400, gemeten piek 240 kW; 123 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002906-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16203846" lon="4.485647164"/>
          <port xsi:type="esdl:InPort" id="S02-in" name="InPort" connectedTo="S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16203846" lon="4.485647164"/>
          <port xsi:type="esdl:InPort" id="S02-LS-in" name="InPort" connectedTo="S02-uit NIEUW-003-S02-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-VRAAG-in NIEUW-004-S02-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S02-VRAAG" name="Bestaande vraag S02 (123 woningen)" power="240000.0">
          <geometry xsi:type="esdl:Point" lat="52.161918459999995" lon="4.485647164"/>
          <port xsi:type="esdl:InPort" id="S02-VRAAG-in" name="InPort" connectedTo="S02-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S02-VRAAG-p" multiplier="240000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-MS" name="S03 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16201483" lon="4.487392936"/>
          <port xsi:type="esdl:InPort" id="S03-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K03-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-in K04-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S03" name="De Camp S03" description="Liander: capaciteit 630, gemeten piek 182 kW; 38 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002905-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16201483" lon="4.487392936"/>
          <port xsi:type="esdl:InPort" id="S03-in" name="InPort" connectedTo="S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16201483" lon="4.487392936"/>
          <port xsi:type="esdl:InPort" id="S03-LS-in" name="InPort" connectedTo="S03-uit NIEUW-005-S03-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-VRAAG-in NIEUW-006-S03-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S03-VRAAG" name="Bestaande vraag S03 (38 woningen)" power="182000.0">
          <geometry xsi:type="esdl:Point" lat="52.161894829999994" lon="4.487392936"/>
          <port xsi:type="esdl:InPort" id="S03-VRAAG-in" name="InPort" connectedTo="S03-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S03-VRAAG-p" multiplier="182000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-MS" name="S04 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16160384" lon="4.487634456"/>
          <port xsi:type="esdl:InPort" id="S04-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K04-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-in K05-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S04" name="De Camp S04" description="Liander: capaciteit 400, gemeten piek 223 kW; 106 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002903-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16160384" lon="4.487634456"/>
          <port xsi:type="esdl:InPort" id="S04-in" name="InPort" connectedTo="S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16160384" lon="4.487634456"/>
          <port xsi:type="esdl:InPort" id="S04-LS-in" name="InPort" connectedTo="S04-uit NIEUW-007-S04-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-VRAAG-in NIEUW-008-S04-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S04-VRAAG" name="Bestaande vraag S04 (106 woningen)" power="223000.0">
          <geometry xsi:type="esdl:Point" lat="52.161483839999995" lon="4.487634456"/>
          <port xsi:type="esdl:InPort" id="S04-VRAAG-in" name="InPort" connectedTo="S04-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S04-VRAAG-p" multiplier="223000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-MS" name="S05 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16217192" lon="4.489515658"/>
          <port xsi:type="esdl:InPort" id="S05-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K05-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-in K06-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S05" name="De Camp S05" description="Liander: capaciteit 400, gemeten piek 75 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002885-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16217192" lon="4.489515658"/>
          <port xsi:type="esdl:InPort" id="S05-in" name="InPort" connectedTo="S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16217192" lon="4.489515658"/>
          <port xsi:type="esdl:InPort" id="S05-LS-in" name="InPort" connectedTo="S05-uit NIEUW-009-S05-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-VRAAG-in NIEUW-010-S05-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S05-VRAAG" name="Bestaande vraag S05 (0 woningen)" power="75000.0">
          <geometry xsi:type="esdl:Point" lat="52.162051919999996" lon="4.489515658"/>
          <port xsi:type="esdl:InPort" id="S05-VRAAG-in" name="InPort" connectedTo="S05-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S05-VRAAG-p" multiplier="75000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-MS" name="S06 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16217199" lon="4.489524426"/>
          <port xsi:type="esdl:InPort" id="S06-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K06-uit"/>
          <port xsi:type="esdl:OutPort" id="S06-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-in K07-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S06" name="De Camp S06" description="Liander: capaciteit 250, gemeten piek 94 kW; 53 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002885-EL-T02" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16217199" lon="4.489524426"/>
          <port xsi:type="esdl:InPort" id="S06-in" name="InPort" connectedTo="S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S06-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-LS" name="S06 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16217199" lon="4.489524426"/>
          <port xsi:type="esdl:InPort" id="S06-LS-in" name="InPort" connectedTo="S06-uit NIEUW-011-S06-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S06-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-VRAAG-in NIEUW-012-S06-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S06-VRAAG" name="Bestaande vraag S06 (53 woningen)" power="94000.0">
          <geometry xsi:type="esdl:Point" lat="52.162051989999995" lon="4.489524426"/>
          <port xsi:type="esdl:InPort" id="S06-VRAAG-in" name="InPort" connectedTo="S06-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S06-VRAAG-p" multiplier="94000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-MS" name="S07 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16107088" lon="4.488750807"/>
          <port xsi:type="esdl:InPort" id="S07-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K07-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-in K08-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S07" name="De Camp S07" description="Liander: capaciteit 400, gemeten piek 175 kW; 94 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9016277-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16107088" lon="4.488750807"/>
          <port xsi:type="esdl:InPort" id="S07-in" name="InPort" connectedTo="S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S07-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-LS" name="S07 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16107088" lon="4.488750807"/>
          <port xsi:type="esdl:InPort" id="S07-LS-in" name="InPort" connectedTo="S07-uit NIEUW-013-S07-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S07-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-VRAAG-in NIEUW-014-S07-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S07-VRAAG" name="Bestaande vraag S07 (94 woningen)" power="175000.0">
          <geometry xsi:type="esdl:Point" lat="52.160950879999994" lon="4.488750807"/>
          <port xsi:type="esdl:InPort" id="S07-VRAAG-in" name="InPort" connectedTo="S07-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S07-VRAAG-p" multiplier="175000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-MS" name="S08 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16261485" lon="4.490957643"/>
          <port xsi:type="esdl:InPort" id="S08-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K08-uit"/>
          <port xsi:type="esdl:OutPort" id="S08-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-in K09-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S08" name="De Camp S08" description="Liander: capaciteit 400, gemeten piek 243 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002884-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16261485" lon="4.490957643"/>
          <port xsi:type="esdl:InPort" id="S08-in" name="InPort" connectedTo="S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S08-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-LS" name="S08 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16261485" lon="4.490957643"/>
          <port xsi:type="esdl:InPort" id="S08-LS-in" name="InPort" connectedTo="S08-uit NIEUW-015-S08-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S08-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-VRAAG-in NIEUW-016-S08-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S08-VRAAG" name="Bestaande vraag S08 (0 woningen)" power="243000.0">
          <geometry xsi:type="esdl:Point" lat="52.162494849999995" lon="4.490957643"/>
          <port xsi:type="esdl:InPort" id="S08-VRAAG-in" name="InPort" connectedTo="S08-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S08-VRAAG-p" multiplier="243000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S09-MS" name="S09 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.1594376" lon="4.485418329"/>
          <port xsi:type="esdl:InPort" id="S09-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K09-uit"/>
          <port xsi:type="esdl:OutPort" id="S09-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-in K10-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S09" name="De Camp S09" description="Liander: capaciteit 400, gemeten piek 193 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002898-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.1594376" lon="4.485418329"/>
          <port xsi:type="esdl:InPort" id="S09-in" name="InPort" connectedTo="S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S09-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S09-LS" name="S09 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1594376" lon="4.485418329"/>
          <port xsi:type="esdl:InPort" id="S09-LS-in" name="InPort" connectedTo="S09-uit NIEUW-017-S09-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S09-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-VRAAG-in NIEUW-018-S09-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S09-VRAAG" name="Bestaande vraag S09 (0 woningen)" power="193000.0">
          <geometry xsi:type="esdl:Point" lat="52.159317599999994" lon="4.485418329"/>
          <port xsi:type="esdl:InPort" id="S09-VRAAG-in" name="InPort" connectedTo="S09-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S09-VRAAG-p" multiplier="193000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S10-MS" name="S10 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.15837361" lon="4.483928902"/>
          <port xsi:type="esdl:InPort" id="S10-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K10-uit"/>
          <port xsi:type="esdl:OutPort" id="S10-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-in K11-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S10" name="De Camp S10" description="Liander: capaciteit 250, gemeten piek 108 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002959-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.15837361" lon="4.483928902"/>
          <port xsi:type="esdl:InPort" id="S10-in" name="InPort" connectedTo="S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S10-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S10-LS" name="S10 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15837361" lon="4.483928902"/>
          <port xsi:type="esdl:InPort" id="S10-LS-in" name="InPort" connectedTo="S10-uit NIEUW-019-S10-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S10-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-VRAAG-in NIEUW-020-S10-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S10-VRAAG" name="Bestaande vraag S10 (0 woningen)" power="108000.0">
          <geometry xsi:type="esdl:Point" lat="52.158253609999996" lon="4.483928902"/>
          <port xsi:type="esdl:InPort" id="S10-VRAAG-in" name="InPort" connectedTo="S10-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S10-VRAAG-p" multiplier="108000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-MS" name="S11 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16052726" lon="4.485864592"/>
          <port xsi:type="esdl:InPort" id="S11-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K11-uit"/>
          <port xsi:type="esdl:OutPort" id="S11-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-in K12-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S11" name="De Camp S11" description="Liander: capaciteit 250, gemeten piek 112 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002901-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16052726" lon="4.485864592"/>
          <port xsi:type="esdl:InPort" id="S11-in" name="InPort" connectedTo="S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S11-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-LS" name="S11 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16052726" lon="4.485864592"/>
          <port xsi:type="esdl:InPort" id="S11-LS-in" name="InPort" connectedTo="S11-uit NIEUW-021-S11-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S11-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-VRAAG-in NIEUW-022-S11-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S11-VRAAG" name="Bestaande vraag S11 (0 woningen)" power="112000.0">
          <geometry xsi:type="esdl:Point" lat="52.16040726" lon="4.485864592"/>
          <port xsi:type="esdl:InPort" id="S11-VRAAG-in" name="InPort" connectedTo="S11-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S11-VRAAG-p" multiplier="112000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-MS" name="S12 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16013172" lon="4.488114389"/>
          <port xsi:type="esdl:InPort" id="S12-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K12-uit"/>
          <port xsi:type="esdl:OutPort" id="S12-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-in K13-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S12" name="De Camp S12" description="Liander: capaciteit 400, gemeten piek 122 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9008416-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16013172" lon="4.488114389"/>
          <port xsi:type="esdl:InPort" id="S12-in" name="InPort" connectedTo="S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S12-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-LS" name="S12 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16013172" lon="4.488114389"/>
          <port xsi:type="esdl:InPort" id="S12-LS-in" name="InPort" connectedTo="S12-uit NIEUW-023-S12-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S12-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-VRAAG-in NIEUW-024-S12-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S12-VRAAG" name="Bestaande vraag S12 (0 woningen)" power="122000.0">
          <geometry xsi:type="esdl:Point" lat="52.16001172" lon="4.488114389"/>
          <port xsi:type="esdl:InPort" id="S12-VRAAG-in" name="InPort" connectedTo="S12-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S12-VRAAG-p" multiplier="122000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K01" name="Ringkabel 1" capacity="6928203.230275509" length="2056.0">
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
            <point xsi:type="esdl:Point" lat="52.162162" lon="4.492744"/>
            <point xsi:type="esdl:Point" lat="52.16216" lon="4.492719"/>
            <point xsi:type="esdl:Point" lat="52.162171" lon="4.492582"/>
            <point xsi:type="esdl:Point" lat="52.162188" lon="4.492382"/>
            <point xsi:type="esdl:Point" lat="52.162192" lon="4.492324"/>
            <point xsi:type="esdl:Point" lat="52.162216" lon="4.492026"/>
            <point xsi:type="esdl:Point" lat="52.162231" lon="4.491836"/>
            <point xsi:type="esdl:Point" lat="52.162258" lon="4.491505"/>
            <point xsi:type="esdl:Point" lat="52.162262" lon="4.491453"/>
            <point xsi:type="esdl:Point" lat="52.162282" lon="4.491224"/>
            <point xsi:type="esdl:Point" lat="52.162297" lon="4.49109"/>
            <point xsi:type="esdl:Point" lat="52.1623" lon="4.491059"/>
            <point xsi:type="esdl:Point" lat="52.162304" lon="4.490997"/>
            <point xsi:type="esdl:Point" lat="52.162307" lon="4.490959"/>
            <point xsi:type="esdl:Point" lat="52.162314" lon="4.490871"/>
            <point xsi:type="esdl:Point" lat="52.162325" lon="4.490751"/>
            <point xsi:type="esdl:Point" lat="52.162327" lon="4.490723"/>
            <point xsi:type="esdl:Point" lat="52.162334" lon="4.490635"/>
            <point xsi:type="esdl:Point" lat="52.162352" lon="4.490425"/>
            <point xsi:type="esdl:Point" lat="52.162355" lon="4.490386"/>
            <point xsi:type="esdl:Point" lat="52.162358" lon="4.490355"/>
            <point xsi:type="esdl:Point" lat="52.162353" lon="4.490112"/>
            <point xsi:type="esdl:Point" lat="52.162352" lon="4.490068"/>
            <point xsi:type="esdl:Point" lat="52.162306" lon="4.490076"/>
            <point xsi:type="esdl:Point" lat="52.162122" lon="4.490109"/>
            <point xsi:type="esdl:Point" lat="52.162078" lon="4.490101"/>
            <point xsi:type="esdl:Point" lat="52.161991" lon="4.490106"/>
            <point xsi:type="esdl:Point" lat="52.161902" lon="4.490121"/>
            <point xsi:type="esdl:Point" lat="52.161862" lon="4.490119"/>
            <point xsi:type="esdl:Point" lat="52.161802" lon="4.490129"/>
            <point xsi:type="esdl:Point" lat="52.161789" lon="4.49013"/>
            <point xsi:type="esdl:Point" lat="52.161791" lon="4.490084"/>
            <point xsi:type="esdl:Point" lat="52.161795" lon="4.489919"/>
            <point xsi:type="esdl:Point" lat="52.161804" lon="4.489766"/>
            <point xsi:type="esdl:Point" lat="52.161814" lon="4.489597"/>
            <point xsi:type="esdl:Point" lat="52.161798" lon="4.489594"/>
            <point xsi:type="esdl:Point" lat="52.161416" lon="4.489537"/>
            <point xsi:type="esdl:Point" lat="52.161403" lon="4.489488"/>
            <point xsi:type="esdl:Point" lat="52.161403" lon="4.489456"/>
            <point xsi:type="esdl:Point" lat="52.161332" lon="4.489366"/>
            <point xsi:type="esdl:Point" lat="52.161339" lon="4.489391"/>
            <point xsi:type="esdl:Point" lat="52.161377" lon="4.48945"/>
            <point xsi:type="esdl:Point" lat="52.161418" lon="4.489526"/>
            <point xsi:type="esdl:Point" lat="52.161844" lon="4.489592"/>
            <point xsi:type="esdl:Point" lat="52.161854" lon="4.489562"/>
            <point xsi:type="esdl:Point" lat="52.161848" lon="4.489532"/>
            <point xsi:type="esdl:Point" lat="52.161877" lon="4.489088"/>
            <point xsi:type="esdl:Point" lat="52.161897" lon="4.488786"/>
            <point xsi:type="esdl:Point" lat="52.161929" lon="4.488284"/>
            <point xsi:type="esdl:Point" lat="52.161951" lon="4.487933"/>
            <point xsi:type="esdl:Point" lat="52.161952" lon="4.487885"/>
            <point xsi:type="esdl:Point" lat="52.161948" lon="4.487853"/>
            <point xsi:type="esdl:Point" lat="52.161951" lon="4.487797"/>
            <point xsi:type="esdl:Point" lat="52.161981" lon="4.487376"/>
            <point xsi:type="esdl:Point" lat="52.161997" lon="4.487376"/>
            <point xsi:type="esdl:Point" lat="52.161994" lon="4.487276"/>
            <point xsi:type="esdl:Point" lat="52.162005" lon="4.487081"/>
            <point xsi:type="esdl:Point" lat="52.162017" lon="4.486857"/>
            <point xsi:type="esdl:Point" lat="52.162046" lon="4.486695"/>
            <point xsi:type="esdl:Point" lat="52.162133" lon="4.486223"/>
            <point xsi:type="esdl:Point" lat="52.16216" lon="4.486075"/>
            <point xsi:type="esdl:Point" lat="52.162195" lon="4.485882"/>
            <point xsi:type="esdl:Point" lat="52.162069" lon="4.485831"/>
            <point xsi:type="esdl:Point" lat="52.161989" lon="4.485798"/>
            <point xsi:type="esdl:Point" lat="52.161968" lon="4.485776"/>
            <point xsi:type="esdl:Point" lat="52.161941" lon="4.485773"/>
            <point xsi:type="esdl:Point" lat="52.161926" lon="4.485767"/>
            <point xsi:type="esdl:Point" lat="52.16177" lon="4.485705"/>
            <point xsi:type="esdl:Point" lat="52.161724" lon="4.485689"/>
            <point xsi:type="esdl:Point" lat="52.161704" lon="4.485757"/>
            <point xsi:type="esdl:Point" lat="52.161693" lon="4.485794"/>
            <point xsi:type="esdl:Point" lat="52.16168" lon="4.485787"/>
            <point xsi:type="esdl:Point" lat="52.161638" lon="4.485766"/>
            <point xsi:type="esdl:Point" lat="52.161628" lon="4.48576"/>
            <point xsi:type="esdl:Point" lat="52.161608" lon="4.485837"/>
            <point xsi:type="esdl:Point" lat="52.161596" lon="4.485882"/>
            <point xsi:type="esdl:Point" lat="52.161556" lon="4.48587"/>
            <point xsi:type="esdl:Point" lat="52.161446" lon="4.485836"/>
            <point xsi:type="esdl:Point" lat="52.161385" lon="4.485814"/>
            <point xsi:type="esdl:Point" lat="52.161263" lon="4.485771"/>
            <point xsi:type="esdl:Point" lat="52.161208" lon="4.485753"/>
            <point xsi:type="esdl:Point" lat="52.161168" lon="4.485741"/>
            <point xsi:type="esdl:Point" lat="52.161134" lon="4.48573"/>
            <point xsi:type="esdl:Point" lat="52.161097" lon="4.485718"/>
            <point xsi:type="esdl:Point" lat="52.16108" lon="4.485712"/>
            <point xsi:type="esdl:Point" lat="52.161072" lon="4.485634"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K01-in" name="InPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-uit"/>
          <port xsi:type="esdl:OutPort" id="K01-uit" name="OutPort" connectedTo="S01-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K02" name="Ringkabel 2" capacity="6928203.230275509" length="137.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.161072" lon="4.485634"/>
            <point xsi:type="esdl:Point" lat="52.16108" lon="4.485712"/>
            <point xsi:type="esdl:Point" lat="52.161097" lon="4.485718"/>
            <point xsi:type="esdl:Point" lat="52.161134" lon="4.48573"/>
            <point xsi:type="esdl:Point" lat="52.161168" lon="4.485741"/>
            <point xsi:type="esdl:Point" lat="52.161208" lon="4.485753"/>
            <point xsi:type="esdl:Point" lat="52.161263" lon="4.485771"/>
            <point xsi:type="esdl:Point" lat="52.161385" lon="4.485814"/>
            <point xsi:type="esdl:Point" lat="52.161446" lon="4.485836"/>
            <point xsi:type="esdl:Point" lat="52.161556" lon="4.48587"/>
            <point xsi:type="esdl:Point" lat="52.161596" lon="4.485882"/>
            <point xsi:type="esdl:Point" lat="52.161608" lon="4.485837"/>
            <point xsi:type="esdl:Point" lat="52.161628" lon="4.48576"/>
            <point xsi:type="esdl:Point" lat="52.161638" lon="4.485766"/>
            <point xsi:type="esdl:Point" lat="52.16168" lon="4.485787"/>
            <point xsi:type="esdl:Point" lat="52.161693" lon="4.485794"/>
            <point xsi:type="esdl:Point" lat="52.161704" lon="4.485757"/>
            <point xsi:type="esdl:Point" lat="52.161724" lon="4.485689"/>
            <point xsi:type="esdl:Point" lat="52.16177" lon="4.485705"/>
            <point xsi:type="esdl:Point" lat="52.161926" lon="4.485767"/>
            <point xsi:type="esdl:Point" lat="52.161941" lon="4.485773"/>
            <point xsi:type="esdl:Point" lat="52.161968" lon="4.485776"/>
            <point xsi:type="esdl:Point" lat="52.161989" lon="4.485798"/>
            <point xsi:type="esdl:Point" lat="52.162038" lon="4.485647"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K02-in" name="InPort" connectedTo="S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K02-uit" name="OutPort" connectedTo="S02-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K03" name="Ringkabel 3" capacity="6928203.230275509" length="141.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.162038" lon="4.485647"/>
            <point xsi:type="esdl:Point" lat="52.161989" lon="4.485798"/>
            <point xsi:type="esdl:Point" lat="52.162069" lon="4.485831"/>
            <point xsi:type="esdl:Point" lat="52.162195" lon="4.485882"/>
            <point xsi:type="esdl:Point" lat="52.16216" lon="4.486075"/>
            <point xsi:type="esdl:Point" lat="52.162133" lon="4.486223"/>
            <point xsi:type="esdl:Point" lat="52.162046" lon="4.486695"/>
            <point xsi:type="esdl:Point" lat="52.162018" lon="4.486846"/>
            <point xsi:type="esdl:Point" lat="52.162005" lon="4.487081"/>
            <point xsi:type="esdl:Point" lat="52.161994" lon="4.487276"/>
            <point xsi:type="esdl:Point" lat="52.162015" lon="4.487393"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K03-in" name="InPort" connectedTo="S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K03-uit" name="OutPort" connectedTo="S03-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K04" name="Ringkabel 4" capacity="6928203.230275509" length="134.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.162015" lon="4.487393"/>
            <point xsi:type="esdl:Point" lat="52.161997" lon="4.487376"/>
            <point xsi:type="esdl:Point" lat="52.161981" lon="4.487376"/>
            <point xsi:type="esdl:Point" lat="52.161951" lon="4.487797"/>
            <point xsi:type="esdl:Point" lat="52.161948" lon="4.487853"/>
            <point xsi:type="esdl:Point" lat="52.161952" lon="4.487885"/>
            <point xsi:type="esdl:Point" lat="52.161951" lon="4.487933"/>
            <point xsi:type="esdl:Point" lat="52.16191" lon="4.487908"/>
            <point xsi:type="esdl:Point" lat="52.161888" lon="4.487908"/>
            <point xsi:type="esdl:Point" lat="52.16183" lon="4.487893"/>
            <point xsi:type="esdl:Point" lat="52.161709" lon="4.487871"/>
            <point xsi:type="esdl:Point" lat="52.161659" lon="4.487862"/>
            <point xsi:type="esdl:Point" lat="52.161656" lon="4.48776"/>
            <point xsi:type="esdl:Point" lat="52.161657" lon="4.48772"/>
            <point xsi:type="esdl:Point" lat="52.161658" lon="4.487648"/>
            <point xsi:type="esdl:Point" lat="52.16162" lon="4.487606"/>
            <point xsi:type="esdl:Point" lat="52.161603" lon="4.487606"/>
            <point xsi:type="esdl:Point" lat="52.161604" lon="4.487634"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K04-in" name="InPort" connectedTo="S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K04-uit" name="OutPort" connectedTo="S04-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K05" name="Ringkabel 5" capacity="6928203.230275509" length="241.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.161604" lon="4.487634"/>
            <point xsi:type="esdl:Point" lat="52.161603" lon="4.487606"/>
            <point xsi:type="esdl:Point" lat="52.16162" lon="4.487606"/>
            <point xsi:type="esdl:Point" lat="52.161658" lon="4.487648"/>
            <point xsi:type="esdl:Point" lat="52.161657" lon="4.48772"/>
            <point xsi:type="esdl:Point" lat="52.161656" lon="4.48776"/>
            <point xsi:type="esdl:Point" lat="52.161659" lon="4.487862"/>
            <point xsi:type="esdl:Point" lat="52.161709" lon="4.487871"/>
            <point xsi:type="esdl:Point" lat="52.16183" lon="4.487893"/>
            <point xsi:type="esdl:Point" lat="52.161888" lon="4.487908"/>
            <point xsi:type="esdl:Point" lat="52.16191" lon="4.487908"/>
            <point xsi:type="esdl:Point" lat="52.161951" lon="4.487933"/>
            <point xsi:type="esdl:Point" lat="52.161929" lon="4.488284"/>
            <point xsi:type="esdl:Point" lat="52.161897" lon="4.488786"/>
            <point xsi:type="esdl:Point" lat="52.161877" lon="4.489088"/>
            <point xsi:type="esdl:Point" lat="52.161848" lon="4.489532"/>
            <point xsi:type="esdl:Point" lat="52.161854" lon="4.489562"/>
            <point xsi:type="esdl:Point" lat="52.161865" lon="4.489565"/>
            <point xsi:type="esdl:Point" lat="52.162103" lon="4.489546"/>
            <point xsi:type="esdl:Point" lat="52.162172" lon="4.489516"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K05-in" name="InPort" connectedTo="S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K05-uit" name="OutPort" connectedTo="S05-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K06" name="Ringkabel 6" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.162172" lon="4.489516"/>
            <point xsi:type="esdl:Point" lat="52.162154" lon="4.489539"/>
            <point xsi:type="esdl:Point" lat="52.162172" lon="4.489524"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K06-in" name="InPort" connectedTo="S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K06-uit" name="OutPort" connectedTo="S06-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K07" name="Ringkabel 7" capacity="6928203.230275509" length="195.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.162172" lon="4.489524"/>
            <point xsi:type="esdl:Point" lat="52.162111" lon="4.489541"/>
            <point xsi:type="esdl:Point" lat="52.161865" lon="4.489565"/>
            <point xsi:type="esdl:Point" lat="52.161854" lon="4.489562"/>
            <point xsi:type="esdl:Point" lat="52.161844" lon="4.489592"/>
            <point xsi:type="esdl:Point" lat="52.161418" lon="4.489526"/>
            <point xsi:type="esdl:Point" lat="52.161377" lon="4.48945"/>
            <point xsi:type="esdl:Point" lat="52.161339" lon="4.489391"/>
            <point xsi:type="esdl:Point" lat="52.161332" lon="4.489366"/>
            <point xsi:type="esdl:Point" lat="52.161302" lon="4.489376"/>
            <point xsi:type="esdl:Point" lat="52.161304" lon="4.489358"/>
            <point xsi:type="esdl:Point" lat="52.161297" lon="4.489339"/>
            <point xsi:type="esdl:Point" lat="52.161263" lon="4.489265"/>
            <point xsi:type="esdl:Point" lat="52.161132" lon="4.488942"/>
            <point xsi:type="esdl:Point" lat="52.161118" lon="4.48891"/>
            <point xsi:type="esdl:Point" lat="52.161107" lon="4.48889"/>
            <point xsi:type="esdl:Point" lat="52.161071" lon="4.488751"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K07-in" name="InPort" connectedTo="S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K07-uit" name="OutPort" connectedTo="S07-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K08" name="Ringkabel 8" capacity="6928203.230275509" length="620.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.161071" lon="4.488751"/>
            <point xsi:type="esdl:Point" lat="52.161107" lon="4.48889"/>
            <point xsi:type="esdl:Point" lat="52.161118" lon="4.48891"/>
            <point xsi:type="esdl:Point" lat="52.161132" lon="4.488942"/>
            <point xsi:type="esdl:Point" lat="52.161263" lon="4.489265"/>
            <point xsi:type="esdl:Point" lat="52.161297" lon="4.489339"/>
            <point xsi:type="esdl:Point" lat="52.161304" lon="4.489358"/>
            <point xsi:type="esdl:Point" lat="52.161302" lon="4.489376"/>
            <point xsi:type="esdl:Point" lat="52.161332" lon="4.489366"/>
            <point xsi:type="esdl:Point" lat="52.161403" lon="4.489456"/>
            <point xsi:type="esdl:Point" lat="52.161403" lon="4.489488"/>
            <point xsi:type="esdl:Point" lat="52.161416" lon="4.489537"/>
            <point xsi:type="esdl:Point" lat="52.161798" lon="4.489594"/>
            <point xsi:type="esdl:Point" lat="52.161814" lon="4.489597"/>
            <point xsi:type="esdl:Point" lat="52.161804" lon="4.489766"/>
            <point xsi:type="esdl:Point" lat="52.161795" lon="4.489919"/>
            <point xsi:type="esdl:Point" lat="52.161791" lon="4.490084"/>
            <point xsi:type="esdl:Point" lat="52.161789" lon="4.49013"/>
            <point xsi:type="esdl:Point" lat="52.161802" lon="4.490129"/>
            <point xsi:type="esdl:Point" lat="52.161862" lon="4.490119"/>
            <point xsi:type="esdl:Point" lat="52.161902" lon="4.490121"/>
            <point xsi:type="esdl:Point" lat="52.161991" lon="4.490106"/>
            <point xsi:type="esdl:Point" lat="52.162078" lon="4.490101"/>
            <point xsi:type="esdl:Point" lat="52.162122" lon="4.490109"/>
            <point xsi:type="esdl:Point" lat="52.162306" lon="4.490076"/>
            <point xsi:type="esdl:Point" lat="52.162352" lon="4.490068"/>
            <point xsi:type="esdl:Point" lat="52.162353" lon="4.490112"/>
            <point xsi:type="esdl:Point" lat="52.162358" lon="4.490355"/>
            <point xsi:type="esdl:Point" lat="52.162355" lon="4.490386"/>
            <point xsi:type="esdl:Point" lat="52.162352" lon="4.490425"/>
            <point xsi:type="esdl:Point" lat="52.162334" lon="4.490635"/>
            <point xsi:type="esdl:Point" lat="52.162327" lon="4.490723"/>
            <point xsi:type="esdl:Point" lat="52.162325" lon="4.490751"/>
            <point xsi:type="esdl:Point" lat="52.162314" lon="4.490871"/>
            <point xsi:type="esdl:Point" lat="52.162307" lon="4.490959"/>
            <point xsi:type="esdl:Point" lat="52.162304" lon="4.490997"/>
            <point xsi:type="esdl:Point" lat="52.1623" lon="4.491059"/>
            <point xsi:type="esdl:Point" lat="52.162297" lon="4.49109"/>
            <point xsi:type="esdl:Point" lat="52.162282" lon="4.491224"/>
            <point xsi:type="esdl:Point" lat="52.162262" lon="4.491453"/>
            <point xsi:type="esdl:Point" lat="52.162258" lon="4.491505"/>
            <point xsi:type="esdl:Point" lat="52.162231" lon="4.491836"/>
            <point xsi:type="esdl:Point" lat="52.162216" lon="4.492026"/>
            <point xsi:type="esdl:Point" lat="52.162192" lon="4.492324"/>
            <point xsi:type="esdl:Point" lat="52.162188" lon="4.492382"/>
            <point xsi:type="esdl:Point" lat="52.162171" lon="4.492582"/>
            <point xsi:type="esdl:Point" lat="52.16216" lon="4.492719"/>
            <point xsi:type="esdl:Point" lat="52.162162" lon="4.492744"/>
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
            <point xsi:type="esdl:Point" lat="52.162643" lon="4.491131"/>
            <point xsi:type="esdl:Point" lat="52.16265" lon="4.491095"/>
            <point xsi:type="esdl:Point" lat="52.162656" lon="4.491024"/>
            <point xsi:type="esdl:Point" lat="52.162615" lon="4.490958"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K08-in" name="InPort" connectedTo="S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K08-uit" name="OutPort" connectedTo="S08-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K09" name="Ringkabel 9 (netopening)" capacity="6928203.230275509" length="1219.0" state="DISABLED">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.162615" lon="4.490958"/>
            <point xsi:type="esdl:Point" lat="52.162656" lon="4.491024"/>
            <point xsi:type="esdl:Point" lat="52.16265" lon="4.491095"/>
            <point xsi:type="esdl:Point" lat="52.162643" lon="4.491131"/>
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
            <point xsi:type="esdl:Point" lat="52.161126" lon="4.490706"/>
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
            <point xsi:type="esdl:Point" lat="52.16054" lon="4.491277"/>
            <point xsi:type="esdl:Point" lat="52.160482" lon="4.491277"/>
            <point xsi:type="esdl:Point" lat="52.160424" lon="4.491278"/>
            <point xsi:type="esdl:Point" lat="52.160388" lon="4.491278"/>
            <point xsi:type="esdl:Point" lat="52.160343" lon="4.491278"/>
            <point xsi:type="esdl:Point" lat="52.160261" lon="4.491306"/>
            <point xsi:type="esdl:Point" lat="52.160261" lon="4.491334"/>
            <point xsi:type="esdl:Point" lat="52.160259" lon="4.491408"/>
            <point xsi:type="esdl:Point" lat="52.160247" lon="4.491608"/>
            <point xsi:type="esdl:Point" lat="52.160238" lon="4.491609"/>
            <point xsi:type="esdl:Point" lat="52.160152" lon="4.491616"/>
            <point xsi:type="esdl:Point" lat="52.160138" lon="4.491593"/>
            <point xsi:type="esdl:Point" lat="52.160086" lon="4.491578"/>
            <point xsi:type="esdl:Point" lat="52.160058" lon="4.49157"/>
            <point xsi:type="esdl:Point" lat="52.160047" lon="4.491567"/>
            <point xsi:type="esdl:Point" lat="52.160019" lon="4.491558"/>
            <point xsi:type="esdl:Point" lat="52.159994" lon="4.491551"/>
            <point xsi:type="esdl:Point" lat="52.159981" lon="4.491547"/>
            <point xsi:type="esdl:Point" lat="52.15996" lon="4.49154"/>
            <point xsi:type="esdl:Point" lat="52.159938" lon="4.491532"/>
            <point xsi:type="esdl:Point" lat="52.159895" lon="4.491518"/>
            <point xsi:type="esdl:Point" lat="52.159859" lon="4.491505"/>
            <point xsi:type="esdl:Point" lat="52.159818" lon="4.491489"/>
            <point xsi:type="esdl:Point" lat="52.159805" lon="4.491484"/>
            <point xsi:type="esdl:Point" lat="52.159782" lon="4.491475"/>
            <point xsi:type="esdl:Point" lat="52.159725" lon="4.491453"/>
            <point xsi:type="esdl:Point" lat="52.159686" lon="4.491438"/>
            <point xsi:type="esdl:Point" lat="52.159672" lon="4.491432"/>
            <point xsi:type="esdl:Point" lat="52.159662" lon="4.491436"/>
            <point xsi:type="esdl:Point" lat="52.159533" lon="4.491357"/>
            <point xsi:type="esdl:Point" lat="52.158974" lon="4.491048"/>
            <point xsi:type="esdl:Point" lat="52.158918" lon="4.491043"/>
            <point xsi:type="esdl:Point" lat="52.1589" lon="4.491002"/>
            <point xsi:type="esdl:Point" lat="52.158887" lon="4.490978"/>
            <point xsi:type="esdl:Point" lat="52.158753" lon="4.490713"/>
            <point xsi:type="esdl:Point" lat="52.158673" lon="4.490786"/>
            <point xsi:type="esdl:Point" lat="52.158736" lon="4.490715"/>
            <point xsi:type="esdl:Point" lat="52.158763" lon="4.490684"/>
            <point xsi:type="esdl:Point" lat="52.158753" lon="4.490645"/>
            <point xsi:type="esdl:Point" lat="52.158651" lon="4.490434"/>
            <point xsi:type="esdl:Point" lat="52.158621" lon="4.490373"/>
            <point xsi:type="esdl:Point" lat="52.158608" lon="4.490346"/>
            <point xsi:type="esdl:Point" lat="52.158551" lon="4.490226"/>
            <point xsi:type="esdl:Point" lat="52.158506" lon="4.49013"/>
            <point xsi:type="esdl:Point" lat="52.158529" lon="4.490103"/>
            <point xsi:type="esdl:Point" lat="52.158513" lon="4.490023"/>
            <point xsi:type="esdl:Point" lat="52.158525" lon="4.490007"/>
            <point xsi:type="esdl:Point" lat="52.158514" lon="4.489984"/>
            <point xsi:type="esdl:Point" lat="52.158471" lon="4.4899"/>
            <point xsi:type="esdl:Point" lat="52.158482" lon="4.489881"/>
            <point xsi:type="esdl:Point" lat="52.158585" lon="4.489746"/>
            <point xsi:type="esdl:Point" lat="52.158711" lon="4.489598"/>
            <point xsi:type="esdl:Point" lat="52.158731" lon="4.489575"/>
            <point xsi:type="esdl:Point" lat="52.158814" lon="4.489479"/>
            <point xsi:type="esdl:Point" lat="52.158905" lon="4.489373"/>
            <point xsi:type="esdl:Point" lat="52.158913" lon="4.489362"/>
            <point xsi:type="esdl:Point" lat="52.158975" lon="4.489276"/>
            <point xsi:type="esdl:Point" lat="52.15899" lon="4.489257"/>
            <point xsi:type="esdl:Point" lat="52.159012" lon="4.489225"/>
            <point xsi:type="esdl:Point" lat="52.158982" lon="4.489148"/>
            <point xsi:type="esdl:Point" lat="52.158966" lon="4.489105"/>
            <point xsi:type="esdl:Point" lat="52.158928" lon="4.489007"/>
            <point xsi:type="esdl:Point" lat="52.158874" lon="4.488865"/>
            <point xsi:type="esdl:Point" lat="52.158821" lon="4.488714"/>
            <point xsi:type="esdl:Point" lat="52.158793" lon="4.488629"/>
            <point xsi:type="esdl:Point" lat="52.158749" lon="4.488555"/>
            <point xsi:type="esdl:Point" lat="52.158731" lon="4.48851"/>
            <point xsi:type="esdl:Point" lat="52.158534" lon="4.487988"/>
            <point xsi:type="esdl:Point" lat="52.158486" lon="4.487859"/>
            <point xsi:type="esdl:Point" lat="52.158476" lon="4.487832"/>
            <point xsi:type="esdl:Point" lat="52.158476" lon="4.487805"/>
            <point xsi:type="esdl:Point" lat="52.158475" lon="4.487753"/>
            <point xsi:type="esdl:Point" lat="52.158456" lon="4.487692"/>
            <point xsi:type="esdl:Point" lat="52.158425" lon="4.487598"/>
            <point xsi:type="esdl:Point" lat="52.158389" lon="4.487487"/>
            <point xsi:type="esdl:Point" lat="52.158348" lon="4.487363"/>
            <point xsi:type="esdl:Point" lat="52.158368" lon="4.487433"/>
            <point xsi:type="esdl:Point" lat="52.158394" lon="4.487512"/>
            <point xsi:type="esdl:Point" lat="52.158419" lon="4.487587"/>
            <point xsi:type="esdl:Point" lat="52.158446" lon="4.487671"/>
            <point xsi:type="esdl:Point" lat="52.158463" lon="4.487721"/>
            <point xsi:type="esdl:Point" lat="52.158479" lon="4.487775"/>
            <point xsi:type="esdl:Point" lat="52.158498" lon="4.487763"/>
            <point xsi:type="esdl:Point" lat="52.158528" lon="4.487745"/>
            <point xsi:type="esdl:Point" lat="52.158622" lon="4.487688"/>
            <point xsi:type="esdl:Point" lat="52.158656" lon="4.487668"/>
            <point xsi:type="esdl:Point" lat="52.158666" lon="4.487662"/>
            <point xsi:type="esdl:Point" lat="52.158722" lon="4.487624"/>
            <point xsi:type="esdl:Point" lat="52.158821" lon="4.48756"/>
            <point xsi:type="esdl:Point" lat="52.15896" lon="4.487479"/>
            <point xsi:type="esdl:Point" lat="52.15907" lon="4.487409"/>
            <point xsi:type="esdl:Point" lat="52.159159" lon="4.487353"/>
            <point xsi:type="esdl:Point" lat="52.159265" lon="4.487286"/>
            <point xsi:type="esdl:Point" lat="52.159414" lon="4.487178"/>
            <point xsi:type="esdl:Point" lat="52.159432" lon="4.487165"/>
            <point xsi:type="esdl:Point" lat="52.159428" lon="4.487124"/>
            <point xsi:type="esdl:Point" lat="52.159416" lon="4.486965"/>
            <point xsi:type="esdl:Point" lat="52.159407" lon="4.486786"/>
            <point xsi:type="esdl:Point" lat="52.159404" lon="4.486706"/>
            <point xsi:type="esdl:Point" lat="52.1594" lon="4.486598"/>
            <point xsi:type="esdl:Point" lat="52.159397" lon="4.486517"/>
            <point xsi:type="esdl:Point" lat="52.159391" lon="4.486331"/>
            <point xsi:type="esdl:Point" lat="52.159384" lon="4.486149"/>
            <point xsi:type="esdl:Point" lat="52.159375" lon="4.485942"/>
            <point xsi:type="esdl:Point" lat="52.159371" lon="4.485848"/>
            <point xsi:type="esdl:Point" lat="52.159364" lon="4.485656"/>
            <point xsi:type="esdl:Point" lat="52.159355" lon="4.485445"/>
            <point xsi:type="esdl:Point" lat="52.159354" lon="4.485416"/>
            <point xsi:type="esdl:Point" lat="52.159413" lon="4.485411"/>
            <point xsi:type="esdl:Point" lat="52.159438" lon="4.485418"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K09-in" name="InPort" connectedTo="S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K09-uit" name="OutPort" connectedTo="S09-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K10" name="Ringkabel 10" capacity="6928203.230275509" length="425.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.159438" lon="4.485418"/>
            <point xsi:type="esdl:Point" lat="52.159419" lon="4.485411"/>
            <point xsi:type="esdl:Point" lat="52.159354" lon="4.485416"/>
            <point xsi:type="esdl:Point" lat="52.159355" lon="4.485445"/>
            <point xsi:type="esdl:Point" lat="52.159364" lon="4.485656"/>
            <point xsi:type="esdl:Point" lat="52.159371" lon="4.485848"/>
            <point xsi:type="esdl:Point" lat="52.159375" lon="4.485942"/>
            <point xsi:type="esdl:Point" lat="52.159286" lon="4.485971"/>
            <point xsi:type="esdl:Point" lat="52.159186" lon="4.486002"/>
            <point xsi:type="esdl:Point" lat="52.159141" lon="4.486019"/>
            <point xsi:type="esdl:Point" lat="52.159057" lon="4.486051"/>
            <point xsi:type="esdl:Point" lat="52.158967" lon="4.486088"/>
            <point xsi:type="esdl:Point" lat="52.158927" lon="4.486103"/>
            <point xsi:type="esdl:Point" lat="52.158826" lon="4.486143"/>
            <point xsi:type="esdl:Point" lat="52.158593" lon="4.486235"/>
            <point xsi:type="esdl:Point" lat="52.158499" lon="4.486272"/>
            <point xsi:type="esdl:Point" lat="52.158479" lon="4.486281"/>
            <point xsi:type="esdl:Point" lat="52.158282" lon="4.486358"/>
            <point xsi:type="esdl:Point" lat="52.158259" lon="4.486367"/>
            <point xsi:type="esdl:Point" lat="52.158234" lon="4.486378"/>
            <point xsi:type="esdl:Point" lat="52.158188" lon="4.486399"/>
            <point xsi:type="esdl:Point" lat="52.158186" lon="4.486419"/>
            <point xsi:type="esdl:Point" lat="52.158174" lon="4.486373"/>
            <point xsi:type="esdl:Point" lat="52.158174" lon="4.486348"/>
            <point xsi:type="esdl:Point" lat="52.158169" lon="4.486319"/>
            <point xsi:type="esdl:Point" lat="52.158118" lon="4.486312"/>
            <point xsi:type="esdl:Point" lat="52.158121" lon="4.485655"/>
            <point xsi:type="esdl:Point" lat="52.158119" lon="4.485627"/>
            <point xsi:type="esdl:Point" lat="52.158168" lon="4.485622"/>
            <point xsi:type="esdl:Point" lat="52.15814" lon="4.485527"/>
            <point xsi:type="esdl:Point" lat="52.158126" lon="4.485469"/>
            <point xsi:type="esdl:Point" lat="52.158118" lon="4.485435"/>
            <point xsi:type="esdl:Point" lat="52.158072" lon="4.485252"/>
            <point xsi:type="esdl:Point" lat="52.158061" lon="4.485208"/>
            <point xsi:type="esdl:Point" lat="52.158056" lon="4.485171"/>
            <point xsi:type="esdl:Point" lat="52.158026" lon="4.485165"/>
            <point xsi:type="esdl:Point" lat="52.158001" lon="4.485082"/>
            <point xsi:type="esdl:Point" lat="52.157991" lon="4.485014"/>
            <point xsi:type="esdl:Point" lat="52.15796" lon="4.484817"/>
            <point xsi:type="esdl:Point" lat="52.157948" lon="4.484732"/>
            <point xsi:type="esdl:Point" lat="52.157943" lon="4.484703"/>
            <point xsi:type="esdl:Point" lat="52.157932" lon="4.484655"/>
            <point xsi:type="esdl:Point" lat="52.157922" lon="4.484572"/>
            <point xsi:type="esdl:Point" lat="52.157916" lon="4.484531"/>
            <point xsi:type="esdl:Point" lat="52.157907" lon="4.484466"/>
            <point xsi:type="esdl:Point" lat="52.1579" lon="4.484418"/>
            <point xsi:type="esdl:Point" lat="52.157893" lon="4.484373"/>
            <point xsi:type="esdl:Point" lat="52.157873" lon="4.484241"/>
            <point xsi:type="esdl:Point" lat="52.157863" lon="4.484164"/>
            <point xsi:type="esdl:Point" lat="52.157856" lon="4.484127"/>
            <point xsi:type="esdl:Point" lat="52.157852" lon="4.484098"/>
            <point xsi:type="esdl:Point" lat="52.157848" lon="4.484075"/>
            <point xsi:type="esdl:Point" lat="52.157919" lon="4.484049"/>
            <point xsi:type="esdl:Point" lat="52.158049" lon="4.484001"/>
            <point xsi:type="esdl:Point" lat="52.158268" lon="4.483928"/>
            <point xsi:type="esdl:Point" lat="52.158359" lon="4.483898"/>
            <point xsi:type="esdl:Point" lat="52.158374" lon="4.483929"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K10-in" name="InPort" connectedTo="S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K10-uit" name="OutPort" connectedTo="S10-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K11" name="Ringkabel 11" capacity="6928203.230275509" length="1196.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.158374" lon="4.483929"/>
            <point xsi:type="esdl:Point" lat="52.15836" lon="4.483909"/>
            <point xsi:type="esdl:Point" lat="52.158268" lon="4.483928"/>
            <point xsi:type="esdl:Point" lat="52.158049" lon="4.484001"/>
            <point xsi:type="esdl:Point" lat="52.157919" lon="4.484049"/>
            <point xsi:type="esdl:Point" lat="52.157848" lon="4.484075"/>
            <point xsi:type="esdl:Point" lat="52.157852" lon="4.484098"/>
            <point xsi:type="esdl:Point" lat="52.157856" lon="4.484127"/>
            <point xsi:type="esdl:Point" lat="52.157863" lon="4.484164"/>
            <point xsi:type="esdl:Point" lat="52.157873" lon="4.484241"/>
            <point xsi:type="esdl:Point" lat="52.157893" lon="4.484373"/>
            <point xsi:type="esdl:Point" lat="52.1579" lon="4.484418"/>
            <point xsi:type="esdl:Point" lat="52.157907" lon="4.484466"/>
            <point xsi:type="esdl:Point" lat="52.157916" lon="4.484531"/>
            <point xsi:type="esdl:Point" lat="52.157922" lon="4.484572"/>
            <point xsi:type="esdl:Point" lat="52.157934" lon="4.484646"/>
            <point xsi:type="esdl:Point" lat="52.157939" lon="4.484697"/>
            <point xsi:type="esdl:Point" lat="52.157948" lon="4.484732"/>
            <point xsi:type="esdl:Point" lat="52.15796" lon="4.484817"/>
            <point xsi:type="esdl:Point" lat="52.157991" lon="4.485014"/>
            <point xsi:type="esdl:Point" lat="52.158001" lon="4.485082"/>
            <point xsi:type="esdl:Point" lat="52.158018" lon="4.485168"/>
            <point xsi:type="esdl:Point" lat="52.158054" lon="4.485159"/>
            <point xsi:type="esdl:Point" lat="52.158116" lon="4.48513"/>
            <point xsi:type="esdl:Point" lat="52.158289" lon="4.485066"/>
            <point xsi:type="esdl:Point" lat="52.158325" lon="4.485052"/>
            <point xsi:type="esdl:Point" lat="52.15846" lon="4.484999"/>
            <point xsi:type="esdl:Point" lat="52.158614" lon="4.484937"/>
            <point xsi:type="esdl:Point" lat="52.158918" lon="4.484805"/>
            <point xsi:type="esdl:Point" lat="52.159142" lon="4.484713"/>
            <point xsi:type="esdl:Point" lat="52.159194" lon="4.484697"/>
            <point xsi:type="esdl:Point" lat="52.159263" lon="4.484669"/>
            <point xsi:type="esdl:Point" lat="52.159368" lon="4.484649"/>
            <point xsi:type="esdl:Point" lat="52.159388" lon="4.484629"/>
            <point xsi:type="esdl:Point" lat="52.159367" lon="4.484346"/>
            <point xsi:type="esdl:Point" lat="52.159345" lon="4.484135"/>
            <point xsi:type="esdl:Point" lat="52.159337" lon="4.484065"/>
            <point xsi:type="esdl:Point" lat="52.15933" lon="4.483996"/>
            <point xsi:type="esdl:Point" lat="52.159322" lon="4.483926"/>
            <point xsi:type="esdl:Point" lat="52.159314" lon="4.483856"/>
            <point xsi:type="esdl:Point" lat="52.159307" lon="4.483786"/>
            <point xsi:type="esdl:Point" lat="52.159301" lon="4.483677"/>
            <point xsi:type="esdl:Point" lat="52.159266" lon="4.48339"/>
            <point xsi:type="esdl:Point" lat="52.159263" lon="4.483365"/>
            <point xsi:type="esdl:Point" lat="52.159258" lon="4.483319"/>
            <point xsi:type="esdl:Point" lat="52.159241" lon="4.483152"/>
            <point xsi:type="esdl:Point" lat="52.159231" lon="4.483061"/>
            <point xsi:type="esdl:Point" lat="52.159219" lon="4.482944"/>
            <point xsi:type="esdl:Point" lat="52.159206" lon="4.482819"/>
            <point xsi:type="esdl:Point" lat="52.159198" lon="4.482746"/>
            <point xsi:type="esdl:Point" lat="52.159193" lon="4.482693"/>
            <point xsi:type="esdl:Point" lat="52.159176" lon="4.482518"/>
            <point xsi:type="esdl:Point" lat="52.159168" lon="4.482445"/>
            <point xsi:type="esdl:Point" lat="52.159166" lon="4.48242"/>
            <point xsi:type="esdl:Point" lat="52.159158" lon="4.482345"/>
            <point xsi:type="esdl:Point" lat="52.159175" lon="4.482317"/>
            <point xsi:type="esdl:Point" lat="52.159366" lon="4.482272"/>
            <point xsi:type="esdl:Point" lat="52.159436" lon="4.482255"/>
            <point xsi:type="esdl:Point" lat="52.159518" lon="4.482235"/>
            <point xsi:type="esdl:Point" lat="52.159663" lon="4.482197"/>
            <point xsi:type="esdl:Point" lat="52.159807" lon="4.482161"/>
            <point xsi:type="esdl:Point" lat="52.159852" lon="4.482156"/>
            <point xsi:type="esdl:Point" lat="52.160026" lon="4.482078"/>
            <point xsi:type="esdl:Point" lat="52.160042" lon="4.482082"/>
            <point xsi:type="esdl:Point" lat="52.160035" lon="4.48201"/>
            <point xsi:type="esdl:Point" lat="52.160036" lon="4.481893"/>
            <point xsi:type="esdl:Point" lat="52.160039" lon="4.481873"/>
            <point xsi:type="esdl:Point" lat="52.160042" lon="4.481853"/>
            <point xsi:type="esdl:Point" lat="52.160045" lon="4.481833"/>
            <point xsi:type="esdl:Point" lat="52.160048" lon="4.481813"/>
            <point xsi:type="esdl:Point" lat="52.160052" lon="4.481793"/>
            <point xsi:type="esdl:Point" lat="52.160068" lon="4.481701"/>
            <point xsi:type="esdl:Point" lat="52.160073" lon="4.481675"/>
            <point xsi:type="esdl:Point" lat="52.160076" lon="4.481655"/>
            <point xsi:type="esdl:Point" lat="52.160079" lon="4.481635"/>
            <point xsi:type="esdl:Point" lat="52.160081" lon="4.481614"/>
            <point xsi:type="esdl:Point" lat="52.160084" lon="4.481587"/>
            <point xsi:type="esdl:Point" lat="52.160086" lon="4.48156"/>
            <point xsi:type="esdl:Point" lat="52.160087" lon="4.481533"/>
            <point xsi:type="esdl:Point" lat="52.160087" lon="4.481513"/>
            <point xsi:type="esdl:Point" lat="52.160088" lon="4.481492"/>
            <point xsi:type="esdl:Point" lat="52.160087" lon="4.481471"/>
            <point xsi:type="esdl:Point" lat="52.16009" lon="4.481451"/>
            <point xsi:type="esdl:Point" lat="52.160098" lon="4.481559"/>
            <point xsi:type="esdl:Point" lat="52.160123" lon="4.481841"/>
            <point xsi:type="esdl:Point" lat="52.160127" lon="4.481902"/>
            <point xsi:type="esdl:Point" lat="52.160128" lon="4.481929"/>
            <point xsi:type="esdl:Point" lat="52.160131" lon="4.481963"/>
            <point xsi:type="esdl:Point" lat="52.160139" lon="4.482059"/>
            <point xsi:type="esdl:Point" lat="52.160144" lon="4.482119"/>
            <point xsi:type="esdl:Point" lat="52.160146" lon="4.482148"/>
            <point xsi:type="esdl:Point" lat="52.160158" lon="4.482286"/>
            <point xsi:type="esdl:Point" lat="52.160483" lon="4.482281"/>
            <point xsi:type="esdl:Point" lat="52.160526" lon="4.482267"/>
            <point xsi:type="esdl:Point" lat="52.160561" lon="4.482251"/>
            <point xsi:type="esdl:Point" lat="52.160581" lon="4.482231"/>
            <point xsi:type="esdl:Point" lat="52.160688" lon="4.482202"/>
            <point xsi:type="esdl:Point" lat="52.160769" lon="4.482193"/>
            <point xsi:type="esdl:Point" lat="52.160795" lon="4.482192"/>
            <point xsi:type="esdl:Point" lat="52.160814" lon="4.482245"/>
            <point xsi:type="esdl:Point" lat="52.160828" lon="4.482377"/>
            <point xsi:type="esdl:Point" lat="52.160847" lon="4.482664"/>
            <point xsi:type="esdl:Point" lat="52.160858" lon="4.482828"/>
            <point xsi:type="esdl:Point" lat="52.160868" lon="4.483021"/>
            <point xsi:type="esdl:Point" lat="52.160879" lon="4.483056"/>
            <point xsi:type="esdl:Point" lat="52.160883" lon="4.483207"/>
            <point xsi:type="esdl:Point" lat="52.160732" lon="4.483254"/>
            <point xsi:type="esdl:Point" lat="52.160576" lon="4.483286"/>
            <point xsi:type="esdl:Point" lat="52.160634" lon="4.483271"/>
            <point xsi:type="esdl:Point" lat="52.160698" lon="4.483255"/>
            <point xsi:type="esdl:Point" lat="52.160709" lon="4.483252"/>
            <point xsi:type="esdl:Point" lat="52.16079" lon="4.483232"/>
            <point xsi:type="esdl:Point" lat="52.160908" lon="4.483203"/>
            <point xsi:type="esdl:Point" lat="52.160927" lon="4.483203"/>
            <point xsi:type="esdl:Point" lat="52.161022" lon="4.483203"/>
            <point xsi:type="esdl:Point" lat="52.161265" lon="4.483203"/>
            <point xsi:type="esdl:Point" lat="52.161346" lon="4.483203"/>
            <point xsi:type="esdl:Point" lat="52.161396" lon="4.483203"/>
            <point xsi:type="esdl:Point" lat="52.161395" lon="4.483357"/>
            <point xsi:type="esdl:Point" lat="52.161395" lon="4.483398"/>
            <point xsi:type="esdl:Point" lat="52.161392" lon="4.483547"/>
            <point xsi:type="esdl:Point" lat="52.161387" lon="4.483729"/>
            <point xsi:type="esdl:Point" lat="52.161389" lon="4.483609"/>
            <point xsi:type="esdl:Point" lat="52.161331" lon="4.483606"/>
            <point xsi:type="esdl:Point" lat="52.161307" lon="4.483607"/>
            <point xsi:type="esdl:Point" lat="52.160899" lon="4.483628"/>
            <point xsi:type="esdl:Point" lat="52.160875" lon="4.483634"/>
            <point xsi:type="esdl:Point" lat="52.160875" lon="4.483682"/>
            <point xsi:type="esdl:Point" lat="52.160875" lon="4.483704"/>
            <point xsi:type="esdl:Point" lat="52.160876" lon="4.483782"/>
            <point xsi:type="esdl:Point" lat="52.160877" lon="4.483928"/>
            <point xsi:type="esdl:Point" lat="52.160877" lon="4.484045"/>
            <point xsi:type="esdl:Point" lat="52.160876" lon="4.484081"/>
            <point xsi:type="esdl:Point" lat="52.160871" lon="4.484201"/>
            <point xsi:type="esdl:Point" lat="52.160869" lon="4.484304"/>
            <point xsi:type="esdl:Point" lat="52.160869" lon="4.484341"/>
            <point xsi:type="esdl:Point" lat="52.160867" lon="4.484435"/>
            <point xsi:type="esdl:Point" lat="52.160863" lon="4.484462"/>
            <point xsi:type="esdl:Point" lat="52.160855" lon="4.484659"/>
            <point xsi:type="esdl:Point" lat="52.16085" lon="4.484812"/>
            <point xsi:type="esdl:Point" lat="52.160844" lon="4.484908"/>
            <point xsi:type="esdl:Point" lat="52.160842" lon="4.484954"/>
            <point xsi:type="esdl:Point" lat="52.160852" lon="4.484957"/>
            <point xsi:type="esdl:Point" lat="52.160883" lon="4.484965"/>
            <point xsi:type="esdl:Point" lat="52.160896" lon="4.484969"/>
            <point xsi:type="esdl:Point" lat="52.160888" lon="4.48504"/>
            <point xsi:type="esdl:Point" lat="52.160875" lon="4.485144"/>
            <point xsi:type="esdl:Point" lat="52.160858" lon="4.485337"/>
            <point xsi:type="esdl:Point" lat="52.160855" lon="4.485374"/>
            <point xsi:type="esdl:Point" lat="52.160835" lon="4.485363"/>
            <point xsi:type="esdl:Point" lat="52.160748" lon="4.485311"/>
            <point xsi:type="esdl:Point" lat="52.160733" lon="4.485396"/>
            <point xsi:type="esdl:Point" lat="52.160722" lon="4.485459"/>
            <point xsi:type="esdl:Point" lat="52.160711" lon="4.485453"/>
            <point xsi:type="esdl:Point" lat="52.160647" lon="4.485417"/>
            <point xsi:type="esdl:Point" lat="52.160637" lon="4.485411"/>
            <point xsi:type="esdl:Point" lat="52.160631" lon="4.485438"/>
            <point xsi:type="esdl:Point" lat="52.160628" lon="4.485453"/>
            <point xsi:type="esdl:Point" lat="52.160615" lon="4.485476"/>
            <point xsi:type="esdl:Point" lat="52.160611" lon="4.485497"/>
            <point xsi:type="esdl:Point" lat="52.160605" lon="4.485534"/>
            <point xsi:type="esdl:Point" lat="52.160592" lon="4.485609"/>
            <point xsi:type="esdl:Point" lat="52.160572" lon="4.485723"/>
            <point xsi:type="esdl:Point" lat="52.160566" lon="4.485747"/>
            <point xsi:type="esdl:Point" lat="52.160555" lon="4.485801"/>
            <point xsi:type="esdl:Point" lat="52.160538" lon="4.48585"/>
            <point xsi:type="esdl:Point" lat="52.160527" lon="4.485865"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K11-in" name="InPort" connectedTo="S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K11-uit" name="OutPort" connectedTo="S11-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K12" name="Ringkabel 12" capacity="6928203.230275509" length="176.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.160527" lon="4.485865"/>
            <point xsi:type="esdl:Point" lat="52.160521" lon="4.485976"/>
            <point xsi:type="esdl:Point" lat="52.160515" lon="4.486016"/>
            <point xsi:type="esdl:Point" lat="52.160494" lon="4.486148"/>
            <point xsi:type="esdl:Point" lat="52.160473" lon="4.486274"/>
            <point xsi:type="esdl:Point" lat="52.160473" lon="4.486297"/>
            <point xsi:type="esdl:Point" lat="52.160464" lon="4.486347"/>
            <point xsi:type="esdl:Point" lat="52.160462" lon="4.486363"/>
            <point xsi:type="esdl:Point" lat="52.160457" lon="4.486377"/>
            <point xsi:type="esdl:Point" lat="52.160453" lon="4.486402"/>
            <point xsi:type="esdl:Point" lat="52.160452" lon="4.48642"/>
            <point xsi:type="esdl:Point" lat="52.160446" lon="4.486466"/>
            <point xsi:type="esdl:Point" lat="52.160439" lon="4.486505"/>
            <point xsi:type="esdl:Point" lat="52.160433" lon="4.486554"/>
            <point xsi:type="esdl:Point" lat="52.160434" lon="4.486578"/>
            <point xsi:type="esdl:Point" lat="52.16043" lon="4.486626"/>
            <point xsi:type="esdl:Point" lat="52.160423" lon="4.486703"/>
            <point xsi:type="esdl:Point" lat="52.160421" lon="4.48672"/>
            <point xsi:type="esdl:Point" lat="52.160418" lon="4.486781"/>
            <point xsi:type="esdl:Point" lat="52.160411" lon="4.486839"/>
            <point xsi:type="esdl:Point" lat="52.160409" lon="4.48687"/>
            <point xsi:type="esdl:Point" lat="52.160396" lon="4.487021"/>
            <point xsi:type="esdl:Point" lat="52.160393" lon="4.487097"/>
            <point xsi:type="esdl:Point" lat="52.160391" lon="4.487149"/>
            <point xsi:type="esdl:Point" lat="52.160363" lon="4.487484"/>
            <point xsi:type="esdl:Point" lat="52.160341" lon="4.487656"/>
            <point xsi:type="esdl:Point" lat="52.160333" lon="4.487772"/>
            <point xsi:type="esdl:Point" lat="52.160269" lon="4.488109"/>
            <point xsi:type="esdl:Point" lat="52.160248" lon="4.488196"/>
            <point xsi:type="esdl:Point" lat="52.160143" lon="4.488124"/>
            <point xsi:type="esdl:Point" lat="52.160132" lon="4.488114"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K12-in" name="InPort" connectedTo="S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K12-uit" name="OutPort" connectedTo="S12-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K13" name="Ringkabel 13" capacity="6928203.230275509" length="2337.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.160132" lon="4.488114"/>
            <point xsi:type="esdl:Point" lat="52.160143" lon="4.488124"/>
            <point xsi:type="esdl:Point" lat="52.160248" lon="4.488196"/>
            <point xsi:type="esdl:Point" lat="52.160269" lon="4.488109"/>
            <point xsi:type="esdl:Point" lat="52.160333" lon="4.487772"/>
            <point xsi:type="esdl:Point" lat="52.160341" lon="4.487656"/>
            <point xsi:type="esdl:Point" lat="52.160363" lon="4.487484"/>
            <point xsi:type="esdl:Point" lat="52.160391" lon="4.487149"/>
            <point xsi:type="esdl:Point" lat="52.160393" lon="4.487097"/>
            <point xsi:type="esdl:Point" lat="52.160397" lon="4.487033"/>
            <point xsi:type="esdl:Point" lat="52.160409" lon="4.48687"/>
            <point xsi:type="esdl:Point" lat="52.160411" lon="4.486839"/>
            <point xsi:type="esdl:Point" lat="52.160418" lon="4.486781"/>
            <point xsi:type="esdl:Point" lat="52.160421" lon="4.48672"/>
            <point xsi:type="esdl:Point" lat="52.160423" lon="4.486703"/>
            <point xsi:type="esdl:Point" lat="52.16043" lon="4.486626"/>
            <point xsi:type="esdl:Point" lat="52.160434" lon="4.486578"/>
            <point xsi:type="esdl:Point" lat="52.160433" lon="4.486554"/>
            <point xsi:type="esdl:Point" lat="52.160439" lon="4.486505"/>
            <point xsi:type="esdl:Point" lat="52.160443" lon="4.486473"/>
            <point xsi:type="esdl:Point" lat="52.160452" lon="4.48642"/>
            <point xsi:type="esdl:Point" lat="52.160453" lon="4.486402"/>
            <point xsi:type="esdl:Point" lat="52.160457" lon="4.486377"/>
            <point xsi:type="esdl:Point" lat="52.160462" lon="4.486363"/>
            <point xsi:type="esdl:Point" lat="52.160464" lon="4.486347"/>
            <point xsi:type="esdl:Point" lat="52.160473" lon="4.486297"/>
            <point xsi:type="esdl:Point" lat="52.160473" lon="4.486274"/>
            <point xsi:type="esdl:Point" lat="52.160494" lon="4.486148"/>
            <point xsi:type="esdl:Point" lat="52.160515" lon="4.486016"/>
            <point xsi:type="esdl:Point" lat="52.160521" lon="4.485976"/>
            <point xsi:type="esdl:Point" lat="52.160532" lon="4.485913"/>
            <point xsi:type="esdl:Point" lat="52.160538" lon="4.48585"/>
            <point xsi:type="esdl:Point" lat="52.160549" lon="4.485809"/>
            <point xsi:type="esdl:Point" lat="52.160566" lon="4.485747"/>
            <point xsi:type="esdl:Point" lat="52.160572" lon="4.485723"/>
            <point xsi:type="esdl:Point" lat="52.160592" lon="4.485609"/>
            <point xsi:type="esdl:Point" lat="52.160605" lon="4.485534"/>
            <point xsi:type="esdl:Point" lat="52.160611" lon="4.485497"/>
            <point xsi:type="esdl:Point" lat="52.160615" lon="4.485476"/>
            <point xsi:type="esdl:Point" lat="52.160628" lon="4.485453"/>
            <point xsi:type="esdl:Point" lat="52.160631" lon="4.485438"/>
            <point xsi:type="esdl:Point" lat="52.160637" lon="4.485411"/>
            <point xsi:type="esdl:Point" lat="52.160647" lon="4.485417"/>
            <point xsi:type="esdl:Point" lat="52.160711" lon="4.485453"/>
            <point xsi:type="esdl:Point" lat="52.160722" lon="4.485459"/>
            <point xsi:type="esdl:Point" lat="52.160733" lon="4.485396"/>
            <point xsi:type="esdl:Point" lat="52.160748" lon="4.485311"/>
            <point xsi:type="esdl:Point" lat="52.160835" lon="4.485363"/>
            <point xsi:type="esdl:Point" lat="52.160855" lon="4.485374"/>
            <point xsi:type="esdl:Point" lat="52.160858" lon="4.485337"/>
            <point xsi:type="esdl:Point" lat="52.160875" lon="4.485144"/>
            <point xsi:type="esdl:Point" lat="52.160888" lon="4.48504"/>
            <point xsi:type="esdl:Point" lat="52.160896" lon="4.484969"/>
            <point xsi:type="esdl:Point" lat="52.160883" lon="4.484965"/>
            <point xsi:type="esdl:Point" lat="52.160852" lon="4.484957"/>
            <point xsi:type="esdl:Point" lat="52.160842" lon="4.484954"/>
            <point xsi:type="esdl:Point" lat="52.160844" lon="4.484908"/>
            <point xsi:type="esdl:Point" lat="52.16085" lon="4.484812"/>
            <point xsi:type="esdl:Point" lat="52.160855" lon="4.484659"/>
            <point xsi:type="esdl:Point" lat="52.160863" lon="4.484462"/>
            <point xsi:type="esdl:Point" lat="52.160867" lon="4.484435"/>
            <point xsi:type="esdl:Point" lat="52.160869" lon="4.484341"/>
            <point xsi:type="esdl:Point" lat="52.160869" lon="4.484304"/>
            <point xsi:type="esdl:Point" lat="52.160871" lon="4.484201"/>
            <point xsi:type="esdl:Point" lat="52.160876" lon="4.484092"/>
            <point xsi:type="esdl:Point" lat="52.160877" lon="4.484045"/>
            <point xsi:type="esdl:Point" lat="52.160877" lon="4.483928"/>
            <point xsi:type="esdl:Point" lat="52.160876" lon="4.483782"/>
            <point xsi:type="esdl:Point" lat="52.160875" lon="4.483714"/>
            <point xsi:type="esdl:Point" lat="52.160875" lon="4.483682"/>
            <point xsi:type="esdl:Point" lat="52.160875" lon="4.483634"/>
            <point xsi:type="esdl:Point" lat="52.160899" lon="4.483628"/>
            <point xsi:type="esdl:Point" lat="52.161307" lon="4.483607"/>
            <point xsi:type="esdl:Point" lat="52.161331" lon="4.483606"/>
            <point xsi:type="esdl:Point" lat="52.161389" lon="4.483609"/>
            <point xsi:type="esdl:Point" lat="52.161387" lon="4.483729"/>
            <point xsi:type="esdl:Point" lat="52.161387" lon="4.483787"/>
            <point xsi:type="esdl:Point" lat="52.161386" lon="4.483843"/>
            <point xsi:type="esdl:Point" lat="52.161382" lon="4.484042"/>
            <point xsi:type="esdl:Point" lat="52.161393" lon="4.484041"/>
            <point xsi:type="esdl:Point" lat="52.161365" lon="4.484036"/>
            <point xsi:type="esdl:Point" lat="52.16136" lon="4.484076"/>
            <point xsi:type="esdl:Point" lat="52.161353" lon="4.484449"/>
            <point xsi:type="esdl:Point" lat="52.161362" lon="4.484478"/>
            <point xsi:type="esdl:Point" lat="52.16137" lon="4.484501"/>
            <point xsi:type="esdl:Point" lat="52.161366" lon="4.484614"/>
            <point xsi:type="esdl:Point" lat="52.161427" lon="4.484621"/>
            <point xsi:type="esdl:Point" lat="52.161483" lon="4.484627"/>
            <point xsi:type="esdl:Point" lat="52.161564" lon="4.484636"/>
            <point xsi:type="esdl:Point" lat="52.161614" lon="4.484642"/>
            <point xsi:type="esdl:Point" lat="52.161693" lon="4.484652"/>
            <point xsi:type="esdl:Point" lat="52.161771" lon="4.48466"/>
            <point xsi:type="esdl:Point" lat="52.161775" lon="4.484676"/>
            <point xsi:type="esdl:Point" lat="52.161782" lon="4.484697"/>
            <point xsi:type="esdl:Point" lat="52.161892" lon="4.484733"/>
            <point xsi:type="esdl:Point" lat="52.161906" lon="4.484739"/>
            <point xsi:type="esdl:Point" lat="52.16192" lon="4.484745"/>
            <point xsi:type="esdl:Point" lat="52.161933" lon="4.484752"/>
            <point xsi:type="esdl:Point" lat="52.161946" lon="4.484759"/>
            <point xsi:type="esdl:Point" lat="52.16196" lon="4.484767"/>
            <point xsi:type="esdl:Point" lat="52.161973" lon="4.484775"/>
            <point xsi:type="esdl:Point" lat="52.161986" lon="4.484783"/>
            <point xsi:type="esdl:Point" lat="52.161999" lon="4.484793"/>
            <point xsi:type="esdl:Point" lat="52.162011" lon="4.484802"/>
            <point xsi:type="esdl:Point" lat="52.162024" lon="4.484812"/>
            <point xsi:type="esdl:Point" lat="52.162037" lon="4.484823"/>
            <point xsi:type="esdl:Point" lat="52.162049" lon="4.484834"/>
            <point xsi:type="esdl:Point" lat="52.162061" lon="4.484845"/>
            <point xsi:type="esdl:Point" lat="52.162073" lon="4.484857"/>
            <point xsi:type="esdl:Point" lat="52.162085" lon="4.484869"/>
            <point xsi:type="esdl:Point" lat="52.162097" lon="4.484882"/>
            <point xsi:type="esdl:Point" lat="52.162165" lon="4.484979"/>
            <point xsi:type="esdl:Point" lat="52.162237" lon="4.485043"/>
            <point xsi:type="esdl:Point" lat="52.162378" lon="4.485193"/>
            <point xsi:type="esdl:Point" lat="52.16255" lon="4.485398"/>
            <point xsi:type="esdl:Point" lat="52.16268" lon="4.485581"/>
            <point xsi:type="esdl:Point" lat="52.162732" lon="4.485651"/>
            <point xsi:type="esdl:Point" lat="52.162752" lon="4.485681"/>
            <point xsi:type="esdl:Point" lat="52.162767" lon="4.485717"/>
            <point xsi:type="esdl:Point" lat="52.162793" lon="4.485773"/>
            <point xsi:type="esdl:Point" lat="52.162851" lon="4.485817"/>
            <point xsi:type="esdl:Point" lat="52.162981" lon="4.485856"/>
            <point xsi:type="esdl:Point" lat="52.163092" lon="4.48589"/>
            <point xsi:type="esdl:Point" lat="52.163249" lon="4.485927"/>
            <point xsi:type="esdl:Point" lat="52.163379" lon="4.485961"/>
            <point xsi:type="esdl:Point" lat="52.163503" lon="4.485993"/>
            <point xsi:type="esdl:Point" lat="52.163585" lon="4.486021"/>
            <point xsi:type="esdl:Point" lat="52.163595" lon="4.486027"/>
            <point xsi:type="esdl:Point" lat="52.163647" lon="4.486042"/>
            <point xsi:type="esdl:Point" lat="52.163665" lon="4.486046"/>
            <point xsi:type="esdl:Point" lat="52.163721" lon="4.486082"/>
            <point xsi:type="esdl:Point" lat="52.163732" lon="4.486075"/>
            <point xsi:type="esdl:Point" lat="52.163742" lon="4.486068"/>
            <point xsi:type="esdl:Point" lat="52.163753" lon="4.486061"/>
            <point xsi:type="esdl:Point" lat="52.163763" lon="4.486053"/>
            <point xsi:type="esdl:Point" lat="52.163773" lon="4.486046"/>
            <point xsi:type="esdl:Point" lat="52.163784" lon="4.486037"/>
            <point xsi:type="esdl:Point" lat="52.163794" lon="4.486029"/>
            <point xsi:type="esdl:Point" lat="52.163804" lon="4.48602"/>
            <point xsi:type="esdl:Point" lat="52.163814" lon="4.486011"/>
            <point xsi:type="esdl:Point" lat="52.163823" lon="4.486002"/>
            <point xsi:type="esdl:Point" lat="52.163833" lon="4.485992"/>
            <point xsi:type="esdl:Point" lat="52.163843" lon="4.485983"/>
            <point xsi:type="esdl:Point" lat="52.163852" lon="4.485972"/>
            <point xsi:type="esdl:Point" lat="52.163862" lon="4.485962"/>
            <point xsi:type="esdl:Point" lat="52.163871" lon="4.485951"/>
            <point xsi:type="esdl:Point" lat="52.163882" lon="4.485941"/>
            <point xsi:type="esdl:Point" lat="52.163893" lon="4.485931"/>
            <point xsi:type="esdl:Point" lat="52.163904" lon="4.485921"/>
            <point xsi:type="esdl:Point" lat="52.163915" lon="4.485911"/>
            <point xsi:type="esdl:Point" lat="52.163927" lon="4.485902"/>
            <point xsi:type="esdl:Point" lat="52.163938" lon="4.485893"/>
            <point xsi:type="esdl:Point" lat="52.16395" lon="4.485884"/>
            <point xsi:type="esdl:Point" lat="52.163961" lon="4.485875"/>
            <point xsi:type="esdl:Point" lat="52.163973" lon="4.485867"/>
            <point xsi:type="esdl:Point" lat="52.163984" lon="4.485859"/>
            <point xsi:type="esdl:Point" lat="52.163996" lon="4.485851"/>
            <point xsi:type="esdl:Point" lat="52.164008" lon="4.485843"/>
            <point xsi:type="esdl:Point" lat="52.16402" lon="4.485836"/>
            <point xsi:type="esdl:Point" lat="52.164032" lon="4.485829"/>
            <point xsi:type="esdl:Point" lat="52.164044" lon="4.485823"/>
            <point xsi:type="esdl:Point" lat="52.164056" lon="4.485816"/>
            <point xsi:type="esdl:Point" lat="52.164072" lon="4.485807"/>
            <point xsi:type="esdl:Point" lat="52.164089" lon="4.485798"/>
            <point xsi:type="esdl:Point" lat="52.164105" lon="4.485788"/>
            <point xsi:type="esdl:Point" lat="52.164121" lon="4.485778"/>
            <point xsi:type="esdl:Point" lat="52.164166" lon="4.485751"/>
            <point xsi:type="esdl:Point" lat="52.164211" lon="4.485724"/>
            <point xsi:type="esdl:Point" lat="52.164256" lon="4.485698"/>
            <point xsi:type="esdl:Point" lat="52.164301" lon="4.485673"/>
            <point xsi:type="esdl:Point" lat="52.164325" lon="4.48566"/>
            <point xsi:type="esdl:Point" lat="52.16435" lon="4.485646"/>
            <point xsi:type="esdl:Point" lat="52.164374" lon="4.485632"/>
            <point xsi:type="esdl:Point" lat="52.164398" lon="4.485618"/>
            <point xsi:type="esdl:Point" lat="52.164421" lon="4.485603"/>
            <point xsi:type="esdl:Point" lat="52.164445" lon="4.485587"/>
            <point xsi:type="esdl:Point" lat="52.164469" lon="4.485571"/>
            <point xsi:type="esdl:Point" lat="52.164492" lon="4.485555"/>
            <point xsi:type="esdl:Point" lat="52.164513" lon="4.485541"/>
            <point xsi:type="esdl:Point" lat="52.164533" lon="4.485528"/>
            <point xsi:type="esdl:Point" lat="52.164554" lon="4.485516"/>
            <point xsi:type="esdl:Point" lat="52.164575" lon="4.485505"/>
            <point xsi:type="esdl:Point" lat="52.164596" lon="4.485495"/>
            <point xsi:type="esdl:Point" lat="52.164618" lon="4.485487"/>
            <point xsi:type="esdl:Point" lat="52.164639" lon="4.485479"/>
            <point xsi:type="esdl:Point" lat="52.164661" lon="4.485472"/>
            <point xsi:type="esdl:Point" lat="52.164673" lon="4.485468"/>
            <point xsi:type="esdl:Point" lat="52.164686" lon="4.485465"/>
            <point xsi:type="esdl:Point" lat="52.164698" lon="4.485463"/>
            <point xsi:type="esdl:Point" lat="52.16471" lon="4.485461"/>
            <point xsi:type="esdl:Point" lat="52.164723" lon="4.485459"/>
            <point xsi:type="esdl:Point" lat="52.164735" lon="4.485458"/>
            <point xsi:type="esdl:Point" lat="52.164748" lon="4.485458"/>
            <point xsi:type="esdl:Point" lat="52.16476" lon="4.485458"/>
            <point xsi:type="esdl:Point" lat="52.164773" lon="4.485458"/>
            <point xsi:type="esdl:Point" lat="52.164785" lon="4.485459"/>
            <point xsi:type="esdl:Point" lat="52.164797" lon="4.485461"/>
            <point xsi:type="esdl:Point" lat="52.16481" lon="4.485463"/>
            <point xsi:type="esdl:Point" lat="52.164822" lon="4.485465"/>
            <point xsi:type="esdl:Point" lat="52.164834" lon="4.485468"/>
            <point xsi:type="esdl:Point" lat="52.164847" lon="4.485472"/>
            <point xsi:type="esdl:Point" lat="52.164859" lon="4.485476"/>
            <point xsi:type="esdl:Point" lat="52.164871" lon="4.485481"/>
            <point xsi:type="esdl:Point" lat="52.164883" lon="4.485486"/>
            <point xsi:type="esdl:Point" lat="52.164895" lon="4.485491"/>
            <point xsi:type="esdl:Point" lat="52.164907" lon="4.485497"/>
            <point xsi:type="esdl:Point" lat="52.164919" lon="4.485504"/>
            <point xsi:type="esdl:Point" lat="52.16493" lon="4.485511"/>
            <point xsi:type="esdl:Point" lat="52.164942" lon="4.485518"/>
            <point xsi:type="esdl:Point" lat="52.164953" lon="4.485526"/>
            <point xsi:type="esdl:Point" lat="52.164965" lon="4.485534"/>
            <point xsi:type="esdl:Point" lat="52.164976" lon="4.485543"/>
            <point xsi:type="esdl:Point" lat="52.164987" lon="4.485553"/>
            <point xsi:type="esdl:Point" lat="52.164998" lon="4.485562"/>
            <point xsi:type="esdl:Point" lat="52.165009" lon="4.485573"/>
            <point xsi:type="esdl:Point" lat="52.165019" lon="4.485583"/>
            <point xsi:type="esdl:Point" lat="52.16503" lon="4.485594"/>
            <point xsi:type="esdl:Point" lat="52.16504" lon="4.485606"/>
            <point xsi:type="esdl:Point" lat="52.16514" lon="4.48568"/>
            <point xsi:type="esdl:Point" lat="52.165376" lon="4.485909"/>
            <point xsi:type="esdl:Point" lat="52.165463" lon="4.486005"/>
            <point xsi:type="esdl:Point" lat="52.165502" lon="4.486064"/>
            <point xsi:type="esdl:Point" lat="52.165752" lon="4.486036"/>
            <point xsi:type="esdl:Point" lat="52.165895" lon="4.485879"/>
            <point xsi:type="esdl:Point" lat="52.165927" lon="4.48582"/>
            <point xsi:type="esdl:Point" lat="52.16594" lon="4.48583"/>
            <point xsi:type="esdl:Point" lat="52.166041" lon="4.485943"/>
            <point xsi:type="esdl:Point" lat="52.166102" lon="4.486038"/>
            <point xsi:type="esdl:Point" lat="52.166209" lon="4.486184"/>
            <point xsi:type="esdl:Point" lat="52.166278" lon="4.486277"/>
            <point xsi:type="esdl:Point" lat="52.16653" lon="4.486609"/>
            <point xsi:type="esdl:Point" lat="52.166587" lon="4.486502"/>
            <point xsi:type="esdl:Point" lat="52.166639" lon="4.486395"/>
            <point xsi:type="esdl:Point" lat="52.166689" lon="4.486296"/>
            <point xsi:type="esdl:Point" lat="52.166714" lon="4.486211"/>
            <point xsi:type="esdl:Point" lat="52.166834" lon="4.485972"/>
            <point xsi:type="esdl:Point" lat="52.166897" lon="4.48584"/>
            <point xsi:type="esdl:Point" lat="52.16693" lon="4.485762"/>
            <point xsi:type="esdl:Point" lat="52.167025" lon="4.485574"/>
            <point xsi:type="esdl:Point" lat="52.167175" lon="4.485753"/>
            <point xsi:type="esdl:Point" lat="52.167413" lon="4.486066"/>
            <point xsi:type="esdl:Point" lat="52.167507" lon="4.486201"/>
            <point xsi:type="esdl:Point" lat="52.167728" lon="4.486489"/>
            <point xsi:type="esdl:Point" lat="52.167798" lon="4.486579"/>
            <point xsi:type="esdl:Point" lat="52.16776" lon="4.486656"/>
            <point xsi:type="esdl:Point" lat="52.167689" lon="4.486797"/>
            <point xsi:type="esdl:Point" lat="52.167763" lon="4.486884"/>
            <point xsi:type="esdl:Point" lat="52.167829" lon="4.486962"/>
            <point xsi:type="esdl:Point" lat="52.167878" lon="4.48697"/>
            <point xsi:type="esdl:Point" lat="52.167955" lon="4.486999"/>
            <point xsi:type="esdl:Point" lat="52.16798" lon="4.487043"/>
            <point xsi:type="esdl:Point" lat="52.16799" lon="4.487071"/>
            <point xsi:type="esdl:Point" lat="52.16804" lon="4.487049"/>
            <point xsi:type="esdl:Point" lat="52.168049" lon="4.487033"/>
            <point xsi:type="esdl:Point" lat="52.168084" lon="4.486965"/>
            <point xsi:type="esdl:Point" lat="52.16817" lon="4.486786"/>
            <point xsi:type="esdl:Point" lat="52.16819" lon="4.486744"/>
            <point xsi:type="esdl:Point" lat="52.16821" lon="4.48672"/>
            <point xsi:type="esdl:Point" lat="52.168231" lon="4.48672"/>
            <point xsi:type="esdl:Point" lat="52.168267" lon="4.486713"/>
            <point xsi:type="esdl:Point" lat="52.168311" lon="4.486729"/>
            <point xsi:type="esdl:Point" lat="52.168424" lon="4.486864"/>
            <point xsi:type="esdl:Point" lat="52.168438" lon="4.486878"/>
            <point xsi:type="esdl:Point" lat="52.168484" lon="4.486936"/>
            <point xsi:type="esdl:Point" lat="52.168502" lon="4.486948"/>
            <point xsi:type="esdl:Point" lat="52.168568" lon="4.487024"/>
            <point xsi:type="esdl:Point" lat="52.168629" lon="4.487082"/>
            <point xsi:type="esdl:Point" lat="52.168859" lon="4.487386"/>
            <point xsi:type="esdl:Point" lat="52.168936" lon="4.487488"/>
            <point xsi:type="esdl:Point" lat="52.168998" lon="4.487577"/>
            <point xsi:type="esdl:Point" lat="52.169014" lon="4.487592"/>
            <point xsi:type="esdl:Point" lat="52.169095" lon="4.487695"/>
            <point xsi:type="esdl:Point" lat="52.169157" lon="4.48777"/>
            <point xsi:type="esdl:Point" lat="52.169181" lon="4.487798"/>
            <point xsi:type="esdl:Point" lat="52.169264" lon="4.4879"/>
            <point xsi:type="esdl:Point" lat="52.169333" lon="4.487989"/>
            <point xsi:type="esdl:Point" lat="52.169457" lon="4.488154"/>
            <point xsi:type="esdl:Point" lat="52.169506" lon="4.48822"/>
            <point xsi:type="esdl:Point" lat="52.169514" lon="4.488232"/>
            <point xsi:type="esdl:Point" lat="52.169527" lon="4.488252"/>
            <point xsi:type="esdl:Point" lat="52.169537" lon="4.488267"/>
            <point xsi:type="esdl:Point" lat="52.169593" lon="4.488352"/>
            <point xsi:type="esdl:Point" lat="52.169636" lon="4.488423"/>
            <point xsi:type="esdl:Point" lat="52.169663" lon="4.488473"/>
            <point xsi:type="esdl:Point" lat="52.169691" lon="4.488538"/>
            <point xsi:type="esdl:Point" lat="52.169708" lon="4.488577"/>
            <point xsi:type="esdl:Point" lat="52.169729" lon="4.488643"/>
            <point xsi:type="esdl:Point" lat="52.169736" lon="4.488668"/>
            <point xsi:type="esdl:Point" lat="52.169747" lon="4.488708"/>
            <point xsi:type="esdl:Point" lat="52.169752" lon="4.488727"/>
            <point xsi:type="esdl:Point" lat="52.169756" lon="4.488747"/>
            <point xsi:type="esdl:Point" lat="52.169758" lon="4.488762"/>
            <point xsi:type="esdl:Point" lat="52.16976" lon="4.488776"/>
            <point xsi:type="esdl:Point" lat="52.169754" lon="4.488889"/>
            <point xsi:type="esdl:Point" lat="52.169749" lon="4.488906"/>
            <point xsi:type="esdl:Point" lat="52.169733" lon="4.488942"/>
            <point xsi:type="esdl:Point" lat="52.169702" lon="4.489005"/>
            <point xsi:type="esdl:Point" lat="52.169638" lon="4.489136"/>
            <point xsi:type="esdl:Point" lat="52.1696" lon="4.48921"/>
            <point xsi:type="esdl:Point" lat="52.169565" lon="4.489282"/>
            <point xsi:type="esdl:Point" lat="52.169545" lon="4.489328"/>
            <point xsi:type="esdl:Point" lat="52.169523" lon="4.489397"/>
            <point xsi:type="esdl:Point" lat="52.169485" lon="4.4895"/>
            <point xsi:type="esdl:Point" lat="52.169453" lon="4.489611"/>
            <point xsi:type="esdl:Point" lat="52.169441" lon="4.489657"/>
            <point xsi:type="esdl:Point" lat="52.169409" lon="4.489753"/>
            <point xsi:type="esdl:Point" lat="52.169403" lon="4.489773"/>
            <point xsi:type="esdl:Point" lat="52.169392" lon="4.489814"/>
            <point xsi:type="esdl:Point" lat="52.169351" lon="4.489975"/>
            <point xsi:type="esdl:Point" lat="52.169315" lon="4.490111"/>
            <point xsi:type="esdl:Point" lat="52.169279" lon="4.490248"/>
            <point xsi:type="esdl:Point" lat="52.169258" lon="4.490328"/>
            <point xsi:type="esdl:Point" lat="52.169218" lon="4.490481"/>
            <point xsi:type="esdl:Point" lat="52.169212" lon="4.490523"/>
            <point xsi:type="esdl:Point" lat="52.169204" lon="4.490558"/>
            <point xsi:type="esdl:Point" lat="52.169124" lon="4.490849"/>
            <point xsi:type="esdl:Point" lat="52.169087" lon="4.490983"/>
            <point xsi:type="esdl:Point" lat="52.169081" lon="4.491007"/>
            <point xsi:type="esdl:Point" lat="52.169037" lon="4.491164"/>
            <point xsi:type="esdl:Point" lat="52.169008" lon="4.491198"/>
            <point xsi:type="esdl:Point" lat="52.168998" lon="4.491179"/>
            <point xsi:type="esdl:Point" lat="52.168982" lon="4.491149"/>
            <point xsi:type="esdl:Point" lat="52.168971" lon="4.491131"/>
            <point xsi:type="esdl:Point" lat="52.16895" lon="4.491098"/>
            <point xsi:type="esdl:Point" lat="52.168939" lon="4.491081"/>
            <point xsi:type="esdl:Point" lat="52.168876" lon="4.490981"/>
            <point xsi:type="esdl:Point" lat="52.168868" lon="4.490975"/>
            <point xsi:type="esdl:Point" lat="52.168836" lon="4.490951"/>
            <point xsi:type="esdl:Point" lat="52.16878" lon="4.490916"/>
            <point xsi:type="esdl:Point" lat="52.168758" lon="4.4909"/>
            <point xsi:type="esdl:Point" lat="52.168745" lon="4.490889"/>
            <point xsi:type="esdl:Point" lat="52.168729" lon="4.490876"/>
            <point xsi:type="esdl:Point" lat="52.16872" lon="4.49087"/>
            <point xsi:type="esdl:Point" lat="52.168702" lon="4.49086"/>
            <point xsi:type="esdl:Point" lat="52.168687" lon="4.490849"/>
            <point xsi:type="esdl:Point" lat="52.168626" lon="4.490804"/>
            <point xsi:type="esdl:Point" lat="52.168583" lon="4.490771"/>
            <point xsi:type="esdl:Point" lat="52.168573" lon="4.490763"/>
            <point xsi:type="esdl:Point" lat="52.168525" lon="4.490759"/>
            <point xsi:type="esdl:Point" lat="52.168493" lon="4.490755"/>
            <point xsi:type="esdl:Point" lat="52.168458" lon="4.490736"/>
            <point xsi:type="esdl:Point" lat="52.168416" lon="4.490709"/>
            <point xsi:type="esdl:Point" lat="52.168327" lon="4.490639"/>
            <point xsi:type="esdl:Point" lat="52.168271" lon="4.4906"/>
            <point xsi:type="esdl:Point" lat="52.168242" lon="4.490578"/>
            <point xsi:type="esdl:Point" lat="52.168233" lon="4.490572"/>
            <point xsi:type="esdl:Point" lat="52.168211" lon="4.490556"/>
            <point xsi:type="esdl:Point" lat="52.168191" lon="4.490547"/>
            <point xsi:type="esdl:Point" lat="52.168169" lon="4.49053"/>
            <point xsi:type="esdl:Point" lat="52.168156" lon="4.490524"/>
            <point xsi:type="esdl:Point" lat="52.168147" lon="4.49052"/>
            <point xsi:type="esdl:Point" lat="52.168136" lon="4.490516"/>
            <point xsi:type="esdl:Point" lat="52.168117" lon="4.490509"/>
            <point xsi:type="esdl:Point" lat="52.168108" lon="4.490506"/>
            <point xsi:type="esdl:Point" lat="52.168083" lon="4.490497"/>
            <point xsi:type="esdl:Point" lat="52.168048" lon="4.490484"/>
            <point xsi:type="esdl:Point" lat="52.168028" lon="4.490477"/>
            <point xsi:type="esdl:Point" lat="52.168014" lon="4.490472"/>
            <point xsi:type="esdl:Point" lat="52.167926" lon="4.490459"/>
            <point xsi:type="esdl:Point" lat="52.167923" lon="4.490482"/>
            <point xsi:type="esdl:Point" lat="52.167907" lon="4.490635"/>
            <point xsi:type="esdl:Point" lat="52.167893" lon="4.490761"/>
            <point xsi:type="esdl:Point" lat="52.16789" lon="4.490799"/>
            <point xsi:type="esdl:Point" lat="52.167869" lon="4.49099"/>
            <point xsi:type="esdl:Point" lat="52.167837" lon="4.491278"/>
            <point xsi:type="esdl:Point" lat="52.167819" lon="4.491453"/>
            <point xsi:type="esdl:Point" lat="52.167813" lon="4.491498"/>
            <point xsi:type="esdl:Point" lat="52.167807" lon="4.491542"/>
            <point xsi:type="esdl:Point" lat="52.167797" lon="4.491636"/>
            <point xsi:type="esdl:Point" lat="52.16775" lon="4.492034"/>
            <point xsi:type="esdl:Point" lat="52.167721" lon="4.492264"/>
            <point xsi:type="esdl:Point" lat="52.167711" lon="4.492387"/>
            <point xsi:type="esdl:Point" lat="52.167694" lon="4.492529"/>
            <point xsi:type="esdl:Point" lat="52.167685" lon="4.492619"/>
            <point xsi:type="esdl:Point" lat="52.167682" lon="4.492648"/>
            <point xsi:type="esdl:Point" lat="52.167671" lon="4.492751"/>
            <point xsi:type="esdl:Point" lat="52.167662" lon="4.492825"/>
            <point xsi:type="esdl:Point" lat="52.167642" lon="4.492859"/>
            <point xsi:type="esdl:Point" lat="52.167594" lon="4.492844"/>
            <point xsi:type="esdl:Point" lat="52.167463" lon="4.492827"/>
            <point xsi:type="esdl:Point" lat="52.167412" lon="4.493029"/>
            <point xsi:type="esdl:Point" lat="52.167408" lon="4.493064"/>
            <point xsi:type="esdl:Point" lat="52.167409" lon="4.493172"/>
            <point xsi:type="esdl:Point" lat="52.16741" lon="4.493191"/>
            <point xsi:type="esdl:Point" lat="52.167412" lon="4.493234"/>
            <point xsi:type="esdl:Point" lat="52.167413" lon="4.493292"/>
            <point xsi:type="esdl:Point" lat="52.167547" lon="4.493173"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K13-in" name="InPort" connectedTo="S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K13-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 162 kWp bij S01" power="162425.0" id="NIEUW-001-S01">
          <geometry xsi:type="esdl:Point" lat="52.160952249999994" lon="4.4858335810000005"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-001-S01-uit" carrier="elektriciteit" connectedTo="S01-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-001-S01-uit-p" multiplier="162425.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="73 warmtepompen bij S01" power="449375.31625000003" COP="2.5" id="NIEUW-002-S01">
          <geometry xsi:type="esdl:Point" lat="52.16107225" lon="4.4858335810000005"/>
          <port xsi:type="esdl:InPort" id="NIEUW-002-S01-in" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-002-S01-in-p" multiplier="73.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 274 kWp bij S02" power="273675.0" id="NIEUW-003-S02">
          <geometry xsi:type="esdl:Point" lat="52.16215846" lon="4.485847164000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-003-S02-uit" carrier="elektriciteit" connectedTo="S02-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-003-S02-uit-p" multiplier="273675.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="123 warmtepompen bij S02" power="757166.6287500001" COP="2.5" id="NIEUW-004-S02">
          <geometry xsi:type="esdl:Point" lat="52.162278459999996" lon="4.485847164000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-004-S02-in" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-004-S02-in-p" multiplier="123.00000000000001" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 85 kWp bij S03" power="84550.00000000001" id="NIEUW-005-S03">
          <geometry xsi:type="esdl:Point" lat="52.16177483" lon="4.487592936"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-005-S03-uit" carrier="elektriciteit" connectedTo="S03-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-005-S03-uit-p" multiplier="84550.00000000001" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="38 warmtepompen bij S03" power="233921.39750000002" COP="2.5" id="NIEUW-006-S03">
          <geometry xsi:type="esdl:Point" lat="52.161894829999994" lon="4.487592936"/>
          <port xsi:type="esdl:InPort" id="NIEUW-006-S03-in" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-006-S03-in-p" multiplier="38.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 236 kWp bij S04" power="235850.00000000003" id="NIEUW-007-S04">
          <geometry xsi:type="esdl:Point" lat="52.16160384" lon="4.487834456000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-007-S04-uit" carrier="elektriciteit" connectedTo="S04-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-007-S04-uit-p" multiplier="235850.00000000003" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="106 warmtepompen bij S04" power="652517.5825" COP="2.5" id="NIEUW-008-S04">
          <geometry xsi:type="esdl:Point" lat="52.16172384" lon="4.487834456000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-008-S04-in" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-008-S04-in-p" multiplier="106.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S05" id="NIEUW-009-S05">
          <geometry xsi:type="esdl:Point" lat="52.16241192" lon="4.489715658000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-009-S05-uit" carrier="elektriciteit" connectedTo="S05-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-009-S05-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S05" COP="2.5" id="NIEUW-010-S05">
          <geometry xsi:type="esdl:Point" lat="52.16193192" lon="4.489715658000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-010-S05-in" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-010-S05-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 118 kWp bij S06" power="117925.00000000001" id="NIEUW-011-S06">
          <geometry xsi:type="esdl:Point" lat="52.162051989999995" lon="4.489724426"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-011-S06-uit" carrier="elektriciteit" connectedTo="S06-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-011-S06-uit-p" multiplier="117925.00000000001" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="53 warmtepompen bij S06" power="326258.79125" COP="2.5" id="NIEUW-012-S06">
          <geometry xsi:type="esdl:Point" lat="52.16217199" lon="4.489724426"/>
          <port xsi:type="esdl:InPort" id="NIEUW-012-S06-in" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-012-S06-in-p" multiplier="53.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 209 kWp bij S07" power="209150.0" id="NIEUW-013-S07">
          <geometry xsi:type="esdl:Point" lat="52.16119088" lon="4.488950807"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-013-S07-uit" carrier="elektriciteit" connectedTo="S07-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-013-S07-uit-p" multiplier="209150.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="94 warmtepompen bij S07" power="578647.6675" COP="2.5" id="NIEUW-014-S07">
          <geometry xsi:type="esdl:Point" lat="52.161310879999995" lon="4.488950807"/>
          <port xsi:type="esdl:InPort" id="NIEUW-014-S07-in" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-014-S07-in-p" multiplier="94.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S08" id="NIEUW-015-S08">
          <geometry xsi:type="esdl:Point" lat="52.16237485" lon="4.491157643"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-015-S08-uit" carrier="elektriciteit" connectedTo="S08-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-015-S08-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S08" COP="2.5" id="NIEUW-016-S08">
          <geometry xsi:type="esdl:Point" lat="52.162494849999995" lon="4.491157643"/>
          <port xsi:type="esdl:InPort" id="NIEUW-016-S08-in" carrier="elektriciteit" connectedTo="S08-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-016-S08-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S09" id="NIEUW-017-S09">
          <geometry xsi:type="esdl:Point" lat="52.1594376" lon="4.485618329"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-017-S09-uit" carrier="elektriciteit" connectedTo="S09-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-017-S09-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S09" COP="2.5" id="NIEUW-018-S09">
          <geometry xsi:type="esdl:Point" lat="52.1595576" lon="4.485618329"/>
          <port xsi:type="esdl:InPort" id="NIEUW-018-S09-in" carrier="elektriciteit" connectedTo="S09-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-018-S09-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S10" id="NIEUW-019-S10">
          <geometry xsi:type="esdl:Point" lat="52.158613609999996" lon="4.484128902"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-019-S10-uit" carrier="elektriciteit" connectedTo="S10-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-019-S10-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S10" COP="2.5" id="NIEUW-020-S10">
          <geometry xsi:type="esdl:Point" lat="52.15813361" lon="4.484128902"/>
          <port xsi:type="esdl:InPort" id="NIEUW-020-S10-in" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-020-S10-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S11" id="NIEUW-021-S11">
          <geometry xsi:type="esdl:Point" lat="52.16040726" lon="4.486064592000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-021-S11-uit" carrier="elektriciteit" connectedTo="S11-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-021-S11-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S11" COP="2.5" id="NIEUW-022-S11">
          <geometry xsi:type="esdl:Point" lat="52.16052726" lon="4.486064592000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-022-S11-in" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-022-S11-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S12" id="NIEUW-023-S12">
          <geometry xsi:type="esdl:Point" lat="52.160251720000005" lon="4.488314389"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-023-S12-uit" carrier="elektriciteit" connectedTo="S12-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-023-S12-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S12" COP="2.5" id="NIEUW-024-S12">
          <geometry xsi:type="esdl:Point" lat="52.16037172" lon="4.488314389"/>
          <port xsi:type="esdl:InPort" id="NIEUW-024-S12-in" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-024-S12-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
      </area>
      <asset xsi:type="esdl:Import" id="NET-HS" name="Net 50 kV" power="40000000.0">
        <geometry xsi:type="esdl:Point" lat="52.1679465" lon="4.4931732"/>
        <port xsi:type="esdl:OutPort" id="NET-HS-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-T1-in OS-T2-in"/>
      </asset>
      <asset xsi:type="esdl:Bus" id="OS-MS-RAIL" name="OS Leiden Noord 10 kV-rail" voltage="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1675465" lon="4.4931732"/>
        <port xsi:type="esdl:InPort" id="OS-MS-RAIL-in" name="InPort" connectedTo="K13-uit OS-T1-uit OS-T2-uit" carrier="elektriciteit"/>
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
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname De Camp, kwartier, 1 = jaarpiek" id="vorm-afname" startDateTime="2026-01-05T00:00:00.000000" timestep="900" values="0.348 0.3386 0.3229 0.3135 0.3072 0.3041 0.2978 0.2947 0.2947 0.2947 0.2853 0.2853 0.2853 0.2821 0.2853 0.2853 0.279 0.2853 0.2821 0.2853 0.2915 0.2978 0.2978 0.3103 0.3386 0.3511 0.3668 0.3918 0.4796 0.5016 0.5298 0.5517 0.5893 0.627 0.6583 0.674 0.6928 0.7053 0.7649 0.7743 0.7837 0.7868 0.79 0.7774 0.7774 0.8056 0.8213 0.8433 0.8307 0.8307 0.8401 0.8119 0.8213 0.884 0.8652 0.8527 0.8527 0.8464 0.8339 0.7994 0.8213 0.8213 0.8339 0.8276 0.8307 0.8213 0.8495 0.8809 0.9185 0.9342 0.953 0.9467 0.8934 0.8182 0.7712 0.721 0.7085 0.6991 0.6959 0.6708 0.6646 0.6426 0.652 0.652 0.5392 0.5329 0.5298 0.511 0.489 0.4796 0.4671 0.4483 0.4263 0.4201 0.395 0.3887 0.3793 0.373 0.3511 0.348 0.3448 0.3417 0.3386 0.3323 0.3229 0.326 0.3229 0.3197 0.3197 0.3229 0.3229 0.326 0.3197 0.3229 0.3229 0.3166 0.3197 0.3229 0.3292 0.3323 0.3511 0.3605 0.3762 0.4044 0.4859 0.5078 0.5329 0.5517 0.5893 0.6364 0.6614 0.674 0.7241 0.7931 0.8056 0.8245 0.8307 0.8245 0.8307 0.8527 0.8621 0.8589 0.8715 0.8621 0.906 0.8966 0.8715 0.8558 0.8495 0.8245 0.8339 0.8119 0.8025 0.8119 0.7962 0.79 0.7994 0.7931 0.7837 0.79 0.8119 0.7994 0.8276 0.8527 0.8809 0.9028 0.9216 0.9248 0.8903 0.7931 0.7712 0.7241 0.7241 0.7053 0.7085 0.6834 0.6771 0.6677 0.6583 0.6364 0.5486 0.5235 0.5266 0.5047 0.489 0.4796 0.4577 0.4483 0.4389 0.4201 0.3981 0.3918 0.3793 0.3668 0.3511 0.3417 0.326 0.326 0.3197 0.3166 0.3103 0.3135 0.3041 0.3009 0.3009 0.3041 0.3009 0.3072 0.3009 0.3041 0.3041 0.3009 0.3041 0.3072 0.3103 0.3197 0.326 0.3511 0.3824 0.4013 0.4734 0.5047 0.5266 0.558 0.5862 0.6144 0.6552 0.6771 0.7492 0.8433 0.8558 0.8652 0.8527 0.884 0.8966 0.9122 0.8966 0.906 0.9122 0.8934 0.9185 0.9498 0.9467 0.9216 0.9028 0.9122 0.9216 0.9216 0.8997 0.8903 0.906 0.906 0.8966 0.8966 0.8903 0.8871 0.8966 0.8903 0.884 0.8871 0.9248 0.9373 0.9561 0.9498 0.9122 0.8307 0.7962 0.7618 0.7712 0.7586 0.7429 0.7053 0.674 0.6583 0.6426 0.627 0.5329 0.5172 0.5016 0.489 0.4702 0.4639 0.442 0.4295 0.4107 0.4075 0.3887 0.3699 0.3542 0.3386 0.3292 0.3229 0.3135 0.3103 0.3041 0.2947 0.2915 0.2947 0.2915 0.2884 0.2853 0.2853 0.2853 0.2821 0.2821 0.2853 0.2821 0.279 0.2821 0.2853 0.2884 0.2978 0.3197 0.3511 0.3636 0.3824 0.4922 0.5549 0.5768 0.5956 0.6395 0.6677 0.6928 0.6959 0.7429 0.7649 0.768 0.7868 0.7962 0.7962 0.7994 0.8119 0.8307 0.8339 0.8339 0.8433 0.8464 0.8558 0.837 0.8401 0.8276 0.8245 0.8245 0.8182 0.8339 0.8245 0.8433 0.8276 0.8245 0.8339 0.8245 0.8464 0.8401 0.8589 0.8903 0.9154 0.9154 0.9498 0.9467 0.9467 0.9436 0.9279 0.9122 0.8997 0.884 0.8652 0.8527 0.8433 0.8307 0.815 0.7994 0.79 0.6646 0.558 0.5298 0.5047 0.4953 0.4922 0.4796 0.4639 0.4389 0.4075 0.3918 0.3856 0.3699 0.3511 0.3386 0.3323 0.3229 0.3197 0.3103 0.3041 0.3041 0.3041 0.2978 0.2978 0.2947 0.2884 0.2915 0.2947 0.2884 0.2915 0.2915 0.2884 0.2947 0.3009 0.3041 0.3103 0.3417 0.3542 0.373 0.3887 0.4671 0.4953 0.5204 0.5455 0.5831 0.6176 0.6395 0.6614 0.7273 0.768 0.7774 0.8088 0.8182 0.8056 0.8182 0.8276 0.8401 0.837 0.8401 0.8433 0.8401 0.8527 0.837 0.8495 0.8495 0.8527 0.8621 0.8809 0.8683 0.8621 0.8777 0.8527 0.8777 0.8777 0.8589 0.8777 0.8777 0.8809 0.9028 0.9185 0.9216 0.953 0.9624 0.9718 0.953 0.8495 0.8025 0.79 0.768 0.7398 0.7304 0.7116 0.6928 0.6803 0.6771 0.6583 0.5674 0.5486 0.5361 0.5172 0.5016 0.4922 0.4828 0.4765 0.4639 0.4451 0.4232 0.4075 0.4013 0.3918 0.3699 0.3636 0.3511 0.348 0.348 0.3354 0.3292 0.326 0.3197 0.3166 0.3166 0.3166 0.3103 0.3103 0.3103 0.3072 0.3103 0.3041 0.3041 0.3135 0.3135 0.3166 0.3354 0.3511 0.3574 0.3636 0.3762 0.3887 0.395 0.4075 0.4357 0.4545 0.4828 0.5016 0.5893 0.6458 0.6708 0.7179 0.7241 0.7304 0.7524 0.7492 0.7743 0.7962 0.79 0.7962 0.8119 0.8245 0.8433 0.8245 0.815 0.8213 0.8213 0.8213 0.8088 0.8276 0.815 0.815 0.8213 0.815 0.8056 0.7931 0.7994 0.8056 0.7994 0.815 0.8213 0.8119 0.8339 0.8401 0.8056 0.7429 0.721 0.7053 0.6677 0.6489 0.627 0.6207 0.6144 0.5956 0.5925 0.5737 0.5611 0.5486 0.5392 0.5235 0.5078 0.5016 0.489 0.4765 0.4639 0.4577 0.4389 0.4263 0.4138 0.4013 0.3856 0.3762 0.3668 0.3605 0.3542 0.348 0.348 0.3417 0.3354 0.3292 0.3323 0.326 0.3323 0.3292 0.326 0.3229 0.3323 0.326 0.326 0.3323 0.3292 0.3323 0.3605 0.3636 0.3668 0.3762 0.3856 0.3918 0.4013 0.4075 0.4232 0.4577 0.4796 0.5016 0.5172 0.5235 0.5361 0.5486 0.5549 0.5737 0.6019 0.6426 0.6834 0.7085 0.7116 0.7492 0.7586 0.768 0.7743 0.768 0.7774 0.7712 0.768 0.7712 0.7837 0.7649 0.7649 0.7524 0.7649 0.7618 0.7712 0.7712 0.7712 0.7868 0.7868 0.8119 0.8119 0.7931 0.7994 0.8025 0.768 0.6959 0.674 0.6646 0.652 0.6332 0.6238 0.6207 0.6019 0.6019 0.5831 0.558 0.5549 0.5392 0.5141 0.5078 0.489 0.4765 0.4608 0.4451 0.4295 0.4169 0.4044 0.3824">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid" id="vorm-zon" startDateTime="2026-01-05T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0021 0.0042 0.0063 0.0085 0.012 0.0155 0.0189 0.0224 0.0373 0.0521 0.067 0.0818 0.1626 0.2435 0.3243 0.4051 0.4243 0.4436 0.4629 0.4821 0.4566 0.431 0.4055 0.3799 0.3096 0.2393 0.169 0.0987 0.0766 0.0544 0.0323 0.0101 0.0076 0.0051 0.0025 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0026 0.0127 0.0228 0.0329 0.043 0.0512 0.0595 0.0678 0.0761 0.1521 0.2282 0.3042 0.3803 0.3729 0.3656 0.3582 0.3509 0.3768 0.4028 0.4287 0.4547 0.4306 0.4065 0.3825 0.3584 0.3195 0.2806 0.2418 0.2029 0.1553 0.1078 0.0602 0.0127 0.0095 0.0063 0.0032 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0058 0.0077 0.0111 0.0145 0.0179 0.0213 0.0313 0.0413 0.0512 0.0612 0.0618 0.0624 0.0629 0.0635 0.0629 0.0624 0.0618 0.0613 0.0592 0.0572 0.0551 0.0531 0.0472 0.0412 0.0353 0.0294 0.0233 0.0173 0.0112 0.0051 0.0038 0.0025 0.0013 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0051 0.0101 0.0152 0.0202 0.034 0.0477 0.0614 0.0752 0.0748 0.0745 0.0741 0.0738 0.1087 0.1435 0.1784 0.2132 0.2158 0.2184 0.221 0.2236 0.1945 0.1653 0.1362 0.107 0.0915 0.0759 0.0604 0.0448 0.0355 0.0262 0.0169 0.0076 0.0057 0.0038 0.0019 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0032 0.0063 0.0095 0.0126 0.017 0.0214 0.0258 0.0303 0.041 0.0517 0.0624 0.0732 0.0735 0.0739 0.0743 0.0746 0.0709 0.0671 0.0634 0.0596 0.0588 0.058 0.0571 0.0563 0.046 0.0358 0.0255 0.0153 0.0121 0.0089 0.0057 0.0026 0.0019 0.0013 0.0006 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0029 0.0058 0.0087 0.0116 0.0171 0.0225 0.0279 0.0333 0.0357 0.0381 0.0405 0.0429 0.0455 0.0482 0.0509 0.0535 0.0554 0.0572 0.0591 0.0609 0.057 0.0531 0.0491 0.0452 0.0538 0.0623 0.0709 0.0795 0.0628 0.0462 0.0295 0.0128 0.0096 0.0064 0.0032 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0007 0.0013 0.002 0.0026 0.0166 0.0306 0.0445 0.0585 0.0594 0.0602 0.0611 0.062 0.0589 0.0558 0.0527 0.0496 0.0574 0.0652 0.073 0.0808 0.0789 0.0769 0.075 0.0731 0.0726 0.0721 0.0717 0.0712 0.0721 0.073 0.0739 0.0748 0.0587 0.0425 0.0264 0.0102 0.0077 0.0051 0.0026 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas De Camp x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 622 woningen" id="vorm-warmtepomp" startDateTime="2026-01-05T00:00:00.000000" timestep="900" values="1002.2296 1002.2296 1002.2296 1002.2296 946.2675 946.2675 946.2675 946.2675 946.2675 946.2675 946.2675 946.2675 976.7923 976.7923 976.7923 976.7923 1058.1916 1058.1916 1058.1916 1058.1916 1271.865 1271.865 1271.865 1271.865 1694.1241 1694.1241 1694.1241 1694.1241 2080.7711 2080.7711 2080.7711 2080.7711 2106.2084 2106.2084 2106.2084 2106.2084 2136.7331 2136.7331 2136.7331 2136.7331 2116.3833 2116.3833 2116.3833 2116.3833 1938.3222 1938.3222 1938.3222 1938.3222 1633.0746 1633.0746 1633.0746 1633.0746 1368.5267 1368.5267 1368.5267 1368.5267 1388.8765 1388.8765 1388.8765 1388.8765 1633.0746 1633.0746 1633.0746 1633.0746 1867.0977 1867.0977 1867.0977 1867.0977 1963.7595 1963.7595 1963.7595 1963.7595 1902.71 1902.71 1902.71 1902.71 1806.0482 1806.0482 1806.0482 1806.0482 1714.474 1714.474 1714.474 1714.474 1582.2 1582.2 1582.2 1582.2 1348.1768 1348.1768 1348.1768 1348.1768 1078.5415 1078.5415 1078.5415 1078.5415 971.7048 971.7048 971.7048 971.7048 936.0926 936.0926 936.0926 936.0926 956.4424 956.4424 956.4424 956.4424 1022.5794 1022.5794 1022.5794 1022.5794 1093.8039 1093.8039 1093.8039 1093.8039 1266.7775 1266.7775 1266.7775 1266.7775 1689.0367 1689.0367 1689.0367 1689.0367 2106.2084 2106.2084 2106.2084 2106.2084 2162.1704 2162.1704 2162.1704 2162.1704 2131.6457 2131.6457 2131.6457 2131.6457 2024.809 2024.809 2024.809 2024.809 1755.1736 1755.1736 1755.1736 1755.1736 1577.1125 1577.1125 1577.1125 1577.1125 1378.7016 1378.7016 1378.7016 1378.7016 1292.2148 1292.2148 1292.2148 1292.2148 1460.101 1460.101 1460.101 1460.101 1770.436 1770.436 1770.436 1770.436 1933.2347 1933.2347 1933.2347 1933.2347 1887.4476 1887.4476 1887.4476 1887.4476 1846.7479 1846.7479 1846.7479 1846.7479 1775.5235 1775.5235 1775.5235 1775.5235 1683.9492 1683.9492 1683.9492 1683.9492 1480.4508 1480.4508 1480.4508 1480.4508 1195.5531 1195.5531 1195.5531 1195.5531 1068.3666 1068.3666 1068.3666 1068.3666 1012.4045 1012.4045 1012.4045 1012.4045 1007.317 1007.317 1007.317 1007.317 1042.9293 1042.9293 1042.9293 1042.9293 1139.591 1139.591 1139.591 1139.591 1358.3518 1358.3518 1358.3518 1358.3518 1806.0482 1806.0482 1806.0482 1806.0482 2258.8322 2258.8322 2258.8322 2258.8322 2391.1061 2391.1061 2391.1061 2391.1061 2462.3305 2462.3305 2462.3305 2462.3305 2431.8058 2431.8058 2431.8058 2431.8058 2274.0945 2274.0945 2274.0945 2274.0945 2177.4328 2177.4328 2177.4328 2177.4328 2106.2084 2106.2084 2106.2084 2106.2084 2045.1588 2045.1588 2045.1588 2045.1588 2055.3338 2055.3338 2055.3338 2055.3338 2034.9839 2034.9839 2034.9839 2034.9839 1979.0219 1979.0219 1979.0219 1979.0219 1846.7479 1846.7479 1846.7479 1846.7479 1714.474 1714.474 1714.474 1714.474 1597.4624 1597.4624 1597.4624 1597.4624 1449.926 1449.926 1449.926 1449.926 1236.2527 1236.2527 1236.2527 1236.2527 956.4424 956.4424 956.4424 956.4424 819.081 819.081 819.081 819.081 758.0315 758.0315 758.0315 758.0315 742.7691 742.7691 742.7691 742.7691 783.4688 783.4688 783.4688 783.4688 849.6058 849.6058 849.6058 849.6058 1053.1042 1053.1042 1053.1042 1053.1042 1460.101 1460.101 1460.101 1460.101 1862.0103 1862.0103 1862.0103 1862.0103 1872.1852 1872.1852 1872.1852 1872.1852 1867.0977 1867.0977 1867.0977 1867.0977 1811.1357 1811.1357 1811.1357 1811.1357 1709.3865 1709.3865 1709.3865 1709.3865 1612.7248 1612.7248 1612.7248 1612.7248 1475.3633 1475.3633 1475.3633 1475.3633 1429.5762 1429.5762 1429.5762 1429.5762 1602.5498 1602.5498 1602.5498 1602.5498 1775.5235 1775.5235 1775.5235 1775.5235 1851.8354 1851.8354 1851.8354 1851.8354 1795.8733 1795.8733 1795.8733 1795.8733 1724.6489 1724.6489 1724.6489 1724.6489 1658.5119 1658.5119 1658.5119 1658.5119 1536.4129 1536.4129 1536.4129 1536.4129 1332.9145 1332.9145 1332.9145 1332.9145 1088.7164 1088.7164 1088.7164 1088.7164 966.6174 966.6174 966.6174 966.6174 900.4804 900.4804 900.4804 900.4804 880.1305 880.1305 880.1305 880.1305 895.3929 895.3929 895.3929 895.3929 961.5299 961.5299 961.5299 961.5299 1139.591 1139.591 1139.591 1139.591 1531.3254 1531.3254 1531.3254 1531.3254 1907.7974 1907.7974 1907.7974 1907.7974 1933.2347 1933.2347 1933.2347 1933.2347 1938.3222 1938.3222 1938.3222 1938.3222 1882.3601 1882.3601 1882.3601 1882.3601 1739.9113 1739.9113 1739.9113 1739.9113 1673.7743 1673.7743 1673.7743 1673.7743 1678.8617 1678.8617 1678.8617 1678.8617 1724.6489 1724.6489 1724.6489 1724.6489 1831.4855 1831.4855 1831.4855 1831.4855 1892.535 1892.535 1892.535 1892.535 1892.535 1892.535 1892.535 1892.535 1836.573 1836.573 1836.573 1836.573 1775.5235 1775.5235 1775.5235 1775.5235 1729.7363 1729.7363 1729.7363 1729.7363 1668.6868 1668.6868 1668.6868 1668.6868 1526.2379 1526.2379 1526.2379 1526.2379 1287.1273 1287.1273 1287.1273 1287.1273 1124.3286 1124.3286 1124.3286 1124.3286 1063.2791 1063.2791 1063.2791 1063.2791 1073.454 1073.454 1073.454 1073.454 1109.0662 1109.0662 1109.0662 1109.0662 1180.2907 1180.2907 1180.2907 1180.2907 1282.0399 1282.0399 1282.0399 1282.0399 1465.1884 1465.1884 1465.1884 1465.1884 1750.0862 1750.0862 1750.0862 1750.0862 2050.2463 2050.2463 2050.2463 2050.2463 2238.4823 2238.4823 2238.4823 2238.4823 2284.2695 2284.2695 2284.2695 2284.2695 2223.2199 2223.2199 2223.2199 2223.2199 2213.045 2213.045 2213.045 2213.045 2085.8585 2085.8585 2085.8585 2085.8585 2014.6341 2014.6341 2014.6341 2014.6341 1968.8469 1968.8469 1968.8469 1968.8469 1994.2842 1994.2842 1994.2842 1994.2842 2024.809 2024.809 2024.809 2024.809 1943.4096 1943.4096 1943.4096 1943.4096 1917.9723 1917.9723 1917.9723 1917.9723 1836.573 1836.573 1836.573 1836.573 1755.1736 1755.1736 1755.1736 1755.1736 1617.8122 1617.8122 1617.8122 1617.8122 1409.2264 1409.2264 1409.2264 1409.2264 1317.6521 1317.6521 1317.6521 1317.6521 1256.6026 1256.6026 1256.6026 1256.6026 1220.9904 1220.9904 1220.9904 1220.9904 1261.69 1261.69 1261.69 1261.69 1383.7891 1383.7891 1383.7891 1383.7891 1536.4129 1536.4129 1536.4129 1536.4129 1729.7363 1729.7363 1729.7363 1729.7363 1923.0598 1923.0598 1923.0598 1923.0598 2187.6077 2187.6077 2187.6077 2187.6077 2330.0566 2330.0566 2330.0566 2330.0566 2299.5318 2299.5318 2299.5318 2299.5318 2294.4444 2294.4444 2294.4444 2294.4444 2172.3453 2172.3453 2172.3453 2172.3453 2146.908 2146.908 2146.908 2146.908 2024.809 2024.809 2024.809 2024.809 2075.6836 2075.6836 2075.6836 2075.6836 2080.7711 2080.7711 2080.7711 2080.7711 2080.7711 2080.7711 2080.7711 2080.7711 2065.5087 2065.5087 2065.5087 2065.5087 2050.2463 2050.2463 2050.2463 2050.2463 1984.1093 1984.1093 1984.1093 1984.1093 1846.7479 1846.7479 1846.7479 1846.7479 1587.2875 1587.2875 1587.2875 1587.2875 1302.3897 1302.3897 1302.3897 1302.3897">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-warmtepomp-qau"/>
      </profile>
    </profiles>
  </energySystemInformation>
</esdl:EnergySystem>

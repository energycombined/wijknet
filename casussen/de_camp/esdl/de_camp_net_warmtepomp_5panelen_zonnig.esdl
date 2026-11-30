<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="De Camp Leiden (net, zonnigste week 20-26 april 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (straling KNMI, zelfde jaar). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="0503f0ad-910e-40ea-9642-4bd5184218e0">
  <instance xsi:type="esdl:Instance" id="53c76f6e-14bd-4d2f-b387-1f6e4783b275" name="Instance">
    <area xsi:type="esdl:Area" id="1fe9f7fa-a964-4f30-99d4-2d97250dc87c" name="Leiden">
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
        <asset xsi:type="esdl:HeatPump" name="73 warmtepompen bij S01" power="154124.58974999998" COP="2.5" id="NIEUW-002-S01">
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
        <asset xsi:type="esdl:HeatPump" name="123 warmtepompen bij S02" power="259689.37725" COP="2.5" id="NIEUW-004-S02">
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
        <asset xsi:type="esdl:HeatPump" name="38 warmtepompen bij S03" power="80229.23849999999" COP="2.5" id="NIEUW-006-S03">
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
        <asset xsi:type="esdl:HeatPump" name="106 warmtepompen bij S04" power="223797.34949999998" COP="2.5" id="NIEUW-008-S04">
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
        <asset xsi:type="esdl:HeatPump" name="53 warmtepompen bij S06" power="111898.67474999999" COP="2.5" id="NIEUW-012-S06">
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
        <asset xsi:type="esdl:HeatPump" name="94 warmtepompen bij S07" power="198461.80049999998" COP="2.5" id="NIEUW-014-S07">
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
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname De Camp, kwartier, 1 = jaarpiek" id="vorm-afname" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.2853 0.279 0.2696 0.2602 0.2571 0.2508 0.2414 0.2382 0.2414 0.2414 0.2382 0.2382 0.2351 0.2288 0.232 0.2351 0.2351 0.232 0.2351 0.2382 0.2382 0.2445 0.2476 0.2539 0.2947 0.3009 0.3166 0.3323 0.4013 0.4232 0.4389 0.4483 0.4765 0.4922 0.4984 0.5141 0.5361 0.5643 0.5862 0.5956 0.6082 0.6082 0.627 0.6426 0.6301 0.6207 0.6301 0.6395 0.6489 0.652 0.6395 0.6238 0.6238 0.6238 0.6238 0.6176 0.6301 0.6238 0.627 0.6332 0.6207 0.6207 0.6301 0.6364 0.6395 0.6426 0.652 0.6552 0.6646 0.6897 0.6959 0.7147 0.6865 0.6332 0.5768 0.558 0.5361 0.5172 0.5047 0.4984 0.4922 0.4922 0.4953 0.5016 0.4357 0.4357 0.4169 0.4044 0.3918 0.373 0.3636 0.3542 0.348 0.3386 0.3229 0.3103 0.3009 0.2915 0.279 0.2727 0.2696 0.2633 0.2571 0.2539 0.2476 0.2445 0.2445 0.2508 0.2445 0.2414 0.232 0.2382 0.2382 0.2382 0.2414 0.2414 0.2445 0.2445 0.2476 0.2602 0.2978 0.3103 0.3166 0.3354 0.3918 0.4075 0.4232 0.4326 0.4639 0.4796 0.4922 0.5047 0.5549 0.5705 0.5705 0.605 0.6113 0.6113 0.6113 0.6207 0.6332 0.6238 0.627 0.627 0.6458 0.652 0.6332 0.6238 0.6332 0.6332 0.627 0.6144 0.6113 0.6113 0.6238 0.6238 0.6238 0.6238 0.6144 0.6301 0.6207 0.6238 0.6364 0.6332 0.6552 0.674 0.6897 0.7022 0.6614 0.6082 0.5705 0.5517 0.5423 0.5235 0.5172 0.511 0.5141 0.511 0.5047 0.5047 0.4483 0.442 0.4389 0.4263 0.4201 0.3918 0.3856 0.3668 0.3511 0.3417 0.326 0.3103 0.3041 0.2915 0.2759 0.2665 0.2633 0.2602 0.2539 0.2476 0.2414 0.2351 0.2414 0.2414 0.2414 0.2382 0.2382 0.232 0.232 0.2351 0.2414 0.2414 0.2476 0.2508 0.2508 0.2602 0.2853 0.3009 0.3135 0.3292 0.3856 0.4013 0.4232 0.4326 0.4545 0.4796 0.4984 0.5016 0.5392 0.5768 0.5831 0.5987 0.5987 0.6019 0.6113 0.6207 0.6238 0.6301 0.6301 0.6332 0.6395 0.6395 0.6332 0.6458 0.6364 0.6332 0.6332 0.6364 0.627 0.6332 0.6332 0.6238 0.6301 0.6395 0.6395 0.6207 0.6332 0.6364 0.6395 0.6489 0.6583 0.6677 0.6928 0.7147 0.6677 0.5925 0.5643 0.5549 0.5423 0.5141 0.511 0.5141 0.5016 0.5016 0.5078 0.5016 0.442 0.4389 0.4263 0.4295 0.4107 0.4044 0.3918 0.3668 0.3542 0.3386 0.3229 0.3072 0.3041 0.2915 0.279 0.2759 0.2665 0.2602 0.2539 0.2476 0.2445 0.2445 0.2445 0.2445 0.2414 0.2414 0.2351 0.232 0.232 0.2351 0.232 0.2414 0.2445 0.2539 0.2539 0.2539 0.2884 0.2978 0.3166 0.3292 0.395 0.4389 0.4702 0.4859 0.5172 0.5298 0.5298 0.5486 0.5611 0.5674 0.5674 0.5987 0.5987 0.5987 0.6144 0.627 0.627 0.6301 0.627 0.6364 0.6426 0.6614 0.6458 0.6395 0.6426 0.6489 0.6301 0.6301 0.6364 0.6489 0.6426 0.6426 0.6332 0.6395 0.6301 0.6395 0.6395 0.6332 0.6426 0.6458 0.6646 0.6928 0.6991 0.721 0.7179 0.7304 0.7179 0.7179 0.7085 0.6959 0.6865 0.674 0.6614 0.6677 0.6677 0.6646 0.5737 0.5329 0.4859 0.4483 0.4232 0.4075 0.3981 0.3824 0.373 0.3668 0.3417 0.3229 0.3197 0.3072 0.2947 0.2884 0.2821 0.2759 0.2727 0.2633 0.2633 0.2571 0.2539 0.2508 0.2508 0.2539 0.2476 0.2414 0.2382 0.2445 0.2476 0.2476 0.2571 0.2571 0.2539 0.2696 0.3009 0.3103 0.3166 0.3292 0.3856 0.4013 0.4138 0.4357 0.4671 0.489 0.4984 0.5141 0.5643 0.5925 0.5956 0.6144 0.6238 0.6332 0.6458 0.6395 0.6332 0.6364 0.6332 0.6395 0.6489 0.6426 0.6332 0.6301 0.6364 0.6458 0.6426 0.6332 0.6364 0.6458 0.6301 0.627 0.627 0.6332 0.6458 0.6771 0.6677 0.6426 0.6489 0.6489 0.6677 0.6865 0.6928 0.7085 0.652 0.6176 0.5643 0.5486 0.5392 0.511 0.511 0.5078 0.5016 0.4953 0.5016 0.4953 0.4357 0.4451 0.4326 0.4263 0.4138 0.3981 0.3887 0.3762 0.3605 0.3448 0.3292 0.3197 0.3135 0.3072 0.2978 0.2947 0.2947 0.2821 0.2696 0.2665 0.2633 0.2602 0.2571 0.2571 0.2539 0.2445 0.2445 0.2445 0.2414 0.2445 0.2445 0.2508 0.2476 0.2445 0.2476 0.2508 0.2759 0.2853 0.2947 0.2947 0.2947 0.2978 0.3135 0.326 0.348 0.3636 0.3762 0.3918 0.4483 0.4859 0.4953 0.5298 0.5423 0.5455 0.5486 0.5549 0.5705 0.5674 0.5893 0.5987 0.6082 0.6019 0.6019 0.6019 0.5987 0.5799 0.5893 0.5893 0.5831 0.5893 0.5768 0.5799 0.5705 0.5799 0.5956 0.5893 0.5799 0.5862 0.5831 0.5831 0.5831 0.5799 0.5893 0.5925 0.5611 0.5235 0.5204 0.5016 0.4639 0.442 0.4483 0.4483 0.4451 0.4483 0.4514 0.4483 0.4451 0.4389 0.4232 0.4075 0.4075 0.395 0.3793 0.373 0.3511 0.3417 0.3229 0.3072 0.3041 0.2947 0.2821 0.2727 0.2696 0.2633 0.2602 0.2571 0.2539 0.2508 0.2539 0.2508 0.2414 0.2414 0.2382 0.2382 0.2382 0.2445 0.2414 0.2476 0.2414 0.2414 0.2414 0.2414 0.2665 0.2759 0.2727 0.2727 0.2821 0.2884 0.2915 0.3072 0.3166 0.3323 0.3542 0.3636 0.3668 0.3856 0.3981 0.4044 0.4201 0.4263 0.4671 0.4671 0.4922 0.5078 0.5204 0.5611 0.5737 0.5486 0.5455 0.5674 0.5611 0.558 0.5611 0.558 0.5517 0.5423 0.5517 0.5486 0.5455 0.5455 0.5643 0.5549 0.5517 0.5486 0.558 0.5549 0.5235 0.5047 0.5047 0.5047 0.5047 0.4577 0.4639 0.4357 0.442 0.4326 0.4201 0.4232 0.4201 0.4169 0.4044 0.4013 0.3918 0.395 0.3981 0.3824 0.3762 0.373 0.3636 0.3511 0.3448 0.3323 0.3072 0.3009">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid" id="vorm-zon" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.0051 0.0146 0.0241 0.0336 0.0431 0.0623 0.0814 0.1005 0.1197 0.1402 0.1607 0.1812 0.2018 0.2364 0.2711 0.3058 0.3405 0.3391 0.3377 0.3363 0.3349 0.361 0.387 0.4131 0.4392 0.4194 0.3996 0.3799 0.3601 0.3834 0.4068 0.4301 0.4534 0.4343 0.4152 0.3961 0.3771 0.3761 0.3751 0.3742 0.3732 0.3605 0.3478 0.3351 0.3224 0.299 0.2756 0.2522 0.2288 0.1919 0.1551 0.1182 0.0813 0.0666 0.0518 0.037 0.0222 0.0167 0.0111 0.0056 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0025 0.0111 0.0197 0.0284 0.037 0.0768 0.1166 0.1564 0.1962 0.241 0.2858 0.3306 0.3755 0.4164 0.4572 0.4981 0.539 0.5723 0.6056 0.6389 0.6722 0.6936 0.7149 0.7363 0.7577 0.7653 0.7729 0.7805 0.7881 0.7844 0.7807 0.7771 0.7734 0.7582 0.743 0.7278 0.7126 0.6843 0.656 0.6277 0.5994 0.5621 0.5248 0.4875 0.4502 0.4058 0.3613 0.3169 0.2724 0.2279 0.1833 0.1388 0.0942 0.0737 0.0532 0.0327 0.0123 0.0092 0.0061 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0056 0.0075 0.0171 0.0267 0.0362 0.0458 0.0864 0.1269 0.1675 0.2081 0.2539 0.2998 0.3457 0.3916 0.4323 0.4731 0.5139 0.5547 0.5855 0.6163 0.6471 0.6779 0.6987 0.7195 0.7403 0.7611 0.7682 0.7752 0.7823 0.7894 0.783 0.7767 0.7704 0.7641 0.7492 0.7342 0.7193 0.7044 0.6772 0.65 0.6228 0.5956 0.558 0.5205 0.4829 0.4453 0.4022 0.359 0.3158 0.2727 0.2285 0.1843 0.1401 0.0958 0.075 0.0542 0.0333 0.0125 0.0094 0.0063 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0128 0.0207 0.0285 0.0363 0.0742 0.112 0.1498 0.1876 0.2415 0.2955 0.3494 0.4034 0.4429 0.4824 0.5219 0.5614 0.5925 0.6236 0.6547 0.6858 0.7055 0.7251 0.7448 0.7645 0.7745 0.7846 0.7947 0.8047 0.8002 0.7957 0.7912 0.7867 0.7695 0.7522 0.735 0.7178 0.6919 0.6661 0.6403 0.6144 0.5769 0.5393 0.5017 0.4641 0.4197 0.3752 0.3308 0.2864 0.2405 0.1946 0.1487 0.1028 0.081 0.0592 0.0373 0.0155 0.0116 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0057 0.0076 0.0163 0.025 0.0336 0.0423 0.0705 0.0987 0.1269 0.1551 0.1944 0.2337 0.2729 0.3122 0.374 0.4358 0.4976 0.5595 0.5877 0.6159 0.6441 0.6723 0.6937 0.7151 0.7365 0.7579 0.7704 0.783 0.7955 0.808 0.8014 0.7948 0.7881 0.7815 0.7676 0.7536 0.7396 0.7256 0.7 0.6743 0.6486 0.6229 0.5835 0.5441 0.5047 0.4654 0.4205 0.3756 0.3307 0.2858 0.2404 0.195 0.1496 0.1042 0.082 0.0599 0.0377 0.0155 0.0117 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0101 0.0152 0.0203 0.0254 0.0505 0.0756 0.1007 0.1257 0.1964 0.267 0.3377 0.4083 0.4471 0.486 0.5248 0.5637 0.5966 0.6295 0.6624 0.6954 0.7159 0.7364 0.7569 0.7774 0.7853 0.7931 0.801 0.8089 0.8052 0.8015 0.7978 0.7941 0.7784 0.7627 0.747 0.7313 0.704 0.6767 0.6494 0.6222 0.5834 0.5446 0.5058 0.467 0.4198 0.3726 0.3253 0.2781 0.2326 0.1871 0.1417 0.0962 0.0753 0.0543 0.0334 0.0125 0.0094 0.0062 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.005 0.0075 0.01 0.0168 0.0236 0.0304 0.0372 0.0663 0.0954 0.1245 0.1536 0.206 0.2585 0.3109 0.3634 0.3958 0.4282 0.4606 0.4931 0.5274 0.5617 0.596 0.6304 0.658 0.6857 0.7134 0.7411 0.7499 0.7587 0.7675 0.7763 0.7726 0.769 0.7654 0.7617 0.7413 0.7208 0.7003 0.6798 0.6473 0.6147 0.5822 0.5496 0.5227 0.4958 0.4689 0.442 0.3986 0.3551 0.3117 0.2683 0.2212 0.174 0.1268 0.0796 0.064 0.0484 0.0328 0.0172 0.0129 0.0086 0.0043 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas De Camp x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 622 woningen" id="vorm-warmtepomp" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="193.3235 193.3235 193.3235 193.3235 167.8862 167.8862 167.8862 167.8862 172.9736 172.9736 172.9736 172.9736 203.4984 203.4984 203.4984 203.4984 244.1981 244.1981 244.1981 244.1981 340.8598 340.8598 340.8598 340.8598 574.883 574.883 574.883 574.883 763.119 763.119 763.119 763.119 620.6701 620.6701 620.6701 620.6701 524.0084 524.0084 524.0084 524.0084 503.6585 503.6585 503.6585 503.6585 513.8334 513.8334 513.8334 513.8334 503.6585 503.6585 503.6585 503.6585 488.3961 488.3961 488.3961 488.3961 503.6585 503.6585 503.6585 503.6585 422.2592 422.2592 422.2592 422.2592 310.335 310.335 310.335 310.335 366.2971 366.2971 366.2971 366.2971 391.7344 391.7344 391.7344 391.7344 396.8219 396.8219 396.8219 396.8219 457.8714 457.8714 457.8714 457.8714 457.8714 457.8714 457.8714 457.8714 396.8219 396.8219 396.8219 396.8219 289.9852 289.9852 289.9852 289.9852 234.0232 234.0232 234.0232 234.0232 218.7608 218.7608 218.7608 218.7608 218.7608 218.7608 218.7608 218.7608 234.0232 234.0232 234.0232 234.0232 289.9852 289.9852 289.9852 289.9852 406.9968 406.9968 406.9968 406.9968 666.4572 666.4572 666.4572 666.4572 844.5183 844.5183 844.5183 844.5183 656.2823 656.2823 656.2823 656.2823 503.6585 503.6585 503.6585 503.6585 447.6965 447.6965 447.6965 447.6965 508.746 508.746 508.746 508.746 452.7839 452.7839 452.7839 452.7839 386.6469 386.6469 386.6469 386.6469 340.8598 340.8598 340.8598 340.8598 295.0727 295.0727 295.0727 295.0727 264.5479 264.5479 264.5479 264.5479 264.5479 264.5479 264.5479 264.5479 310.335 310.335 310.335 310.335 320.51 320.51 320.51 320.51 356.1222 356.1222 356.1222 356.1222 386.6469 386.6469 386.6469 386.6469 345.9473 345.9473 345.9473 345.9473 254.373 254.373 254.373 254.373 198.4109 198.4109 198.4109 198.4109 183.1486 183.1486 183.1486 183.1486 193.3235 193.3235 193.3235 193.3235 218.7608 218.7608 218.7608 218.7608 269.6354 269.6354 269.6354 269.6354 371.3846 371.3846 371.3846 371.3846 620.6701 620.6701 620.6701 620.6701 773.2939 773.2939 773.2939 773.2939 595.2328 595.2328 595.2328 595.2328 478.2212 478.2212 478.2212 478.2212 478.2212 478.2212 478.2212 478.2212 386.6469 386.6469 386.6469 386.6469 330.6849 330.6849 330.6849 330.6849 264.5479 264.5479 264.5479 264.5479 239.1106 239.1106 239.1106 239.1106 188.236 188.236 188.236 188.236 188.236 188.236 188.236 188.236 234.0232 234.0232 234.0232 234.0232 254.373 254.373 254.373 254.373 264.5479 264.5479 264.5479 264.5479 295.0727 295.0727 295.0727 295.0727 320.51 320.51 320.51 320.51 295.0727 295.0727 295.0727 295.0727 213.6733 213.6733 213.6733 213.6733 157.7113 157.7113 157.7113 157.7113 147.5363 147.5363 147.5363 147.5363 152.6238 152.6238 152.6238 152.6238 167.8862 167.8862 167.8862 167.8862 203.4984 203.4984 203.4984 203.4984 284.8977 284.8977 284.8977 284.8977 493.4836 493.4836 493.4836 493.4836 666.4572 666.4572 666.4572 666.4572 559.6206 559.6206 559.6206 559.6206 447.6965 447.6965 447.6965 447.6965 478.2212 478.2212 478.2212 478.2212 386.6469 386.6469 386.6469 386.6469 335.7723 335.7723 335.7723 335.7723 279.8103 279.8103 279.8103 279.8103 254.373 254.373 254.373 254.373 208.5859 208.5859 208.5859 208.5859 223.8482 223.8482 223.8482 223.8482 259.4605 259.4605 259.4605 259.4605 274.7228 274.7228 274.7228 274.7228 289.9852 289.9852 289.9852 289.9852 325.5974 325.5974 325.5974 325.5974 356.1222 356.1222 356.1222 356.1222 325.5974 325.5974 325.5974 325.5974 249.2855 249.2855 249.2855 249.2855 198.4109 198.4109 198.4109 198.4109 183.1486 183.1486 183.1486 183.1486 188.236 188.236 188.236 188.236 218.7608 218.7608 218.7608 218.7608 269.6354 269.6354 269.6354 269.6354 356.1222 356.1222 356.1222 356.1222 569.7955 569.7955 569.7955 569.7955 717.3318 717.3318 717.3318 717.3318 620.6701 620.6701 620.6701 620.6701 524.0084 524.0084 524.0084 524.0084 513.8334 513.8334 513.8334 513.8334 437.5215 437.5215 437.5215 437.5215 386.6469 386.6469 386.6469 386.6469 335.7723 335.7723 335.7723 335.7723 300.1601 300.1601 300.1601 300.1601 264.5479 264.5479 264.5479 264.5479 244.1981 244.1981 244.1981 244.1981 264.5479 264.5479 264.5479 264.5479 289.9852 289.9852 289.9852 289.9852 315.4225 315.4225 315.4225 315.4225 356.1222 356.1222 356.1222 356.1222 381.5595 381.5595 381.5595 381.5595 356.1222 356.1222 356.1222 356.1222 295.0727 295.0727 295.0727 295.0727 244.1981 244.1981 244.1981 244.1981 234.0232 234.0232 234.0232 234.0232 234.0232 234.0232 234.0232 234.0232 239.1106 239.1106 239.1106 239.1106 254.373 254.373 254.373 254.373 305.2476 305.2476 305.2476 305.2476 406.9968 406.9968 406.9968 406.9968 513.8334 513.8334 513.8334 513.8334 549.4457 549.4457 549.4457 549.4457 503.6585 503.6585 503.6585 503.6585 468.0463 468.0463 468.0463 468.0463 483.3087 483.3087 483.3087 483.3087 366.2971 366.2971 366.2971 366.2971 335.7723 335.7723 335.7723 335.7723 300.1601 300.1601 300.1601 300.1601 239.1106 239.1106 239.1106 239.1106 228.9357 228.9357 228.9357 228.9357 244.1981 244.1981 244.1981 244.1981 244.1981 244.1981 244.1981 244.1981 244.1981 244.1981 244.1981 244.1981 289.9852 289.9852 289.9852 289.9852 310.335 310.335 310.335 310.335 279.8103 279.8103 279.8103 279.8103 234.0232 234.0232 234.0232 234.0232 193.3235 193.3235 193.3235 193.3235 172.9736 172.9736 172.9736 172.9736 183.1486 183.1486 183.1486 183.1486 188.236 188.236 188.236 188.236 213.6733 213.6733 213.6733 213.6733 259.4605 259.4605 259.4605 259.4605 330.6849 330.6849 330.6849 330.6849 386.6469 386.6469 386.6469 386.6469 386.6469 386.6469 386.6469 386.6469 376.472 376.472 376.472 376.472 386.6469 386.6469 386.6469 386.6469 447.6965 447.6965 447.6965 447.6965 412.0842 412.0842 412.0842 412.0842 315.4225 315.4225 315.4225 315.4225 300.1601 300.1601 300.1601 300.1601 218.7608 218.7608 218.7608 218.7608 259.4605 259.4605 259.4605 259.4605 320.51 320.51 320.51 320.51 295.0727 295.0727 295.0727 295.0727 279.8103 279.8103 279.8103 279.8103 295.0727 295.0727 295.0727 295.0727 305.2476 305.2476 305.2476 305.2476 284.8977 284.8977 284.8977 284.8977 239.1106 239.1106 239.1106 239.1106">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-warmtepomp-qau"/>
      </profile>
    </profiles>
  </energySystemInformation>
</esdl:EnergySystem>

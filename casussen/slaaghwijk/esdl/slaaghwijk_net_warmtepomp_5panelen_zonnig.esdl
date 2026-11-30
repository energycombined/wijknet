<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="Slaaghwijk Leiden (net, zonnigste week 20-26 april 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (straling KNMI, zelfde jaar). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="2e766f03-6414-40e0-90e6-f0b3f2b67798">
  <instance xsi:type="esdl:Instance" id="7705b451-fd68-49fd-9354-8d03191be613" name="Instance">
    <area xsi:type="esdl:Area" id="28cac8c2-1daa-431a-b09b-0a2a560dc1b8" name="Leiden">
      <area xsi:type="esdl:Area" id="BU05460800" name="Slaaghwijk" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17357896" lon="4.500331118"/>
          <port xsi:type="esdl:InPort" id="S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-in K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S01" name="Slaaghwijk S01" description="Liander: capaciteit 250, gemeten piek 60 kW; 85 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002826-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17357896" lon="4.500331118"/>
          <port xsi:type="esdl:InPort" id="S01-in" name="InPort" connectedTo="S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17357896" lon="4.500331118"/>
          <port xsi:type="esdl:InPort" id="S01-LS-in" name="InPort" connectedTo="S01-uit NIEUW-001-S01-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-VRAAG-in NIEUW-002-S01-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S01-VRAAG" name="Bestaande vraag S01 (85 woningen)" power="60000.0">
          <geometry xsi:type="esdl:Point" lat="52.17345896" lon="4.500331118"/>
          <port xsi:type="esdl:InPort" id="S01-VRAAG-in" name="InPort" connectedTo="S01-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S01-VRAAG-p" multiplier="60000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-MS" name="S02 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17497979" lon="4.501569271"/>
          <port xsi:type="esdl:InPort" id="S02-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K02-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-in K03-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S02" name="Slaaghwijk S02" description="Liander: capaciteit 250, gemeten piek 162 kW; 125 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002763-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17497979" lon="4.501569271"/>
          <port xsi:type="esdl:InPort" id="S02-in" name="InPort" connectedTo="S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17497979" lon="4.501569271"/>
          <port xsi:type="esdl:InPort" id="S02-LS-in" name="InPort" connectedTo="S02-uit NIEUW-003-S02-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-VRAAG-in NIEUW-004-S02-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S02-VRAAG" name="Bestaande vraag S02 (125 woningen)" power="162000.0">
          <geometry xsi:type="esdl:Point" lat="52.17485979" lon="4.501569271"/>
          <port xsi:type="esdl:InPort" id="S02-VRAAG-in" name="InPort" connectedTo="S02-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S02-VRAAG-p" multiplier="162000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-MS" name="S03 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17493523" lon="4.503803289"/>
          <port xsi:type="esdl:InPort" id="S03-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K03-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-in K04-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S03" name="Slaaghwijk S03" description="Liander: capaciteit 400, gemeten piek 158 kW; 183 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002759-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17493523" lon="4.503803289"/>
          <port xsi:type="esdl:InPort" id="S03-in" name="InPort" connectedTo="S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17493523" lon="4.503803289"/>
          <port xsi:type="esdl:InPort" id="S03-LS-in" name="InPort" connectedTo="S03-uit NIEUW-005-S03-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-VRAAG-in NIEUW-006-S03-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S03-VRAAG" name="Bestaande vraag S03 (183 woningen)" power="158000.0">
          <geometry xsi:type="esdl:Point" lat="52.17481523" lon="4.503803289"/>
          <port xsi:type="esdl:InPort" id="S03-VRAAG-in" name="InPort" connectedTo="S03-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S03-VRAAG-p" multiplier="158000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-MS" name="S04 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17530072" lon="4.505302225"/>
          <port xsi:type="esdl:InPort" id="S04-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K04-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-in K05-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S04" name="Slaaghwijk S04" description="Liander: capaciteit 250, gemeten piek 150 kW; 144 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002756-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17530072" lon="4.505302225"/>
          <port xsi:type="esdl:InPort" id="S04-in" name="InPort" connectedTo="S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17530072" lon="4.505302225"/>
          <port xsi:type="esdl:InPort" id="S04-LS-in" name="InPort" connectedTo="S04-uit NIEUW-007-S04-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-VRAAG-in NIEUW-008-S04-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S04-VRAAG" name="Bestaande vraag S04 (144 woningen)" power="150000.0">
          <geometry xsi:type="esdl:Point" lat="52.17518072" lon="4.505302225"/>
          <port xsi:type="esdl:InPort" id="S04-VRAAG-in" name="InPort" connectedTo="S04-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S04-VRAAG-p" multiplier="150000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-MS" name="S05 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17229588" lon="4.504880094"/>
          <port xsi:type="esdl:InPort" id="S05-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K05-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-in K06-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S05" name="Slaaghwijk S05" description="Liander: capaciteit 250, gemeten piek 127 kW; 78 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002855-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17229588" lon="4.504880094"/>
          <port xsi:type="esdl:InPort" id="S05-in" name="InPort" connectedTo="S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17229588" lon="4.504880094"/>
          <port xsi:type="esdl:InPort" id="S05-LS-in" name="InPort" connectedTo="S05-uit NIEUW-009-S05-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-VRAAG-in NIEUW-010-S05-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S05-VRAAG" name="Bestaande vraag S05 (78 woningen)" power="127000.0">
          <geometry xsi:type="esdl:Point" lat="52.17217588" lon="4.504880094"/>
          <port xsi:type="esdl:InPort" id="S05-VRAAG-in" name="InPort" connectedTo="S05-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S05-VRAAG-p" multiplier="127000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-MS" name="S06 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17541384" lon="4.498679978"/>
          <port xsi:type="esdl:InPort" id="S06-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K06-uit"/>
          <port xsi:type="esdl:OutPort" id="S06-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-in K07-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S06" name="Slaaghwijk S06" description="Liander: capaciteit 250, gemeten piek 131 kW; 1 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002764-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17541384" lon="4.498679978"/>
          <port xsi:type="esdl:InPort" id="S06-in" name="InPort" connectedTo="S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S06-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-LS" name="S06 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17541384" lon="4.498679978"/>
          <port xsi:type="esdl:InPort" id="S06-LS-in" name="InPort" connectedTo="S06-uit NIEUW-011-S06-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S06-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-VRAAG-in NIEUW-012-S06-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S06-VRAAG" name="Bestaande vraag S06 (1 woningen)" power="131000.0">
          <geometry xsi:type="esdl:Point" lat="52.175293839999995" lon="4.498679978"/>
          <port xsi:type="esdl:InPort" id="S06-VRAAG-in" name="InPort" connectedTo="S06-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S06-VRAAG-p" multiplier="131000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-MS" name="S07 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17566554" lon="4.495792707"/>
          <port xsi:type="esdl:InPort" id="S07-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K07-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-in K08-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S07" name="Slaaghwijk S07" description="Liander: capaciteit 400, gemeten piek 346 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002765-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17566554" lon="4.495792707"/>
          <port xsi:type="esdl:InPort" id="S07-in" name="InPort" connectedTo="S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S07-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-LS" name="S07 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17566554" lon="4.495792707"/>
          <port xsi:type="esdl:InPort" id="S07-LS-in" name="InPort" connectedTo="S07-uit NIEUW-013-S07-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S07-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-VRAAG-in NIEUW-014-S07-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S07-VRAAG" name="Bestaande vraag S07 (0 woningen)" power="346000.0">
          <geometry xsi:type="esdl:Point" lat="52.175545539999995" lon="4.495792707"/>
          <port xsi:type="esdl:InPort" id="S07-VRAAG-in" name="InPort" connectedTo="S07-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S08-in" name="InPort" connectedTo="S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S08-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-LS" name="S08 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17319883" lon="4.495733378"/>
          <port xsi:type="esdl:InPort" id="S08-LS-in" name="InPort" connectedTo="S08-uit NIEUW-015-S08-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S08-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-VRAAG-in NIEUW-016-S08-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S08-VRAAG" name="Bestaande vraag S08 (0 woningen)" power="45000.0">
          <geometry xsi:type="esdl:Point" lat="52.173078829999994" lon="4.495733378"/>
          <port xsi:type="esdl:InPort" id="S08-VRAAG-in" name="InPort" connectedTo="S08-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S09-in" name="InPort" connectedTo="S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S09-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S09-LS" name="S09 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1741303" lon="4.497857566"/>
          <port xsi:type="esdl:InPort" id="S09-LS-in" name="InPort" connectedTo="S09-uit NIEUW-017-S09-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S09-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-VRAAG-in NIEUW-018-S09-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S09-VRAAG" name="Bestaande vraag S09 (0 woningen)" power="189000.0">
          <geometry xsi:type="esdl:Point" lat="52.1740103" lon="4.497857566"/>
          <port xsi:type="esdl:InPort" id="S09-VRAAG-in" name="InPort" connectedTo="S09-LS-uit" carrier="elektriciteit">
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
          <port xsi:type="esdl:InPort" id="S10-in" name="InPort" connectedTo="S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S10-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S10-LS" name="S10 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17222201" lon="4.509580381"/>
          <port xsi:type="esdl:InPort" id="S10-LS-in" name="InPort" connectedTo="S10-uit NIEUW-019-S10-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S10-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-VRAAG-in NIEUW-020-S10-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S10-VRAAG" name="Bestaande vraag S10 (73 woningen)" power="95000.0">
          <geometry xsi:type="esdl:Point" lat="52.172102009999996" lon="4.509580381"/>
          <port xsi:type="esdl:InPort" id="S10-VRAAG-in" name="InPort" connectedTo="S10-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S10-VRAAG-p" multiplier="95000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-MS" name="S11 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17268394" lon="4.506516509"/>
          <port xsi:type="esdl:InPort" id="S11-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K11-uit"/>
          <port xsi:type="esdl:OutPort" id="S11-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-in K12-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S11" name="Slaaghwijk S11" description="Liander: capaciteit 250, gemeten piek 104 kW; 133 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002854-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17268394" lon="4.506516509"/>
          <port xsi:type="esdl:InPort" id="S11-in" name="InPort" connectedTo="S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S11-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-LS" name="S11 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17268394" lon="4.506516509"/>
          <port xsi:type="esdl:InPort" id="S11-LS-in" name="InPort" connectedTo="S11-uit NIEUW-021-S11-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S11-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-VRAAG-in NIEUW-022-S11-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S11-VRAAG" name="Bestaande vraag S11 (133 woningen)" power="104000.0">
          <geometry xsi:type="esdl:Point" lat="52.172563939999996" lon="4.506516509"/>
          <port xsi:type="esdl:InPort" id="S11-VRAAG-in" name="InPort" connectedTo="S11-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S11-VRAAG-p" multiplier="104000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-MS" name="S12 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17360413" lon="4.507201694"/>
          <port xsi:type="esdl:InPort" id="S12-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K12-uit"/>
          <port xsi:type="esdl:OutPort" id="S12-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-in K13-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S12" name="Slaaghwijk S12" description="Liander: capaciteit 250, gemeten piek 70 kW; 35 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002853-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17360413" lon="4.507201694"/>
          <port xsi:type="esdl:InPort" id="S12-in" name="InPort" connectedTo="S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S12-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-LS" name="S12 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17360413" lon="4.507201694"/>
          <port xsi:type="esdl:InPort" id="S12-LS-in" name="InPort" connectedTo="S12-uit NIEUW-023-S12-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S12-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-VRAAG-in NIEUW-024-S12-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S12-VRAAG" name="Bestaande vraag S12 (35 woningen)" power="70000.0">
          <geometry xsi:type="esdl:Point" lat="52.17348413" lon="4.507201694"/>
          <port xsi:type="esdl:InPort" id="S12-VRAAG-in" name="InPort" connectedTo="S12-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S12-VRAAG-p" multiplier="70000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S13-MS" name="S13 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17505393" lon="4.507592975"/>
          <port xsi:type="esdl:InPort" id="S13-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K13-uit"/>
          <port xsi:type="esdl:OutPort" id="S13-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-in K14-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S13" name="Slaaghwijk S13" description="Liander: capaciteit 400, gemeten piek 157 kW; 185 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002752-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17505393" lon="4.507592975"/>
          <port xsi:type="esdl:InPort" id="S13-in" name="InPort" connectedTo="S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S13-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S13-LS" name="S13 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17505393" lon="4.507592975"/>
          <port xsi:type="esdl:InPort" id="S13-LS-in" name="InPort" connectedTo="S13-uit NIEUW-025-S13-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S13-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-VRAAG-in NIEUW-026-S13-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S13-VRAAG" name="Bestaande vraag S13 (185 woningen)" power="157000.0">
          <geometry xsi:type="esdl:Point" lat="52.174933929999995" lon="4.507592975"/>
          <port xsi:type="esdl:InPort" id="S13-VRAAG-in" name="InPort" connectedTo="S13-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S13-VRAAG-p" multiplier="157000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S14-MS" name="S14 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17390936" lon="4.50951416"/>
          <port xsi:type="esdl:InPort" id="S14-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K14-uit"/>
          <port xsi:type="esdl:OutPort" id="S14-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-in K15-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S14" name="Slaaghwijk S14" description="Liander: capaciteit 250, gemeten piek 143 kW; 112 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002852-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17390936" lon="4.50951416"/>
          <port xsi:type="esdl:InPort" id="S14-in" name="InPort" connectedTo="S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S14-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S14-LS" name="S14 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17390936" lon="4.50951416"/>
          <port xsi:type="esdl:InPort" id="S14-LS-in" name="InPort" connectedTo="S14-uit NIEUW-027-S14-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S14-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-VRAAG-in NIEUW-028-S14-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S14-VRAAG" name="Bestaande vraag S14 (112 woningen)" power="143000.0">
          <geometry xsi:type="esdl:Point" lat="52.17378936" lon="4.50951416"/>
          <port xsi:type="esdl:InPort" id="S14-VRAAG-in" name="InPort" connectedTo="S14-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S14-VRAAG-p" multiplier="143000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S15-MS" name="S15 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17272553" lon="4.508934341"/>
          <port xsi:type="esdl:InPort" id="S15-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K15-uit"/>
          <port xsi:type="esdl:OutPort" id="S15-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S15-in K16-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S15" name="Slaaghwijk S15" description="Liander: capaciteit 250, gemeten piek 108 kW; 96 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002851-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17272553" lon="4.508934341"/>
          <port xsi:type="esdl:InPort" id="S15-in" name="InPort" connectedTo="S15-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S15-uit" name="OutPort" carrier="elektriciteit" connectedTo="S15-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S15-LS" name="S15 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17272553" lon="4.508934341"/>
          <port xsi:type="esdl:InPort" id="S15-LS-in" name="InPort" connectedTo="S15-uit NIEUW-029-S15-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S15-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S15-VRAAG-in NIEUW-030-S15-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S15-VRAAG" name="Bestaande vraag S15 (96 woningen)" power="108000.0">
          <geometry xsi:type="esdl:Point" lat="52.17260553" lon="4.508934341"/>
          <port xsi:type="esdl:InPort" id="S15-VRAAG-in" name="InPort" connectedTo="S15-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S15-VRAAG-p" multiplier="108000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S16-MS" name="S16 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17215566" lon="4.510632536"/>
          <port xsi:type="esdl:InPort" id="S16-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K16-uit"/>
          <port xsi:type="esdl:OutPort" id="S16-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S16-in K17-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S16" name="Slaaghwijk S16" description="Liander: capaciteit 250, gemeten piek 151 kW; 114 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002864-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17215566" lon="4.510632536"/>
          <port xsi:type="esdl:InPort" id="S16-in" name="InPort" connectedTo="S16-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S16-uit" name="OutPort" carrier="elektriciteit" connectedTo="S16-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S16-LS" name="S16 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17215566" lon="4.510632536"/>
          <port xsi:type="esdl:InPort" id="S16-LS-in" name="InPort" connectedTo="S16-uit NIEUW-031-S16-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S16-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S16-VRAAG-in NIEUW-032-S16-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S16-VRAAG" name="Bestaande vraag S16 (114 woningen)" power="151000.0">
          <geometry xsi:type="esdl:Point" lat="52.17203566" lon="4.510632536"/>
          <port xsi:type="esdl:InPort" id="S16-VRAAG-in" name="InPort" connectedTo="S16-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S16-VRAAG-p" multiplier="151000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S17-MS" name="S17 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17388014" lon="4.510569835"/>
          <port xsi:type="esdl:InPort" id="S17-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K17-uit"/>
          <port xsi:type="esdl:OutPort" id="S17-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S17-in K18-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S17" name="Slaaghwijk S17" description="Liander: capaciteit 250, gemeten piek 116 kW; 130 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002863-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17388014" lon="4.510569835"/>
          <port xsi:type="esdl:InPort" id="S17-in" name="InPort" connectedTo="S17-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S17-uit" name="OutPort" carrier="elektriciteit" connectedTo="S17-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S17-LS" name="S17 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17388014" lon="4.510569835"/>
          <port xsi:type="esdl:InPort" id="S17-LS-in" name="InPort" connectedTo="S17-uit NIEUW-033-S17-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S17-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S17-VRAAG-in NIEUW-034-S17-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S17-VRAAG" name="Bestaande vraag S17 (130 woningen)" power="116000.0">
          <geometry xsi:type="esdl:Point" lat="52.17376014" lon="4.510569835"/>
          <port xsi:type="esdl:InPort" id="S17-VRAAG-in" name="InPort" connectedTo="S17-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S17-VRAAG-p" multiplier="116000.0" reference="vorm-afname"/>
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
          <port xsi:type="esdl:OutPort" id="K01-uit" name="OutPort" connectedTo="S01-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K02-in" name="InPort" connectedTo="S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K02-uit" name="OutPort" connectedTo="S02-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K03-in" name="InPort" connectedTo="S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K03-uit" name="OutPort" connectedTo="S03-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K04-in" name="InPort" connectedTo="S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K04-uit" name="OutPort" connectedTo="S04-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K05-in" name="InPort" connectedTo="S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K05-uit" name="OutPort" connectedTo="S05-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K06-in" name="InPort" connectedTo="S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K06-uit" name="OutPort" connectedTo="S06-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K07-in" name="InPort" connectedTo="S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K07-uit" name="OutPort" connectedTo="S07-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K08-in" name="InPort" connectedTo="S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K08-uit" name="OutPort" connectedTo="S08-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K09-in" name="InPort" connectedTo="S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K09-uit" name="OutPort" connectedTo="S09-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K10-in" name="InPort" connectedTo="S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K10-uit" name="OutPort" connectedTo="S10-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K11-in" name="InPort" connectedTo="S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K11-uit" name="OutPort" connectedTo="S11-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K12-in" name="InPort" connectedTo="S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K12-uit" name="OutPort" connectedTo="S12-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K13-in" name="InPort" connectedTo="S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K13-uit" name="OutPort" connectedTo="S13-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K14-in" name="InPort" connectedTo="S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K14-uit" name="OutPort" connectedTo="S14-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K15-in" name="InPort" connectedTo="S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K15-uit" name="OutPort" connectedTo="S15-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K16-in" name="InPort" connectedTo="S15-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K16-uit" name="OutPort" connectedTo="S16-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K17-in" name="InPort" connectedTo="S16-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K17-uit" name="OutPort" connectedTo="S17-MS-in" carrier="elektriciteit"/>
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
          <port xsi:type="esdl:InPort" id="K18-in" name="InPort" connectedTo="S17-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K18-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 189 kWp bij S01" power="189125.0" id="NIEUW-001-S01">
          <geometry xsi:type="esdl:Point" lat="52.17345896" lon="4.5005311180000005"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-001-S01-uit" carrier="elektriciteit" connectedTo="S01-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-001-S01-uit-p" multiplier="189125.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="85 warmtepompen bij S01" power="56763.99875" COP="2.5" id="NIEUW-002-S01">
          <geometry xsi:type="esdl:Point" lat="52.17357896" lon="4.5005311180000005"/>
          <port xsi:type="esdl:InPort" id="NIEUW-002-S01-in" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-002-S01-in-p" multiplier="85.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 278 kWp bij S02" power="278125.0" id="NIEUW-003-S02">
          <geometry xsi:type="esdl:Point" lat="52.175099790000004" lon="4.501769271000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-003-S02-uit" carrier="elektriciteit" connectedTo="S02-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-003-S02-uit-p" multiplier="278125.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="125 warmtepompen bij S02" power="83476.46875" COP="2.5" id="NIEUW-004-S02">
          <geometry xsi:type="esdl:Point" lat="52.17521979" lon="4.501769271000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-004-S02-in" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-004-S02-in-p" multiplier="125.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 407 kWp bij S03" power="407175.0" id="NIEUW-005-S03">
          <geometry xsi:type="esdl:Point" lat="52.174695230000005" lon="4.504003289000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-005-S03-uit" carrier="elektriciteit" connectedTo="S03-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-005-S03-uit-p" multiplier="407175.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="183 warmtepompen bij S03" power="122209.55025000001" COP="2.5" id="NIEUW-006-S03">
          <geometry xsi:type="esdl:Point" lat="52.17481523" lon="4.504003289000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-006-S03-in" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-006-S03-in-p" multiplier="183.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 320 kWp bij S04" power="320400.00000000006" id="NIEUW-007-S04">
          <geometry xsi:type="esdl:Point" lat="52.17530072" lon="4.505502225000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-007-S04-uit" carrier="elektriciteit" connectedTo="S04-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-007-S04-uit-p" multiplier="320400.00000000006" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="144 warmtepompen bij S04" power="96164.89199999999" COP="2.5" id="NIEUW-008-S04">
          <geometry xsi:type="esdl:Point" lat="52.175420720000005" lon="4.505502225000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-008-S04-in" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-008-S04-in-p" multiplier="144.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 174 kWp bij S05" power="173549.99999999997" id="NIEUW-009-S05">
          <geometry xsi:type="esdl:Point" lat="52.17253588" lon="4.505080094"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-009-S05-uit" carrier="elektriciteit" connectedTo="S05-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-009-S05-uit-p" multiplier="173549.99999999997" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="78 warmtepompen bij S05" power="52089.3165" COP="2.5" id="NIEUW-010-S05">
          <geometry xsi:type="esdl:Point" lat="52.17205588" lon="4.505080094"/>
          <port xsi:type="esdl:InPort" id="NIEUW-010-S05-in" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-010-S05-in-p" multiplier="78.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 2 kWp bij S06" power="2225.0" id="NIEUW-011-S06">
          <geometry xsi:type="esdl:Point" lat="52.175293839999995" lon="4.498879978000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-011-S06-uit" carrier="elektriciteit" connectedTo="S06-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-011-S06-uit-p" multiplier="2225.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="1 warmtepompen bij S06" power="667.8117500000001" COP="2.5" id="NIEUW-012-S06">
          <geometry xsi:type="esdl:Point" lat="52.17541384" lon="4.498879978000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-012-S06-in" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-012-S06-in-p" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S07" id="NIEUW-013-S07">
          <geometry xsi:type="esdl:Point" lat="52.17578554" lon="4.495992707"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-013-S07-uit" carrier="elektriciteit" connectedTo="S07-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-013-S07-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S07" COP="2.5" id="NIEUW-014-S07">
          <geometry xsi:type="esdl:Point" lat="52.175905539999995" lon="4.495992707"/>
          <port xsi:type="esdl:InPort" id="NIEUW-014-S07-in" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-014-S07-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S08" id="NIEUW-015-S08">
          <geometry xsi:type="esdl:Point" lat="52.17295883" lon="4.495933378"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-015-S08-uit" carrier="elektriciteit" connectedTo="S08-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-015-S08-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S08" COP="2.5" id="NIEUW-016-S08">
          <geometry xsi:type="esdl:Point" lat="52.173078829999994" lon="4.495933378"/>
          <port xsi:type="esdl:InPort" id="NIEUW-016-S08-in" carrier="elektriciteit" connectedTo="S08-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-016-S08-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S09" id="NIEUW-017-S09">
          <geometry xsi:type="esdl:Point" lat="52.1741303" lon="4.498057566000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-017-S09-uit" carrier="elektriciteit" connectedTo="S09-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-017-S09-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S09" COP="2.5" id="NIEUW-018-S09">
          <geometry xsi:type="esdl:Point" lat="52.174250300000004" lon="4.498057566000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-018-S09-in" carrier="elektriciteit" connectedTo="S09-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-018-S09-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 162 kWp bij S10" power="162424.99999999997" id="NIEUW-019-S10">
          <geometry xsi:type="esdl:Point" lat="52.17246201" lon="4.509780381000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-019-S10-uit" carrier="elektriciteit" connectedTo="S10-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-019-S10-uit-p" multiplier="162424.99999999997" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="73 warmtepompen bij S10" power="48750.257750000004" COP="2.5" id="NIEUW-020-S10">
          <geometry xsi:type="esdl:Point" lat="52.17198201" lon="4.509780381000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-020-S10-in" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-020-S10-in-p" multiplier="73.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 296 kWp bij S11" power="295925.0" id="NIEUW-021-S11">
          <geometry xsi:type="esdl:Point" lat="52.172563939999996" lon="4.506716509"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-021-S11-uit" carrier="elektriciteit" connectedTo="S11-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-021-S11-uit-p" multiplier="295925.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="133 warmtepompen bij S11" power="88818.96275" COP="2.5" id="NIEUW-022-S11">
          <geometry xsi:type="esdl:Point" lat="52.17268394" lon="4.506716509"/>
          <port xsi:type="esdl:InPort" id="NIEUW-022-S11-in" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-022-S11-in-p" multiplier="133.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 78 kWp bij S12" power="77875.0" id="NIEUW-023-S12">
          <geometry xsi:type="esdl:Point" lat="52.173724130000004" lon="4.507401694"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-023-S12-uit" carrier="elektriciteit" connectedTo="S12-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-023-S12-uit-p" multiplier="77875.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="35 warmtepompen bij S12" power="23373.411250000005" COP="2.5" id="NIEUW-024-S12">
          <geometry xsi:type="esdl:Point" lat="52.17384413" lon="4.507401694"/>
          <port xsi:type="esdl:InPort" id="NIEUW-024-S12-in" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-024-S12-in-p" multiplier="35.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 412 kWp bij S13" power="411625.0" id="NIEUW-025-S13">
          <geometry xsi:type="esdl:Point" lat="52.17481393" lon="4.507792975"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-025-S13-uit" carrier="elektriciteit" connectedTo="S13-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-025-S13-uit-p" multiplier="411625.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="185 warmtepompen bij S13" power="123545.17375000002" COP="2.5" id="NIEUW-026-S13">
          <geometry xsi:type="esdl:Point" lat="52.174933929999995" lon="4.507792975"/>
          <port xsi:type="esdl:InPort" id="NIEUW-026-S13-in" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-026-S13-in-p" multiplier="185.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 249 kWp bij S14" power="249200.00000000003" id="NIEUW-027-S14">
          <geometry xsi:type="esdl:Point" lat="52.17390936" lon="4.509714160000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-027-S14-uit" carrier="elektriciteit" connectedTo="S14-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-027-S14-uit-p" multiplier="249200.00000000003" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="112 warmtepompen bij S14" power="74794.916" COP="2.5" id="NIEUW-028-S14">
          <geometry xsi:type="esdl:Point" lat="52.174029360000006" lon="4.509714160000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-028-S14-in" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-028-S14-in-p" multiplier="112.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 214 kWp bij S15" power="213600.0" id="NIEUW-029-S15">
          <geometry xsi:type="esdl:Point" lat="52.17296553" lon="4.509134341"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-029-S15-uit" carrier="elektriciteit" connectedTo="S15-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-029-S15-uit-p" multiplier="213600.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="96 warmtepompen bij S15" power="64109.92799999999" COP="2.5" id="NIEUW-030-S15">
          <geometry xsi:type="esdl:Point" lat="52.17248553" lon="4.509134341"/>
          <port xsi:type="esdl:InPort" id="NIEUW-030-S15-in" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-030-S15-in-p" multiplier="95.99999999999999" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 254 kWp bij S16" power="253650.00000000003" id="NIEUW-031-S16">
          <geometry xsi:type="esdl:Point" lat="52.17203566" lon="4.510832536000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-031-S16-uit" carrier="elektriciteit" connectedTo="S16-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-031-S16-uit-p" multiplier="253650.00000000003" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="114 warmtepompen bij S16" power="76130.53950000001" COP="2.5" id="NIEUW-032-S16">
          <geometry xsi:type="esdl:Point" lat="52.17215566" lon="4.510832536000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-032-S16-in" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-032-S16-in-p" multiplier="114.00000000000001" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 289 kWp bij S17" power="289250.0" id="NIEUW-033-S17">
          <geometry xsi:type="esdl:Point" lat="52.174000140000004" lon="4.5107698350000005"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-033-S17-uit" carrier="elektriciteit" connectedTo="S17-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-033-S17-uit-p" multiplier="289250.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="130 warmtepompen bij S17" power="86815.52750000001" COP="2.5" id="NIEUW-034-S17">
          <geometry xsi:type="esdl:Point" lat="52.17412014" lon="4.5107698350000005"/>
          <port xsi:type="esdl:InPort" id="NIEUW-034-S17-in" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-034-S17-in-p" multiplier="130.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
      </area>
      <asset xsi:type="esdl:Import" id="NET-HS" name="Net 50 kV" power="40000000.0">
        <geometry xsi:type="esdl:Point" lat="52.1679465" lon="4.4931732"/>
        <port xsi:type="esdl:OutPort" id="NET-HS-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-T1-in OS-T2-in"/>
      </asset>
      <asset xsi:type="esdl:Bus" id="OS-MS-RAIL" name="OS Leiden Noord 10 kV-rail" voltage="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1675465" lon="4.4931732"/>
        <port xsi:type="esdl:InPort" id="OS-MS-RAIL-in" name="InPort" connectedTo="K18-uit OS-T1-uit OS-T2-uit" carrier="elektriciteit"/>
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

<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="Noorderkwartier Leiden (net, zonnigste week 20-26 april 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (straling KNMI, zelfde jaar). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="f8da774b-36ef-4887-b42b-6043d9540fea">
  <instance xsi:type="esdl:Instance" id="62ec4349-0ac3-4ec6-ae3a-ec29b59bca50" name="Instance">
    <area xsi:type="esdl:Area" id="ee70f45a-5da1-4e8e-b05e-7d1c05be6feb" name="Leiden">
      <area xsi:type="esdl:Area" id="BU05460301" name="Noorderkwartier" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16598415" lon="4.495798831"/>
          <port xsi:type="esdl:InPort" id="S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-in K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S01" name="Noorderkwartier S01" description="Liander: capaciteit 400, gemeten piek 271 kW; 272 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002821-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16598415" lon="4.495798831"/>
          <port xsi:type="esdl:InPort" id="S01-in" name="InPort" connectedTo="S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16598415" lon="4.495798831"/>
          <port xsi:type="esdl:InPort" id="S01-LS-in" name="InPort" connectedTo="S01-uit NIEUW-001-S01-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-VRAAG-in NIEUW-002-S01-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S01-VRAAG" name="Bestaande vraag S01 (272 woningen)" power="271000.0">
          <geometry xsi:type="esdl:Point" lat="52.16586415" lon="4.495798831"/>
          <port xsi:type="esdl:InPort" id="S01-VRAAG-in" name="InPort" connectedTo="S01-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S01-VRAAG-p" multiplier="271000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-MS" name="S02 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16476944" lon="4.494704088"/>
          <port xsi:type="esdl:InPort" id="S02-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K02-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-in K03-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S02" name="Noorderkwartier S02" description="Liander: capaciteit 250, gemeten piek 101 kW; 86 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002891-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16476944" lon="4.494704088"/>
          <port xsi:type="esdl:InPort" id="S02-in" name="InPort" connectedTo="S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16476944" lon="4.494704088"/>
          <port xsi:type="esdl:InPort" id="S02-LS-in" name="InPort" connectedTo="S02-uit NIEUW-003-S02-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-VRAAG-in NIEUW-004-S02-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S02-VRAAG" name="Bestaande vraag S02 (86 woningen)" power="101000.0">
          <geometry xsi:type="esdl:Point" lat="52.16464944" lon="4.494704088"/>
          <port xsi:type="esdl:InPort" id="S02-VRAAG-in" name="InPort" connectedTo="S02-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S02-VRAAG-p" multiplier="101000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-MS" name="S03 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16487772" lon="4.49854373"/>
          <port xsi:type="esdl:InPort" id="S03-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K03-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-in K04-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S03" name="Noorderkwartier S03" description="Liander: capaciteit 630, gemeten piek 255 kW; 291 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002845-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16487772" lon="4.49854373"/>
          <port xsi:type="esdl:InPort" id="S03-in" name="InPort" connectedTo="S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16487772" lon="4.49854373"/>
          <port xsi:type="esdl:InPort" id="S03-LS-in" name="InPort" connectedTo="S03-uit NIEUW-005-S03-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-VRAAG-in NIEUW-006-S03-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S03-VRAAG" name="Bestaande vraag S03 (291 woningen)" power="255000.0">
          <geometry xsi:type="esdl:Point" lat="52.16475772" lon="4.49854373"/>
          <port xsi:type="esdl:InPort" id="S03-VRAAG-in" name="InPort" connectedTo="S03-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S03-VRAAG-p" multiplier="255000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-MS" name="S04 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16643727" lon="4.497928075"/>
          <port xsi:type="esdl:InPort" id="S04-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K04-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-in K05-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S04" name="Noorderkwartier S04" description="Liander: capaciteit 630, gemeten piek 146 kW; 136 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2011286-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16643727" lon="4.497928075"/>
          <port xsi:type="esdl:InPort" id="S04-in" name="InPort" connectedTo="S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16643727" lon="4.497928075"/>
          <port xsi:type="esdl:InPort" id="S04-LS-in" name="InPort" connectedTo="S04-uit NIEUW-007-S04-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-VRAAG-in NIEUW-008-S04-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S04-VRAAG" name="Bestaande vraag S04 (136 woningen)" power="146000.0">
          <geometry xsi:type="esdl:Point" lat="52.16631727" lon="4.497928075"/>
          <port xsi:type="esdl:InPort" id="S04-VRAAG-in" name="InPort" connectedTo="S04-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S04-VRAAG-p" multiplier="146000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-MS" name="S05 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16324214" lon="4.506045844"/>
          <port xsi:type="esdl:InPort" id="S05-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K05-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-in K06-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S05" name="Noorderkwartier S05" description="Liander: capaciteit 250, gemeten piek 106 kW; 93 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002936-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16324214" lon="4.506045844"/>
          <port xsi:type="esdl:InPort" id="S05-in" name="InPort" connectedTo="S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16324214" lon="4.506045844"/>
          <port xsi:type="esdl:InPort" id="S05-LS-in" name="InPort" connectedTo="S05-uit NIEUW-009-S05-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-VRAAG-in NIEUW-010-S05-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S05-VRAAG" name="Bestaande vraag S05 (93 woningen)" power="106000.0">
          <geometry xsi:type="esdl:Point" lat="52.16312214" lon="4.506045844"/>
          <port xsi:type="esdl:InPort" id="S05-VRAAG-in" name="InPort" connectedTo="S05-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S05-VRAAG-p" multiplier="106000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-MS" name="S06 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16379914" lon="4.504620512"/>
          <port xsi:type="esdl:InPort" id="S06-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K06-uit"/>
          <port xsi:type="esdl:OutPort" id="S06-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-in K07-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S06" name="Noorderkwartier S06" description="Liander: capaciteit 250, gemeten piek 185 kW; 164 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002938-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16379914" lon="4.504620512"/>
          <port xsi:type="esdl:InPort" id="S06-in" name="InPort" connectedTo="S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S06-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-LS" name="S06 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16379914" lon="4.504620512"/>
          <port xsi:type="esdl:InPort" id="S06-LS-in" name="InPort" connectedTo="S06-uit NIEUW-011-S06-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S06-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-VRAAG-in NIEUW-012-S06-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S06-VRAAG" name="Bestaande vraag S06 (164 woningen)" power="185000.0">
          <geometry xsi:type="esdl:Point" lat="52.16367914" lon="4.504620512"/>
          <port xsi:type="esdl:InPort" id="S06-VRAAG-in" name="InPort" connectedTo="S06-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S06-VRAAG-p" multiplier="185000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-MS" name="S07 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16489308" lon="4.504930216"/>
          <port xsi:type="esdl:InPort" id="S07-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K07-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-in K08-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S07" name="Noorderkwartier S07" description="Liander: capaciteit 250, gemeten piek 135 kW; 225 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002937-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16489308" lon="4.504930216"/>
          <port xsi:type="esdl:InPort" id="S07-in" name="InPort" connectedTo="S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S07-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-LS" name="S07 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16489308" lon="4.504930216"/>
          <port xsi:type="esdl:InPort" id="S07-LS-in" name="InPort" connectedTo="S07-uit NIEUW-013-S07-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S07-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-VRAAG-in NIEUW-014-S07-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S07-VRAAG" name="Bestaande vraag S07 (225 woningen)" power="135000.0">
          <geometry xsi:type="esdl:Point" lat="52.164773079999996" lon="4.504930216"/>
          <port xsi:type="esdl:InPort" id="S07-VRAAG-in" name="InPort" connectedTo="S07-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S07-VRAAG-p" multiplier="135000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-MS" name="S08 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16423501" lon="4.501402413"/>
          <port xsi:type="esdl:InPort" id="S08-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K08-uit"/>
          <port xsi:type="esdl:OutPort" id="S08-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-in K09-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S08" name="Noorderkwartier S08" description="Liander: capaciteit 400, gemeten piek 131 kW; 194 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9001770-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16423501" lon="4.501402413"/>
          <port xsi:type="esdl:InPort" id="S08-in" name="InPort" connectedTo="S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S08-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-LS" name="S08 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16423501" lon="4.501402413"/>
          <port xsi:type="esdl:InPort" id="S08-LS-in" name="InPort" connectedTo="S08-uit NIEUW-015-S08-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S08-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-VRAAG-in NIEUW-016-S08-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S08-VRAAG" name="Bestaande vraag S08 (194 woningen)" power="131000.0">
          <geometry xsi:type="esdl:Point" lat="52.164115009999996" lon="4.501402413"/>
          <port xsi:type="esdl:InPort" id="S08-VRAAG-in" name="InPort" connectedTo="S08-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S08-VRAAG-p" multiplier="131000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S09-MS" name="S09 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16593524" lon="4.502049294"/>
          <port xsi:type="esdl:InPort" id="S09-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K09-uit"/>
          <port xsi:type="esdl:OutPort" id="S09-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-in K10-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S09" name="Noorderkwartier S09" description="Liander: capaciteit 400, gemeten piek 175 kW; 201 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002819-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16593524" lon="4.502049294"/>
          <port xsi:type="esdl:InPort" id="S09-in" name="InPort" connectedTo="S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S09-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S09-LS" name="S09 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16593524" lon="4.502049294"/>
          <port xsi:type="esdl:InPort" id="S09-LS-in" name="InPort" connectedTo="S09-uit NIEUW-017-S09-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S09-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-VRAAG-in NIEUW-018-S09-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S09-VRAAG" name="Bestaande vraag S09 (201 woningen)" power="175000.0">
          <geometry xsi:type="esdl:Point" lat="52.16581524" lon="4.502049294"/>
          <port xsi:type="esdl:InPort" id="S09-VRAAG-in" name="InPort" connectedTo="S09-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S09-VRAAG-p" multiplier="175000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S10-MS" name="S10 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16650264" lon="4.502326724"/>
          <port xsi:type="esdl:InPort" id="S10-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K10-uit"/>
          <port xsi:type="esdl:OutPort" id="S10-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-in K11-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S10" name="Noorderkwartier S10" description="Liander: capaciteit 630, gemeten piek 129 kW; 142 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9005013-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16650264" lon="4.502326724"/>
          <port xsi:type="esdl:InPort" id="S10-in" name="InPort" connectedTo="S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S10-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S10-LS" name="S10 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16650264" lon="4.502326724"/>
          <port xsi:type="esdl:InPort" id="S10-LS-in" name="InPort" connectedTo="S10-uit NIEUW-019-S10-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S10-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-VRAAG-in NIEUW-020-S10-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S10-VRAAG" name="Bestaande vraag S10 (142 woningen)" power="129000.0">
          <geometry xsi:type="esdl:Point" lat="52.166382639999995" lon="4.502326724"/>
          <port xsi:type="esdl:InPort" id="S10-VRAAG-in" name="InPort" connectedTo="S10-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S10-VRAAG-p" multiplier="129000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-MS" name="S11 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16749185" lon="4.505162887"/>
          <port xsi:type="esdl:InPort" id="S11-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K11-uit"/>
          <port xsi:type="esdl:OutPort" id="S11-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-in K12-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S11" name="Noorderkwartier S11" description="Liander: capaciteit 630, gemeten piek 185 kW; 147 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9006181-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16749185" lon="4.505162887"/>
          <port xsi:type="esdl:InPort" id="S11-in" name="InPort" connectedTo="S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S11-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-LS" name="S11 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16749185" lon="4.505162887"/>
          <port xsi:type="esdl:InPort" id="S11-LS-in" name="InPort" connectedTo="S11-uit NIEUW-021-S11-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S11-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-VRAAG-in NIEUW-022-S11-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S11-VRAAG" name="Bestaande vraag S11 (147 woningen)" power="185000.0">
          <geometry xsi:type="esdl:Point" lat="52.167371849999995" lon="4.505162887"/>
          <port xsi:type="esdl:InPort" id="S11-VRAAG-in" name="InPort" connectedTo="S11-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S11-VRAAG-p" multiplier="185000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-MS" name="S12 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16902034" lon="4.50547157"/>
          <port xsi:type="esdl:InPort" id="S12-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K12-uit"/>
          <port xsi:type="esdl:OutPort" id="S12-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-in K13-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S12" name="Noorderkwartier S12" description="Liander: capaciteit 200, gemeten piek 65 kW; 69 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002849-EL-T01" capacity="200000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16902034" lon="4.50547157"/>
          <port xsi:type="esdl:InPort" id="S12-in" name="InPort" connectedTo="S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S12-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-LS" name="S12 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16902034" lon="4.50547157"/>
          <port xsi:type="esdl:InPort" id="S12-LS-in" name="InPort" connectedTo="S12-uit NIEUW-023-S12-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S12-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-VRAAG-in NIEUW-024-S12-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S12-VRAAG" name="Bestaande vraag S12 (69 woningen)" power="65000.0">
          <geometry xsi:type="esdl:Point" lat="52.16890034" lon="4.50547157"/>
          <port xsi:type="esdl:InPort" id="S12-VRAAG-in" name="InPort" connectedTo="S12-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S12-VRAAG-p" multiplier="65000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S13-MS" name="S13 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16811549" lon="4.501968136"/>
          <port xsi:type="esdl:InPort" id="S13-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K13-uit"/>
          <port xsi:type="esdl:OutPort" id="S13-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-in K14-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S13" name="Noorderkwartier S13" description="Liander: capaciteit 250, gemeten piek 152 kW; 183 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002823-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16811549" lon="4.501968136"/>
          <port xsi:type="esdl:InPort" id="S13-in" name="InPort" connectedTo="S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S13-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S13-LS" name="S13 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16811549" lon="4.501968136"/>
          <port xsi:type="esdl:InPort" id="S13-LS-in" name="InPort" connectedTo="S13-uit NIEUW-025-S13-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S13-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-VRAAG-in NIEUW-026-S13-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S13-VRAAG" name="Bestaande vraag S13 (183 woningen)" power="152000.0">
          <geometry xsi:type="esdl:Point" lat="52.167995489999996" lon="4.501968136"/>
          <port xsi:type="esdl:InPort" id="S13-VRAAG-in" name="InPort" connectedTo="S13-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S13-VRAAG-p" multiplier="152000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S14-MS" name="S14 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16685734" lon="4.499341106"/>
          <port xsi:type="esdl:InPort" id="S14-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K14-uit"/>
          <port xsi:type="esdl:OutPort" id="S14-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-in K15-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S14" name="Noorderkwartier S14" description="Liander: capaciteit 250, gemeten piek 197 kW; 172 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002822-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16685734" lon="4.499341106"/>
          <port xsi:type="esdl:InPort" id="S14-in" name="InPort" connectedTo="S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S14-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S14-LS" name="S14 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16685734" lon="4.499341106"/>
          <port xsi:type="esdl:InPort" id="S14-LS-in" name="InPort" connectedTo="S14-uit NIEUW-027-S14-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S14-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-VRAAG-in NIEUW-028-S14-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S14-VRAAG" name="Bestaande vraag S14 (172 woningen)" power="197000.0">
          <geometry xsi:type="esdl:Point" lat="52.16673734" lon="4.499341106"/>
          <port xsi:type="esdl:InPort" id="S14-VRAAG-in" name="InPort" connectedTo="S14-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S14-VRAAG-p" multiplier="197000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S15-MS" name="S15 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16850247" lon="4.49865918"/>
          <port xsi:type="esdl:InPort" id="S15-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K15-uit"/>
          <port xsi:type="esdl:OutPort" id="S15-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S15-in K16-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S15" name="Noorderkwartier S15" description="Liander: capaciteit 400, gemeten piek 240 kW; 75 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2011486-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16850247" lon="4.49865918"/>
          <port xsi:type="esdl:InPort" id="S15-in" name="InPort" connectedTo="S15-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S15-uit" name="OutPort" carrier="elektriciteit" connectedTo="S15-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S15-LS" name="S15 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16850247" lon="4.49865918"/>
          <port xsi:type="esdl:InPort" id="S15-LS-in" name="InPort" connectedTo="S15-uit NIEUW-029-S15-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S15-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S15-VRAAG-in NIEUW-030-S15-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S15-VRAAG" name="Bestaande vraag S15 (75 woningen)" power="240000.0">
          <geometry xsi:type="esdl:Point" lat="52.16838247" lon="4.49865918"/>
          <port xsi:type="esdl:InPort" id="S15-VRAAG-in" name="InPort" connectedTo="S15-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S15-VRAAG-p" multiplier="240000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S16-MS" name="S16 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16965334" lon="4.496155673"/>
          <port xsi:type="esdl:InPort" id="S16-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K16-uit"/>
          <port xsi:type="esdl:OutPort" id="S16-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S16-in K17-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S16" name="Noorderkwartier S16" description="Liander: capaciteit 630, gemeten piek 112 kW; 228 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9018236-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16965334" lon="4.496155673"/>
          <port xsi:type="esdl:InPort" id="S16-in" name="InPort" connectedTo="S16-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S16-uit" name="OutPort" carrier="elektriciteit" connectedTo="S16-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S16-LS" name="S16 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16965334" lon="4.496155673"/>
          <port xsi:type="esdl:InPort" id="S16-LS-in" name="InPort" connectedTo="S16-uit NIEUW-031-S16-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S16-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S16-VRAAG-in NIEUW-032-S16-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S16-VRAAG" name="Bestaande vraag S16 (228 woningen)" power="112000.0">
          <geometry xsi:type="esdl:Point" lat="52.16953334" lon="4.496155673"/>
          <port xsi:type="esdl:InPort" id="S16-VRAAG-in" name="InPort" connectedTo="S16-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S16-VRAAG-p" multiplier="112000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K01" name="Ringkabel 1" capacity="6928203.230275509" length="511.0">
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
            <point xsi:type="esdl:Point" lat="52.165796" lon="4.49564"/>
            <point xsi:type="esdl:Point" lat="52.165806" lon="4.495634"/>
            <point xsi:type="esdl:Point" lat="52.165832" lon="4.495622"/>
            <point xsi:type="esdl:Point" lat="52.165853" lon="4.495611"/>
            <point xsi:type="esdl:Point" lat="52.165871" lon="4.4956"/>
            <point xsi:type="esdl:Point" lat="52.165931" lon="4.495654"/>
            <point xsi:type="esdl:Point" lat="52.16594" lon="4.495666"/>
            <point xsi:type="esdl:Point" lat="52.166012" lon="4.495774"/>
            <point xsi:type="esdl:Point" lat="52.165984" lon="4.495799"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K01-in" name="InPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-uit"/>
          <port xsi:type="esdl:OutPort" id="K01-uit" name="OutPort" connectedTo="S01-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K02" name="Ringkabel 2" capacity="6928203.230275509" length="243.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.165984" lon="4.495799"/>
            <point xsi:type="esdl:Point" lat="52.166012" lon="4.495774"/>
            <point xsi:type="esdl:Point" lat="52.165943" lon="4.49567"/>
            <point xsi:type="esdl:Point" lat="52.165931" lon="4.495654"/>
            <point xsi:type="esdl:Point" lat="52.165871" lon="4.4956"/>
            <point xsi:type="esdl:Point" lat="52.165853" lon="4.495611"/>
            <point xsi:type="esdl:Point" lat="52.165832" lon="4.495622"/>
            <point xsi:type="esdl:Point" lat="52.165806" lon="4.495634"/>
            <point xsi:type="esdl:Point" lat="52.165796" lon="4.49564"/>
            <point xsi:type="esdl:Point" lat="52.165734" lon="4.495679"/>
            <point xsi:type="esdl:Point" lat="52.165695" lon="4.495495"/>
            <point xsi:type="esdl:Point" lat="52.165659" lon="4.495516"/>
            <point xsi:type="esdl:Point" lat="52.165545" lon="4.49558"/>
            <point xsi:type="esdl:Point" lat="52.165457" lon="4.495529"/>
            <point xsi:type="esdl:Point" lat="52.165285" lon="4.495428"/>
            <point xsi:type="esdl:Point" lat="52.165169" lon="4.495359"/>
            <point xsi:type="esdl:Point" lat="52.165093" lon="4.495313"/>
            <point xsi:type="esdl:Point" lat="52.164938" lon="4.495223"/>
            <point xsi:type="esdl:Point" lat="52.164861" lon="4.495178"/>
            <point xsi:type="esdl:Point" lat="52.164784" lon="4.495131"/>
            <point xsi:type="esdl:Point" lat="52.164707" lon="4.495086"/>
            <point xsi:type="esdl:Point" lat="52.164642" lon="4.495047"/>
            <point xsi:type="esdl:Point" lat="52.164561" lon="4.495002"/>
            <point xsi:type="esdl:Point" lat="52.164553" lon="4.494997"/>
            <point xsi:type="esdl:Point" lat="52.164541" lon="4.495007"/>
            <point xsi:type="esdl:Point" lat="52.164489" lon="4.494976"/>
            <point xsi:type="esdl:Point" lat="52.164494" lon="4.49493"/>
            <point xsi:type="esdl:Point" lat="52.164504" lon="4.494839"/>
            <point xsi:type="esdl:Point" lat="52.164517" lon="4.494718"/>
            <point xsi:type="esdl:Point" lat="52.164519" lon="4.494694"/>
            <point xsi:type="esdl:Point" lat="52.164538" lon="4.494645"/>
            <point xsi:type="esdl:Point" lat="52.164603" lon="4.494679"/>
            <point xsi:type="esdl:Point" lat="52.164669" lon="4.494713"/>
            <point xsi:type="esdl:Point" lat="52.164729" lon="4.494747"/>
            <point xsi:type="esdl:Point" lat="52.164743" lon="4.494717"/>
            <point xsi:type="esdl:Point" lat="52.164769" lon="4.494704"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K02-in" name="InPort" connectedTo="S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K02-uit" name="OutPort" connectedTo="S02-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K03" name="Ringkabel 3" capacity="6928203.230275509" length="689.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.164769" lon="4.494704"/>
            <point xsi:type="esdl:Point" lat="52.164743" lon="4.494717"/>
            <point xsi:type="esdl:Point" lat="52.164729" lon="4.494747"/>
            <point xsi:type="esdl:Point" lat="52.164669" lon="4.494713"/>
            <point xsi:type="esdl:Point" lat="52.164603" lon="4.494679"/>
            <point xsi:type="esdl:Point" lat="52.164538" lon="4.494645"/>
            <point xsi:type="esdl:Point" lat="52.164519" lon="4.494694"/>
            <point xsi:type="esdl:Point" lat="52.164517" lon="4.494718"/>
            <point xsi:type="esdl:Point" lat="52.164504" lon="4.494839"/>
            <point xsi:type="esdl:Point" lat="52.164494" lon="4.49493"/>
            <point xsi:type="esdl:Point" lat="52.164489" lon="4.494976"/>
            <point xsi:type="esdl:Point" lat="52.164541" lon="4.495007"/>
            <point xsi:type="esdl:Point" lat="52.164553" lon="4.494997"/>
            <point xsi:type="esdl:Point" lat="52.164561" lon="4.495002"/>
            <point xsi:type="esdl:Point" lat="52.164642" lon="4.495047"/>
            <point xsi:type="esdl:Point" lat="52.164707" lon="4.495086"/>
            <point xsi:type="esdl:Point" lat="52.164784" lon="4.495131"/>
            <point xsi:type="esdl:Point" lat="52.164861" lon="4.495178"/>
            <point xsi:type="esdl:Point" lat="52.164938" lon="4.495223"/>
            <point xsi:type="esdl:Point" lat="52.165093" lon="4.495313"/>
            <point xsi:type="esdl:Point" lat="52.165169" lon="4.495359"/>
            <point xsi:type="esdl:Point" lat="52.165285" lon="4.495428"/>
            <point xsi:type="esdl:Point" lat="52.165457" lon="4.495529"/>
            <point xsi:type="esdl:Point" lat="52.165545" lon="4.49558"/>
            <point xsi:type="esdl:Point" lat="52.165659" lon="4.495516"/>
            <point xsi:type="esdl:Point" lat="52.165695" lon="4.495495"/>
            <point xsi:type="esdl:Point" lat="52.165734" lon="4.495679"/>
            <point xsi:type="esdl:Point" lat="52.16574" lon="4.49574"/>
            <point xsi:type="esdl:Point" lat="52.165765" lon="4.495874"/>
            <point xsi:type="esdl:Point" lat="52.165822" lon="4.496167"/>
            <point xsi:type="esdl:Point" lat="52.165828" lon="4.496218"/>
            <point xsi:type="esdl:Point" lat="52.165832" lon="4.496335"/>
            <point xsi:type="esdl:Point" lat="52.165833" lon="4.496361"/>
            <point xsi:type="esdl:Point" lat="52.165829" lon="4.496615"/>
            <point xsi:type="esdl:Point" lat="52.165827" lon="4.496786"/>
            <point xsi:type="esdl:Point" lat="52.165846" lon="4.496898"/>
            <point xsi:type="esdl:Point" lat="52.165875" lon="4.496911"/>
            <point xsi:type="esdl:Point" lat="52.165921" lon="4.496912"/>
            <point xsi:type="esdl:Point" lat="52.165919" lon="4.497033"/>
            <point xsi:type="esdl:Point" lat="52.165918" lon="4.497168"/>
            <point xsi:type="esdl:Point" lat="52.165917" lon="4.497259"/>
            <point xsi:type="esdl:Point" lat="52.165915" lon="4.497353"/>
            <point xsi:type="esdl:Point" lat="52.165915" lon="4.497413"/>
            <point xsi:type="esdl:Point" lat="52.165914" lon="4.497479"/>
            <point xsi:type="esdl:Point" lat="52.165914" lon="4.497504"/>
            <point xsi:type="esdl:Point" lat="52.165913" lon="4.49763"/>
            <point xsi:type="esdl:Point" lat="52.165912" lon="4.497652"/>
            <point xsi:type="esdl:Point" lat="52.165889" lon="4.497651"/>
            <point xsi:type="esdl:Point" lat="52.165886" lon="4.497872"/>
            <point xsi:type="esdl:Point" lat="52.165895" lon="4.497882"/>
            <point xsi:type="esdl:Point" lat="52.165898" lon="4.497986"/>
            <point xsi:type="esdl:Point" lat="52.165904" lon="4.498161"/>
            <point xsi:type="esdl:Point" lat="52.165902" lon="4.498264"/>
            <point xsi:type="esdl:Point" lat="52.165904" lon="4.498318"/>
            <point xsi:type="esdl:Point" lat="52.165907" lon="4.498388"/>
            <point xsi:type="esdl:Point" lat="52.165917" lon="4.498558"/>
            <point xsi:type="esdl:Point" lat="52.165868" lon="4.498562"/>
            <point xsi:type="esdl:Point" lat="52.165859" lon="4.498562"/>
            <point xsi:type="esdl:Point" lat="52.165839" lon="4.498562"/>
            <point xsi:type="esdl:Point" lat="52.165834" lon="4.498602"/>
            <point xsi:type="esdl:Point" lat="52.165835" lon="4.498674"/>
            <point xsi:type="esdl:Point" lat="52.16583" lon="4.498731"/>
            <point xsi:type="esdl:Point" lat="52.165827" lon="4.498762"/>
            <point xsi:type="esdl:Point" lat="52.165801" lon="4.498812"/>
            <point xsi:type="esdl:Point" lat="52.165613" lon="4.49877"/>
            <point xsi:type="esdl:Point" lat="52.165368" lon="4.498722"/>
            <point xsi:type="esdl:Point" lat="52.16531" lon="4.498709"/>
            <point xsi:type="esdl:Point" lat="52.1652" lon="4.498684"/>
            <point xsi:type="esdl:Point" lat="52.165115" lon="4.498671"/>
            <point xsi:type="esdl:Point" lat="52.16505" lon="4.498667"/>
            <point xsi:type="esdl:Point" lat="52.164977" lon="4.498677"/>
            <point xsi:type="esdl:Point" lat="52.164965" lon="4.498678"/>
            <point xsi:type="esdl:Point" lat="52.164888" lon="4.498672"/>
            <point xsi:type="esdl:Point" lat="52.164876" lon="4.498646"/>
            <point xsi:type="esdl:Point" lat="52.164878" lon="4.498544"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K03-in" name="InPort" connectedTo="S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K03-uit" name="OutPort" connectedTo="S03-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K04" name="Ringkabel 4" capacity="6928203.230275509" length="415.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.164878" lon="4.498544"/>
            <point xsi:type="esdl:Point" lat="52.164876" lon="4.498646"/>
            <point xsi:type="esdl:Point" lat="52.164888" lon="4.498672"/>
            <point xsi:type="esdl:Point" lat="52.164965" lon="4.498678"/>
            <point xsi:type="esdl:Point" lat="52.164977" lon="4.498677"/>
            <point xsi:type="esdl:Point" lat="52.16505" lon="4.498667"/>
            <point xsi:type="esdl:Point" lat="52.165098" lon="4.498668"/>
            <point xsi:type="esdl:Point" lat="52.1652" lon="4.498684"/>
            <point xsi:type="esdl:Point" lat="52.16531" lon="4.498709"/>
            <point xsi:type="esdl:Point" lat="52.165368" lon="4.498722"/>
            <point xsi:type="esdl:Point" lat="52.165613" lon="4.49877"/>
            <point xsi:type="esdl:Point" lat="52.165811" lon="4.498816"/>
            <point xsi:type="esdl:Point" lat="52.165821" lon="4.498822"/>
            <point xsi:type="esdl:Point" lat="52.165836" lon="4.498832"/>
            <point xsi:type="esdl:Point" lat="52.165835" lon="4.498857"/>
            <point xsi:type="esdl:Point" lat="52.165831" lon="4.498874"/>
            <point xsi:type="esdl:Point" lat="52.165824" lon="4.498973"/>
            <point xsi:type="esdl:Point" lat="52.165823" lon="4.498995"/>
            <point xsi:type="esdl:Point" lat="52.165822" lon="4.499018"/>
            <point xsi:type="esdl:Point" lat="52.165879" lon="4.499029"/>
            <point xsi:type="esdl:Point" lat="52.166008" lon="4.499051"/>
            <point xsi:type="esdl:Point" lat="52.166105" lon="4.499072"/>
            <point xsi:type="esdl:Point" lat="52.166166" lon="4.499082"/>
            <point xsi:type="esdl:Point" lat="52.166229" lon="4.499099"/>
            <point xsi:type="esdl:Point" lat="52.166245" lon="4.499101"/>
            <point xsi:type="esdl:Point" lat="52.166332" lon="4.499089"/>
            <point xsi:type="esdl:Point" lat="52.166489" lon="4.499054"/>
            <point xsi:type="esdl:Point" lat="52.166504" lon="4.499043"/>
            <point xsi:type="esdl:Point" lat="52.16649" lon="4.498859"/>
            <point xsi:type="esdl:Point" lat="52.16649" lon="4.498837"/>
            <point xsi:type="esdl:Point" lat="52.166491" lon="4.498811"/>
            <point xsi:type="esdl:Point" lat="52.166495" lon="4.498731"/>
            <point xsi:type="esdl:Point" lat="52.166496" lon="4.498599"/>
            <point xsi:type="esdl:Point" lat="52.166495" lon="4.498433"/>
            <point xsi:type="esdl:Point" lat="52.166492" lon="4.498272"/>
            <point xsi:type="esdl:Point" lat="52.166487" lon="4.498139"/>
            <point xsi:type="esdl:Point" lat="52.166482" lon="4.497907"/>
            <point xsi:type="esdl:Point" lat="52.166479" lon="4.497887"/>
            <point xsi:type="esdl:Point" lat="52.166438" lon="4.497887"/>
            <point xsi:type="esdl:Point" lat="52.166426" lon="4.497865"/>
            <point xsi:type="esdl:Point" lat="52.166437" lon="4.497928"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K04-in" name="InPort" connectedTo="S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K04-uit" name="OutPort" connectedTo="S04-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K05" name="Ringkabel 5" capacity="6928203.230275509" length="994.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.166437" lon="4.497928"/>
            <point xsi:type="esdl:Point" lat="52.166426" lon="4.497865"/>
            <point xsi:type="esdl:Point" lat="52.166433" lon="4.497877"/>
            <point xsi:type="esdl:Point" lat="52.166479" lon="4.497887"/>
            <point xsi:type="esdl:Point" lat="52.166482" lon="4.497907"/>
            <point xsi:type="esdl:Point" lat="52.166487" lon="4.498139"/>
            <point xsi:type="esdl:Point" lat="52.166492" lon="4.498272"/>
            <point xsi:type="esdl:Point" lat="52.166495" lon="4.498433"/>
            <point xsi:type="esdl:Point" lat="52.166496" lon="4.498599"/>
            <point xsi:type="esdl:Point" lat="52.166495" lon="4.498731"/>
            <point xsi:type="esdl:Point" lat="52.166492" lon="4.498801"/>
            <point xsi:type="esdl:Point" lat="52.16649" lon="4.498837"/>
            <point xsi:type="esdl:Point" lat="52.16649" lon="4.498859"/>
            <point xsi:type="esdl:Point" lat="52.166504" lon="4.499043"/>
            <point xsi:type="esdl:Point" lat="52.166611" lon="4.499023"/>
            <point xsi:type="esdl:Point" lat="52.166729" lon="4.498995"/>
            <point xsi:type="esdl:Point" lat="52.166755" lon="4.498993"/>
            <point xsi:type="esdl:Point" lat="52.16688" lon="4.498967"/>
            <point xsi:type="esdl:Point" lat="52.166966" lon="4.498948"/>
            <point xsi:type="esdl:Point" lat="52.166987" lon="4.499011"/>
            <point xsi:type="esdl:Point" lat="52.167023" lon="4.499002"/>
            <point xsi:type="esdl:Point" lat="52.167068" lon="4.49899"/>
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
            <point xsi:type="esdl:Point" lat="52.16337" lon="4.50563"/>
            <point xsi:type="esdl:Point" lat="52.163345" lon="4.5058"/>
            <point xsi:type="esdl:Point" lat="52.163304" lon="4.505862"/>
            <point xsi:type="esdl:Point" lat="52.163262" lon="4.505936"/>
            <point xsi:type="esdl:Point" lat="52.163232" lon="4.505993"/>
            <point xsi:type="esdl:Point" lat="52.16319" lon="4.506031"/>
            <point xsi:type="esdl:Point" lat="52.163206" lon="4.506066"/>
            <point xsi:type="esdl:Point" lat="52.163241" lon="4.50606"/>
            <point xsi:type="esdl:Point" lat="52.163242" lon="4.506046"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K05-in" name="InPort" connectedTo="S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K05-uit" name="OutPort" connectedTo="S05-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K06" name="Ringkabel 6" capacity="6928203.230275509" length="165.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.163242" lon="4.506046"/>
            <point xsi:type="esdl:Point" lat="52.163206" lon="4.506066"/>
            <point xsi:type="esdl:Point" lat="52.16319" lon="4.506031"/>
            <point xsi:type="esdl:Point" lat="52.163232" lon="4.505993"/>
            <point xsi:type="esdl:Point" lat="52.163262" lon="4.505936"/>
            <point xsi:type="esdl:Point" lat="52.163304" lon="4.505862"/>
            <point xsi:type="esdl:Point" lat="52.163345" lon="4.5058"/>
            <point xsi:type="esdl:Point" lat="52.16337" lon="4.50563"/>
            <point xsi:type="esdl:Point" lat="52.163375" lon="4.505464"/>
            <point xsi:type="esdl:Point" lat="52.163376" lon="4.505448"/>
            <point xsi:type="esdl:Point" lat="52.163381" lon="4.505013"/>
            <point xsi:type="esdl:Point" lat="52.163416" lon="4.505014"/>
            <point xsi:type="esdl:Point" lat="52.163419" lon="4.504844"/>
            <point xsi:type="esdl:Point" lat="52.16342" lon="4.504763"/>
            <point xsi:type="esdl:Point" lat="52.163413" lon="4.504634"/>
            <point xsi:type="esdl:Point" lat="52.163451" lon="4.504624"/>
            <point xsi:type="esdl:Point" lat="52.163637" lon="4.504642"/>
            <point xsi:type="esdl:Point" lat="52.163694" lon="4.504644"/>
            <point xsi:type="esdl:Point" lat="52.163769" lon="4.504647"/>
            <point xsi:type="esdl:Point" lat="52.163798" lon="4.504642"/>
            <point xsi:type="esdl:Point" lat="52.163799" lon="4.504621"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K06-in" name="InPort" connectedTo="S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K06-uit" name="OutPort" connectedTo="S06-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K07" name="Ringkabel 7" capacity="6928203.230275509" length="286.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.163799" lon="4.504621"/>
            <point xsi:type="esdl:Point" lat="52.16388" lon="4.504654"/>
            <point xsi:type="esdl:Point" lat="52.163908" lon="4.504657"/>
            <point xsi:type="esdl:Point" lat="52.164291" lon="4.504686"/>
            <point xsi:type="esdl:Point" lat="52.164337" lon="4.504687"/>
            <point xsi:type="esdl:Point" lat="52.164692" lon="4.504706"/>
            <point xsi:type="esdl:Point" lat="52.164723" lon="4.504709"/>
            <point xsi:type="esdl:Point" lat="52.16479" lon="4.504715"/>
            <point xsi:type="esdl:Point" lat="52.164821" lon="4.504702"/>
            <point xsi:type="esdl:Point" lat="52.16488" lon="4.504731"/>
            <point xsi:type="esdl:Point" lat="52.16488" lon="4.504755"/>
            <point xsi:type="esdl:Point" lat="52.164879" lon="4.504807"/>
            <point xsi:type="esdl:Point" lat="52.164881" lon="4.504867"/>
            <point xsi:type="esdl:Point" lat="52.164893" lon="4.50493"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K07-in" name="InPort" connectedTo="S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K07-uit" name="OutPort" connectedTo="S07-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K08" name="Ringkabel 8" capacity="6928203.230275509" length="519.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.164893" lon="4.50493"/>
            <point xsi:type="esdl:Point" lat="52.164881" lon="4.504867"/>
            <point xsi:type="esdl:Point" lat="52.164879" lon="4.504807"/>
            <point xsi:type="esdl:Point" lat="52.16488" lon="4.504755"/>
            <point xsi:type="esdl:Point" lat="52.16488" lon="4.504731"/>
            <point xsi:type="esdl:Point" lat="52.164901" lon="4.504712"/>
            <point xsi:type="esdl:Point" lat="52.164929" lon="4.504713"/>
            <point xsi:type="esdl:Point" lat="52.165043" lon="4.504698"/>
            <point xsi:type="esdl:Point" lat="52.165047" lon="4.504503"/>
            <point xsi:type="esdl:Point" lat="52.16505" lon="4.504375"/>
            <point xsi:type="esdl:Point" lat="52.165049" lon="4.504351"/>
            <point xsi:type="esdl:Point" lat="52.165052" lon="4.504221"/>
            <point xsi:type="esdl:Point" lat="52.165057" lon="4.504048"/>
            <point xsi:type="esdl:Point" lat="52.165057" lon="4.504031"/>
            <point xsi:type="esdl:Point" lat="52.165058" lon="4.50398"/>
            <point xsi:type="esdl:Point" lat="52.16506" lon="4.503937"/>
            <point xsi:type="esdl:Point" lat="52.165061" lon="4.503893"/>
            <point xsi:type="esdl:Point" lat="52.165061" lon="4.503845"/>
            <point xsi:type="esdl:Point" lat="52.165063" lon="4.503783"/>
            <point xsi:type="esdl:Point" lat="52.165063" lon="4.503765"/>
            <point xsi:type="esdl:Point" lat="52.165064" lon="4.50371"/>
            <point xsi:type="esdl:Point" lat="52.165064" lon="4.503688"/>
            <point xsi:type="esdl:Point" lat="52.165069" lon="4.503598"/>
            <point xsi:type="esdl:Point" lat="52.16507" lon="4.50355"/>
            <point xsi:type="esdl:Point" lat="52.165075" lon="4.503456"/>
            <point xsi:type="esdl:Point" lat="52.165074" lon="4.503434"/>
            <point xsi:type="esdl:Point" lat="52.165073" lon="4.503412"/>
            <point xsi:type="esdl:Point" lat="52.16507" lon="4.50339"/>
            <point xsi:type="esdl:Point" lat="52.165027" lon="4.503063"/>
            <point xsi:type="esdl:Point" lat="52.164953" lon="4.502486"/>
            <point xsi:type="esdl:Point" lat="52.164949" lon="4.50247"/>
            <point xsi:type="esdl:Point" lat="52.164945" lon="4.502455"/>
            <point xsi:type="esdl:Point" lat="52.164939" lon="4.50244"/>
            <point xsi:type="esdl:Point" lat="52.164909" lon="4.502338"/>
            <point xsi:type="esdl:Point" lat="52.164915" lon="4.502095"/>
            <point xsi:type="esdl:Point" lat="52.164922" lon="4.502065"/>
            <point xsi:type="esdl:Point" lat="52.164923" lon="4.502036"/>
            <point xsi:type="esdl:Point" lat="52.164923" lon="4.501986"/>
            <point xsi:type="esdl:Point" lat="52.164878" lon="4.501975"/>
            <point xsi:type="esdl:Point" lat="52.164868" lon="4.501965"/>
            <point xsi:type="esdl:Point" lat="52.164853" lon="4.501947"/>
            <point xsi:type="esdl:Point" lat="52.16479" lon="4.501947"/>
            <point xsi:type="esdl:Point" lat="52.164783" lon="4.50179"/>
            <point xsi:type="esdl:Point" lat="52.164781" lon="4.501647"/>
            <point xsi:type="esdl:Point" lat="52.164776" lon="4.501489"/>
            <point xsi:type="esdl:Point" lat="52.164757" lon="4.501449"/>
            <point xsi:type="esdl:Point" lat="52.16461" lon="4.501439"/>
            <point xsi:type="esdl:Point" lat="52.164525" lon="4.501429"/>
            <point xsi:type="esdl:Point" lat="52.164404" lon="4.501429"/>
            <point xsi:type="esdl:Point" lat="52.164348" lon="4.501425"/>
            <point xsi:type="esdl:Point" lat="52.164282" lon="4.501421"/>
            <point xsi:type="esdl:Point" lat="52.164248" lon="4.501385"/>
            <point xsi:type="esdl:Point" lat="52.164242" lon="4.501371"/>
            <point xsi:type="esdl:Point" lat="52.164235" lon="4.501402"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K08-in" name="InPort" connectedTo="S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K08-uit" name="OutPort" connectedTo="S08-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K09" name="Ringkabel 9" capacity="6928203.230275509" length="332.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.164235" lon="4.501402"/>
            <point xsi:type="esdl:Point" lat="52.164242" lon="4.501371"/>
            <point xsi:type="esdl:Point" lat="52.164248" lon="4.501385"/>
            <point xsi:type="esdl:Point" lat="52.164282" lon="4.501421"/>
            <point xsi:type="esdl:Point" lat="52.164348" lon="4.501425"/>
            <point xsi:type="esdl:Point" lat="52.164404" lon="4.501429"/>
            <point xsi:type="esdl:Point" lat="52.164525" lon="4.501429"/>
            <point xsi:type="esdl:Point" lat="52.16461" lon="4.501439"/>
            <point xsi:type="esdl:Point" lat="52.164757" lon="4.501449"/>
            <point xsi:type="esdl:Point" lat="52.164776" lon="4.501489"/>
            <point xsi:type="esdl:Point" lat="52.164781" lon="4.501647"/>
            <point xsi:type="esdl:Point" lat="52.164783" lon="4.50179"/>
            <point xsi:type="esdl:Point" lat="52.164786" lon="4.501937"/>
            <point xsi:type="esdl:Point" lat="52.164853" lon="4.501947"/>
            <point xsi:type="esdl:Point" lat="52.164868" lon="4.501965"/>
            <point xsi:type="esdl:Point" lat="52.164878" lon="4.501975"/>
            <point xsi:type="esdl:Point" lat="52.16491" lon="4.501977"/>
            <point xsi:type="esdl:Point" lat="52.164938" lon="4.501981"/>
            <point xsi:type="esdl:Point" lat="52.165193" lon="4.501992"/>
            <point xsi:type="esdl:Point" lat="52.16522" lon="4.501993"/>
            <point xsi:type="esdl:Point" lat="52.165261" lon="4.501999"/>
            <point xsi:type="esdl:Point" lat="52.16543" lon="4.502007"/>
            <point xsi:type="esdl:Point" lat="52.165469" lon="4.502046"/>
            <point xsi:type="esdl:Point" lat="52.165493" lon="4.502051"/>
            <point xsi:type="esdl:Point" lat="52.165602" lon="4.502058"/>
            <point xsi:type="esdl:Point" lat="52.165683" lon="4.502058"/>
            <point xsi:type="esdl:Point" lat="52.165694" lon="4.50206"/>
            <point xsi:type="esdl:Point" lat="52.165706" lon="4.50206"/>
            <point xsi:type="esdl:Point" lat="52.165788" lon="4.502068"/>
            <point xsi:type="esdl:Point" lat="52.165874" lon="4.502072"/>
            <point xsi:type="esdl:Point" lat="52.165935" lon="4.502049"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K09-in" name="InPort" connectedTo="S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K09-uit" name="OutPort" connectedTo="S09-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K10" name="Ringkabel 10" capacity="6928203.230275509" length="93.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.165935" lon="4.502049"/>
            <point xsi:type="esdl:Point" lat="52.16588" lon="4.502073"/>
            <point xsi:type="esdl:Point" lat="52.165854" lon="4.502068"/>
            <point xsi:type="esdl:Point" lat="52.165845" lon="4.502106"/>
            <point xsi:type="esdl:Point" lat="52.165901" lon="4.502117"/>
            <point xsi:type="esdl:Point" lat="52.165955" lon="4.502099"/>
            <point xsi:type="esdl:Point" lat="52.166019" lon="4.502099"/>
            <point xsi:type="esdl:Point" lat="52.166186" lon="4.5021"/>
            <point xsi:type="esdl:Point" lat="52.166262" lon="4.502098"/>
            <point xsi:type="esdl:Point" lat="52.166355" lon="4.502113"/>
            <point xsi:type="esdl:Point" lat="52.166388" lon="4.502114"/>
            <point xsi:type="esdl:Point" lat="52.166405" lon="4.502111"/>
            <point xsi:type="esdl:Point" lat="52.166466" lon="4.502118"/>
            <point xsi:type="esdl:Point" lat="52.166472" lon="4.502227"/>
            <point xsi:type="esdl:Point" lat="52.166503" lon="4.502327"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K10-in" name="InPort" connectedTo="S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K10-uit" name="OutPort" connectedTo="S10-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K11" name="Ringkabel 11" capacity="6928203.230275509" length="328.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.166503" lon="4.502327"/>
            <point xsi:type="esdl:Point" lat="52.166464" lon="4.502389"/>
            <point xsi:type="esdl:Point" lat="52.166451" lon="4.502494"/>
            <point xsi:type="esdl:Point" lat="52.166404" lon="4.502748"/>
            <point xsi:type="esdl:Point" lat="52.16636" lon="4.503244"/>
            <point xsi:type="esdl:Point" lat="52.166343" lon="4.50346"/>
            <point xsi:type="esdl:Point" lat="52.166323" lon="4.503725"/>
            <point xsi:type="esdl:Point" lat="52.166305" lon="4.50395"/>
            <point xsi:type="esdl:Point" lat="52.166295" lon="4.504242"/>
            <point xsi:type="esdl:Point" lat="52.166295" lon="4.504296"/>
            <point xsi:type="esdl:Point" lat="52.166291" lon="4.504323"/>
            <point xsi:type="esdl:Point" lat="52.166283" lon="4.50438"/>
            <point xsi:type="esdl:Point" lat="52.166282" lon="4.504494"/>
            <point xsi:type="esdl:Point" lat="52.166278" lon="4.504551"/>
            <point xsi:type="esdl:Point" lat="52.166292" lon="4.50458"/>
            <point xsi:type="esdl:Point" lat="52.16629" lon="4.504599"/>
            <point xsi:type="esdl:Point" lat="52.166287" lon="4.504845"/>
            <point xsi:type="esdl:Point" lat="52.166285" lon="4.504881"/>
            <point xsi:type="esdl:Point" lat="52.166281" lon="4.504989"/>
            <point xsi:type="esdl:Point" lat="52.16628" lon="4.505016"/>
            <point xsi:type="esdl:Point" lat="52.16642" lon="4.505042"/>
            <point xsi:type="esdl:Point" lat="52.166498" lon="4.505053"/>
            <point xsi:type="esdl:Point" lat="52.166553" lon="4.50506"/>
            <point xsi:type="esdl:Point" lat="52.166605" lon="4.505066"/>
            <point xsi:type="esdl:Point" lat="52.166706" lon="4.505076"/>
            <point xsi:type="esdl:Point" lat="52.166836" lon="4.50509"/>
            <point xsi:type="esdl:Point" lat="52.166912" lon="4.505099"/>
            <point xsi:type="esdl:Point" lat="52.167042" lon="4.505113"/>
            <point xsi:type="esdl:Point" lat="52.167167" lon="4.505123"/>
            <point xsi:type="esdl:Point" lat="52.167419" lon="4.505151"/>
            <point xsi:type="esdl:Point" lat="52.167471" lon="4.505156"/>
            <point xsi:type="esdl:Point" lat="52.167492" lon="4.505163"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K11-in" name="InPort" connectedTo="S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K11-uit" name="OutPort" connectedTo="S11-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K12" name="Ringkabel 12 (netopening)" capacity="6928203.230275509" length="587.0" state="DISABLED">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.167492" lon="4.505163"/>
            <point xsi:type="esdl:Point" lat="52.167471" lon="4.505156"/>
            <point xsi:type="esdl:Point" lat="52.167419" lon="4.505151"/>
            <point xsi:type="esdl:Point" lat="52.167404" lon="4.505136"/>
            <point xsi:type="esdl:Point" lat="52.167407" lon="4.505086"/>
            <point xsi:type="esdl:Point" lat="52.167411" lon="4.504994"/>
            <point xsi:type="esdl:Point" lat="52.167415" lon="4.504969"/>
            <point xsi:type="esdl:Point" lat="52.167487" lon="4.504967"/>
            <point xsi:type="esdl:Point" lat="52.167516" lon="4.504527"/>
            <point xsi:type="esdl:Point" lat="52.167525" lon="4.504306"/>
            <point xsi:type="esdl:Point" lat="52.167533" lon="4.50427"/>
            <point xsi:type="esdl:Point" lat="52.167545" lon="4.504199"/>
            <point xsi:type="esdl:Point" lat="52.167552" lon="4.504023"/>
            <point xsi:type="esdl:Point" lat="52.167555" lon="4.50399"/>
            <point xsi:type="esdl:Point" lat="52.167568" lon="4.503912"/>
            <point xsi:type="esdl:Point" lat="52.167572" lon="4.503869"/>
            <point xsi:type="esdl:Point" lat="52.167583" lon="4.503881"/>
            <point xsi:type="esdl:Point" lat="52.167594" lon="4.503911"/>
            <point xsi:type="esdl:Point" lat="52.167629" lon="4.503921"/>
            <point xsi:type="esdl:Point" lat="52.16786" lon="4.50395"/>
            <point xsi:type="esdl:Point" lat="52.167915" lon="4.503957"/>
            <point xsi:type="esdl:Point" lat="52.167917" lon="4.504085"/>
            <point xsi:type="esdl:Point" lat="52.167924" lon="4.504208"/>
            <point xsi:type="esdl:Point" lat="52.167932" lon="4.504339"/>
            <point xsi:type="esdl:Point" lat="52.167953" lon="4.504666"/>
            <point xsi:type="esdl:Point" lat="52.167988" lon="4.505195"/>
            <point xsi:type="esdl:Point" lat="52.167992" lon="4.505263"/>
            <point xsi:type="esdl:Point" lat="52.168002" lon="4.505408"/>
            <point xsi:type="esdl:Point" lat="52.168009" lon="4.505525"/>
            <point xsi:type="esdl:Point" lat="52.16798" lon="4.505777"/>
            <point xsi:type="esdl:Point" lat="52.167986" lon="4.5058"/>
            <point xsi:type="esdl:Point" lat="52.16799" lon="4.505816"/>
            <point xsi:type="esdl:Point" lat="52.168014" lon="4.5058"/>
            <point xsi:type="esdl:Point" lat="52.168065" lon="4.505766"/>
            <point xsi:type="esdl:Point" lat="52.168188" lon="4.505686"/>
            <point xsi:type="esdl:Point" lat="52.168342" lon="4.505582"/>
            <point xsi:type="esdl:Point" lat="52.16844" lon="4.505515"/>
            <point xsi:type="esdl:Point" lat="52.1685" lon="4.505471"/>
            <point xsi:type="esdl:Point" lat="52.168649" lon="4.50537"/>
            <point xsi:type="esdl:Point" lat="52.16867" lon="4.50536"/>
            <point xsi:type="esdl:Point" lat="52.168708" lon="4.505514"/>
            <point xsi:type="esdl:Point" lat="52.168726" lon="4.505578"/>
            <point xsi:type="esdl:Point" lat="52.168827" lon="4.505521"/>
            <point xsi:type="esdl:Point" lat="52.168878" lon="4.505527"/>
            <point xsi:type="esdl:Point" lat="52.168969" lon="4.505534"/>
            <point xsi:type="esdl:Point" lat="52.169029" lon="4.505535"/>
            <point xsi:type="esdl:Point" lat="52.169023" lon="4.505465"/>
            <point xsi:type="esdl:Point" lat="52.16902" lon="4.505472"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K12-in" name="InPort" connectedTo="S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K12-uit" name="OutPort" connectedTo="S12-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K13" name="Ringkabel 13" capacity="6928203.230275509" length="518.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.16902" lon="4.505472"/>
            <point xsi:type="esdl:Point" lat="52.169029" lon="4.505535"/>
            <point xsi:type="esdl:Point" lat="52.168969" lon="4.505534"/>
            <point xsi:type="esdl:Point" lat="52.168878" lon="4.505527"/>
            <point xsi:type="esdl:Point" lat="52.168827" lon="4.505521"/>
            <point xsi:type="esdl:Point" lat="52.168726" lon="4.505578"/>
            <point xsi:type="esdl:Point" lat="52.168708" lon="4.505514"/>
            <point xsi:type="esdl:Point" lat="52.16867" lon="4.50536"/>
            <point xsi:type="esdl:Point" lat="52.168649" lon="4.50537"/>
            <point xsi:type="esdl:Point" lat="52.1685" lon="4.505471"/>
            <point xsi:type="esdl:Point" lat="52.16844" lon="4.505515"/>
            <point xsi:type="esdl:Point" lat="52.168342" lon="4.505582"/>
            <point xsi:type="esdl:Point" lat="52.168188" lon="4.505686"/>
            <point xsi:type="esdl:Point" lat="52.168065" lon="4.505766"/>
            <point xsi:type="esdl:Point" lat="52.168014" lon="4.5058"/>
            <point xsi:type="esdl:Point" lat="52.16799" lon="4.505816"/>
            <point xsi:type="esdl:Point" lat="52.167986" lon="4.5058"/>
            <point xsi:type="esdl:Point" lat="52.16798" lon="4.505777"/>
            <point xsi:type="esdl:Point" lat="52.167958" lon="4.50569"/>
            <point xsi:type="esdl:Point" lat="52.168002" lon="4.505408"/>
            <point xsi:type="esdl:Point" lat="52.167992" lon="4.505263"/>
            <point xsi:type="esdl:Point" lat="52.167988" lon="4.505195"/>
            <point xsi:type="esdl:Point" lat="52.167953" lon="4.504666"/>
            <point xsi:type="esdl:Point" lat="52.167932" lon="4.504339"/>
            <point xsi:type="esdl:Point" lat="52.167924" lon="4.504208"/>
            <point xsi:type="esdl:Point" lat="52.167918" lon="4.504067"/>
            <point xsi:type="esdl:Point" lat="52.16793" lon="4.50388"/>
            <point xsi:type="esdl:Point" lat="52.167946" lon="4.503637"/>
            <point xsi:type="esdl:Point" lat="52.167961" lon="4.503488"/>
            <point xsi:type="esdl:Point" lat="52.167969" lon="4.503373"/>
            <point xsi:type="esdl:Point" lat="52.167982" lon="4.503182"/>
            <point xsi:type="esdl:Point" lat="52.167999" lon="4.502919"/>
            <point xsi:type="esdl:Point" lat="52.168002" lon="4.50288"/>
            <point xsi:type="esdl:Point" lat="52.168026" lon="4.502517"/>
            <point xsi:type="esdl:Point" lat="52.168045" lon="4.502232"/>
            <point xsi:type="esdl:Point" lat="52.168054" lon="4.502083"/>
            <point xsi:type="esdl:Point" lat="52.168059" lon="4.502005"/>
            <point xsi:type="esdl:Point" lat="52.168115" lon="4.501968"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K13-in" name="InPort" connectedTo="S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K13-uit" name="OutPort" connectedTo="S13-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K14" name="Ringkabel 14" capacity="6928203.230275509" length="386.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.168115" lon="4.501968"/>
            <point xsi:type="esdl:Point" lat="52.168062" lon="4.501945"/>
            <point xsi:type="esdl:Point" lat="52.16806" lon="4.501974"/>
            <point xsi:type="esdl:Point" lat="52.168046" lon="4.501972"/>
            <point xsi:type="esdl:Point" lat="52.168011" lon="4.501967"/>
            <point xsi:type="esdl:Point" lat="52.16769" lon="4.501915"/>
            <point xsi:type="esdl:Point" lat="52.167692" lon="4.501881"/>
            <point xsi:type="esdl:Point" lat="52.167695" lon="4.501811"/>
            <point xsi:type="esdl:Point" lat="52.167701" lon="4.501714"/>
            <point xsi:type="esdl:Point" lat="52.167716" lon="4.501472"/>
            <point xsi:type="esdl:Point" lat="52.167728" lon="4.501291"/>
            <point xsi:type="esdl:Point" lat="52.167731" lon="4.501274"/>
            <point xsi:type="esdl:Point" lat="52.167726" lon="4.501143"/>
            <point xsi:type="esdl:Point" lat="52.167744" lon="4.50104"/>
            <point xsi:type="esdl:Point" lat="52.167752" lon="4.500956"/>
            <point xsi:type="esdl:Point" lat="52.167758" lon="4.500866"/>
            <point xsi:type="esdl:Point" lat="52.16776" lon="4.500841"/>
            <point xsi:type="esdl:Point" lat="52.167771" lon="4.500684"/>
            <point xsi:type="esdl:Point" lat="52.167776" lon="4.500552"/>
            <point xsi:type="esdl:Point" lat="52.167779" lon="4.500517"/>
            <point xsi:type="esdl:Point" lat="52.167783" lon="4.500488"/>
            <point xsi:type="esdl:Point" lat="52.167789" lon="4.500392"/>
            <point xsi:type="esdl:Point" lat="52.167813" lon="4.500026"/>
            <point xsi:type="esdl:Point" lat="52.167826" lon="4.499837"/>
            <point xsi:type="esdl:Point" lat="52.167802" lon="4.499821"/>
            <point xsi:type="esdl:Point" lat="52.167705" lon="4.499842"/>
            <point xsi:type="esdl:Point" lat="52.167417" lon="4.499898"/>
            <point xsi:type="esdl:Point" lat="52.16717" lon="4.499948"/>
            <point xsi:type="esdl:Point" lat="52.167141" lon="4.499937"/>
            <point xsi:type="esdl:Point" lat="52.167132" lon="4.499827"/>
            <point xsi:type="esdl:Point" lat="52.167127" lon="4.499793"/>
            <point xsi:type="esdl:Point" lat="52.167088" lon="4.499246"/>
            <point xsi:type="esdl:Point" lat="52.167011" lon="4.499256"/>
            <point xsi:type="esdl:Point" lat="52.166844" lon="4.499291"/>
            <point xsi:type="esdl:Point" lat="52.166827" lon="4.499307"/>
            <point xsi:type="esdl:Point" lat="52.166857" lon="4.499341"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K14-in" name="InPort" connectedTo="S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K14-uit" name="OutPort" connectedTo="S14-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K15" name="Ringkabel 15" capacity="6928203.230275509" length="287.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.166857" lon="4.499341"/>
            <point xsi:type="esdl:Point" lat="52.166833" lon="4.499324"/>
            <point xsi:type="esdl:Point" lat="52.166823" lon="4.499326"/>
            <point xsi:type="esdl:Point" lat="52.166824" lon="4.4993"/>
            <point xsi:type="esdl:Point" lat="52.166843" lon="4.499283"/>
            <point xsi:type="esdl:Point" lat="52.166867" lon="4.499278"/>
            <point xsi:type="esdl:Point" lat="52.166934" lon="4.499266"/>
            <point xsi:type="esdl:Point" lat="52.16701" lon="4.499247"/>
            <point xsi:type="esdl:Point" lat="52.167082" lon="4.499233"/>
            <point xsi:type="esdl:Point" lat="52.167079" lon="4.49915"/>
            <point xsi:type="esdl:Point" lat="52.167073" lon="4.499055"/>
            <point xsi:type="esdl:Point" lat="52.167073" lon="4.499028"/>
            <point xsi:type="esdl:Point" lat="52.167112" lon="4.498981"/>
            <point xsi:type="esdl:Point" lat="52.167146" lon="4.498973"/>
            <point xsi:type="esdl:Point" lat="52.16725" lon="4.498948"/>
            <point xsi:type="esdl:Point" lat="52.167386" lon="4.498914"/>
            <point xsi:type="esdl:Point" lat="52.167558" lon="4.498878"/>
            <point xsi:type="esdl:Point" lat="52.16759" lon="4.498871"/>
            <point xsi:type="esdl:Point" lat="52.16777" lon="4.498828"/>
            <point xsi:type="esdl:Point" lat="52.167871" lon="4.498792"/>
            <point xsi:type="esdl:Point" lat="52.167886" lon="4.498787"/>
            <point xsi:type="esdl:Point" lat="52.167964" lon="4.498808"/>
            <point xsi:type="esdl:Point" lat="52.168189" lon="4.498825"/>
            <point xsi:type="esdl:Point" lat="52.168245" lon="4.498828"/>
            <point xsi:type="esdl:Point" lat="52.16834" lon="4.498807"/>
            <point xsi:type="esdl:Point" lat="52.168457" lon="4.498807"/>
            <point xsi:type="esdl:Point" lat="52.168502" lon="4.498659"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K15-in" name="InPort" connectedTo="S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K15-uit" name="OutPort" connectedTo="S15-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K16" name="Ringkabel 16" capacity="6928203.230275509" length="1786.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.168502" lon="4.498659"/>
            <point xsi:type="esdl:Point" lat="52.168457" lon="4.498807"/>
            <point xsi:type="esdl:Point" lat="52.16834" lon="4.498807"/>
            <point xsi:type="esdl:Point" lat="52.168252" lon="4.498828"/>
            <point xsi:type="esdl:Point" lat="52.168189" lon="4.498825"/>
            <point xsi:type="esdl:Point" lat="52.167964" lon="4.498808"/>
            <point xsi:type="esdl:Point" lat="52.167886" lon="4.498787"/>
            <point xsi:type="esdl:Point" lat="52.167932" lon="4.498792"/>
            <point xsi:type="esdl:Point" lat="52.167928" lon="4.498841"/>
            <point xsi:type="esdl:Point" lat="52.167924" lon="4.49889"/>
            <point xsi:type="esdl:Point" lat="52.167907" lon="4.499116"/>
            <point xsi:type="esdl:Point" lat="52.167909" lon="4.499023"/>
            <point xsi:type="esdl:Point" lat="52.167913" lon="4.498936"/>
            <point xsi:type="esdl:Point" lat="52.167916" lon="4.498843"/>
            <point xsi:type="esdl:Point" lat="52.167919" lon="4.498757"/>
            <point xsi:type="esdl:Point" lat="52.167923" lon="4.49867"/>
            <point xsi:type="esdl:Point" lat="52.167924" lon="4.498644"/>
            <point xsi:type="esdl:Point" lat="52.167926" lon="4.498577"/>
            <point xsi:type="esdl:Point" lat="52.167928" lon="4.498545"/>
            <point xsi:type="esdl:Point" lat="52.16793" lon="4.498502"/>
            <point xsi:type="esdl:Point" lat="52.167932" lon="4.498452"/>
            <point xsi:type="esdl:Point" lat="52.167934" lon="4.498391"/>
            <point xsi:type="esdl:Point" lat="52.167935" lon="4.498353"/>
            <point xsi:type="esdl:Point" lat="52.167938" lon="4.498286"/>
            <point xsi:type="esdl:Point" lat="52.167939" lon="4.498241"/>
            <point xsi:type="esdl:Point" lat="52.16794" lon="4.498194"/>
            <point xsi:type="esdl:Point" lat="52.16794" lon="4.498155"/>
            <point xsi:type="esdl:Point" lat="52.167941" lon="4.498109"/>
            <point xsi:type="esdl:Point" lat="52.16794" lon="4.498071"/>
            <point xsi:type="esdl:Point" lat="52.167939" lon="4.497989"/>
            <point xsi:type="esdl:Point" lat="52.167936" lon="4.497899"/>
            <point xsi:type="esdl:Point" lat="52.167929" lon="4.497796"/>
            <point xsi:type="esdl:Point" lat="52.167923" lon="4.497727"/>
            <point xsi:type="esdl:Point" lat="52.16791" lon="4.49761"/>
            <point xsi:type="esdl:Point" lat="52.167893" lon="4.497476"/>
            <point xsi:type="esdl:Point" lat="52.167883" lon="4.497411"/>
            <point xsi:type="esdl:Point" lat="52.167863" lon="4.497298"/>
            <point xsi:type="esdl:Point" lat="52.167852" lon="4.497232"/>
            <point xsi:type="esdl:Point" lat="52.167849" lon="4.497208"/>
            <point xsi:type="esdl:Point" lat="52.167842" lon="4.497159"/>
            <point xsi:type="esdl:Point" lat="52.167836" lon="4.497107"/>
            <point xsi:type="esdl:Point" lat="52.16783" lon="4.497053"/>
            <point xsi:type="esdl:Point" lat="52.167826" lon="4.497019"/>
            <point xsi:type="esdl:Point" lat="52.167823" lon="4.496986"/>
            <point xsi:type="esdl:Point" lat="52.167819" lon="4.496935"/>
            <point xsi:type="esdl:Point" lat="52.167814" lon="4.496843"/>
            <point xsi:type="esdl:Point" lat="52.167812" lon="4.496796"/>
            <point xsi:type="esdl:Point" lat="52.167811" lon="4.49676"/>
            <point xsi:type="esdl:Point" lat="52.167811" lon="4.496722"/>
            <point xsi:type="esdl:Point" lat="52.167811" lon="4.496688"/>
            <point xsi:type="esdl:Point" lat="52.167811" lon="4.496645"/>
            <point xsi:type="esdl:Point" lat="52.167812" lon="4.49661"/>
            <point xsi:type="esdl:Point" lat="52.167813" lon="4.496576"/>
            <point xsi:type="esdl:Point" lat="52.167815" lon="4.496542"/>
            <point xsi:type="esdl:Point" lat="52.167817" lon="4.496507"/>
            <point xsi:type="esdl:Point" lat="52.167819" lon="4.496473"/>
            <point xsi:type="esdl:Point" lat="52.16782" lon="4.496447"/>
            <point xsi:type="esdl:Point" lat="52.167824" lon="4.496394"/>
            <point xsi:type="esdl:Point" lat="52.167827" lon="4.496355"/>
            <point xsi:type="esdl:Point" lat="52.167832" lon="4.496306"/>
            <point xsi:type="esdl:Point" lat="52.167836" lon="4.496257"/>
            <point xsi:type="esdl:Point" lat="52.167842" lon="4.496208"/>
            <point xsi:type="esdl:Point" lat="52.167847" lon="4.496162"/>
            <point xsi:type="esdl:Point" lat="52.167856" lon="4.496089"/>
            <point xsi:type="esdl:Point" lat="52.167866" lon="4.496004"/>
            <point xsi:type="esdl:Point" lat="52.16787" lon="4.495973"/>
            <point xsi:type="esdl:Point" lat="52.167874" lon="4.495943"/>
            <point xsi:type="esdl:Point" lat="52.167876" lon="4.495921"/>
            <point xsi:type="esdl:Point" lat="52.167879" lon="4.495896"/>
            <point xsi:type="esdl:Point" lat="52.167882" lon="4.495869"/>
            <point xsi:type="esdl:Point" lat="52.167884" lon="4.495846"/>
            <point xsi:type="esdl:Point" lat="52.167885" lon="4.49583"/>
            <point xsi:type="esdl:Point" lat="52.167888" lon="4.495797"/>
            <point xsi:type="esdl:Point" lat="52.167898" lon="4.495652"/>
            <point xsi:type="esdl:Point" lat="52.1679" lon="4.495618"/>
            <point xsi:type="esdl:Point" lat="52.167895" lon="4.49557"/>
            <point xsi:type="esdl:Point" lat="52.167888" lon="4.495555"/>
            <point xsi:type="esdl:Point" lat="52.167906" lon="4.495409"/>
            <point xsi:type="esdl:Point" lat="52.167921" lon="4.495305"/>
            <point xsi:type="esdl:Point" lat="52.16794" lon="4.49518"/>
            <point xsi:type="esdl:Point" lat="52.167962" lon="4.495047"/>
            <point xsi:type="esdl:Point" lat="52.167987" lon="4.494897"/>
            <point xsi:type="esdl:Point" lat="52.168006" lon="4.494787"/>
            <point xsi:type="esdl:Point" lat="52.168029" lon="4.494632"/>
            <point xsi:type="esdl:Point" lat="52.168031" lon="4.494594"/>
            <point xsi:type="esdl:Point" lat="52.168025" lon="4.494574"/>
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
            <point xsi:type="esdl:Point" lat="52.170618" lon="4.497468"/>
            <point xsi:type="esdl:Point" lat="52.170629" lon="4.497436"/>
            <point xsi:type="esdl:Point" lat="52.170644" lon="4.497383"/>
            <point xsi:type="esdl:Point" lat="52.17064" lon="4.49737"/>
            <point xsi:type="esdl:Point" lat="52.170483" lon="4.497257"/>
            <point xsi:type="esdl:Point" lat="52.170315" lon="4.497127"/>
            <point xsi:type="esdl:Point" lat="52.170261" lon="4.497091"/>
            <point xsi:type="esdl:Point" lat="52.170217" lon="4.497118"/>
            <point xsi:type="esdl:Point" lat="52.170181" lon="4.497172"/>
            <point xsi:type="esdl:Point" lat="52.170168" lon="4.497171"/>
            <point xsi:type="esdl:Point" lat="52.170076" lon="4.497095"/>
            <point xsi:type="esdl:Point" lat="52.169967" lon="4.497004"/>
            <point xsi:type="esdl:Point" lat="52.169912" lon="4.496942"/>
            <point xsi:type="esdl:Point" lat="52.169874" lon="4.496862"/>
            <point xsi:type="esdl:Point" lat="52.169778" lon="4.496739"/>
            <point xsi:type="esdl:Point" lat="52.169703" lon="4.496585"/>
            <point xsi:type="esdl:Point" lat="52.169637" lon="4.496427"/>
            <point xsi:type="esdl:Point" lat="52.169568" lon="4.49629"/>
            <point xsi:type="esdl:Point" lat="52.169586" lon="4.496256"/>
            <point xsi:type="esdl:Point" lat="52.169632" lon="4.496181"/>
            <point xsi:type="esdl:Point" lat="52.169639" lon="4.496166"/>
            <point xsi:type="esdl:Point" lat="52.169653" lon="4.496156"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K16-in" name="InPort" connectedTo="S15-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K16-uit" name="OutPort" connectedTo="S16-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K17" name="Ringkabel 17" capacity="6928203.230275509" length="1725.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.169653" lon="4.496156"/>
            <point xsi:type="esdl:Point" lat="52.169643" lon="4.496159"/>
            <point xsi:type="esdl:Point" lat="52.169632" lon="4.496181"/>
            <point xsi:type="esdl:Point" lat="52.169586" lon="4.496256"/>
            <point xsi:type="esdl:Point" lat="52.169572" lon="4.496281"/>
            <point xsi:type="esdl:Point" lat="52.169637" lon="4.496427"/>
            <point xsi:type="esdl:Point" lat="52.169703" lon="4.496585"/>
            <point xsi:type="esdl:Point" lat="52.169778" lon="4.496739"/>
            <point xsi:type="esdl:Point" lat="52.169874" lon="4.496862"/>
            <point xsi:type="esdl:Point" lat="52.169912" lon="4.496942"/>
            <point xsi:type="esdl:Point" lat="52.169967" lon="4.497004"/>
            <point xsi:type="esdl:Point" lat="52.170076" lon="4.497095"/>
            <point xsi:type="esdl:Point" lat="52.170168" lon="4.497171"/>
            <point xsi:type="esdl:Point" lat="52.170181" lon="4.497172"/>
            <point xsi:type="esdl:Point" lat="52.170217" lon="4.497118"/>
            <point xsi:type="esdl:Point" lat="52.170261" lon="4.497091"/>
            <point xsi:type="esdl:Point" lat="52.170315" lon="4.497127"/>
            <point xsi:type="esdl:Point" lat="52.170483" lon="4.497257"/>
            <point xsi:type="esdl:Point" lat="52.17064" lon="4.49737"/>
            <point xsi:type="esdl:Point" lat="52.170644" lon="4.497383"/>
            <point xsi:type="esdl:Point" lat="52.170629" lon="4.497436"/>
            <point xsi:type="esdl:Point" lat="52.170618" lon="4.497468"/>
            <point xsi:type="esdl:Point" lat="52.170605" lon="4.497541"/>
            <point xsi:type="esdl:Point" lat="52.170581" lon="4.497546"/>
            <point xsi:type="esdl:Point" lat="52.170633" lon="4.497477"/>
            <point xsi:type="esdl:Point" lat="52.170803" lon="4.497553"/>
            <point xsi:type="esdl:Point" lat="52.170817" lon="4.497559"/>
            <point xsi:type="esdl:Point" lat="52.170831" lon="4.497565"/>
            <point xsi:type="esdl:Point" lat="52.170846" lon="4.49757"/>
            <point xsi:type="esdl:Point" lat="52.17086" lon="4.497575"/>
            <point xsi:type="esdl:Point" lat="52.170875" lon="4.497579"/>
            <point xsi:type="esdl:Point" lat="52.170889" lon="4.497582"/>
            <point xsi:type="esdl:Point" lat="52.170904" lon="4.497585"/>
            <point xsi:type="esdl:Point" lat="52.170919" lon="4.497588"/>
            <point xsi:type="esdl:Point" lat="52.170934" lon="4.49759"/>
            <point xsi:type="esdl:Point" lat="52.170948" lon="4.497591"/>
            <point xsi:type="esdl:Point" lat="52.170963" lon="4.497592"/>
            <point xsi:type="esdl:Point" lat="52.170978" lon="4.497592"/>
            <point xsi:type="esdl:Point" lat="52.170993" lon="4.497592"/>
            <point xsi:type="esdl:Point" lat="52.171007" lon="4.497591"/>
            <point xsi:type="esdl:Point" lat="52.171022" lon="4.49759"/>
            <point xsi:type="esdl:Point" lat="52.171037" lon="4.497588"/>
            <point xsi:type="esdl:Point" lat="52.171053" lon="4.497586"/>
            <point xsi:type="esdl:Point" lat="52.171068" lon="4.497582"/>
            <point xsi:type="esdl:Point" lat="52.171084" lon="4.497577"/>
            <point xsi:type="esdl:Point" lat="52.171099" lon="4.497572"/>
            <point xsi:type="esdl:Point" lat="52.171111" lon="4.497567"/>
            <point xsi:type="esdl:Point" lat="52.171122" lon="4.49756"/>
            <point xsi:type="esdl:Point" lat="52.171134" lon="4.497553"/>
            <point xsi:type="esdl:Point" lat="52.171145" lon="4.497545"/>
            <point xsi:type="esdl:Point" lat="52.171156" lon="4.497536"/>
            <point xsi:type="esdl:Point" lat="52.171167" lon="4.497527"/>
            <point xsi:type="esdl:Point" lat="52.171178" lon="4.497516"/>
            <point xsi:type="esdl:Point" lat="52.171188" lon="4.497505"/>
            <point xsi:type="esdl:Point" lat="52.171204" lon="4.497484"/>
            <point xsi:type="esdl:Point" lat="52.171221" lon="4.497464"/>
            <point xsi:type="esdl:Point" lat="52.171237" lon="4.497443"/>
            <point xsi:type="esdl:Point" lat="52.171253" lon="4.497422"/>
            <point xsi:type="esdl:Point" lat="52.171269" lon="4.4974"/>
            <point xsi:type="esdl:Point" lat="52.171285" lon="4.497378"/>
            <point xsi:type="esdl:Point" lat="52.1713" lon="4.497356"/>
            <point xsi:type="esdl:Point" lat="52.171316" lon="4.497333"/>
            <point xsi:type="esdl:Point" lat="52.171427" lon="4.497164"/>
            <point xsi:type="esdl:Point" lat="52.171437" lon="4.497125"/>
            <point xsi:type="esdl:Point" lat="52.171476" lon="4.496991"/>
            <point xsi:type="esdl:Point" lat="52.171482" lon="4.496971"/>
            <point xsi:type="esdl:Point" lat="52.171487" lon="4.496951"/>
            <point xsi:type="esdl:Point" lat="52.171492" lon="4.49693"/>
            <point xsi:type="esdl:Point" lat="52.171496" lon="4.496909"/>
            <point xsi:type="esdl:Point" lat="52.1715" lon="4.496889"/>
            <point xsi:type="esdl:Point" lat="52.171503" lon="4.496867"/>
            <point xsi:type="esdl:Point" lat="52.171506" lon="4.496846"/>
            <point xsi:type="esdl:Point" lat="52.171508" lon="4.496825"/>
            <point xsi:type="esdl:Point" lat="52.17152" lon="4.496662"/>
            <point xsi:type="esdl:Point" lat="52.171522" lon="4.496602"/>
            <point xsi:type="esdl:Point" lat="52.171518" lon="4.496393"/>
            <point xsi:type="esdl:Point" lat="52.171511" lon="4.496219"/>
            <point xsi:type="esdl:Point" lat="52.171503" lon="4.496127"/>
            <point xsi:type="esdl:Point" lat="52.171634" lon="4.496088"/>
            <point xsi:type="esdl:Point" lat="52.17167" lon="4.496068"/>
            <point xsi:type="esdl:Point" lat="52.171662" lon="4.495945"/>
            <point xsi:type="esdl:Point" lat="52.171613" lon="4.495934"/>
            <point xsi:type="esdl:Point" lat="52.171596" lon="4.495935"/>
            <point xsi:type="esdl:Point" lat="52.171565" lon="4.495926"/>
            <point xsi:type="esdl:Point" lat="52.171522" lon="4.495912"/>
            <point xsi:type="esdl:Point" lat="52.171473" lon="4.495906"/>
            <point xsi:type="esdl:Point" lat="52.17146" lon="4.495903"/>
            <point xsi:type="esdl:Point" lat="52.171404" lon="4.495897"/>
            <point xsi:type="esdl:Point" lat="52.171333" lon="4.495875"/>
            <point xsi:type="esdl:Point" lat="52.171229" lon="4.495878"/>
            <point xsi:type="esdl:Point" lat="52.171131" lon="4.49588"/>
            <point xsi:type="esdl:Point" lat="52.171012" lon="4.495881"/>
            <point xsi:type="esdl:Point" lat="52.170937" lon="4.495884"/>
            <point xsi:type="esdl:Point" lat="52.170835" lon="4.495895"/>
            <point xsi:type="esdl:Point" lat="52.170745" lon="4.495902"/>
            <point xsi:type="esdl:Point" lat="52.170734" lon="4.495908"/>
            <point xsi:type="esdl:Point" lat="52.170734" lon="4.495948"/>
            <point xsi:type="esdl:Point" lat="52.170733" lon="4.495965"/>
            <point xsi:type="esdl:Point" lat="52.170734" lon="4.496034"/>
            <point xsi:type="esdl:Point" lat="52.17073" lon="4.495943"/>
            <point xsi:type="esdl:Point" lat="52.170734" lon="4.495873"/>
            <point xsi:type="esdl:Point" lat="52.170731" lon="4.495641"/>
            <point xsi:type="esdl:Point" lat="52.17073" lon="4.495494"/>
            <point xsi:type="esdl:Point" lat="52.170725" lon="4.495481"/>
            <point xsi:type="esdl:Point" lat="52.170682" lon="4.495477"/>
            <point xsi:type="esdl:Point" lat="52.170659" lon="4.495483"/>
            <point xsi:type="esdl:Point" lat="52.170636" lon="4.495486"/>
            <point xsi:type="esdl:Point" lat="52.170522" lon="4.49549"/>
            <point xsi:type="esdl:Point" lat="52.170424" lon="4.495495"/>
            <point xsi:type="esdl:Point" lat="52.170335" lon="4.4955"/>
            <point xsi:type="esdl:Point" lat="52.17022" lon="4.495505"/>
            <point xsi:type="esdl:Point" lat="52.17009" lon="4.495511"/>
            <point xsi:type="esdl:Point" lat="52.169959" lon="4.495518"/>
            <point xsi:type="esdl:Point" lat="52.169846" lon="4.495524"/>
            <point xsi:type="esdl:Point" lat="52.169695" lon="4.49558"/>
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
            <point xsi:type="esdl:Point" lat="52.167941" lon="4.494515"/>
            <point xsi:type="esdl:Point" lat="52.167908" lon="4.494499"/>
            <point xsi:type="esdl:Point" lat="52.167793" lon="4.494447"/>
            <point xsi:type="esdl:Point" lat="52.167571" lon="4.494348"/>
            <point xsi:type="esdl:Point" lat="52.167528" lon="4.494328"/>
            <point xsi:type="esdl:Point" lat="52.167402" lon="4.494267"/>
            <point xsi:type="esdl:Point" lat="52.167404" lon="4.494251"/>
            <point xsi:type="esdl:Point" lat="52.167452" lon="4.493839"/>
            <point xsi:type="esdl:Point" lat="52.16746" lon="4.493764"/>
            <point xsi:type="esdl:Point" lat="52.167462" lon="4.493745"/>
            <point xsi:type="esdl:Point" lat="52.167467" lon="4.49371"/>
            <point xsi:type="esdl:Point" lat="52.167466" lon="4.493691"/>
            <point xsi:type="esdl:Point" lat="52.167446" lon="4.493677"/>
            <point xsi:type="esdl:Point" lat="52.16739" lon="4.493659"/>
            <point xsi:type="esdl:Point" lat="52.167333" lon="4.4936"/>
            <point xsi:type="esdl:Point" lat="52.167368" lon="4.493497"/>
            <point xsi:type="esdl:Point" lat="52.167369" lon="4.493482"/>
            <point xsi:type="esdl:Point" lat="52.167547" lon="4.493173"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K17-in" name="InPort" connectedTo="S16-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K17-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 605 kWp bij S01" power="605200.0" id="NIEUW-001-S01">
          <geometry xsi:type="esdl:Point" lat="52.16586415" lon="4.4959988310000005"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-001-S01-uit" carrier="elektriciteit" connectedTo="S01-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-001-S01-uit-p" multiplier="605200.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="272 warmtepompen bij S01" power="244301.76399999997" COP="2.5" id="NIEUW-002-S01">
          <geometry xsi:type="esdl:Point" lat="52.16598415" lon="4.4959988310000005"/>
          <port xsi:type="esdl:InPort" id="NIEUW-002-S01-in" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-002-S01-in-p" multiplier="272.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 191 kWp bij S02" power="191350.0" id="NIEUW-003-S02">
          <geometry xsi:type="esdl:Point" lat="52.16488944" lon="4.494904088"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-003-S02-uit" carrier="elektriciteit" connectedTo="S02-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-003-S02-uit-p" multiplier="191350.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="86 warmtepompen bij S02" power="77242.46949999999" COP="2.5" id="NIEUW-004-S02">
          <geometry xsi:type="esdl:Point" lat="52.16500944" lon="4.494904088"/>
          <port xsi:type="esdl:InPort" id="NIEUW-004-S02-in" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-004-S02-in-p" multiplier="86.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 647 kWp bij S03" power="647475.0" id="NIEUW-005-S03">
          <geometry xsi:type="esdl:Point" lat="52.16463772" lon="4.49874373"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-005-S03-uit" carrier="elektriciteit" connectedTo="S03-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-005-S03-uit-p" multiplier="647475.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="291 warmtepompen bij S03" power="261366.96075" COP="2.5" id="NIEUW-006-S03">
          <geometry xsi:type="esdl:Point" lat="52.16475772" lon="4.49874373"/>
          <port xsi:type="esdl:InPort" id="NIEUW-006-S03-in" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-006-S03-in-p" multiplier="291.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 303 kWp bij S04" power="302600.0" id="NIEUW-007-S04">
          <geometry xsi:type="esdl:Point" lat="52.16643727" lon="4.498128075"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-007-S04-uit" carrier="elektriciteit" connectedTo="S04-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-007-S04-uit-p" multiplier="302600.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="136 warmtepompen bij S04" power="122150.88199999998" COP="2.5" id="NIEUW-008-S04">
          <geometry xsi:type="esdl:Point" lat="52.166557270000006" lon="4.498128075"/>
          <port xsi:type="esdl:InPort" id="NIEUW-008-S04-in" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-008-S04-in-p" multiplier="136.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 207 kWp bij S05" power="206925.0" id="NIEUW-009-S05">
          <geometry xsi:type="esdl:Point" lat="52.16348214" lon="4.506245844"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-009-S05-uit" carrier="elektriciteit" connectedTo="S05-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-009-S05-uit-p" multiplier="206925.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="93 warmtepompen bij S05" power="83529.64725" COP="2.5" id="NIEUW-010-S05">
          <geometry xsi:type="esdl:Point" lat="52.16300214" lon="4.506245844"/>
          <port xsi:type="esdl:InPort" id="NIEUW-010-S05-in" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-010-S05-in-p" multiplier="93.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 365 kWp bij S06" power="364900.00000000006" id="NIEUW-011-S06">
          <geometry xsi:type="esdl:Point" lat="52.16367914" lon="4.504820512"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-011-S06-uit" carrier="elektriciteit" connectedTo="S06-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-011-S06-uit-p" multiplier="364900.00000000006" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="164 warmtepompen bij S06" power="147299.593" COP="2.5" id="NIEUW-012-S06">
          <geometry xsi:type="esdl:Point" lat="52.16379914" lon="4.504820512"/>
          <port xsi:type="esdl:InPort" id="NIEUW-012-S06-in" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-012-S06-in-p" multiplier="164.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 501 kWp bij S07" power="500625.0" id="NIEUW-013-S07">
          <geometry xsi:type="esdl:Point" lat="52.16501308" lon="4.505130216"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-013-S07-uit" carrier="elektriciteit" connectedTo="S07-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-013-S07-uit-p" multiplier="500625.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="225 warmtepompen bij S07" power="202087.85625" COP="2.5" id="NIEUW-014-S07">
          <geometry xsi:type="esdl:Point" lat="52.16513308" lon="4.505130216"/>
          <port xsi:type="esdl:InPort" id="NIEUW-014-S07-in" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-014-S07-in-p" multiplier="225.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 432 kWp bij S08" power="431650.00000000006" id="NIEUW-015-S08">
          <geometry xsi:type="esdl:Point" lat="52.16399501" lon="4.5016024130000005"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-015-S08-uit" carrier="elektriciteit" connectedTo="S08-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-015-S08-uit-p" multiplier="431650.00000000006" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="194 warmtepompen bij S08" power="174244.64049999998" COP="2.5" id="NIEUW-016-S08">
          <geometry xsi:type="esdl:Point" lat="52.164115009999996" lon="4.5016024130000005"/>
          <port xsi:type="esdl:InPort" id="NIEUW-016-S08-in" carrier="elektriciteit" connectedTo="S08-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-016-S08-in-p" multiplier="194.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 447 kWp bij S09" power="447225.0" id="NIEUW-017-S09">
          <geometry xsi:type="esdl:Point" lat="52.16593524" lon="4.502249294"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-017-S09-uit" carrier="elektriciteit" connectedTo="S09-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-017-S09-uit-p" multiplier="447225.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="201 warmtepompen bij S09" power="180531.81825" COP="2.5" id="NIEUW-018-S09">
          <geometry xsi:type="esdl:Point" lat="52.166055240000006" lon="4.502249294"/>
          <port xsi:type="esdl:InPort" id="NIEUW-018-S09-in" carrier="elektriciteit" connectedTo="S09-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-018-S09-in-p" multiplier="201.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 316 kWp bij S10" power="315950.00000000006" id="NIEUW-019-S10">
          <geometry xsi:type="esdl:Point" lat="52.166742639999995" lon="4.502526724"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-019-S10-uit" carrier="elektriciteit" connectedTo="S10-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-019-S10-uit-p" multiplier="315950.00000000006" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="142 warmtepompen bij S10" power="127539.8915" COP="2.5" id="NIEUW-020-S10">
          <geometry xsi:type="esdl:Point" lat="52.16626264" lon="4.502526724"/>
          <port xsi:type="esdl:InPort" id="NIEUW-020-S10-in" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-020-S10-in-p" multiplier="142.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 327 kWp bij S11" power="327075.00000000006" id="NIEUW-021-S11">
          <geometry xsi:type="esdl:Point" lat="52.167371849999995" lon="4.505362887"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-021-S11-uit" carrier="elektriciteit" connectedTo="S11-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-021-S11-uit-p" multiplier="327075.00000000006" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="147 warmtepompen bij S11" power="132030.73275" COP="2.5" id="NIEUW-022-S11">
          <geometry xsi:type="esdl:Point" lat="52.16749185" lon="4.505362887"/>
          <port xsi:type="esdl:InPort" id="NIEUW-022-S11-in" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-022-S11-in-p" multiplier="147.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 154 kWp bij S12" power="153525.0" id="NIEUW-023-S12">
          <geometry xsi:type="esdl:Point" lat="52.169140340000006" lon="4.5056715700000005"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-023-S12-uit" carrier="elektriciteit" connectedTo="S12-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-023-S12-uit-p" multiplier="153525.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="69 warmtepompen bij S12" power="61973.60925" COP="2.5" id="NIEUW-024-S12">
          <geometry xsi:type="esdl:Point" lat="52.16926034" lon="4.5056715700000005"/>
          <port xsi:type="esdl:InPort" id="NIEUW-024-S12-in" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-024-S12-in-p" multiplier="69.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 407 kWp bij S13" power="407175.00000000006" id="NIEUW-025-S13">
          <geometry xsi:type="esdl:Point" lat="52.16787549" lon="4.502168136000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-025-S13-uit" carrier="elektriciteit" connectedTo="S13-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-025-S13-uit-p" multiplier="407175.00000000006" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="183 warmtepompen bij S13" power="164364.78975000003" COP="2.5" id="NIEUW-026-S13">
          <geometry xsi:type="esdl:Point" lat="52.167995489999996" lon="4.502168136000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-026-S13-in" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-026-S13-in-p" multiplier="183.00000000000003" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 383 kWp bij S14" power="382700.0" id="NIEUW-027-S14">
          <geometry xsi:type="esdl:Point" lat="52.16685734" lon="4.499541106000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-027-S14-uit" carrier="elektriciteit" connectedTo="S14-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-027-S14-uit-p" multiplier="382700.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="172 warmtepompen bij S14" power="154484.93899999998" COP="2.5" id="NIEUW-028-S14">
          <geometry xsi:type="esdl:Point" lat="52.16697734" lon="4.499541106000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-028-S14-in" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-028-S14-in-p" multiplier="172.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 167 kWp bij S15" power="166875.0" id="NIEUW-029-S15">
          <geometry xsi:type="esdl:Point" lat="52.16874247" lon="4.49885918"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-029-S15-uit" carrier="elektriciteit" connectedTo="S15-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-029-S15-uit-p" multiplier="166875.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="75 warmtepompen bij S15" power="67362.61875" COP="2.5" id="NIEUW-030-S15">
          <geometry xsi:type="esdl:Point" lat="52.16826247" lon="4.49885918"/>
          <port xsi:type="esdl:InPort" id="NIEUW-030-S15-in" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-030-S15-in-p" multiplier="75.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 507 kWp bij S16" power="507299.99999999994" id="NIEUW-031-S16">
          <geometry xsi:type="esdl:Point" lat="52.16953334" lon="4.496355673"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-031-S16-uit" carrier="elektriciteit" connectedTo="S16-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-031-S16-uit-p" multiplier="507299.99999999994" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="228 warmtepompen bij S16" power="204782.36099999995" COP="2.5" id="NIEUW-032-S16">
          <geometry xsi:type="esdl:Point" lat="52.16965334" lon="4.496355673"/>
          <port xsi:type="esdl:InPort" id="NIEUW-032-S16-in" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-032-S16-in-p" multiplier="227.99999999999997" reference="vorm-warmtepomp"/>
          </port>
        </asset>
      </area>
      <asset xsi:type="esdl:Import" id="NET-HS" name="Net 50 kV" power="40000000.0">
        <geometry xsi:type="esdl:Point" lat="52.1679465" lon="4.4931732"/>
        <port xsi:type="esdl:OutPort" id="NET-HS-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-T1-in OS-T2-in"/>
      </asset>
      <asset xsi:type="esdl:Bus" id="OS-MS-RAIL" name="OS Leiden Noord 10 kV-rail" voltage="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1675465" lon="4.4931732"/>
        <port xsi:type="esdl:InPort" id="OS-MS-RAIL-in" name="InPort" connectedTo="K17-uit OS-T1-uit OS-T2-uit" carrier="elektriciteit"/>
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
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Noorderkwartier, kwartier, 1 = jaarpiek" id="vorm-afname" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.3339 0.3269 0.3074 0.2968 0.2968 0.2774 0.2703 0.2739 0.2615 0.2562 0.2562 0.2509 0.2473 0.2456 0.2403 0.2491 0.2438 0.242 0.242 0.2438 0.258 0.258 0.2597 0.2809 0.3074 0.3269 0.3304 0.3463 0.3481 0.3587 0.3587 0.3799 0.3975 0.4011 0.3869 0.3993 0.4046 0.4134 0.4258 0.4134 0.4311 0.4134 0.4081 0.4187 0.4081 0.4223 0.4117 0.4329 0.4364 0.4329 0.4293 0.4152 0.417 0.4134 0.4134 0.4028 0.3958 0.4046 0.4028 0.4134 0.394 0.3958 0.3887 0.3958 0.4064 0.417 0.4488 0.4558 0.4912 0.5512 0.5724 0.5972 0.5919 0.5795 0.5654 0.5618 0.5495 0.5424 0.5442 0.5442 0.5601 0.5565 0.5689 0.5565 0.5919 0.5742 0.5601 0.5442 0.5212 0.5053 0.4788 0.47 0.4276 0.4134 0.3852 0.3746 0.3481 0.3428 0.318 0.3127 0.2951 0.2933 0.2774 0.2774 0.2668 0.2597 0.2668 0.2527 0.2527 0.2527 0.2473 0.242 0.242 0.2544 0.2438 0.2473 0.2544 0.2686 0.2633 0.2862 0.311 0.3269 0.3481 0.3604 0.3551 0.3763 0.3746 0.3852 0.3869 0.3975 0.3869 0.4011 0.3852 0.394 0.3869 0.3905 0.3958 0.3887 0.3958 0.3763 0.371 0.364 0.364 0.3746 0.3746 0.4028 0.3763 0.3834 0.3675 0.3763 0.3693 0.3622 0.3587 0.3498 0.3534 0.3498 0.3551 0.3516 0.3604 0.3604 0.3657 0.3799 0.394 0.4187 0.4417 0.4841 0.5124 0.5548 0.5424 0.5495 0.5406 0.5265 0.5336 0.5124 0.5159 0.5124 0.5159 0.523 0.5141 0.5318 0.5495 0.5548 0.5459 0.5318 0.5177 0.4929 0.4894 0.4541 0.4346 0.4046 0.3975 0.364 0.3622 0.3339 0.3269 0.3092 0.3057 0.288 0.2774 0.2774 0.265 0.2562 0.2615 0.2527 0.2527 0.2473 0.2544 0.2438 0.2473 0.2473 0.2562 0.2491 0.2509 0.2615 0.265 0.2915 0.311 0.3233 0.3445 0.3498 0.3498 0.3604 0.3763 0.3852 0.3993 0.3887 0.4081 0.4011 0.4011 0.3993 0.3993 0.4011 0.3975 0.4099 0.3975 0.3887 0.3781 0.3675 0.3781 0.3693 0.3869 0.3905 0.3869 0.3852 0.371 0.3834 0.364 0.3675 0.364 0.3587 0.3551 0.3516 0.3534 0.3569 0.3534 0.3569 0.3675 0.3746 0.4064 0.4152 0.4523 0.477 0.5212 0.5371 0.5424 0.5353 0.5283 0.5177 0.5124 0.5071 0.5035 0.5 0.5106 0.4982 0.5141 0.5124 0.5389 0.5459 0.5318 0.5318 0.5071 0.5 0.4753 0.4664 0.4293 0.4117 0.3763 0.3693 0.3445 0.3357 0.3127 0.3039 0.2951 0.2809 0.2827 0.2668 0.258 0.2544 0.258 0.2456 0.2438 0.2509 0.2385 0.2385 0.2367 0.2385 0.2438 0.242 0.2456 0.2527 0.2615 0.2809 0.2986 0.3145 0.3286 0.3463 0.3428 0.3569 0.3746 0.3816 0.3958 0.3922 0.3975 0.3799 0.3887 0.3852 0.3887 0.3834 0.3816 0.3869 0.3887 0.3869 0.3816 0.3675 0.3728 0.3657 0.3869 0.3781 0.3781 0.3693 0.3781 0.3746 0.371 0.364 0.3587 0.3622 0.3481 0.3534 0.3516 0.3569 0.3551 0.3587 0.3728 0.3781 0.3869 0.4046 0.4293 0.47 0.4965 0.5283 0.5406 0.5371 0.5247 0.5194 0.5071 0.5124 0.4912 0.5035 0.5 0.5071 0.5053 0.5106 0.5442 0.5406 0.5371 0.5212 0.5177 0.4876 0.4859 0.4629 0.4452 0.4134 0.4011 0.3657 0.3622 0.3357 0.3286 0.3057 0.3004 0.2915 0.2809 0.2792 0.265 0.2597 0.2544 0.2597 0.2527 0.2473 0.2438 0.2491 0.2456 0.2456 0.2491 0.2544 0.2544 0.2615 0.2597 0.2845 0.3145 0.318 0.3198 0.3375 0.3463 0.3498 0.3622 0.3746 0.394 0.3958 0.3958 0.4081 0.4152 0.4064 0.417 0.4064 0.417 0.4081 0.4099 0.3993 0.3887 0.3922 0.3852 0.394 0.3887 0.3993 0.3993 0.4028 0.3958 0.3975 0.3869 0.3816 0.3799 0.371 0.3728 0.3587 0.371 0.3604 0.371 0.3622 0.3852 0.371 0.4028 0.3993 0.4293 0.4488 0.4894 0.5088 0.53 0.5212 0.5212 0.5035 0.5035 0.4823 0.4929 0.4876 0.4965 0.4841 0.5 0.4929 0.5247 0.5265 0.523 0.5088 0.5 0.4806 0.4717 0.4558 0.4311 0.4152 0.3922 0.3799 0.3693 0.3498 0.3445 0.3216 0.3198 0.3021 0.2915 0.2915 0.2792 0.2686 0.2739 0.258 0.258 0.2615 0.2527 0.2491 0.2491 0.2509 0.2491 0.2473 0.2509 0.2509 0.2597 0.2544 0.2933 0.3004 0.2986 0.3074 0.3198 0.3286 0.3445 0.3481 0.371 0.3905 0.4117 0.4311 0.4346 0.4364 0.4594 0.4558 0.4629 0.4629 0.4488 0.447 0.4382 0.4505 0.4435 0.4435 0.4505 0.4523 0.4523 0.4364 0.447 0.4329 0.4293 0.4258 0.4064 0.4134 0.394 0.4011 0.3958 0.3869 0.3887 0.3887 0.3975 0.3905 0.4099 0.4152 0.4346 0.4452 0.4735 0.4929 0.5159 0.5106 0.523 0.5053 0.5106 0.4982 0.5018 0.5053 0.5035 0.5018 0.5071 0.5071 0.5071 0.5088 0.5018 0.4965 0.477 0.4664 0.4435 0.4382 0.4134 0.394 0.3763 0.3657 0.3498 0.3322 0.3233 0.3057 0.3039 0.2845 0.2774 0.2792 0.265 0.258 0.2615 0.2509 0.2491 0.2509 0.2473 0.2473 0.242 0.2491 0.242 0.242 0.2438 0.2491 0.2473 0.2456 0.2615 0.2774 0.2703 0.2686 0.2951 0.2951 0.3004 0.3145 0.3357 0.364 0.3728 0.3887 0.4064 0.4099 0.4346 0.4311 0.4541 0.4611 0.47 0.4505 0.4541 0.4488 0.4435 0.4576 0.4505 0.4594 0.4417 0.4523 0.4417 0.4346 0.4329 0.417 0.424 0.4064 0.4081 0.4011 0.3993 0.4011 0.3922 0.4028 0.3975 0.4011 0.4134 0.424 0.4382 0.477 0.4929 0.5353 0.53 0.5424 0.5265 0.523 0.5124 0.5141 0.5088 0.5124 0.5035 0.5106 0.5088 0.5035 0.5071 0.5071 0.5035 0.4912 0.4753 0.4629 0.4452 0.4276 0.3975 0.3869 0.3622 0.3534">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid" id="vorm-zon" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.0051 0.0146 0.0241 0.0336 0.0431 0.0623 0.0814 0.1005 0.1197 0.1402 0.1607 0.1812 0.2018 0.2364 0.2711 0.3058 0.3405 0.3391 0.3377 0.3363 0.3349 0.361 0.387 0.4131 0.4392 0.4194 0.3996 0.3799 0.3601 0.3834 0.4068 0.4301 0.4534 0.4343 0.4152 0.3961 0.3771 0.3761 0.3751 0.3742 0.3732 0.3605 0.3478 0.3351 0.3224 0.299 0.2756 0.2522 0.2288 0.1919 0.1551 0.1182 0.0813 0.0666 0.0518 0.037 0.0222 0.0167 0.0111 0.0056 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0025 0.0111 0.0197 0.0284 0.037 0.0768 0.1166 0.1564 0.1962 0.241 0.2858 0.3306 0.3755 0.4164 0.4572 0.4981 0.539 0.5723 0.6056 0.6389 0.6722 0.6936 0.7149 0.7363 0.7577 0.7653 0.7729 0.7805 0.7881 0.7844 0.7807 0.7771 0.7734 0.7582 0.743 0.7278 0.7126 0.6843 0.656 0.6277 0.5994 0.5621 0.5248 0.4875 0.4502 0.4058 0.3613 0.3169 0.2724 0.2279 0.1833 0.1388 0.0942 0.0737 0.0532 0.0327 0.0123 0.0092 0.0061 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0056 0.0075 0.0171 0.0267 0.0362 0.0458 0.0864 0.1269 0.1675 0.2081 0.2539 0.2998 0.3457 0.3916 0.4323 0.4731 0.5139 0.5547 0.5855 0.6163 0.6471 0.6779 0.6987 0.7195 0.7403 0.7611 0.7682 0.7752 0.7823 0.7894 0.783 0.7767 0.7704 0.7641 0.7492 0.7342 0.7193 0.7044 0.6772 0.65 0.6228 0.5956 0.558 0.5205 0.4829 0.4453 0.4022 0.359 0.3158 0.2727 0.2285 0.1843 0.1401 0.0958 0.075 0.0542 0.0333 0.0125 0.0094 0.0063 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0128 0.0207 0.0285 0.0363 0.0742 0.112 0.1498 0.1876 0.2415 0.2955 0.3494 0.4034 0.4429 0.4824 0.5219 0.5614 0.5925 0.6236 0.6547 0.6858 0.7055 0.7251 0.7448 0.7645 0.7745 0.7846 0.7947 0.8047 0.8002 0.7957 0.7912 0.7867 0.7695 0.7522 0.735 0.7178 0.6919 0.6661 0.6403 0.6144 0.5769 0.5393 0.5017 0.4641 0.4197 0.3752 0.3308 0.2864 0.2405 0.1946 0.1487 0.1028 0.081 0.0592 0.0373 0.0155 0.0116 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0057 0.0076 0.0163 0.025 0.0336 0.0423 0.0705 0.0987 0.1269 0.1551 0.1944 0.2337 0.2729 0.3122 0.374 0.4358 0.4976 0.5595 0.5877 0.6159 0.6441 0.6723 0.6937 0.7151 0.7365 0.7579 0.7704 0.783 0.7955 0.808 0.8014 0.7948 0.7881 0.7815 0.7676 0.7536 0.7396 0.7256 0.7 0.6743 0.6486 0.6229 0.5835 0.5441 0.5047 0.4654 0.4205 0.3756 0.3307 0.2858 0.2404 0.195 0.1496 0.1042 0.082 0.0599 0.0377 0.0155 0.0117 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0101 0.0152 0.0203 0.0254 0.0505 0.0756 0.1007 0.1257 0.1964 0.267 0.3377 0.4083 0.4471 0.486 0.5248 0.5637 0.5966 0.6295 0.6624 0.6954 0.7159 0.7364 0.7569 0.7774 0.7853 0.7931 0.801 0.8089 0.8052 0.8015 0.7978 0.7941 0.7784 0.7627 0.747 0.7313 0.704 0.6767 0.6494 0.6222 0.5834 0.5446 0.5058 0.467 0.4198 0.3726 0.3253 0.2781 0.2326 0.1871 0.1417 0.0962 0.0753 0.0543 0.0334 0.0125 0.0094 0.0062 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.005 0.0075 0.01 0.0168 0.0236 0.0304 0.0372 0.0663 0.0954 0.1245 0.1536 0.206 0.2585 0.3109 0.3634 0.3958 0.4282 0.4606 0.4931 0.5274 0.5617 0.596 0.6304 0.658 0.6857 0.7134 0.7411 0.7499 0.7587 0.7675 0.7763 0.7726 0.769 0.7654 0.7617 0.7413 0.7208 0.7003 0.6798 0.6473 0.6147 0.5822 0.5496 0.5227 0.4958 0.4689 0.442 0.3986 0.3551 0.3117 0.2683 0.2212 0.174 0.1268 0.0796 0.064 0.0484 0.0328 0.0172 0.0129 0.0086 0.0043 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Noorderkwartier x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 2889 woningen" id="vorm-warmtepomp" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="54.7664 54.7664 54.7664 54.7664 51.4804 51.4804 51.4804 51.4804 56.957 56.957 56.957 56.957 69.0056 69.0056 69.0056 69.0056 87.6262 87.6262 87.6262 87.6262 136.9159 136.9159 136.9159 136.9159 244.2579 244.2579 244.2579 244.2579 322.0262 322.0262 322.0262 322.0262 283.6897 283.6897 283.6897 283.6897 216.8748 216.8748 216.8748 216.8748 173.0617 173.0617 173.0617 173.0617 154.4411 154.4411 154.4411 154.4411 127.0579 127.0579 127.0579 127.0579 90.9121 90.9121 90.9121 90.9121 85.4355 85.4355 85.4355 85.4355 111.7234 111.7234 111.7234 111.7234 147.8692 147.8692 147.8692 147.8692 198.2542 198.2542 198.2542 198.2542 203.7308 203.7308 203.7308 203.7308 202.6355 202.6355 202.6355 202.6355 215.7794 215.7794 215.7794 215.7794 186.2056 186.2056 186.2056 186.2056 135.8206 135.8206 135.8206 135.8206 84.3402 84.3402 84.3402 84.3402 65.7196 65.7196 65.7196 65.7196 69.0056 69.0056 69.0056 69.0056 74.4822 74.4822 74.4822 74.4822 83.2449 83.2449 83.2449 83.2449 107.3421 107.3421 107.3421 107.3421 166.4897 166.4897 166.4897 166.4897 285.8804 285.8804 285.8804 285.8804 359.2673 359.2673 359.2673 359.2673 301.215 301.215 301.215 301.215 221.2561 221.2561 221.2561 221.2561 155.5364 155.5364 155.5364 155.5364 95.2935 95.2935 95.2935 95.2935 87.6262 87.6262 87.6262 87.6262 77.7682 77.7682 77.7682 77.7682 64.6243 64.6243 64.6243 64.6243 71.1963 71.1963 71.1963 71.1963 100.7701 100.7701 100.7701 100.7701 150.0598 150.0598 150.0598 150.0598 166.4897 166.4897 166.4897 166.4897 166.4897 166.4897 166.4897 166.4897 167.585 167.585 167.585 167.585 157.7271 157.7271 157.7271 157.7271 118.2953 118.2953 118.2953 118.2953 74.4822 74.4822 74.4822 74.4822 56.957 56.957 56.957 56.957 58.0523 58.0523 58.0523 58.0523 65.7196 65.7196 65.7196 65.7196 77.7682 77.7682 77.7682 77.7682 100.7701 100.7701 100.7701 100.7701 153.3458 153.3458 153.3458 153.3458 266.1645 266.1645 266.1645 266.1645 327.5028 327.5028 327.5028 327.5028 271.6411 271.6411 271.6411 271.6411 184.015 184.015 184.015 184.015 102.9607 102.9607 102.9607 102.9607 83.2449 83.2449 83.2449 83.2449 74.4822 74.4822 74.4822 74.4822 66.815 66.815 66.815 66.815 56.957 56.957 56.957 56.957 69.0056 69.0056 69.0056 69.0056 85.4355 85.4355 85.4355 85.4355 122.6766 122.6766 122.6766 122.6766 147.8692 147.8692 147.8692 147.8692 144.5832 144.5832 144.5832 144.5832 140.2019 140.2019 140.2019 140.2019 129.2486 129.2486 129.2486 129.2486 99.6748 99.6748 99.6748 99.6748 61.3383 61.3383 61.3383 61.3383 44.9084 44.9084 44.9084 44.9084 46.0037 46.0037 46.0037 46.0037 51.4804 51.4804 51.4804 51.4804 59.1477 59.1477 59.1477 59.1477 74.4822 74.4822 74.4822 74.4822 116.1047 116.1047 116.1047 116.1047 210.3028 210.3028 210.3028 210.3028 283.6897 283.6897 283.6897 283.6897 256.3065 256.3065 256.3065 256.3065 179.6336 179.6336 179.6336 179.6336 100.7701 100.7701 100.7701 100.7701 90.9121 90.9121 90.9121 90.9121 84.3402 84.3402 84.3402 84.3402 77.7682 77.7682 77.7682 77.7682 71.1963 71.1963 71.1963 71.1963 81.0542 81.0542 81.0542 81.0542 100.7701 100.7701 100.7701 100.7701 136.9159 136.9159 136.9159 136.9159 158.8224 158.8224 158.8224 158.8224 157.7271 157.7271 157.7271 157.7271 154.4411 154.4411 154.4411 154.4411 145.6785 145.6785 145.6785 145.6785 110.628 110.628 110.628 110.628 72.2916 72.2916 72.2916 72.2916 55.8617 55.8617 55.8617 55.8617 55.8617 55.8617 55.8617 55.8617 62.4336 62.4336 62.4336 62.4336 74.4822 74.4822 74.4822 74.4822 93.1028 93.1028 93.1028 93.1028 141.2972 141.2972 141.2972 141.2972 240.972 240.972 240.972 240.972 303.4056 303.4056 303.4056 303.4056 286.9757 286.9757 286.9757 286.9757 224.5421 224.5421 224.5421 224.5421 118.2953 118.2953 118.2953 118.2953 92.0075 92.0075 92.0075 92.0075 85.4355 85.4355 85.4355 85.4355 84.3402 84.3402 84.3402 84.3402 76.6729 76.6729 76.6729 76.6729 85.4355 85.4355 85.4355 85.4355 111.7234 111.7234 111.7234 111.7234 144.5832 144.5832 144.5832 144.5832 163.2037 163.2037 163.2037 163.2037 168.6804 168.6804 168.6804 168.6804 167.585 167.585 167.585 167.585 156.6318 156.6318 156.6318 156.6318 120.486 120.486 120.486 120.486 85.4355 85.4355 85.4355 85.4355 74.4822 74.4822 74.4822 74.4822 73.3869 73.3869 73.3869 73.3869 81.0542 81.0542 81.0542 81.0542 86.5308 86.5308 86.5308 86.5308 95.2935 95.2935 95.2935 95.2935 121.5813 121.5813 121.5813 121.5813 192.7776 192.7776 192.7776 192.7776 293.5477 293.5477 293.5477 293.5477 343.9327 343.9327 343.9327 343.9327 286.9757 286.9757 286.9757 286.9757 178.5383 178.5383 178.5383 178.5383 111.7234 111.7234 111.7234 111.7234 110.628 110.628 110.628 110.628 92.0075 92.0075 92.0075 92.0075 76.6729 76.6729 76.6729 76.6729 86.5308 86.5308 86.5308 86.5308 90.9121 90.9121 90.9121 90.9121 111.7234 111.7234 111.7234 111.7234 138.0112 138.0112 138.0112 138.0112 154.4411 154.4411 154.4411 154.4411 151.1551 151.1551 151.1551 151.1551 136.9159 136.9159 136.9159 136.9159 107.3421 107.3421 107.3421 107.3421 76.6729 76.6729 76.6729 76.6729 62.4336 62.4336 62.4336 62.4336 58.0523 58.0523 58.0523 58.0523 64.6243 64.6243 64.6243 64.6243 71.1963 71.1963 71.1963 71.1963 82.1495 82.1495 82.1495 82.1495 105.1514 105.1514 105.1514 105.1514 156.6318 156.6318 156.6318 156.6318 239.8766 239.8766 239.8766 239.8766 270.5458 270.5458 270.5458 270.5458 240.972 240.972 240.972 240.972 184.015 184.015 184.015 184.015 118.2953 118.2953 118.2953 118.2953 90.9121 90.9121 90.9121 90.9121 86.5308 86.5308 86.5308 86.5308 63.529 63.529 63.529 63.529 75.5776 75.5776 75.5776 75.5776 67.9103 67.9103 67.9103 67.9103 83.2449 83.2449 83.2449 83.2449 109.5327 109.5327 109.5327 109.5327 123.772 123.772 123.772 123.772 123.772 123.772 123.772 123.772 116.1047 116.1047 116.1047 116.1047 92.0075 92.0075 92.0075 92.0075 65.7196 65.7196 65.7196 65.7196">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-warmtepomp-qau"/>
      </profile>
    </profiles>
  </energySystemInformation>
</esdl:EnergySystem>

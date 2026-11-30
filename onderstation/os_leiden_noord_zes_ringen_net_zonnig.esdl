<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="OS Leiden Noord: zes buurten op zes 10 kV-ringen (net, zonnigste week 20-26 april 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (straling KNMI, zelfde jaar). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="f8da774b-36ef-4887-b42b-6043d9540fea">
  <instance xsi:type="esdl:Instance" id="62ec4349-0ac3-4ec6-ae3a-ec29b59bca50" name="Instance">
    <area xsi:type="esdl:Area" id="ee70f45a-5da1-4e8e-b05e-7d1c05be6feb" name="Leiden">
      <area xsi:type="esdl:Area" id="BU05460301" name="Noorderkwartier" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="B1-S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16598415" lon="4.495798831"/>
          <port xsi:type="esdl:InPort" id="B1-S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K01-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S01-in B1-K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S01" name="Noorderkwartier S01" description="Liander: capaciteit 400, gemeten piek 271 kW; 272 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002821-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16598415" lon="4.495798831"/>
          <port xsi:type="esdl:InPort" id="B1-S01-in" name="InPort" connectedTo="B1-S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16598415" lon="4.495798831"/>
          <port xsi:type="esdl:InPort" id="B1-S01-LS-in" name="InPort" connectedTo="B1-S01-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S01-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S01-VRAAG" name="Bestaande vraag S01 (272 woningen)" power="271000.0">
          <geometry xsi:type="esdl:Point" lat="52.16586415" lon="4.495798831"/>
          <port xsi:type="esdl:InPort" id="B1-S01-VRAAG-in" name="InPort" connectedTo="B1-S01-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S01-VRAAG-p" multiplier="271000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S02-MS" name="S02 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16476944" lon="4.494704088"/>
          <port xsi:type="esdl:InPort" id="B1-S02-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K02-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S02-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S02-in B1-K03-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S02" name="Noorderkwartier S02" description="Liander: capaciteit 250, gemeten piek 101 kW; 86 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002891-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16476944" lon="4.494704088"/>
          <port xsi:type="esdl:InPort" id="B1-S02-in" name="InPort" connectedTo="B1-S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16476944" lon="4.494704088"/>
          <port xsi:type="esdl:InPort" id="B1-S02-LS-in" name="InPort" connectedTo="B1-S02-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S02-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S02-VRAAG" name="Bestaande vraag S02 (86 woningen)" power="101000.0">
          <geometry xsi:type="esdl:Point" lat="52.16464944" lon="4.494704088"/>
          <port xsi:type="esdl:InPort" id="B1-S02-VRAAG-in" name="InPort" connectedTo="B1-S02-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S02-VRAAG-p" multiplier="101000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S03-MS" name="S03 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16487772" lon="4.49854373"/>
          <port xsi:type="esdl:InPort" id="B1-S03-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K03-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S03-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S03-in B1-K04-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S03" name="Noorderkwartier S03" description="Liander: capaciteit 630, gemeten piek 255 kW; 291 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002845-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16487772" lon="4.49854373"/>
          <port xsi:type="esdl:InPort" id="B1-S03-in" name="InPort" connectedTo="B1-S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16487772" lon="4.49854373"/>
          <port xsi:type="esdl:InPort" id="B1-S03-LS-in" name="InPort" connectedTo="B1-S03-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S03-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S03-VRAAG" name="Bestaande vraag S03 (291 woningen)" power="255000.0">
          <geometry xsi:type="esdl:Point" lat="52.16475772" lon="4.49854373"/>
          <port xsi:type="esdl:InPort" id="B1-S03-VRAAG-in" name="InPort" connectedTo="B1-S03-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S03-VRAAG-p" multiplier="255000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S04-MS" name="S04 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16643727" lon="4.497928075"/>
          <port xsi:type="esdl:InPort" id="B1-S04-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K04-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S04-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S04-in B1-K05-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S04" name="Noorderkwartier S04" description="Liander: capaciteit 630, gemeten piek 146 kW; 136 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2011286-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16643727" lon="4.497928075"/>
          <port xsi:type="esdl:InPort" id="B1-S04-in" name="InPort" connectedTo="B1-S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16643727" lon="4.497928075"/>
          <port xsi:type="esdl:InPort" id="B1-S04-LS-in" name="InPort" connectedTo="B1-S04-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S04-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S04-VRAAG" name="Bestaande vraag S04 (136 woningen)" power="146000.0">
          <geometry xsi:type="esdl:Point" lat="52.16631727" lon="4.497928075"/>
          <port xsi:type="esdl:InPort" id="B1-S04-VRAAG-in" name="InPort" connectedTo="B1-S04-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S04-VRAAG-p" multiplier="146000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S05-MS" name="S05 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16324214" lon="4.506045844"/>
          <port xsi:type="esdl:InPort" id="B1-S05-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K05-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S05-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S05-in B1-K06-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S05" name="Noorderkwartier S05" description="Liander: capaciteit 250, gemeten piek 106 kW; 93 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002936-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16324214" lon="4.506045844"/>
          <port xsi:type="esdl:InPort" id="B1-S05-in" name="InPort" connectedTo="B1-S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16324214" lon="4.506045844"/>
          <port xsi:type="esdl:InPort" id="B1-S05-LS-in" name="InPort" connectedTo="B1-S05-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S05-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S05-VRAAG" name="Bestaande vraag S05 (93 woningen)" power="106000.0">
          <geometry xsi:type="esdl:Point" lat="52.16312214" lon="4.506045844"/>
          <port xsi:type="esdl:InPort" id="B1-S05-VRAAG-in" name="InPort" connectedTo="B1-S05-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S05-VRAAG-p" multiplier="106000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S06-MS" name="S06 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16379914" lon="4.504620512"/>
          <port xsi:type="esdl:InPort" id="B1-S06-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K06-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S06-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S06-in B1-K07-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S06" name="Noorderkwartier S06" description="Liander: capaciteit 250, gemeten piek 185 kW; 164 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002938-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16379914" lon="4.504620512"/>
          <port xsi:type="esdl:InPort" id="B1-S06-in" name="InPort" connectedTo="B1-S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S06-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S06-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S06-LS" name="S06 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16379914" lon="4.504620512"/>
          <port xsi:type="esdl:InPort" id="B1-S06-LS-in" name="InPort" connectedTo="B1-S06-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S06-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S06-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S06-VRAAG" name="Bestaande vraag S06 (164 woningen)" power="185000.0">
          <geometry xsi:type="esdl:Point" lat="52.16367914" lon="4.504620512"/>
          <port xsi:type="esdl:InPort" id="B1-S06-VRAAG-in" name="InPort" connectedTo="B1-S06-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S06-VRAAG-p" multiplier="185000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S07-MS" name="S07 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16489308" lon="4.504930216"/>
          <port xsi:type="esdl:InPort" id="B1-S07-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K07-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S07-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S07-in B1-K08-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S07" name="Noorderkwartier S07" description="Liander: capaciteit 250, gemeten piek 135 kW; 225 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002937-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16489308" lon="4.504930216"/>
          <port xsi:type="esdl:InPort" id="B1-S07-in" name="InPort" connectedTo="B1-S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S07-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S07-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S07-LS" name="S07 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16489308" lon="4.504930216"/>
          <port xsi:type="esdl:InPort" id="B1-S07-LS-in" name="InPort" connectedTo="B1-S07-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S07-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S07-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S07-VRAAG" name="Bestaande vraag S07 (225 woningen)" power="135000.0">
          <geometry xsi:type="esdl:Point" lat="52.164773079999996" lon="4.504930216"/>
          <port xsi:type="esdl:InPort" id="B1-S07-VRAAG-in" name="InPort" connectedTo="B1-S07-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S07-VRAAG-p" multiplier="135000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S08-MS" name="S08 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16423501" lon="4.501402413"/>
          <port xsi:type="esdl:InPort" id="B1-S08-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K08-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S08-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S08-in B1-K09-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S08" name="Noorderkwartier S08" description="Liander: capaciteit 400, gemeten piek 131 kW; 194 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9001770-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16423501" lon="4.501402413"/>
          <port xsi:type="esdl:InPort" id="B1-S08-in" name="InPort" connectedTo="B1-S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S08-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S08-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S08-LS" name="S08 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16423501" lon="4.501402413"/>
          <port xsi:type="esdl:InPort" id="B1-S08-LS-in" name="InPort" connectedTo="B1-S08-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S08-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S08-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S08-VRAAG" name="Bestaande vraag S08 (194 woningen)" power="131000.0">
          <geometry xsi:type="esdl:Point" lat="52.164115009999996" lon="4.501402413"/>
          <port xsi:type="esdl:InPort" id="B1-S08-VRAAG-in" name="InPort" connectedTo="B1-S08-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S08-VRAAG-p" multiplier="131000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S09-MS" name="S09 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16593524" lon="4.502049294"/>
          <port xsi:type="esdl:InPort" id="B1-S09-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K09-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S09-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S09-in B1-K10-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S09" name="Noorderkwartier S09" description="Liander: capaciteit 400, gemeten piek 175 kW; 201 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002819-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16593524" lon="4.502049294"/>
          <port xsi:type="esdl:InPort" id="B1-S09-in" name="InPort" connectedTo="B1-S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S09-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S09-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S09-LS" name="S09 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16593524" lon="4.502049294"/>
          <port xsi:type="esdl:InPort" id="B1-S09-LS-in" name="InPort" connectedTo="B1-S09-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S09-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S09-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S09-VRAAG" name="Bestaande vraag S09 (201 woningen)" power="175000.0">
          <geometry xsi:type="esdl:Point" lat="52.16581524" lon="4.502049294"/>
          <port xsi:type="esdl:InPort" id="B1-S09-VRAAG-in" name="InPort" connectedTo="B1-S09-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S09-VRAAG-p" multiplier="175000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S10-MS" name="S10 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16650264" lon="4.502326724"/>
          <port xsi:type="esdl:InPort" id="B1-S10-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K10-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S10-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S10-in B1-K11-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S10" name="Noorderkwartier S10" description="Liander: capaciteit 630, gemeten piek 129 kW; 142 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9005013-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16650264" lon="4.502326724"/>
          <port xsi:type="esdl:InPort" id="B1-S10-in" name="InPort" connectedTo="B1-S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S10-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S10-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S10-LS" name="S10 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16650264" lon="4.502326724"/>
          <port xsi:type="esdl:InPort" id="B1-S10-LS-in" name="InPort" connectedTo="B1-S10-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S10-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S10-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S10-VRAAG" name="Bestaande vraag S10 (142 woningen)" power="129000.0">
          <geometry xsi:type="esdl:Point" lat="52.166382639999995" lon="4.502326724"/>
          <port xsi:type="esdl:InPort" id="B1-S10-VRAAG-in" name="InPort" connectedTo="B1-S10-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S10-VRAAG-p" multiplier="129000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S11-MS" name="S11 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16749185" lon="4.505162887"/>
          <port xsi:type="esdl:InPort" id="B1-S11-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K11-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S11-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S11-in B1-K12-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S11" name="Noorderkwartier S11" description="Liander: capaciteit 630, gemeten piek 185 kW; 147 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9006181-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16749185" lon="4.505162887"/>
          <port xsi:type="esdl:InPort" id="B1-S11-in" name="InPort" connectedTo="B1-S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S11-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S11-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S11-LS" name="S11 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16749185" lon="4.505162887"/>
          <port xsi:type="esdl:InPort" id="B1-S11-LS-in" name="InPort" connectedTo="B1-S11-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S11-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S11-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S11-VRAAG" name="Bestaande vraag S11 (147 woningen)" power="185000.0">
          <geometry xsi:type="esdl:Point" lat="52.167371849999995" lon="4.505162887"/>
          <port xsi:type="esdl:InPort" id="B1-S11-VRAAG-in" name="InPort" connectedTo="B1-S11-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S11-VRAAG-p" multiplier="185000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S12-MS" name="S12 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16902034" lon="4.50547157"/>
          <port xsi:type="esdl:InPort" id="B1-S12-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K12-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S12-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S12-in B1-K13-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S12" name="Noorderkwartier S12" description="Liander: capaciteit 200, gemeten piek 65 kW; 69 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002849-EL-T01" capacity="200000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16902034" lon="4.50547157"/>
          <port xsi:type="esdl:InPort" id="B1-S12-in" name="InPort" connectedTo="B1-S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S12-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S12-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S12-LS" name="S12 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16902034" lon="4.50547157"/>
          <port xsi:type="esdl:InPort" id="B1-S12-LS-in" name="InPort" connectedTo="B1-S12-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S12-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S12-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S12-VRAAG" name="Bestaande vraag S12 (69 woningen)" power="65000.0">
          <geometry xsi:type="esdl:Point" lat="52.16890034" lon="4.50547157"/>
          <port xsi:type="esdl:InPort" id="B1-S12-VRAAG-in" name="InPort" connectedTo="B1-S12-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S12-VRAAG-p" multiplier="65000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S13-MS" name="S13 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16811549" lon="4.501968136"/>
          <port xsi:type="esdl:InPort" id="B1-S13-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K13-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S13-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S13-in B1-K14-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S13" name="Noorderkwartier S13" description="Liander: capaciteit 250, gemeten piek 152 kW; 183 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002823-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16811549" lon="4.501968136"/>
          <port xsi:type="esdl:InPort" id="B1-S13-in" name="InPort" connectedTo="B1-S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S13-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S13-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S13-LS" name="S13 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16811549" lon="4.501968136"/>
          <port xsi:type="esdl:InPort" id="B1-S13-LS-in" name="InPort" connectedTo="B1-S13-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S13-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S13-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S13-VRAAG" name="Bestaande vraag S13 (183 woningen)" power="152000.0">
          <geometry xsi:type="esdl:Point" lat="52.167995489999996" lon="4.501968136"/>
          <port xsi:type="esdl:InPort" id="B1-S13-VRAAG-in" name="InPort" connectedTo="B1-S13-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S13-VRAAG-p" multiplier="152000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S14-MS" name="S14 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16685734" lon="4.499341106"/>
          <port xsi:type="esdl:InPort" id="B1-S14-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K14-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S14-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S14-in B1-K15-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S14" name="Noorderkwartier S14" description="Liander: capaciteit 250, gemeten piek 197 kW; 172 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002822-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16685734" lon="4.499341106"/>
          <port xsi:type="esdl:InPort" id="B1-S14-in" name="InPort" connectedTo="B1-S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S14-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S14-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S14-LS" name="S14 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16685734" lon="4.499341106"/>
          <port xsi:type="esdl:InPort" id="B1-S14-LS-in" name="InPort" connectedTo="B1-S14-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S14-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S14-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S14-VRAAG" name="Bestaande vraag S14 (172 woningen)" power="197000.0">
          <geometry xsi:type="esdl:Point" lat="52.16673734" lon="4.499341106"/>
          <port xsi:type="esdl:InPort" id="B1-S14-VRAAG-in" name="InPort" connectedTo="B1-S14-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S14-VRAAG-p" multiplier="197000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S15-MS" name="S15 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16850247" lon="4.49865918"/>
          <port xsi:type="esdl:InPort" id="B1-S15-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K15-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S15-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S15-in B1-K16-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S15" name="Noorderkwartier S15" description="Liander: capaciteit 400, gemeten piek 240 kW; 75 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2011486-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16850247" lon="4.49865918"/>
          <port xsi:type="esdl:InPort" id="B1-S15-in" name="InPort" connectedTo="B1-S15-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S15-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S15-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S15-LS" name="S15 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16850247" lon="4.49865918"/>
          <port xsi:type="esdl:InPort" id="B1-S15-LS-in" name="InPort" connectedTo="B1-S15-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S15-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S15-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S15-VRAAG" name="Bestaande vraag S15 (75 woningen)" power="240000.0">
          <geometry xsi:type="esdl:Point" lat="52.16838247" lon="4.49865918"/>
          <port xsi:type="esdl:InPort" id="B1-S15-VRAAG-in" name="InPort" connectedTo="B1-S15-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S15-VRAAG-p" multiplier="240000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S16-MS" name="S16 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16965334" lon="4.496155673"/>
          <port xsi:type="esdl:InPort" id="B1-S16-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B1-K16-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-S16-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S16-in B1-K17-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B1-S16" name="Noorderkwartier S16" description="Liander: capaciteit 630, gemeten piek 112 kW; 228 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9018236-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16965334" lon="4.496155673"/>
          <port xsi:type="esdl:InPort" id="B1-S16-in" name="InPort" connectedTo="B1-S16-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S16-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S16-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B1-S16-LS" name="S16 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16965334" lon="4.496155673"/>
          <port xsi:type="esdl:InPort" id="B1-S16-LS-in" name="InPort" connectedTo="B1-S16-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-S16-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B1-S16-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B1-S16-VRAAG" name="Bestaande vraag S16 (228 woningen)" power="112000.0">
          <geometry xsi:type="esdl:Point" lat="52.16953334" lon="4.496155673"/>
          <port xsi:type="esdl:InPort" id="B1-S16-VRAAG-in" name="InPort" connectedTo="B1-S16-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B1-S16-VRAAG-p" multiplier="112000.0" reference="B1-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K01" name="Ringkabel 1" capacity="6928203.230275509" length="511.0">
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
          <port xsi:type="esdl:InPort" id="B1-K01-in" name="InPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-uit"/>
          <port xsi:type="esdl:OutPort" id="B1-K01-uit" name="OutPort" connectedTo="B1-S01-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K02" name="Ringkabel 2" capacity="6928203.230275509" length="243.0">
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
          <port xsi:type="esdl:InPort" id="B1-K02-in" name="InPort" connectedTo="B1-S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K02-uit" name="OutPort" connectedTo="B1-S02-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K03" name="Ringkabel 3" capacity="6928203.230275509" length="689.0">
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
          <port xsi:type="esdl:InPort" id="B1-K03-in" name="InPort" connectedTo="B1-S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K03-uit" name="OutPort" connectedTo="B1-S03-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K04" name="Ringkabel 4" capacity="6928203.230275509" length="415.0">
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
          <port xsi:type="esdl:InPort" id="B1-K04-in" name="InPort" connectedTo="B1-S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K04-uit" name="OutPort" connectedTo="B1-S04-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K05" name="Ringkabel 5" capacity="6928203.230275509" length="994.0">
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
          <port xsi:type="esdl:InPort" id="B1-K05-in" name="InPort" connectedTo="B1-S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K05-uit" name="OutPort" connectedTo="B1-S05-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K06" name="Ringkabel 6" capacity="6928203.230275509" length="165.0">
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
          <port xsi:type="esdl:InPort" id="B1-K06-in" name="InPort" connectedTo="B1-S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K06-uit" name="OutPort" connectedTo="B1-S06-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K07" name="Ringkabel 7" capacity="6928203.230275509" length="286.0">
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
          <port xsi:type="esdl:InPort" id="B1-K07-in" name="InPort" connectedTo="B1-S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K07-uit" name="OutPort" connectedTo="B1-S07-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K08" name="Ringkabel 8" capacity="6928203.230275509" length="519.0">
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
          <port xsi:type="esdl:InPort" id="B1-K08-in" name="InPort" connectedTo="B1-S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K08-uit" name="OutPort" connectedTo="B1-S08-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K09" name="Ringkabel 9" capacity="6928203.230275509" length="332.0">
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
          <port xsi:type="esdl:InPort" id="B1-K09-in" name="InPort" connectedTo="B1-S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K09-uit" name="OutPort" connectedTo="B1-S09-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K10" name="Ringkabel 10" capacity="6928203.230275509" length="93.0">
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
          <port xsi:type="esdl:InPort" id="B1-K10-in" name="InPort" connectedTo="B1-S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K10-uit" name="OutPort" connectedTo="B1-S10-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K11" name="Ringkabel 11" capacity="6928203.230275509" length="328.0">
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
          <port xsi:type="esdl:InPort" id="B1-K11-in" name="InPort" connectedTo="B1-S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K11-uit" name="OutPort" connectedTo="B1-S11-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K12" name="Ringkabel 12 (netopening)" capacity="6928203.230275509" length="587.0" state="DISABLED">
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
          <port xsi:type="esdl:InPort" id="B1-K12-in" name="InPort" connectedTo="B1-S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K12-uit" name="OutPort" connectedTo="B1-S12-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K13" name="Ringkabel 13" capacity="6928203.230275509" length="518.0">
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
          <port xsi:type="esdl:InPort" id="B1-K13-in" name="InPort" connectedTo="B1-S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K13-uit" name="OutPort" connectedTo="B1-S13-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K14" name="Ringkabel 14" capacity="6928203.230275509" length="386.0">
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
          <port xsi:type="esdl:InPort" id="B1-K14-in" name="InPort" connectedTo="B1-S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K14-uit" name="OutPort" connectedTo="B1-S14-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K15" name="Ringkabel 15" capacity="6928203.230275509" length="287.0">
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
          <port xsi:type="esdl:InPort" id="B1-K15-in" name="InPort" connectedTo="B1-S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K15-uit" name="OutPort" connectedTo="B1-S15-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K16" name="Ringkabel 16" capacity="6928203.230275509" length="1786.0">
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
          <port xsi:type="esdl:InPort" id="B1-K16-in" name="InPort" connectedTo="B1-S15-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K16-uit" name="OutPort" connectedTo="B1-S16-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B1-K17" name="Ringkabel 17" capacity="6928203.230275509" length="1725.0">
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
          <port xsi:type="esdl:InPort" id="B1-K17-in" name="InPort" connectedTo="B1-S16-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B1-K17-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
      </area>
      <area xsi:type="esdl:Area" id="BU05460300" name="Groenoord" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="B2-S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17072722" lon="4.496461326"/>
          <port xsi:type="esdl:InPort" id="B2-S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B2-K01-uit"/>
          <port xsi:type="esdl:OutPort" id="B2-S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B2-S01-in B2-K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B2-S01" name="Groenoord S01" description="Liander: capaciteit 630, gemeten piek 162 kW; 100 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9021603-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17072722" lon="4.496461326"/>
          <port xsi:type="esdl:InPort" id="B2-S01-in" name="InPort" connectedTo="B2-S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B2-S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="B2-S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B2-S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17072722" lon="4.496461326"/>
          <port xsi:type="esdl:InPort" id="B2-S01-LS-in" name="InPort" connectedTo="B2-S01-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B2-S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B2-S01-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B2-S01-VRAAG" name="Bestaande vraag S01 (100 woningen)" power="162000.0">
          <geometry xsi:type="esdl:Point" lat="52.17060722" lon="4.496461326"/>
          <port xsi:type="esdl:InPort" id="B2-S01-VRAAG-in" name="InPort" connectedTo="B2-S01-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B2-S01-VRAAG-p" multiplier="162000.0" reference="B2-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B2-S02-MS" name="S02 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16739935" lon="4.495113989"/>
          <port xsi:type="esdl:InPort" id="B2-S02-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B2-K02-uit"/>
          <port xsi:type="esdl:OutPort" id="B2-S02-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B2-S02-in B2-K03-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B2-S02" name="Groenoord S02" description="Liander: capaciteit 250, gemeten piek 120 kW; 116 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002802-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16739935" lon="4.495113989"/>
          <port xsi:type="esdl:InPort" id="B2-S02-in" name="InPort" connectedTo="B2-S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B2-S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="B2-S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B2-S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16739935" lon="4.495113989"/>
          <port xsi:type="esdl:InPort" id="B2-S02-LS-in" name="InPort" connectedTo="B2-S02-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B2-S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B2-S02-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B2-S02-VRAAG" name="Bestaande vraag S02 (116 woningen)" power="120000.0">
          <geometry xsi:type="esdl:Point" lat="52.167279349999994" lon="4.495113989"/>
          <port xsi:type="esdl:InPort" id="B2-S02-VRAAG-in" name="InPort" connectedTo="B2-S02-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B2-S02-VRAAG-p" multiplier="120000.0" reference="B2-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B2-S03-MS" name="S03 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.1674559" lon="4.492883386"/>
          <port xsi:type="esdl:InPort" id="B2-S03-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B2-K03-uit"/>
          <port xsi:type="esdl:OutPort" id="B2-S03-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B2-S03-in B2-K04-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B2-S03" name="Groenoord S03" description="Liander: capaciteit 630, gemeten piek 241 kW; 8 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9003993-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.1674559" lon="4.492883386"/>
          <port xsi:type="esdl:InPort" id="B2-S03-in" name="InPort" connectedTo="B2-S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B2-S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="B2-S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B2-S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1674559" lon="4.492883386"/>
          <port xsi:type="esdl:InPort" id="B2-S03-LS-in" name="InPort" connectedTo="B2-S03-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B2-S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B2-S03-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B2-S03-VRAAG" name="Bestaande vraag S03 (8 woningen)" power="241000.0">
          <geometry xsi:type="esdl:Point" lat="52.1673359" lon="4.492883386"/>
          <port xsi:type="esdl:InPort" id="B2-S03-VRAAG-in" name="InPort" connectedTo="B2-S03-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B2-S03-VRAAG-p" multiplier="241000.0" reference="B2-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B2-S04-MS" name="S04 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16979946" lon="4.491943683"/>
          <port xsi:type="esdl:InPort" id="B2-S04-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B2-K04-uit"/>
          <port xsi:type="esdl:OutPort" id="B2-S04-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B2-S04-in B2-K05-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B2-S04" name="Groenoord S04" description="Liander: capaciteit 250, gemeten piek 96 kW; 111 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002813-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16979946" lon="4.491943683"/>
          <port xsi:type="esdl:InPort" id="B2-S04-in" name="InPort" connectedTo="B2-S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B2-S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="B2-S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B2-S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16979946" lon="4.491943683"/>
          <port xsi:type="esdl:InPort" id="B2-S04-LS-in" name="InPort" connectedTo="B2-S04-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B2-S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B2-S04-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B2-S04-VRAAG" name="Bestaande vraag S04 (111 woningen)" power="96000.0">
          <geometry xsi:type="esdl:Point" lat="52.16967946" lon="4.491943683"/>
          <port xsi:type="esdl:InPort" id="B2-S04-VRAAG-in" name="InPort" connectedTo="B2-S04-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B2-S04-VRAAG-p" multiplier="96000.0" reference="B2-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B2-S05-MS" name="S05 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.1722255" lon="4.491253703"/>
          <port xsi:type="esdl:InPort" id="B2-S05-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B2-K05-uit"/>
          <port xsi:type="esdl:OutPort" id="B2-S05-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B2-S05-in B2-K06-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B2-S05" name="Groenoord S05" description="Liander: capaciteit 630, gemeten piek 261 kW; 128 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2011621-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.1722255" lon="4.491253703"/>
          <port xsi:type="esdl:InPort" id="B2-S05-in" name="InPort" connectedTo="B2-S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B2-S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="B2-S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B2-S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1722255" lon="4.491253703"/>
          <port xsi:type="esdl:InPort" id="B2-S05-LS-in" name="InPort" connectedTo="B2-S05-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B2-S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B2-S05-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B2-S05-VRAAG" name="Bestaande vraag S05 (128 woningen)" power="261000.0">
          <geometry xsi:type="esdl:Point" lat="52.1721055" lon="4.491253703"/>
          <port xsi:type="esdl:InPort" id="B2-S05-VRAAG-in" name="InPort" connectedTo="B2-S05-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B2-S05-VRAAG-p" multiplier="261000.0" reference="B2-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B2-K01" name="Ringkabel 1" capacity="6928203.230275509" length="1000.9999999999999">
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
            <point xsi:type="esdl:Point" lat="52.170735" lon="4.496104"/>
            <point xsi:type="esdl:Point" lat="52.170742" lon="4.496351"/>
            <point xsi:type="esdl:Point" lat="52.170727" lon="4.496461"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B2-K01-in" name="InPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-uit"/>
          <port xsi:type="esdl:OutPort" id="B2-K01-uit" name="OutPort" connectedTo="B2-S01-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B2-K02" name="Ringkabel 2" capacity="6928203.230275509" length="769.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.170727" lon="4.496461"/>
            <point xsi:type="esdl:Point" lat="52.170742" lon="4.496351"/>
            <point xsi:type="esdl:Point" lat="52.170735" lon="4.496104"/>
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
            <point xsi:type="esdl:Point" lat="52.168021" lon="4.494561"/>
            <point xsi:type="esdl:Point" lat="52.168031" lon="4.494594"/>
            <point xsi:type="esdl:Point" lat="52.168029" lon="4.494632"/>
            <point xsi:type="esdl:Point" lat="52.168006" lon="4.494787"/>
            <point xsi:type="esdl:Point" lat="52.167956" lon="4.494763"/>
            <point xsi:type="esdl:Point" lat="52.167938" lon="4.494753"/>
            <point xsi:type="esdl:Point" lat="52.167858" lon="4.494708"/>
            <point xsi:type="esdl:Point" lat="52.167641" lon="4.494616"/>
            <point xsi:type="esdl:Point" lat="52.167623" lon="4.494613"/>
            <point xsi:type="esdl:Point" lat="52.16758" lon="4.494589"/>
            <point xsi:type="esdl:Point" lat="52.167522" lon="4.494567"/>
            <point xsi:type="esdl:Point" lat="52.167511" lon="4.494638"/>
            <point xsi:type="esdl:Point" lat="52.167478" lon="4.494844"/>
            <point xsi:type="esdl:Point" lat="52.167475" lon="4.494864"/>
            <point xsi:type="esdl:Point" lat="52.167444" lon="4.495005"/>
            <point xsi:type="esdl:Point" lat="52.1674" lon="4.495089"/>
            <point xsi:type="esdl:Point" lat="52.167399" lon="4.495114"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B2-K02-in" name="InPort" connectedTo="B2-S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B2-K02-uit" name="OutPort" connectedTo="B2-S02-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B2-K03" name="Ringkabel 3 (netopening)" capacity="6928203.230275509" length="502.0" state="DISABLED">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.167399" lon="4.495114"/>
            <point xsi:type="esdl:Point" lat="52.1674" lon="4.495089"/>
            <point xsi:type="esdl:Point" lat="52.167444" lon="4.495005"/>
            <point xsi:type="esdl:Point" lat="52.167475" lon="4.494864"/>
            <point xsi:type="esdl:Point" lat="52.167478" lon="4.494844"/>
            <point xsi:type="esdl:Point" lat="52.167511" lon="4.494638"/>
            <point xsi:type="esdl:Point" lat="52.167522" lon="4.494567"/>
            <point xsi:type="esdl:Point" lat="52.16758" lon="4.494589"/>
            <point xsi:type="esdl:Point" lat="52.167623" lon="4.494613"/>
            <point xsi:type="esdl:Point" lat="52.167637" lon="4.494614"/>
            <point xsi:type="esdl:Point" lat="52.167858" lon="4.494708"/>
            <point xsi:type="esdl:Point" lat="52.167934" lon="4.494748"/>
            <point xsi:type="esdl:Point" lat="52.167956" lon="4.494763"/>
            <point xsi:type="esdl:Point" lat="52.168006" lon="4.494787"/>
            <point xsi:type="esdl:Point" lat="52.168029" lon="4.494632"/>
            <point xsi:type="esdl:Point" lat="52.168031" lon="4.494594"/>
            <point xsi:type="esdl:Point" lat="52.168025" lon="4.494574"/>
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
            <point xsi:type="esdl:Point" lat="52.167356" lon="4.493662"/>
            <point xsi:type="esdl:Point" lat="52.167367" lon="4.493519"/>
            <point xsi:type="esdl:Point" lat="52.167374" lon="4.493347"/>
            <point xsi:type="esdl:Point" lat="52.167405" lon="4.493284"/>
            <point xsi:type="esdl:Point" lat="52.16741" lon="4.493191"/>
            <point xsi:type="esdl:Point" lat="52.167409" lon="4.493172"/>
            <point xsi:type="esdl:Point" lat="52.167408" lon="4.493064"/>
            <point xsi:type="esdl:Point" lat="52.167412" lon="4.493029"/>
            <point xsi:type="esdl:Point" lat="52.167461" lon="4.492837"/>
            <point xsi:type="esdl:Point" lat="52.167456" lon="4.492883"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B2-K03-in" name="InPort" connectedTo="B2-S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B2-K03-uit" name="OutPort" connectedTo="B2-S03-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B2-K04" name="Ringkabel 4" capacity="6928203.230275509" length="622.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.167456" lon="4.492883"/>
            <point xsi:type="esdl:Point" lat="52.167461" lon="4.492837"/>
            <point xsi:type="esdl:Point" lat="52.167594" lon="4.492844"/>
            <point xsi:type="esdl:Point" lat="52.167635" lon="4.492856"/>
            <point xsi:type="esdl:Point" lat="52.167662" lon="4.492825"/>
            <point xsi:type="esdl:Point" lat="52.167671" lon="4.492751"/>
            <point xsi:type="esdl:Point" lat="52.167682" lon="4.492648"/>
            <point xsi:type="esdl:Point" lat="52.167685" lon="4.492619"/>
            <point xsi:type="esdl:Point" lat="52.167694" lon="4.492529"/>
            <point xsi:type="esdl:Point" lat="52.167711" lon="4.492387"/>
            <point xsi:type="esdl:Point" lat="52.167721" lon="4.492264"/>
            <point xsi:type="esdl:Point" lat="52.16775" lon="4.492034"/>
            <point xsi:type="esdl:Point" lat="52.167797" lon="4.491636"/>
            <point xsi:type="esdl:Point" lat="52.167807" lon="4.491542"/>
            <point xsi:type="esdl:Point" lat="52.167813" lon="4.491498"/>
            <point xsi:type="esdl:Point" lat="52.167819" lon="4.491453"/>
            <point xsi:type="esdl:Point" lat="52.167837" lon="4.491278"/>
            <point xsi:type="esdl:Point" lat="52.167869" lon="4.49099"/>
            <point xsi:type="esdl:Point" lat="52.16789" lon="4.490799"/>
            <point xsi:type="esdl:Point" lat="52.167893" lon="4.490761"/>
            <point xsi:type="esdl:Point" lat="52.167907" lon="4.490635"/>
            <point xsi:type="esdl:Point" lat="52.167923" lon="4.490482"/>
            <point xsi:type="esdl:Point" lat="52.167926" lon="4.490459"/>
            <point xsi:type="esdl:Point" lat="52.168014" lon="4.490472"/>
            <point xsi:type="esdl:Point" lat="52.168028" lon="4.490477"/>
            <point xsi:type="esdl:Point" lat="52.168048" lon="4.490484"/>
            <point xsi:type="esdl:Point" lat="52.168083" lon="4.490497"/>
            <point xsi:type="esdl:Point" lat="52.168108" lon="4.490506"/>
            <point xsi:type="esdl:Point" lat="52.168117" lon="4.490509"/>
            <point xsi:type="esdl:Point" lat="52.168136" lon="4.490516"/>
            <point xsi:type="esdl:Point" lat="52.168147" lon="4.49052"/>
            <point xsi:type="esdl:Point" lat="52.168156" lon="4.490524"/>
            <point xsi:type="esdl:Point" lat="52.168169" lon="4.49053"/>
            <point xsi:type="esdl:Point" lat="52.168191" lon="4.490547"/>
            <point xsi:type="esdl:Point" lat="52.168211" lon="4.490556"/>
            <point xsi:type="esdl:Point" lat="52.168227" lon="4.490567"/>
            <point xsi:type="esdl:Point" lat="52.168242" lon="4.490578"/>
            <point xsi:type="esdl:Point" lat="52.168271" lon="4.4906"/>
            <point xsi:type="esdl:Point" lat="52.168327" lon="4.490639"/>
            <point xsi:type="esdl:Point" lat="52.168416" lon="4.490709"/>
            <point xsi:type="esdl:Point" lat="52.168425" lon="4.490805"/>
            <point xsi:type="esdl:Point" lat="52.168526" lon="4.49078"/>
            <point xsi:type="esdl:Point" lat="52.168694" lon="4.490893"/>
            <point xsi:type="esdl:Point" lat="52.168893" lon="4.491082"/>
            <point xsi:type="esdl:Point" lat="52.168957" lon="4.491177"/>
            <point xsi:type="esdl:Point" lat="52.169188" lon="4.491212"/>
            <point xsi:type="esdl:Point" lat="52.169237" lon="4.491219"/>
            <point xsi:type="esdl:Point" lat="52.169368" lon="4.491241"/>
            <point xsi:type="esdl:Point" lat="52.169393" lon="4.491295"/>
            <point xsi:type="esdl:Point" lat="52.169454" lon="4.491456"/>
            <point xsi:type="esdl:Point" lat="52.169564" lon="4.491748"/>
            <point xsi:type="esdl:Point" lat="52.169617" lon="4.49189"/>
            <point xsi:type="esdl:Point" lat="52.169647" lon="4.49197"/>
            <point xsi:type="esdl:Point" lat="52.169661" lon="4.492006"/>
            <point xsi:type="esdl:Point" lat="52.169694" lon="4.492012"/>
            <point xsi:type="esdl:Point" lat="52.169729" lon="4.491979"/>
            <point xsi:type="esdl:Point" lat="52.169741" lon="4.491967"/>
            <point xsi:type="esdl:Point" lat="52.169751" lon="4.49194"/>
            <point xsi:type="esdl:Point" lat="52.16976" lon="4.491921"/>
            <point xsi:type="esdl:Point" lat="52.169799" lon="4.491944"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B2-K04-in" name="InPort" connectedTo="B2-S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B2-K04-uit" name="OutPort" connectedTo="B2-S04-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B2-K05" name="Ringkabel 5" capacity="6928203.230275509" length="721.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.169799" lon="4.491944"/>
            <point xsi:type="esdl:Point" lat="52.16976" lon="4.491921"/>
            <point xsi:type="esdl:Point" lat="52.169752" lon="4.491932"/>
            <point xsi:type="esdl:Point" lat="52.169747" lon="4.491957"/>
            <point xsi:type="esdl:Point" lat="52.169729" lon="4.491979"/>
            <point xsi:type="esdl:Point" lat="52.169694" lon="4.492012"/>
            <point xsi:type="esdl:Point" lat="52.16968" lon="4.492027"/>
            <point xsi:type="esdl:Point" lat="52.169647" lon="4.49197"/>
            <point xsi:type="esdl:Point" lat="52.169617" lon="4.49189"/>
            <point xsi:type="esdl:Point" lat="52.169564" lon="4.491748"/>
            <point xsi:type="esdl:Point" lat="52.169454" lon="4.491456"/>
            <point xsi:type="esdl:Point" lat="52.169393" lon="4.491295"/>
            <point xsi:type="esdl:Point" lat="52.169359" lon="4.491203"/>
            <point xsi:type="esdl:Point" lat="52.169396" lon="4.49118"/>
            <point xsi:type="esdl:Point" lat="52.169717" lon="4.490987"/>
            <point xsi:type="esdl:Point" lat="52.169745" lon="4.490969"/>
            <point xsi:type="esdl:Point" lat="52.170133" lon="4.490734"/>
            <point xsi:type="esdl:Point" lat="52.170177" lon="4.490712"/>
            <point xsi:type="esdl:Point" lat="52.170414" lon="4.49056"/>
            <point xsi:type="esdl:Point" lat="52.170694" lon="4.490381"/>
            <point xsi:type="esdl:Point" lat="52.17072" lon="4.490368"/>
            <point xsi:type="esdl:Point" lat="52.170824" lon="4.490308"/>
            <point xsi:type="esdl:Point" lat="52.170968" lon="4.490218"/>
            <point xsi:type="esdl:Point" lat="52.171077" lon="4.490155"/>
            <point xsi:type="esdl:Point" lat="52.171087" lon="4.490148"/>
            <point xsi:type="esdl:Point" lat="52.171098" lon="4.490142"/>
            <point xsi:type="esdl:Point" lat="52.171109" lon="4.490136"/>
            <point xsi:type="esdl:Point" lat="52.171129" lon="4.490123"/>
            <point xsi:type="esdl:Point" lat="52.171168" lon="4.490099"/>
            <point xsi:type="esdl:Point" lat="52.171252" lon="4.49005"/>
            <point xsi:type="esdl:Point" lat="52.171335" lon="4.490069"/>
            <point xsi:type="esdl:Point" lat="52.171466" lon="4.490605"/>
            <point xsi:type="esdl:Point" lat="52.171607" lon="4.491212"/>
            <point xsi:type="esdl:Point" lat="52.171657" lon="4.491458"/>
            <point xsi:type="esdl:Point" lat="52.171697" lon="4.491566"/>
            <point xsi:type="esdl:Point" lat="52.171721" lon="4.491564"/>
            <point xsi:type="esdl:Point" lat="52.171729" lon="4.491611"/>
            <point xsi:type="esdl:Point" lat="52.171736" lon="4.491664"/>
            <point xsi:type="esdl:Point" lat="52.171752" lon="4.491823"/>
            <point xsi:type="esdl:Point" lat="52.171763" lon="4.491978"/>
            <point xsi:type="esdl:Point" lat="52.171748" lon="4.492003"/>
            <point xsi:type="esdl:Point" lat="52.171751" lon="4.492026"/>
            <point xsi:type="esdl:Point" lat="52.171868" lon="4.491951"/>
            <point xsi:type="esdl:Point" lat="52.171875" lon="4.491899"/>
            <point xsi:type="esdl:Point" lat="52.171877" lon="4.491802"/>
            <point xsi:type="esdl:Point" lat="52.171865" lon="4.491703"/>
            <point xsi:type="esdl:Point" lat="52.17188" lon="4.491682"/>
            <point xsi:type="esdl:Point" lat="52.172" lon="4.491584"/>
            <point xsi:type="esdl:Point" lat="52.172036" lon="4.491548"/>
            <point xsi:type="esdl:Point" lat="52.172055" lon="4.491537"/>
            <point xsi:type="esdl:Point" lat="52.17211" lon="4.491546"/>
            <point xsi:type="esdl:Point" lat="52.172234" lon="4.491433"/>
            <point xsi:type="esdl:Point" lat="52.172224" lon="4.491314"/>
            <point xsi:type="esdl:Point" lat="52.172222" lon="4.491288"/>
            <point xsi:type="esdl:Point" lat="52.172226" lon="4.491254"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B2-K05-in" name="InPort" connectedTo="B2-S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B2-K05-uit" name="OutPort" connectedTo="B2-S05-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B2-K06" name="Ringkabel 6" capacity="6928203.230275509" length="1022.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.172226" lon="4.491254"/>
            <point xsi:type="esdl:Point" lat="52.172221" lon="4.491277"/>
            <point xsi:type="esdl:Point" lat="52.172224" lon="4.491314"/>
            <point xsi:type="esdl:Point" lat="52.172234" lon="4.491433"/>
            <point xsi:type="esdl:Point" lat="52.17211" lon="4.491546"/>
            <point xsi:type="esdl:Point" lat="52.172076" lon="4.49156"/>
            <point xsi:type="esdl:Point" lat="52.172043" lon="4.491542"/>
            <point xsi:type="esdl:Point" lat="52.172" lon="4.491584"/>
            <point xsi:type="esdl:Point" lat="52.17188" lon="4.491682"/>
            <point xsi:type="esdl:Point" lat="52.171865" lon="4.491703"/>
            <point xsi:type="esdl:Point" lat="52.171877" lon="4.491802"/>
            <point xsi:type="esdl:Point" lat="52.171873" lon="4.491859"/>
            <point xsi:type="esdl:Point" lat="52.171868" lon="4.491951"/>
            <point xsi:type="esdl:Point" lat="52.171751" lon="4.492026"/>
            <point xsi:type="esdl:Point" lat="52.171748" lon="4.492003"/>
            <point xsi:type="esdl:Point" lat="52.171763" lon="4.491978"/>
            <point xsi:type="esdl:Point" lat="52.171752" lon="4.491823"/>
            <point xsi:type="esdl:Point" lat="52.171736" lon="4.491664"/>
            <point xsi:type="esdl:Point" lat="52.171729" lon="4.491611"/>
            <point xsi:type="esdl:Point" lat="52.171721" lon="4.491564"/>
            <point xsi:type="esdl:Point" lat="52.171697" lon="4.491566"/>
            <point xsi:type="esdl:Point" lat="52.171657" lon="4.491458"/>
            <point xsi:type="esdl:Point" lat="52.171607" lon="4.491212"/>
            <point xsi:type="esdl:Point" lat="52.171466" lon="4.490605"/>
            <point xsi:type="esdl:Point" lat="52.171335" lon="4.490069"/>
            <point xsi:type="esdl:Point" lat="52.171252" lon="4.49005"/>
            <point xsi:type="esdl:Point" lat="52.171168" lon="4.490099"/>
            <point xsi:type="esdl:Point" lat="52.171129" lon="4.490123"/>
            <point xsi:type="esdl:Point" lat="52.171109" lon="4.490136"/>
            <point xsi:type="esdl:Point" lat="52.171098" lon="4.490142"/>
            <point xsi:type="esdl:Point" lat="52.171087" lon="4.490148"/>
            <point xsi:type="esdl:Point" lat="52.171077" lon="4.490155"/>
            <point xsi:type="esdl:Point" lat="52.170968" lon="4.490218"/>
            <point xsi:type="esdl:Point" lat="52.170824" lon="4.490308"/>
            <point xsi:type="esdl:Point" lat="52.17072" lon="4.490368"/>
            <point xsi:type="esdl:Point" lat="52.170694" lon="4.490381"/>
            <point xsi:type="esdl:Point" lat="52.170414" lon="4.49056"/>
            <point xsi:type="esdl:Point" lat="52.170177" lon="4.490712"/>
            <point xsi:type="esdl:Point" lat="52.170133" lon="4.490734"/>
            <point xsi:type="esdl:Point" lat="52.169745" lon="4.490969"/>
            <point xsi:type="esdl:Point" lat="52.169717" lon="4.490987"/>
            <point xsi:type="esdl:Point" lat="52.169418" lon="4.491163"/>
            <point xsi:type="esdl:Point" lat="52.16939" lon="4.491177"/>
            <point xsi:type="esdl:Point" lat="52.16931" lon="4.491226"/>
            <point xsi:type="esdl:Point" lat="52.169237" lon="4.491219"/>
            <point xsi:type="esdl:Point" lat="52.169188" lon="4.491212"/>
            <point xsi:type="esdl:Point" lat="52.168957" lon="4.491177"/>
            <point xsi:type="esdl:Point" lat="52.168893" lon="4.491082"/>
            <point xsi:type="esdl:Point" lat="52.168694" lon="4.490893"/>
            <point xsi:type="esdl:Point" lat="52.168526" lon="4.49078"/>
            <point xsi:type="esdl:Point" lat="52.168425" lon="4.490805"/>
            <point xsi:type="esdl:Point" lat="52.16842" lon="4.490718"/>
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
          <port xsi:type="esdl:InPort" id="B2-K06-in" name="InPort" connectedTo="B2-S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B2-K06-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
      </area>
      <area xsi:type="esdl:Area" id="BU05460800" name="Slaaghwijk" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="B3-S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17357896" lon="4.500331118"/>
          <port xsi:type="esdl:InPort" id="B3-S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K01-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S01-in B3-K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S01" name="Slaaghwijk S01" description="Liander: capaciteit 250, gemeten piek 60 kW; 85 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002826-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17357896" lon="4.500331118"/>
          <port xsi:type="esdl:InPort" id="B3-S01-in" name="InPort" connectedTo="B3-S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17357896" lon="4.500331118"/>
          <port xsi:type="esdl:InPort" id="B3-S01-LS-in" name="InPort" connectedTo="B3-S01-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S01-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S01-VRAAG" name="Bestaande vraag S01 (85 woningen)" power="60000.0">
          <geometry xsi:type="esdl:Point" lat="52.17345896" lon="4.500331118"/>
          <port xsi:type="esdl:InPort" id="B3-S01-VRAAG-in" name="InPort" connectedTo="B3-S01-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S01-VRAAG-p" multiplier="60000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S02-MS" name="S02 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17497979" lon="4.501569271"/>
          <port xsi:type="esdl:InPort" id="B3-S02-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K02-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S02-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S02-in B3-K03-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S02" name="Slaaghwijk S02" description="Liander: capaciteit 250, gemeten piek 162 kW; 125 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002763-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17497979" lon="4.501569271"/>
          <port xsi:type="esdl:InPort" id="B3-S02-in" name="InPort" connectedTo="B3-S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17497979" lon="4.501569271"/>
          <port xsi:type="esdl:InPort" id="B3-S02-LS-in" name="InPort" connectedTo="B3-S02-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S02-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S02-VRAAG" name="Bestaande vraag S02 (125 woningen)" power="162000.0">
          <geometry xsi:type="esdl:Point" lat="52.17485979" lon="4.501569271"/>
          <port xsi:type="esdl:InPort" id="B3-S02-VRAAG-in" name="InPort" connectedTo="B3-S02-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S02-VRAAG-p" multiplier="162000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S03-MS" name="S03 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17493523" lon="4.503803289"/>
          <port xsi:type="esdl:InPort" id="B3-S03-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K03-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S03-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S03-in B3-K04-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S03" name="Slaaghwijk S03" description="Liander: capaciteit 400, gemeten piek 158 kW; 183 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002759-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17493523" lon="4.503803289"/>
          <port xsi:type="esdl:InPort" id="B3-S03-in" name="InPort" connectedTo="B3-S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17493523" lon="4.503803289"/>
          <port xsi:type="esdl:InPort" id="B3-S03-LS-in" name="InPort" connectedTo="B3-S03-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S03-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S03-VRAAG" name="Bestaande vraag S03 (183 woningen)" power="158000.0">
          <geometry xsi:type="esdl:Point" lat="52.17481523" lon="4.503803289"/>
          <port xsi:type="esdl:InPort" id="B3-S03-VRAAG-in" name="InPort" connectedTo="B3-S03-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S03-VRAAG-p" multiplier="158000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S04-MS" name="S04 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17530072" lon="4.505302225"/>
          <port xsi:type="esdl:InPort" id="B3-S04-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K04-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S04-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S04-in B3-K05-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S04" name="Slaaghwijk S04" description="Liander: capaciteit 250, gemeten piek 150 kW; 144 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002756-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17530072" lon="4.505302225"/>
          <port xsi:type="esdl:InPort" id="B3-S04-in" name="InPort" connectedTo="B3-S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17530072" lon="4.505302225"/>
          <port xsi:type="esdl:InPort" id="B3-S04-LS-in" name="InPort" connectedTo="B3-S04-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S04-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S04-VRAAG" name="Bestaande vraag S04 (144 woningen)" power="150000.0">
          <geometry xsi:type="esdl:Point" lat="52.17518072" lon="4.505302225"/>
          <port xsi:type="esdl:InPort" id="B3-S04-VRAAG-in" name="InPort" connectedTo="B3-S04-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S04-VRAAG-p" multiplier="150000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S05-MS" name="S05 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17229588" lon="4.504880094"/>
          <port xsi:type="esdl:InPort" id="B3-S05-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K05-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S05-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S05-in B3-K06-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S05" name="Slaaghwijk S05" description="Liander: capaciteit 250, gemeten piek 127 kW; 78 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002855-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17229588" lon="4.504880094"/>
          <port xsi:type="esdl:InPort" id="B3-S05-in" name="InPort" connectedTo="B3-S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17229588" lon="4.504880094"/>
          <port xsi:type="esdl:InPort" id="B3-S05-LS-in" name="InPort" connectedTo="B3-S05-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S05-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S05-VRAAG" name="Bestaande vraag S05 (78 woningen)" power="127000.0">
          <geometry xsi:type="esdl:Point" lat="52.17217588" lon="4.504880094"/>
          <port xsi:type="esdl:InPort" id="B3-S05-VRAAG-in" name="InPort" connectedTo="B3-S05-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S05-VRAAG-p" multiplier="127000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S06-MS" name="S06 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17541384" lon="4.498679978"/>
          <port xsi:type="esdl:InPort" id="B3-S06-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K06-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S06-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S06-in B3-K07-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S06" name="Slaaghwijk S06" description="Liander: capaciteit 250, gemeten piek 131 kW; 1 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002764-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17541384" lon="4.498679978"/>
          <port xsi:type="esdl:InPort" id="B3-S06-in" name="InPort" connectedTo="B3-S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S06-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S06-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S06-LS" name="S06 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17541384" lon="4.498679978"/>
          <port xsi:type="esdl:InPort" id="B3-S06-LS-in" name="InPort" connectedTo="B3-S06-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S06-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S06-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S06-VRAAG" name="Bestaande vraag S06 (1 woningen)" power="131000.0">
          <geometry xsi:type="esdl:Point" lat="52.175293839999995" lon="4.498679978"/>
          <port xsi:type="esdl:InPort" id="B3-S06-VRAAG-in" name="InPort" connectedTo="B3-S06-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S06-VRAAG-p" multiplier="131000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S07-MS" name="S07 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17566554" lon="4.495792707"/>
          <port xsi:type="esdl:InPort" id="B3-S07-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K07-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S07-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S07-in B3-K08-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S07" name="Slaaghwijk S07" description="Liander: capaciteit 400, gemeten piek 346 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002765-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17566554" lon="4.495792707"/>
          <port xsi:type="esdl:InPort" id="B3-S07-in" name="InPort" connectedTo="B3-S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S07-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S07-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S07-LS" name="S07 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17566554" lon="4.495792707"/>
          <port xsi:type="esdl:InPort" id="B3-S07-LS-in" name="InPort" connectedTo="B3-S07-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S07-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S07-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S07-VRAAG" name="Bestaande vraag S07 (0 woningen)" power="346000.0">
          <geometry xsi:type="esdl:Point" lat="52.175545539999995" lon="4.495792707"/>
          <port xsi:type="esdl:InPort" id="B3-S07-VRAAG-in" name="InPort" connectedTo="B3-S07-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S07-VRAAG-p" multiplier="346000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S08-MS" name="S08 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17319883" lon="4.495733378"/>
          <port xsi:type="esdl:InPort" id="B3-S08-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K08-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S08-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S08-in B3-K09-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S08" name="Slaaghwijk S08" description="Liander: capaciteit 250, gemeten piek 45 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002828-EL-T02" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17319883" lon="4.495733378"/>
          <port xsi:type="esdl:InPort" id="B3-S08-in" name="InPort" connectedTo="B3-S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S08-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S08-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S08-LS" name="S08 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17319883" lon="4.495733378"/>
          <port xsi:type="esdl:InPort" id="B3-S08-LS-in" name="InPort" connectedTo="B3-S08-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S08-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S08-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S08-VRAAG" name="Bestaande vraag S08 (0 woningen)" power="45000.0">
          <geometry xsi:type="esdl:Point" lat="52.173078829999994" lon="4.495733378"/>
          <port xsi:type="esdl:InPort" id="B3-S08-VRAAG-in" name="InPort" connectedTo="B3-S08-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S08-VRAAG-p" multiplier="45000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S09-MS" name="S09 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.1741303" lon="4.497857566"/>
          <port xsi:type="esdl:InPort" id="B3-S09-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K09-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S09-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S09-in B3-K10-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S09" name="Slaaghwijk S09" description="Liander: capaciteit 400, gemeten piek 189 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002827-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.1741303" lon="4.497857566"/>
          <port xsi:type="esdl:InPort" id="B3-S09-in" name="InPort" connectedTo="B3-S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S09-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S09-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S09-LS" name="S09 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1741303" lon="4.497857566"/>
          <port xsi:type="esdl:InPort" id="B3-S09-LS-in" name="InPort" connectedTo="B3-S09-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S09-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S09-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S09-VRAAG" name="Bestaande vraag S09 (0 woningen)" power="189000.0">
          <geometry xsi:type="esdl:Point" lat="52.1740103" lon="4.497857566"/>
          <port xsi:type="esdl:InPort" id="B3-S09-VRAAG-in" name="InPort" connectedTo="B3-S09-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S09-VRAAG-p" multiplier="189000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S10-MS" name="S10 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17222201" lon="4.509580381"/>
          <port xsi:type="esdl:InPort" id="B3-S10-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K10-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S10-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S10-in B3-K11-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S10" name="Slaaghwijk S10" description="Liander: capaciteit 250, gemeten piek 95 kW; 73 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002850-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17222201" lon="4.509580381"/>
          <port xsi:type="esdl:InPort" id="B3-S10-in" name="InPort" connectedTo="B3-S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S10-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S10-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S10-LS" name="S10 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17222201" lon="4.509580381"/>
          <port xsi:type="esdl:InPort" id="B3-S10-LS-in" name="InPort" connectedTo="B3-S10-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S10-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S10-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S10-VRAAG" name="Bestaande vraag S10 (73 woningen)" power="95000.0">
          <geometry xsi:type="esdl:Point" lat="52.172102009999996" lon="4.509580381"/>
          <port xsi:type="esdl:InPort" id="B3-S10-VRAAG-in" name="InPort" connectedTo="B3-S10-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S10-VRAAG-p" multiplier="95000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S11-MS" name="S11 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17268394" lon="4.506516509"/>
          <port xsi:type="esdl:InPort" id="B3-S11-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K11-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S11-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S11-in B3-K12-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S11" name="Slaaghwijk S11" description="Liander: capaciteit 250, gemeten piek 104 kW; 133 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002854-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17268394" lon="4.506516509"/>
          <port xsi:type="esdl:InPort" id="B3-S11-in" name="InPort" connectedTo="B3-S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S11-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S11-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S11-LS" name="S11 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17268394" lon="4.506516509"/>
          <port xsi:type="esdl:InPort" id="B3-S11-LS-in" name="InPort" connectedTo="B3-S11-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S11-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S11-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S11-VRAAG" name="Bestaande vraag S11 (133 woningen)" power="104000.0">
          <geometry xsi:type="esdl:Point" lat="52.172563939999996" lon="4.506516509"/>
          <port xsi:type="esdl:InPort" id="B3-S11-VRAAG-in" name="InPort" connectedTo="B3-S11-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S11-VRAAG-p" multiplier="104000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S12-MS" name="S12 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17360413" lon="4.507201694"/>
          <port xsi:type="esdl:InPort" id="B3-S12-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K12-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S12-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S12-in B3-K13-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S12" name="Slaaghwijk S12" description="Liander: capaciteit 250, gemeten piek 70 kW; 35 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002853-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17360413" lon="4.507201694"/>
          <port xsi:type="esdl:InPort" id="B3-S12-in" name="InPort" connectedTo="B3-S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S12-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S12-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S12-LS" name="S12 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17360413" lon="4.507201694"/>
          <port xsi:type="esdl:InPort" id="B3-S12-LS-in" name="InPort" connectedTo="B3-S12-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S12-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S12-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S12-VRAAG" name="Bestaande vraag S12 (35 woningen)" power="70000.0">
          <geometry xsi:type="esdl:Point" lat="52.17348413" lon="4.507201694"/>
          <port xsi:type="esdl:InPort" id="B3-S12-VRAAG-in" name="InPort" connectedTo="B3-S12-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S12-VRAAG-p" multiplier="70000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S13-MS" name="S13 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17505393" lon="4.507592975"/>
          <port xsi:type="esdl:InPort" id="B3-S13-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K13-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S13-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S13-in B3-K14-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S13" name="Slaaghwijk S13" description="Liander: capaciteit 400, gemeten piek 157 kW; 185 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002752-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17505393" lon="4.507592975"/>
          <port xsi:type="esdl:InPort" id="B3-S13-in" name="InPort" connectedTo="B3-S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S13-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S13-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S13-LS" name="S13 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17505393" lon="4.507592975"/>
          <port xsi:type="esdl:InPort" id="B3-S13-LS-in" name="InPort" connectedTo="B3-S13-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S13-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S13-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S13-VRAAG" name="Bestaande vraag S13 (185 woningen)" power="157000.0">
          <geometry xsi:type="esdl:Point" lat="52.174933929999995" lon="4.507592975"/>
          <port xsi:type="esdl:InPort" id="B3-S13-VRAAG-in" name="InPort" connectedTo="B3-S13-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S13-VRAAG-p" multiplier="157000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S14-MS" name="S14 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17390936" lon="4.50951416"/>
          <port xsi:type="esdl:InPort" id="B3-S14-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K14-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S14-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S14-in B3-K15-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S14" name="Slaaghwijk S14" description="Liander: capaciteit 250, gemeten piek 143 kW; 112 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002852-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17390936" lon="4.50951416"/>
          <port xsi:type="esdl:InPort" id="B3-S14-in" name="InPort" connectedTo="B3-S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S14-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S14-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S14-LS" name="S14 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17390936" lon="4.50951416"/>
          <port xsi:type="esdl:InPort" id="B3-S14-LS-in" name="InPort" connectedTo="B3-S14-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S14-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S14-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S14-VRAAG" name="Bestaande vraag S14 (112 woningen)" power="143000.0">
          <geometry xsi:type="esdl:Point" lat="52.17378936" lon="4.50951416"/>
          <port xsi:type="esdl:InPort" id="B3-S14-VRAAG-in" name="InPort" connectedTo="B3-S14-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S14-VRAAG-p" multiplier="143000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S15-MS" name="S15 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17272553" lon="4.508934341"/>
          <port xsi:type="esdl:InPort" id="B3-S15-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K15-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S15-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S15-in B3-K16-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S15" name="Slaaghwijk S15" description="Liander: capaciteit 250, gemeten piek 108 kW; 96 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002851-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17272553" lon="4.508934341"/>
          <port xsi:type="esdl:InPort" id="B3-S15-in" name="InPort" connectedTo="B3-S15-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S15-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S15-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S15-LS" name="S15 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17272553" lon="4.508934341"/>
          <port xsi:type="esdl:InPort" id="B3-S15-LS-in" name="InPort" connectedTo="B3-S15-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S15-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S15-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S15-VRAAG" name="Bestaande vraag S15 (96 woningen)" power="108000.0">
          <geometry xsi:type="esdl:Point" lat="52.17260553" lon="4.508934341"/>
          <port xsi:type="esdl:InPort" id="B3-S15-VRAAG-in" name="InPort" connectedTo="B3-S15-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S15-VRAAG-p" multiplier="108000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S16-MS" name="S16 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17215566" lon="4.510632536"/>
          <port xsi:type="esdl:InPort" id="B3-S16-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K16-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S16-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S16-in B3-K17-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S16" name="Slaaghwijk S16" description="Liander: capaciteit 250, gemeten piek 151 kW; 114 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002864-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17215566" lon="4.510632536"/>
          <port xsi:type="esdl:InPort" id="B3-S16-in" name="InPort" connectedTo="B3-S16-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S16-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S16-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S16-LS" name="S16 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17215566" lon="4.510632536"/>
          <port xsi:type="esdl:InPort" id="B3-S16-LS-in" name="InPort" connectedTo="B3-S16-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S16-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S16-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S16-VRAAG" name="Bestaande vraag S16 (114 woningen)" power="151000.0">
          <geometry xsi:type="esdl:Point" lat="52.17203566" lon="4.510632536"/>
          <port xsi:type="esdl:InPort" id="B3-S16-VRAAG-in" name="InPort" connectedTo="B3-S16-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S16-VRAAG-p" multiplier="151000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S17-MS" name="S17 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17388014" lon="4.510569835"/>
          <port xsi:type="esdl:InPort" id="B3-S17-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B3-K17-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-S17-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S17-in B3-K18-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B3-S17" name="Slaaghwijk S17" description="Liander: capaciteit 250, gemeten piek 116 kW; 130 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002863-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17388014" lon="4.510569835"/>
          <port xsi:type="esdl:InPort" id="B3-S17-in" name="InPort" connectedTo="B3-S17-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S17-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S17-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B3-S17-LS" name="S17 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17388014" lon="4.510569835"/>
          <port xsi:type="esdl:InPort" id="B3-S17-LS-in" name="InPort" connectedTo="B3-S17-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-S17-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B3-S17-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B3-S17-VRAAG" name="Bestaande vraag S17 (130 woningen)" power="116000.0">
          <geometry xsi:type="esdl:Point" lat="52.17376014" lon="4.510569835"/>
          <port xsi:type="esdl:InPort" id="B3-S17-VRAAG-in" name="InPort" connectedTo="B3-S17-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B3-S17-VRAAG-p" multiplier="116000.0" reference="B3-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K01" name="Ringkabel 1" capacity="6928203.230275509" length="1817.0">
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
          <port xsi:type="esdl:InPort" id="B3-K01-in" name="InPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-uit"/>
          <port xsi:type="esdl:OutPort" id="B3-K01-uit" name="OutPort" connectedTo="B3-S01-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K02" name="Ringkabel 2" capacity="6928203.230275509" length="272.0">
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
          <port xsi:type="esdl:InPort" id="B3-K02-in" name="InPort" connectedTo="B3-S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K02-uit" name="OutPort" connectedTo="B3-S02-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K03" name="Ringkabel 3" capacity="6928203.230275509" length="204.0">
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
          <port xsi:type="esdl:InPort" id="B3-K03-in" name="InPort" connectedTo="B3-S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K03-uit" name="OutPort" connectedTo="B3-S03-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K04" name="Ringkabel 4" capacity="6928203.230275509" length="332.0">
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
          <port xsi:type="esdl:InPort" id="B3-K04-in" name="InPort" connectedTo="B3-S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K04-uit" name="OutPort" connectedTo="B3-S04-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K05" name="Ringkabel 5" capacity="6928203.230275509" length="1134.0">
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
          <port xsi:type="esdl:InPort" id="B3-K05-in" name="InPort" connectedTo="B3-S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K05-uit" name="OutPort" connectedTo="B3-S05-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K06" name="Ringkabel 6" capacity="6928203.230275509" length="1184.0">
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
          <port xsi:type="esdl:InPort" id="B3-K06-in" name="InPort" connectedTo="B3-S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K06-uit" name="OutPort" connectedTo="B3-S06-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K07" name="Ringkabel 7" capacity="6928203.230275509" length="585.0">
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
          <port xsi:type="esdl:InPort" id="B3-K07-in" name="InPort" connectedTo="B3-S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K07-uit" name="OutPort" connectedTo="B3-S07-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K08" name="Ringkabel 8" capacity="6928203.230275509" length="602.0">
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
          <port xsi:type="esdl:InPort" id="B3-K08-in" name="InPort" connectedTo="B3-S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K08-uit" name="OutPort" connectedTo="B3-S08-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K09" name="Ringkabel 9 (netopening)" capacity="6928203.230275509" length="429.0" state="DISABLED">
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
          <port xsi:type="esdl:InPort" id="B3-K09-in" name="InPort" connectedTo="B3-S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K09-uit" name="OutPort" connectedTo="B3-S09-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K10" name="Ringkabel 10" capacity="6928203.230275509" length="4580.0">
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
          <port xsi:type="esdl:InPort" id="B3-K10-in" name="InPort" connectedTo="B3-S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K10-uit" name="OutPort" connectedTo="B3-S10-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K11" name="Ringkabel 11" capacity="6928203.230275509" length="302.0">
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
          <port xsi:type="esdl:InPort" id="B3-K11-in" name="InPort" connectedTo="B3-S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K11-uit" name="OutPort" connectedTo="B3-S11-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K12" name="Ringkabel 12" capacity="6928203.230275509" length="638.0">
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
          <port xsi:type="esdl:InPort" id="B3-K12-in" name="InPort" connectedTo="B3-S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K12-uit" name="OutPort" connectedTo="B3-S12-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K13" name="Ringkabel 13" capacity="6928203.230275509" length="205.0">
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
          <port xsi:type="esdl:InPort" id="B3-K13-in" name="InPort" connectedTo="B3-S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K13-uit" name="OutPort" connectedTo="B3-S13-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K14" name="Ringkabel 14" capacity="6928203.230275509" length="292.0">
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
          <port xsi:type="esdl:InPort" id="B3-K14-in" name="InPort" connectedTo="B3-S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K14-uit" name="OutPort" connectedTo="B3-S14-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K15" name="Ringkabel 15" capacity="6928203.230275509" length="168.0">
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
          <port xsi:type="esdl:InPort" id="B3-K15-in" name="InPort" connectedTo="B3-S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K15-uit" name="OutPort" connectedTo="B3-S15-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K16" name="Ringkabel 16" capacity="6928203.230275509" length="188.0">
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
          <port xsi:type="esdl:InPort" id="B3-K16-in" name="InPort" connectedTo="B3-S15-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K16-uit" name="OutPort" connectedTo="B3-S16-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K17" name="Ringkabel 17" capacity="6928203.230275509" length="204.0">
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
          <port xsi:type="esdl:InPort" id="B3-K17-in" name="InPort" connectedTo="B3-S16-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K17-uit" name="OutPort" connectedTo="B3-S17-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B3-K18" name="Ringkabel 18" capacity="6928203.230275509" length="3506.0">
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
          <port xsi:type="esdl:InPort" id="B3-K18-in" name="InPort" connectedTo="B3-S17-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B3-K18-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
      </area>
      <area xsi:type="esdl:Area" id="BU05460101" name="Marewijk" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="B4-S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16088342" lon="4.493707063"/>
          <port xsi:type="esdl:InPort" id="B4-S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B4-K01-uit"/>
          <port xsi:type="esdl:OutPort" id="B4-S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S01-in B4-K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B4-S01" name="Marewijk S01" description="Liander: capaciteit 400, gemeten piek 147 kW; 268 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002881-EL-T02" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16088342" lon="4.493707063"/>
          <port xsi:type="esdl:InPort" id="B4-S01-in" name="InPort" connectedTo="B4-S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16088342" lon="4.493707063"/>
          <port xsi:type="esdl:InPort" id="B4-S01-LS-in" name="InPort" connectedTo="B4-S01-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S01-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B4-S01-VRAAG" name="Bestaande vraag S01 (268 woningen)" power="147000.0">
          <geometry xsi:type="esdl:Point" lat="52.160763419999995" lon="4.493707063"/>
          <port xsi:type="esdl:InPort" id="B4-S01-VRAAG-in" name="InPort" connectedTo="B4-S01-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B4-S01-VRAAG-p" multiplier="147000.0" reference="B4-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S02-MS" name="S02 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16088339" lon="4.493704141"/>
          <port xsi:type="esdl:InPort" id="B4-S02-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B4-K02-uit"/>
          <port xsi:type="esdl:OutPort" id="B4-S02-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S02-in B4-K03-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B4-S02" name="Marewijk S02" description="Liander: capaciteit 400, gemeten piek 145 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002881-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16088339" lon="4.493704141"/>
          <port xsi:type="esdl:InPort" id="B4-S02-in" name="InPort" connectedTo="B4-S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16088339" lon="4.493704141"/>
          <port xsi:type="esdl:InPort" id="B4-S02-LS-in" name="InPort" connectedTo="B4-S02-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S02-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B4-S02-VRAAG" name="Bestaande vraag S02 (0 woningen)" power="145000.0">
          <geometry xsi:type="esdl:Point" lat="52.16076339" lon="4.493704141"/>
          <port xsi:type="esdl:InPort" id="B4-S02-VRAAG-in" name="InPort" connectedTo="B4-S02-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B4-S02-VRAAG-p" multiplier="145000.0" reference="B4-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S03-MS" name="S03 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16122252" lon="4.496386996"/>
          <port xsi:type="esdl:InPort" id="B4-S03-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B4-K03-uit"/>
          <port xsi:type="esdl:OutPort" id="B4-S03-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S03-in B4-K04-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B4-S03" name="Marewijk S03" description="Liander: capaciteit 400, gemeten piek 146 kW; 208 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002839-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16122252" lon="4.496386996"/>
          <port xsi:type="esdl:InPort" id="B4-S03-in" name="InPort" connectedTo="B4-S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16122252" lon="4.496386996"/>
          <port xsi:type="esdl:InPort" id="B4-S03-LS-in" name="InPort" connectedTo="B4-S03-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S03-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B4-S03-VRAAG" name="Bestaande vraag S03 (208 woningen)" power="146000.0">
          <geometry xsi:type="esdl:Point" lat="52.16110252" lon="4.496386996"/>
          <port xsi:type="esdl:InPort" id="B4-S03-VRAAG-in" name="InPort" connectedTo="B4-S03-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B4-S03-VRAAG-p" multiplier="146000.0" reference="B4-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S04-MS" name="S04 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.15999994" lon="4.494174074"/>
          <port xsi:type="esdl:InPort" id="B4-S04-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B4-K04-uit"/>
          <port xsi:type="esdl:OutPort" id="B4-S04-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S04-in B4-K05-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B4-S04" name="Marewijk S04" description="Liander: capaciteit 400, gemeten piek 151 kW; 143 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002872-EL-T02" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.15999994" lon="4.494174074"/>
          <port xsi:type="esdl:InPort" id="B4-S04-in" name="InPort" connectedTo="B4-S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15999994" lon="4.494174074"/>
          <port xsi:type="esdl:InPort" id="B4-S04-LS-in" name="InPort" connectedTo="B4-S04-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S04-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B4-S04-VRAAG" name="Bestaande vraag S04 (143 woningen)" power="151000.0">
          <geometry xsi:type="esdl:Point" lat="52.159879939999996" lon="4.494174074"/>
          <port xsi:type="esdl:InPort" id="B4-S04-VRAAG-in" name="InPort" connectedTo="B4-S04-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B4-S04-VRAAG-p" multiplier="151000.0" reference="B4-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S05-MS" name="S05 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.15999988" lon="4.494165306"/>
          <port xsi:type="esdl:InPort" id="B4-S05-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B4-K05-uit"/>
          <port xsi:type="esdl:OutPort" id="B4-S05-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S05-in B4-K06-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B4-S05" name="Marewijk S05" description="Liander: capaciteit 250, gemeten piek 91 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002872-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.15999988" lon="4.494165306"/>
          <port xsi:type="esdl:InPort" id="B4-S05-in" name="InPort" connectedTo="B4-S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15999988" lon="4.494165306"/>
          <port xsi:type="esdl:InPort" id="B4-S05-LS-in" name="InPort" connectedTo="B4-S05-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S05-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B4-S05-VRAAG" name="Bestaande vraag S05 (0 woningen)" power="91000.0">
          <geometry xsi:type="esdl:Point" lat="52.15987988" lon="4.494165306"/>
          <port xsi:type="esdl:InPort" id="B4-S05-VRAAG-in" name="InPort" connectedTo="B4-S05-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B4-S05-VRAAG-p" multiplier="91000.0" reference="B4-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S06-MS" name="S06 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16112317" lon="4.492703234"/>
          <port xsi:type="esdl:InPort" id="B4-S06-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B4-K06-uit"/>
          <port xsi:type="esdl:OutPort" id="B4-S06-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S06-in B4-K07-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B4-S06" name="Marewijk S06" description="Liander: capaciteit 250, gemeten piek 77 kW; 134 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002882-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16112317" lon="4.492703234"/>
          <port xsi:type="esdl:InPort" id="B4-S06-in" name="InPort" connectedTo="B4-S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S06-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S06-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S06-LS" name="S06 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16112317" lon="4.492703234"/>
          <port xsi:type="esdl:InPort" id="B4-S06-LS-in" name="InPort" connectedTo="B4-S06-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S06-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S06-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B4-S06-VRAAG" name="Bestaande vraag S06 (134 woningen)" power="77000.0">
          <geometry xsi:type="esdl:Point" lat="52.16100317" lon="4.492703234"/>
          <port xsi:type="esdl:InPort" id="B4-S06-VRAAG-in" name="InPort" connectedTo="B4-S06-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B4-S06-VRAAG-p" multiplier="77000.0" reference="B4-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S07-MS" name="S07 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16117213" lon="4.491217964"/>
          <port xsi:type="esdl:InPort" id="B4-S07-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B4-K07-uit"/>
          <port xsi:type="esdl:OutPort" id="B4-S07-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S07-in B4-K08-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B4-S07" name="Marewijk S07" description="Liander: capaciteit 250, gemeten piek 74 kW; 156 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002877-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16117213" lon="4.491217964"/>
          <port xsi:type="esdl:InPort" id="B4-S07-in" name="InPort" connectedTo="B4-S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S07-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S07-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S07-LS" name="S07 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16117213" lon="4.491217964"/>
          <port xsi:type="esdl:InPort" id="B4-S07-LS-in" name="InPort" connectedTo="B4-S07-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S07-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S07-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B4-S07-VRAAG" name="Bestaande vraag S07 (156 woningen)" power="74000.0">
          <geometry xsi:type="esdl:Point" lat="52.161052129999995" lon="4.491217964"/>
          <port xsi:type="esdl:InPort" id="B4-S07-VRAAG-in" name="InPort" connectedTo="B4-S07-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B4-S07-VRAAG-p" multiplier="74000.0" reference="B4-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S08-MS" name="S08 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16089502" lon="4.490648697"/>
          <port xsi:type="esdl:InPort" id="B4-S08-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B4-K08-uit"/>
          <port xsi:type="esdl:OutPort" id="B4-S08-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S08-in B4-K09-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B4-S08" name="Marewijk S08" description="Liander: capaciteit 630, gemeten piek 222 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2007183-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16089502" lon="4.490648697"/>
          <port xsi:type="esdl:InPort" id="B4-S08-in" name="InPort" connectedTo="B4-S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S08-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S08-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S08-LS" name="S08 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16089502" lon="4.490648697"/>
          <port xsi:type="esdl:InPort" id="B4-S08-LS-in" name="InPort" connectedTo="B4-S08-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S08-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S08-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B4-S08-VRAAG" name="Bestaande vraag S08 (0 woningen)" power="222000.0">
          <geometry xsi:type="esdl:Point" lat="52.160775019999996" lon="4.490648697"/>
          <port xsi:type="esdl:InPort" id="B4-S08-VRAAG-in" name="InPort" connectedTo="B4-S08-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B4-S08-VRAAG-p" multiplier="222000.0" reference="B4-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S09-MS" name="S09 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16091031" lon="4.490275306"/>
          <port xsi:type="esdl:InPort" id="B4-S09-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B4-K09-uit"/>
          <port xsi:type="esdl:OutPort" id="B4-S09-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S09-in B4-K10-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B4-S09" name="Marewijk S09" description="Liander: capaciteit 250, gemeten piek 151 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002878-EL-T02" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16091031" lon="4.490275306"/>
          <port xsi:type="esdl:InPort" id="B4-S09-in" name="InPort" connectedTo="B4-S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S09-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S09-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S09-LS" name="S09 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16091031" lon="4.490275306"/>
          <port xsi:type="esdl:InPort" id="B4-S09-LS-in" name="InPort" connectedTo="B4-S09-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S09-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S09-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B4-S09-VRAAG" name="Bestaande vraag S09 (0 woningen)" power="151000.0">
          <geometry xsi:type="esdl:Point" lat="52.160790309999996" lon="4.490275306"/>
          <port xsi:type="esdl:InPort" id="B4-S09-VRAAG-in" name="InPort" connectedTo="B4-S09-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B4-S09-VRAAG-p" multiplier="151000.0" reference="B4-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S10-MS" name="S10 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16091024" lon="4.490266538"/>
          <port xsi:type="esdl:InPort" id="B4-S10-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B4-K10-uit"/>
          <port xsi:type="esdl:OutPort" id="B4-S10-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S10-in B4-K11-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B4-S10" name="Marewijk S10" description="Liander: capaciteit 250, gemeten piek 165 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002878-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16091024" lon="4.490266538"/>
          <port xsi:type="esdl:InPort" id="B4-S10-in" name="InPort" connectedTo="B4-S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S10-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S10-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S10-LS" name="S10 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16091024" lon="4.490266538"/>
          <port xsi:type="esdl:InPort" id="B4-S10-LS-in" name="InPort" connectedTo="B4-S10-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S10-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S10-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B4-S10-VRAAG" name="Bestaande vraag S10 (0 woningen)" power="165000.0">
          <geometry xsi:type="esdl:Point" lat="52.16079024" lon="4.490266538"/>
          <port xsi:type="esdl:InPort" id="B4-S10-VRAAG-in" name="InPort" connectedTo="B4-S10-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B4-S10-VRAAG-p" multiplier="165000.0" reference="B4-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S11-MS" name="S11 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16065046" lon="4.492178292"/>
          <port xsi:type="esdl:InPort" id="B4-S11-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B4-K11-uit"/>
          <port xsi:type="esdl:OutPort" id="B4-S11-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S11-in B4-K12-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B4-S11" name="Marewijk S11" description="Liander: capaciteit 400, gemeten piek 115 kW; 18 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002873-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16065046" lon="4.492178292"/>
          <port xsi:type="esdl:InPort" id="B4-S11-in" name="InPort" connectedTo="B4-S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S11-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S11-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S11-LS" name="S11 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16065046" lon="4.492178292"/>
          <port xsi:type="esdl:InPort" id="B4-S11-LS-in" name="InPort" connectedTo="B4-S11-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S11-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S11-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B4-S11-VRAAG" name="Bestaande vraag S11 (18 woningen)" power="115000.0">
          <geometry xsi:type="esdl:Point" lat="52.16053046" lon="4.492178292"/>
          <port xsi:type="esdl:InPort" id="B4-S11-VRAAG-in" name="InPort" connectedTo="B4-S11-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B4-S11-VRAAG-p" multiplier="115000.0" reference="B4-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S12-MS" name="S12 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.15986619" lon="4.492208402"/>
          <port xsi:type="esdl:InPort" id="B4-S12-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B4-K12-uit"/>
          <port xsi:type="esdl:OutPort" id="B4-S12-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S12-in B4-K13-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B4-S12" name="Marewijk S12" description="Liander: capaciteit 400, gemeten piek 204 kW; 41 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002875-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.15986619" lon="4.492208402"/>
          <port xsi:type="esdl:InPort" id="B4-S12-in" name="InPort" connectedTo="B4-S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S12-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S12-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S12-LS" name="S12 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15986619" lon="4.492208402"/>
          <port xsi:type="esdl:InPort" id="B4-S12-LS-in" name="InPort" connectedTo="B4-S12-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S12-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S12-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B4-S12-VRAAG" name="Bestaande vraag S12 (41 woningen)" power="204000.0">
          <geometry xsi:type="esdl:Point" lat="52.15974619" lon="4.492208402"/>
          <port xsi:type="esdl:InPort" id="B4-S12-VRAAG-in" name="InPort" connectedTo="B4-S12-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B4-S12-VRAAG-p" multiplier="204000.0" reference="B4-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S13-MS" name="S13 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.15998727" lon="4.492197"/>
          <port xsi:type="esdl:InPort" id="B4-S13-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B4-K13-uit"/>
          <port xsi:type="esdl:OutPort" id="B4-S13-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S13-in B4-K14-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B4-S13" name="Marewijk S13" description="Liander: capaciteit 400, gemeten piek 206 kW; 15 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002874-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.15998727" lon="4.492197"/>
          <port xsi:type="esdl:InPort" id="B4-S13-in" name="InPort" connectedTo="B4-S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S13-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S13-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S13-LS" name="S13 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15998727" lon="4.492197"/>
          <port xsi:type="esdl:InPort" id="B4-S13-LS-in" name="InPort" connectedTo="B4-S13-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S13-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S13-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B4-S13-VRAAG" name="Bestaande vraag S13 (15 woningen)" power="206000.0">
          <geometry xsi:type="esdl:Point" lat="52.15986727" lon="4.492197"/>
          <port xsi:type="esdl:InPort" id="B4-S13-VRAAG-in" name="InPort" connectedTo="B4-S13-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B4-S13-VRAAG-p" multiplier="206000.0" reference="B4-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S14-MS" name="S14 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16065053" lon="4.492187059"/>
          <port xsi:type="esdl:InPort" id="B4-S14-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B4-K14-uit"/>
          <port xsi:type="esdl:OutPort" id="B4-S14-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S14-in B4-K15-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B4-S14" name="Marewijk S14" description="Liander: capaciteit 400, gemeten piek 117 kW; 41 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002873-EL-T02" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16065053" lon="4.492187059"/>
          <port xsi:type="esdl:InPort" id="B4-S14-in" name="InPort" connectedTo="B4-S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S14-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S14-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B4-S14-LS" name="S14 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16065053" lon="4.492187059"/>
          <port xsi:type="esdl:InPort" id="B4-S14-LS-in" name="InPort" connectedTo="B4-S14-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-S14-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B4-S14-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B4-S14-VRAAG" name="Bestaande vraag S14 (41 woningen)" power="117000.0">
          <geometry xsi:type="esdl:Point" lat="52.160530529999996" lon="4.492187059"/>
          <port xsi:type="esdl:InPort" id="B4-S14-VRAAG-in" name="InPort" connectedTo="B4-S14-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B4-S14-VRAAG-p" multiplier="117000.0" reference="B4-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B4-K01" name="Ringkabel 1" capacity="6928203.230275509" length="1476.0">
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
          <port xsi:type="esdl:InPort" id="B4-K01-in" name="InPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-uit"/>
          <port xsi:type="esdl:OutPort" id="B4-K01-uit" name="OutPort" connectedTo="B4-S01-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B4-K02" name="Ringkabel 2" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.160883" lon="4.493707"/>
            <point xsi:type="esdl:Point" lat="52.160884" lon="4.493738"/>
            <point xsi:type="esdl:Point" lat="52.160883" lon="4.493704"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B4-K02-in" name="InPort" connectedTo="B4-S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-K02-uit" name="OutPort" connectedTo="B4-S02-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B4-K03" name="Ringkabel 3" capacity="6928203.230275509" length="212.0">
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
          <port xsi:type="esdl:InPort" id="B4-K03-in" name="InPort" connectedTo="B4-S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-K03-uit" name="OutPort" connectedTo="B4-S03-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B4-K04" name="Ringkabel 4" capacity="6928203.230275509" length="430.0">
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
          <port xsi:type="esdl:InPort" id="B4-K04-in" name="InPort" connectedTo="B4-S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-K04-uit" name="OutPort" connectedTo="B4-S04-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B4-K05" name="Ringkabel 5" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.16" lon="4.494174"/>
            <point xsi:type="esdl:Point" lat="52.159994" lon="4.494196"/>
            <point xsi:type="esdl:Point" lat="52.16" lon="4.494165"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B4-K05-in" name="InPort" connectedTo="B4-S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-K05-uit" name="OutPort" connectedTo="B4-S05-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B4-K06" name="Ringkabel 6 (netopening)" capacity="6928203.230275509" length="589.0" state="DISABLED">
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
          <port xsi:type="esdl:InPort" id="B4-K06-in" name="InPort" connectedTo="B4-S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-K06-uit" name="OutPort" connectedTo="B4-S06-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B4-K07" name="Ringkabel 7" capacity="6928203.230275509" length="739.0">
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
          <port xsi:type="esdl:InPort" id="B4-K07-in" name="InPort" connectedTo="B4-S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-K07-uit" name="OutPort" connectedTo="B4-S07-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B4-K08" name="Ringkabel 8" capacity="6928203.230275509" length="103.0">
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
          <port xsi:type="esdl:InPort" id="B4-K08-in" name="InPort" connectedTo="B4-S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-K08-uit" name="OutPort" connectedTo="B4-S08-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B4-K09" name="Ringkabel 9" capacity="6928203.230275509" length="93.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.160895" lon="4.490649"/>
            <point xsi:type="esdl:Point" lat="52.160972" lon="4.490669"/>
            <point xsi:type="esdl:Point" lat="52.161009" lon="4.490624"/>
            <point xsi:type="esdl:Point" lat="52.160943" lon="4.490315"/>
            <point xsi:type="esdl:Point" lat="52.160911" lon="4.490315"/>
            <point xsi:type="esdl:Point" lat="52.1609" lon="4.490292"/>
            <point xsi:type="esdl:Point" lat="52.16091" lon="4.490275"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B4-K09-in" name="InPort" connectedTo="B4-S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-K09-uit" name="OutPort" connectedTo="B4-S09-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B4-K10" name="Ringkabel 10" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.16091" lon="4.490275"/>
            <point xsi:type="esdl:Point" lat="52.1609" lon="4.490292"/>
            <point xsi:type="esdl:Point" lat="52.16091" lon="4.490267"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B4-K10-in" name="InPort" connectedTo="B4-S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-K10-uit" name="OutPort" connectedTo="B4-S10-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B4-K11" name="Ringkabel 11" capacity="6928203.230275509" length="304.0">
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
          <port xsi:type="esdl:InPort" id="B4-K11-in" name="InPort" connectedTo="B4-S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-K11-uit" name="OutPort" connectedTo="B4-S11-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B4-K12" name="Ringkabel 12" capacity="6928203.230275509" length="169.0">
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
          <port xsi:type="esdl:InPort" id="B4-K12-in" name="InPort" connectedTo="B4-S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-K12-uit" name="OutPort" connectedTo="B4-S12-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B4-K13" name="Ringkabel 13" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.159866" lon="4.492208"/>
            <point xsi:type="esdl:Point" lat="52.159874" lon="4.492188"/>
            <point xsi:type="esdl:Point" lat="52.159873" lon="4.492173"/>
            <point xsi:type="esdl:Point" lat="52.159886" lon="4.492171"/>
            <point xsi:type="esdl:Point" lat="52.159975" lon="4.492159"/>
            <point xsi:type="esdl:Point" lat="52.159987" lon="4.492197"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B4-K13-in" name="InPort" connectedTo="B4-S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-K13-uit" name="OutPort" connectedTo="B4-S13-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B4-K14" name="Ringkabel 14" capacity="6928203.230275509" length="152.0">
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
          <port xsi:type="esdl:InPort" id="B4-K14-in" name="InPort" connectedTo="B4-S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-K14-uit" name="OutPort" connectedTo="B4-S14-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B4-K15" name="Ringkabel 15" capacity="6928203.230275509" length="1718.0">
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
          <port xsi:type="esdl:InPort" id="B4-K15-in" name="InPort" connectedTo="B4-S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B4-K15-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
      </area>
      <area xsi:type="esdl:Area" id="BU05460100" name="De Camp" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="B5-S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16107225" lon="4.485633581"/>
          <port xsi:type="esdl:InPort" id="B5-S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B5-K01-uit"/>
          <port xsi:type="esdl:OutPort" id="B5-S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S01-in B5-K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B5-S01" name="De Camp S01" description="Liander: capaciteit 250, gemeten piek 122 kW; 73 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002904-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16107225" lon="4.485633581"/>
          <port xsi:type="esdl:InPort" id="B5-S01-in" name="InPort" connectedTo="B5-S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16107225" lon="4.485633581"/>
          <port xsi:type="esdl:InPort" id="B5-S01-LS-in" name="InPort" connectedTo="B5-S01-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S01-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B5-S01-VRAAG" name="Bestaande vraag S01 (73 woningen)" power="122000.0">
          <geometry xsi:type="esdl:Point" lat="52.160952249999994" lon="4.485633581"/>
          <port xsi:type="esdl:InPort" id="B5-S01-VRAAG-in" name="InPort" connectedTo="B5-S01-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B5-S01-VRAAG-p" multiplier="122000.0" reference="B5-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S02-MS" name="S02 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16203846" lon="4.485647164"/>
          <port xsi:type="esdl:InPort" id="B5-S02-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B5-K02-uit"/>
          <port xsi:type="esdl:OutPort" id="B5-S02-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S02-in B5-K03-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B5-S02" name="De Camp S02" description="Liander: capaciteit 400, gemeten piek 240 kW; 123 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002906-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16203846" lon="4.485647164"/>
          <port xsi:type="esdl:InPort" id="B5-S02-in" name="InPort" connectedTo="B5-S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16203846" lon="4.485647164"/>
          <port xsi:type="esdl:InPort" id="B5-S02-LS-in" name="InPort" connectedTo="B5-S02-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S02-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B5-S02-VRAAG" name="Bestaande vraag S02 (123 woningen)" power="240000.0">
          <geometry xsi:type="esdl:Point" lat="52.161918459999995" lon="4.485647164"/>
          <port xsi:type="esdl:InPort" id="B5-S02-VRAAG-in" name="InPort" connectedTo="B5-S02-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B5-S02-VRAAG-p" multiplier="240000.0" reference="B5-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S03-MS" name="S03 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16201483" lon="4.487392936"/>
          <port xsi:type="esdl:InPort" id="B5-S03-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B5-K03-uit"/>
          <port xsi:type="esdl:OutPort" id="B5-S03-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S03-in B5-K04-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B5-S03" name="De Camp S03" description="Liander: capaciteit 630, gemeten piek 182 kW; 38 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002905-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16201483" lon="4.487392936"/>
          <port xsi:type="esdl:InPort" id="B5-S03-in" name="InPort" connectedTo="B5-S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16201483" lon="4.487392936"/>
          <port xsi:type="esdl:InPort" id="B5-S03-LS-in" name="InPort" connectedTo="B5-S03-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S03-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B5-S03-VRAAG" name="Bestaande vraag S03 (38 woningen)" power="182000.0">
          <geometry xsi:type="esdl:Point" lat="52.161894829999994" lon="4.487392936"/>
          <port xsi:type="esdl:InPort" id="B5-S03-VRAAG-in" name="InPort" connectedTo="B5-S03-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B5-S03-VRAAG-p" multiplier="182000.0" reference="B5-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S04-MS" name="S04 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16160384" lon="4.487634456"/>
          <port xsi:type="esdl:InPort" id="B5-S04-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B5-K04-uit"/>
          <port xsi:type="esdl:OutPort" id="B5-S04-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S04-in B5-K05-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B5-S04" name="De Camp S04" description="Liander: capaciteit 400, gemeten piek 223 kW; 106 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002903-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16160384" lon="4.487634456"/>
          <port xsi:type="esdl:InPort" id="B5-S04-in" name="InPort" connectedTo="B5-S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16160384" lon="4.487634456"/>
          <port xsi:type="esdl:InPort" id="B5-S04-LS-in" name="InPort" connectedTo="B5-S04-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S04-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B5-S04-VRAAG" name="Bestaande vraag S04 (106 woningen)" power="223000.0">
          <geometry xsi:type="esdl:Point" lat="52.161483839999995" lon="4.487634456"/>
          <port xsi:type="esdl:InPort" id="B5-S04-VRAAG-in" name="InPort" connectedTo="B5-S04-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B5-S04-VRAAG-p" multiplier="223000.0" reference="B5-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S05-MS" name="S05 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16217192" lon="4.489515658"/>
          <port xsi:type="esdl:InPort" id="B5-S05-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B5-K05-uit"/>
          <port xsi:type="esdl:OutPort" id="B5-S05-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S05-in B5-K06-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B5-S05" name="De Camp S05" description="Liander: capaciteit 400, gemeten piek 75 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002885-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16217192" lon="4.489515658"/>
          <port xsi:type="esdl:InPort" id="B5-S05-in" name="InPort" connectedTo="B5-S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16217192" lon="4.489515658"/>
          <port xsi:type="esdl:InPort" id="B5-S05-LS-in" name="InPort" connectedTo="B5-S05-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S05-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B5-S05-VRAAG" name="Bestaande vraag S05 (0 woningen)" power="75000.0">
          <geometry xsi:type="esdl:Point" lat="52.162051919999996" lon="4.489515658"/>
          <port xsi:type="esdl:InPort" id="B5-S05-VRAAG-in" name="InPort" connectedTo="B5-S05-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B5-S05-VRAAG-p" multiplier="75000.0" reference="B5-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S06-MS" name="S06 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16217199" lon="4.489524426"/>
          <port xsi:type="esdl:InPort" id="B5-S06-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B5-K06-uit"/>
          <port xsi:type="esdl:OutPort" id="B5-S06-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S06-in B5-K07-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B5-S06" name="De Camp S06" description="Liander: capaciteit 250, gemeten piek 94 kW; 53 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002885-EL-T02" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16217199" lon="4.489524426"/>
          <port xsi:type="esdl:InPort" id="B5-S06-in" name="InPort" connectedTo="B5-S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S06-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S06-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S06-LS" name="S06 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16217199" lon="4.489524426"/>
          <port xsi:type="esdl:InPort" id="B5-S06-LS-in" name="InPort" connectedTo="B5-S06-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S06-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S06-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B5-S06-VRAAG" name="Bestaande vraag S06 (53 woningen)" power="94000.0">
          <geometry xsi:type="esdl:Point" lat="52.162051989999995" lon="4.489524426"/>
          <port xsi:type="esdl:InPort" id="B5-S06-VRAAG-in" name="InPort" connectedTo="B5-S06-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B5-S06-VRAAG-p" multiplier="94000.0" reference="B5-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S07-MS" name="S07 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16107088" lon="4.488750807"/>
          <port xsi:type="esdl:InPort" id="B5-S07-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B5-K07-uit"/>
          <port xsi:type="esdl:OutPort" id="B5-S07-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S07-in B5-K08-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B5-S07" name="De Camp S07" description="Liander: capaciteit 400, gemeten piek 175 kW; 94 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9016277-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16107088" lon="4.488750807"/>
          <port xsi:type="esdl:InPort" id="B5-S07-in" name="InPort" connectedTo="B5-S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S07-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S07-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S07-LS" name="S07 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16107088" lon="4.488750807"/>
          <port xsi:type="esdl:InPort" id="B5-S07-LS-in" name="InPort" connectedTo="B5-S07-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S07-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S07-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B5-S07-VRAAG" name="Bestaande vraag S07 (94 woningen)" power="175000.0">
          <geometry xsi:type="esdl:Point" lat="52.160950879999994" lon="4.488750807"/>
          <port xsi:type="esdl:InPort" id="B5-S07-VRAAG-in" name="InPort" connectedTo="B5-S07-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B5-S07-VRAAG-p" multiplier="175000.0" reference="B5-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S08-MS" name="S08 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16261485" lon="4.490957643"/>
          <port xsi:type="esdl:InPort" id="B5-S08-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B5-K08-uit"/>
          <port xsi:type="esdl:OutPort" id="B5-S08-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S08-in B5-K09-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B5-S08" name="De Camp S08" description="Liander: capaciteit 400, gemeten piek 243 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002884-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16261485" lon="4.490957643"/>
          <port xsi:type="esdl:InPort" id="B5-S08-in" name="InPort" connectedTo="B5-S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S08-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S08-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S08-LS" name="S08 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16261485" lon="4.490957643"/>
          <port xsi:type="esdl:InPort" id="B5-S08-LS-in" name="InPort" connectedTo="B5-S08-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S08-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S08-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B5-S08-VRAAG" name="Bestaande vraag S08 (0 woningen)" power="243000.0">
          <geometry xsi:type="esdl:Point" lat="52.162494849999995" lon="4.490957643"/>
          <port xsi:type="esdl:InPort" id="B5-S08-VRAAG-in" name="InPort" connectedTo="B5-S08-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B5-S08-VRAAG-p" multiplier="243000.0" reference="B5-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S09-MS" name="S09 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.1594376" lon="4.485418329"/>
          <port xsi:type="esdl:InPort" id="B5-S09-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B5-K09-uit"/>
          <port xsi:type="esdl:OutPort" id="B5-S09-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S09-in B5-K10-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B5-S09" name="De Camp S09" description="Liander: capaciteit 400, gemeten piek 193 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002898-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.1594376" lon="4.485418329"/>
          <port xsi:type="esdl:InPort" id="B5-S09-in" name="InPort" connectedTo="B5-S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S09-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S09-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S09-LS" name="S09 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1594376" lon="4.485418329"/>
          <port xsi:type="esdl:InPort" id="B5-S09-LS-in" name="InPort" connectedTo="B5-S09-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S09-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S09-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B5-S09-VRAAG" name="Bestaande vraag S09 (0 woningen)" power="193000.0">
          <geometry xsi:type="esdl:Point" lat="52.159317599999994" lon="4.485418329"/>
          <port xsi:type="esdl:InPort" id="B5-S09-VRAAG-in" name="InPort" connectedTo="B5-S09-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B5-S09-VRAAG-p" multiplier="193000.0" reference="B5-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S10-MS" name="S10 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.15837361" lon="4.483928902"/>
          <port xsi:type="esdl:InPort" id="B5-S10-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B5-K10-uit"/>
          <port xsi:type="esdl:OutPort" id="B5-S10-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S10-in B5-K11-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B5-S10" name="De Camp S10" description="Liander: capaciteit 250, gemeten piek 108 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002959-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.15837361" lon="4.483928902"/>
          <port xsi:type="esdl:InPort" id="B5-S10-in" name="InPort" connectedTo="B5-S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S10-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S10-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S10-LS" name="S10 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15837361" lon="4.483928902"/>
          <port xsi:type="esdl:InPort" id="B5-S10-LS-in" name="InPort" connectedTo="B5-S10-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S10-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S10-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B5-S10-VRAAG" name="Bestaande vraag S10 (0 woningen)" power="108000.0">
          <geometry xsi:type="esdl:Point" lat="52.158253609999996" lon="4.483928902"/>
          <port xsi:type="esdl:InPort" id="B5-S10-VRAAG-in" name="InPort" connectedTo="B5-S10-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B5-S10-VRAAG-p" multiplier="108000.0" reference="B5-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S11-MS" name="S11 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16052726" lon="4.485864592"/>
          <port xsi:type="esdl:InPort" id="B5-S11-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B5-K11-uit"/>
          <port xsi:type="esdl:OutPort" id="B5-S11-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S11-in B5-K12-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B5-S11" name="De Camp S11" description="Liander: capaciteit 250, gemeten piek 112 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002901-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16052726" lon="4.485864592"/>
          <port xsi:type="esdl:InPort" id="B5-S11-in" name="InPort" connectedTo="B5-S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S11-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S11-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S11-LS" name="S11 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16052726" lon="4.485864592"/>
          <port xsi:type="esdl:InPort" id="B5-S11-LS-in" name="InPort" connectedTo="B5-S11-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S11-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S11-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B5-S11-VRAAG" name="Bestaande vraag S11 (0 woningen)" power="112000.0">
          <geometry xsi:type="esdl:Point" lat="52.16040726" lon="4.485864592"/>
          <port xsi:type="esdl:InPort" id="B5-S11-VRAAG-in" name="InPort" connectedTo="B5-S11-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B5-S11-VRAAG-p" multiplier="112000.0" reference="B5-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S12-MS" name="S12 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16013172" lon="4.488114389"/>
          <port xsi:type="esdl:InPort" id="B5-S12-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B5-K12-uit"/>
          <port xsi:type="esdl:OutPort" id="B5-S12-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S12-in B5-K13-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B5-S12" name="De Camp S12" description="Liander: capaciteit 400, gemeten piek 122 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9008416-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16013172" lon="4.488114389"/>
          <port xsi:type="esdl:InPort" id="B5-S12-in" name="InPort" connectedTo="B5-S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S12-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S12-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B5-S12-LS" name="S12 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16013172" lon="4.488114389"/>
          <port xsi:type="esdl:InPort" id="B5-S12-LS-in" name="InPort" connectedTo="B5-S12-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-S12-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B5-S12-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B5-S12-VRAAG" name="Bestaande vraag S12 (0 woningen)" power="122000.0">
          <geometry xsi:type="esdl:Point" lat="52.16001172" lon="4.488114389"/>
          <port xsi:type="esdl:InPort" id="B5-S12-VRAAG-in" name="InPort" connectedTo="B5-S12-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B5-S12-VRAAG-p" multiplier="122000.0" reference="B5-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B5-K01" name="Ringkabel 1" capacity="6928203.230275509" length="2056.0">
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
          <port xsi:type="esdl:InPort" id="B5-K01-in" name="InPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-uit"/>
          <port xsi:type="esdl:OutPort" id="B5-K01-uit" name="OutPort" connectedTo="B5-S01-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B5-K02" name="Ringkabel 2" capacity="6928203.230275509" length="137.0">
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
          <port xsi:type="esdl:InPort" id="B5-K02-in" name="InPort" connectedTo="B5-S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-K02-uit" name="OutPort" connectedTo="B5-S02-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B5-K03" name="Ringkabel 3" capacity="6928203.230275509" length="141.0">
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
          <port xsi:type="esdl:InPort" id="B5-K03-in" name="InPort" connectedTo="B5-S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-K03-uit" name="OutPort" connectedTo="B5-S03-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B5-K04" name="Ringkabel 4" capacity="6928203.230275509" length="134.0">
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
          <port xsi:type="esdl:InPort" id="B5-K04-in" name="InPort" connectedTo="B5-S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-K04-uit" name="OutPort" connectedTo="B5-S04-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B5-K05" name="Ringkabel 5" capacity="6928203.230275509" length="241.0">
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
          <port xsi:type="esdl:InPort" id="B5-K05-in" name="InPort" connectedTo="B5-S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-K05-uit" name="OutPort" connectedTo="B5-S05-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B5-K06" name="Ringkabel 6" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.162172" lon="4.489516"/>
            <point xsi:type="esdl:Point" lat="52.162154" lon="4.489539"/>
            <point xsi:type="esdl:Point" lat="52.162172" lon="4.489524"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B5-K06-in" name="InPort" connectedTo="B5-S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-K06-uit" name="OutPort" connectedTo="B5-S06-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B5-K07" name="Ringkabel 7" capacity="6928203.230275509" length="195.0">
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
          <port xsi:type="esdl:InPort" id="B5-K07-in" name="InPort" connectedTo="B5-S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-K07-uit" name="OutPort" connectedTo="B5-S07-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B5-K08" name="Ringkabel 8" capacity="6928203.230275509" length="620.0">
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
          <port xsi:type="esdl:InPort" id="B5-K08-in" name="InPort" connectedTo="B5-S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-K08-uit" name="OutPort" connectedTo="B5-S08-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B5-K09" name="Ringkabel 9 (netopening)" capacity="6928203.230275509" length="1219.0" state="DISABLED">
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
          <port xsi:type="esdl:InPort" id="B5-K09-in" name="InPort" connectedTo="B5-S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-K09-uit" name="OutPort" connectedTo="B5-S09-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B5-K10" name="Ringkabel 10" capacity="6928203.230275509" length="425.0">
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
          <port xsi:type="esdl:InPort" id="B5-K10-in" name="InPort" connectedTo="B5-S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-K10-uit" name="OutPort" connectedTo="B5-S10-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B5-K11" name="Ringkabel 11" capacity="6928203.230275509" length="1196.0">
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
          <port xsi:type="esdl:InPort" id="B5-K11-in" name="InPort" connectedTo="B5-S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-K11-uit" name="OutPort" connectedTo="B5-S11-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B5-K12" name="Ringkabel 12" capacity="6928203.230275509" length="176.0">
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
          <port xsi:type="esdl:InPort" id="B5-K12-in" name="InPort" connectedTo="B5-S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-K12-uit" name="OutPort" connectedTo="B5-S12-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B5-K13" name="Ringkabel 13" capacity="6928203.230275509" length="2337.0">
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
          <port xsi:type="esdl:InPort" id="B5-K13-in" name="InPort" connectedTo="B5-S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B5-K13-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
      </area>
      <area xsi:type="esdl:Area" id="BU05460200" name="Stationskwartier" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="B6-S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16745157" lon="4.491190635"/>
          <port xsi:type="esdl:InPort" id="B6-S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K01-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S01-in B6-K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S01" name="Stationskwartier S01" description="Liander: capaciteit 250, gemeten piek 122 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9006866-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16745157" lon="4.491190635"/>
          <port xsi:type="esdl:InPort" id="B6-S01-in" name="InPort" connectedTo="B6-S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16745157" lon="4.491190635"/>
          <port xsi:type="esdl:InPort" id="B6-S01-LS-in" name="InPort" connectedTo="B6-S01-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S01-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S01-VRAAG" name="Bestaande vraag S01 (0 woningen)" power="122000.0">
          <geometry xsi:type="esdl:Point" lat="52.167331569999995" lon="4.491190635"/>
          <port xsi:type="esdl:InPort" id="B6-S01-VRAAG-in" name="InPort" connectedTo="B6-S01-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S01-VRAAG-p" multiplier="122000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S02-MS" name="S02 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16401357" lon="4.482276328"/>
          <port xsi:type="esdl:InPort" id="B6-S02-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K02-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S02-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S02-in B6-K03-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S02" name="Stationskwartier S02" description="Liander: capaciteit 400, gemeten piek 291 kW; 86 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002917-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16401357" lon="4.482276328"/>
          <port xsi:type="esdl:InPort" id="B6-S02-in" name="InPort" connectedTo="B6-S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16401357" lon="4.482276328"/>
          <port xsi:type="esdl:InPort" id="B6-S02-LS-in" name="InPort" connectedTo="B6-S02-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S02-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S02-VRAAG" name="Bestaande vraag S02 (86 woningen)" power="291000.0">
          <geometry xsi:type="esdl:Point" lat="52.16389357" lon="4.482276328"/>
          <port xsi:type="esdl:InPort" id="B6-S02-VRAAG-in" name="InPort" connectedTo="B6-S02-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S02-VRAAG-p" multiplier="291000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S03-MS" name="S03 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16562417" lon="4.482049771"/>
          <port xsi:type="esdl:InPort" id="B6-S03-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K03-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S03-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S03-in B6-K04-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S03" name="Stationskwartier S03" description="Liander: capaciteit 400, gemeten piek 170 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002785-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16562417" lon="4.482049771"/>
          <port xsi:type="esdl:InPort" id="B6-S03-in" name="InPort" connectedTo="B6-S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16562417" lon="4.482049771"/>
          <port xsi:type="esdl:InPort" id="B6-S03-LS-in" name="InPort" connectedTo="B6-S03-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S03-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S03-VRAAG" name="Bestaande vraag S03 (0 woningen)" power="170000.0">
          <geometry xsi:type="esdl:Point" lat="52.16550417" lon="4.482049771"/>
          <port xsi:type="esdl:InPort" id="B6-S03-VRAAG-in" name="InPort" connectedTo="B6-S03-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S03-VRAAG-p" multiplier="170000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S04-MS" name="S04 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16397847" lon="4.483458866"/>
          <port xsi:type="esdl:InPort" id="B6-S04-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K04-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S04-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S04-in B6-K05-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S04" name="Stationskwartier S04" description="Liander: capaciteit 250, gemeten piek 286 kW; 33 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002916-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16397847" lon="4.483458866"/>
          <port xsi:type="esdl:InPort" id="B6-S04-in" name="InPort" connectedTo="B6-S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16397847" lon="4.483458866"/>
          <port xsi:type="esdl:InPort" id="B6-S04-LS-in" name="InPort" connectedTo="B6-S04-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S04-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S04-VRAAG" name="Bestaande vraag S04 (33 woningen)" power="286000.0">
          <geometry xsi:type="esdl:Point" lat="52.16385847" lon="4.483458866"/>
          <port xsi:type="esdl:InPort" id="B6-S04-VRAAG-in" name="InPort" connectedTo="B6-S04-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S04-VRAAG-p" multiplier="286000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S05-MS" name="S05 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16464128" lon="4.48472507"/>
          <port xsi:type="esdl:InPort" id="B6-S05-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K05-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S05-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S05-in B6-K06-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S05" name="Stationskwartier S05" description="Liander: capaciteit 250, gemeten piek 152 kW; 113 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002912-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16464128" lon="4.48472507"/>
          <port xsi:type="esdl:InPort" id="B6-S05-in" name="InPort" connectedTo="B6-S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16464128" lon="4.48472507"/>
          <port xsi:type="esdl:InPort" id="B6-S05-LS-in" name="InPort" connectedTo="B6-S05-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S05-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S05-VRAAG" name="Bestaande vraag S05 (113 woningen)" power="152000.0">
          <geometry xsi:type="esdl:Point" lat="52.164521279999995" lon="4.48472507"/>
          <port xsi:type="esdl:InPort" id="B6-S05-VRAAG-in" name="InPort" connectedTo="B6-S05-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S05-VRAAG-p" multiplier="152000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S06-MS" name="S06 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16489644" lon="4.482705982"/>
          <port xsi:type="esdl:InPort" id="B6-S06-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K06-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S06-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S06-in B6-K07-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S06" name="Stationskwartier S06" description="Liander: capaciteit 400, gemeten piek 225 kW; 91 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002913-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16489644" lon="4.482705982"/>
          <port xsi:type="esdl:InPort" id="B6-S06-in" name="InPort" connectedTo="B6-S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S06-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S06-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S06-LS" name="S06 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16489644" lon="4.482705982"/>
          <port xsi:type="esdl:InPort" id="B6-S06-LS-in" name="InPort" connectedTo="B6-S06-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S06-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S06-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S06-VRAAG" name="Bestaande vraag S06 (91 woningen)" power="225000.0">
          <geometry xsi:type="esdl:Point" lat="52.16477644" lon="4.482705982"/>
          <port xsi:type="esdl:InPort" id="B6-S06-VRAAG-in" name="InPort" connectedTo="B6-S06-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S06-VRAAG-p" multiplier="225000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S07-MS" name="S07 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16547387" lon="4.485532025"/>
          <port xsi:type="esdl:InPort" id="B6-S07-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K07-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S07-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S07-in B6-K08-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S07" name="Stationskwartier S07" description="Liander: capaciteit 630, gemeten piek 147 kW; 48 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="0106573-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16547387" lon="4.485532025"/>
          <port xsi:type="esdl:InPort" id="B6-S07-in" name="InPort" connectedTo="B6-S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S07-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S07-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S07-LS" name="S07 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16547387" lon="4.485532025"/>
          <port xsi:type="esdl:InPort" id="B6-S07-LS-in" name="InPort" connectedTo="B6-S07-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S07-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S07-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S07-VRAAG" name="Bestaande vraag S07 (48 woningen)" power="147000.0">
          <geometry xsi:type="esdl:Point" lat="52.16535387" lon="4.485532025"/>
          <port xsi:type="esdl:InPort" id="B6-S07-VRAAG-in" name="InPort" connectedTo="B6-S07-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S07-VRAAG-p" multiplier="147000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S08-MS" name="S08 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.1659672" lon="4.484485868"/>
          <port xsi:type="esdl:InPort" id="B6-S08-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K08-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S08-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S08-in B6-K09-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S08" name="Stationskwartier S08" description="Liander: capaciteit 630, gemeten piek 233 kW; 243 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9020906-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.1659672" lon="4.484485868"/>
          <port xsi:type="esdl:InPort" id="B6-S08-in" name="InPort" connectedTo="B6-S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S08-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S08-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S08-LS" name="S08 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1659672" lon="4.484485868"/>
          <port xsi:type="esdl:InPort" id="B6-S08-LS-in" name="InPort" connectedTo="B6-S08-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S08-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S08-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S08-VRAAG" name="Bestaande vraag S08 (243 woningen)" power="233000.0">
          <geometry xsi:type="esdl:Point" lat="52.165847199999995" lon="4.484485868"/>
          <port xsi:type="esdl:InPort" id="B6-S08-VRAAG-in" name="InPort" connectedTo="B6-S08-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S08-VRAAG-p" multiplier="233000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S09-MS" name="S09 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16546302" lon="4.487211493"/>
          <port xsi:type="esdl:InPort" id="B6-S09-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K09-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S09-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S09-in B6-K10-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S09" name="Stationskwartier S09" description="Liander: capaciteit 630, gemeten piek 228 kW; 119 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002774-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16546302" lon="4.487211493"/>
          <port xsi:type="esdl:InPort" id="B6-S09-in" name="InPort" connectedTo="B6-S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S09-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S09-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S09-LS" name="S09 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16546302" lon="4.487211493"/>
          <port xsi:type="esdl:InPort" id="B6-S09-LS-in" name="InPort" connectedTo="B6-S09-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S09-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S09-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S09-VRAAG" name="Bestaande vraag S09 (119 woningen)" power="228000.0">
          <geometry xsi:type="esdl:Point" lat="52.165343019999995" lon="4.487211493"/>
          <port xsi:type="esdl:InPort" id="B6-S09-VRAAG-in" name="InPort" connectedTo="B6-S09-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S09-VRAAG-p" multiplier="228000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S10-MS" name="S10 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16465307" lon="4.490639795"/>
          <port xsi:type="esdl:InPort" id="B6-S10-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K10-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S10-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S10-in B6-K11-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S10" name="Stationskwartier S10" description="Liander: capaciteit 250, gemeten piek 76 kW; 24 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002886-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16465307" lon="4.490639795"/>
          <port xsi:type="esdl:InPort" id="B6-S10-in" name="InPort" connectedTo="B6-S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S10-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S10-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S10-LS" name="S10 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16465307" lon="4.490639795"/>
          <port xsi:type="esdl:InPort" id="B6-S10-LS-in" name="InPort" connectedTo="B6-S10-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S10-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S10-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S10-VRAAG" name="Bestaande vraag S10 (24 woningen)" power="76000.0">
          <geometry xsi:type="esdl:Point" lat="52.16453307" lon="4.490639795"/>
          <port xsi:type="esdl:InPort" id="B6-S10-VRAAG-in" name="InPort" connectedTo="B6-S10-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S10-VRAAG-p" multiplier="76000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S11-MS" name="S11 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16769765" lon="4.487396876"/>
          <port xsi:type="esdl:InPort" id="B6-S11-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K11-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S11-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S11-in B6-K12-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S11" name="Stationskwartier S11" description="Liander: capaciteit 630, gemeten piek 286 kW; 191 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2003441-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16769765" lon="4.487396876"/>
          <port xsi:type="esdl:InPort" id="B6-S11-in" name="InPort" connectedTo="B6-S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S11-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S11-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S11-LS" name="S11 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16769765" lon="4.487396876"/>
          <port xsi:type="esdl:InPort" id="B6-S11-LS-in" name="InPort" connectedTo="B6-S11-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S11-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S11-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S11-VRAAG" name="Bestaande vraag S11 (191 woningen)" power="286000.0">
          <geometry xsi:type="esdl:Point" lat="52.16757765" lon="4.487396876"/>
          <port xsi:type="esdl:InPort" id="B6-S11-VRAAG-in" name="InPort" connectedTo="B6-S11-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S11-VRAAG-p" multiplier="286000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S12-MS" name="S12 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16847423" lon="4.489763902"/>
          <port xsi:type="esdl:InPort" id="B6-S12-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K12-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S12-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S12-in B6-K13-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S12" name="Stationskwartier S12" description="Liander: capaciteit 250, gemeten piek 118 kW; 219 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002809-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16847423" lon="4.489763902"/>
          <port xsi:type="esdl:InPort" id="B6-S12-in" name="InPort" connectedTo="B6-S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S12-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S12-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S12-LS" name="S12 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16847423" lon="4.489763902"/>
          <port xsi:type="esdl:InPort" id="B6-S12-LS-in" name="InPort" connectedTo="B6-S12-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S12-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S12-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S12-VRAAG" name="Bestaande vraag S12 (219 woningen)" power="118000.0">
          <geometry xsi:type="esdl:Point" lat="52.16835423" lon="4.489763902"/>
          <port xsi:type="esdl:InPort" id="B6-S12-VRAAG-in" name="InPort" connectedTo="B6-S12-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S12-VRAAG-p" multiplier="118000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S13-MS" name="S13 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16687388" lon="4.49024386"/>
          <port xsi:type="esdl:InPort" id="B6-S13-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K13-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S13-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S13-in B6-K14-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S13" name="Stationskwartier S13" description="Liander: capaciteit 200, gemeten piek 82 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002806-EL-T01" capacity="200000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16687388" lon="4.49024386"/>
          <port xsi:type="esdl:InPort" id="B6-S13-in" name="InPort" connectedTo="B6-S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S13-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S13-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S13-LS" name="S13 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16687388" lon="4.49024386"/>
          <port xsi:type="esdl:InPort" id="B6-S13-LS-in" name="InPort" connectedTo="B6-S13-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S13-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S13-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S13-VRAAG" name="Bestaande vraag S13 (0 woningen)" power="82000.0">
          <geometry xsi:type="esdl:Point" lat="52.166753879999995" lon="4.49024386"/>
          <port xsi:type="esdl:InPort" id="B6-S13-VRAAG-in" name="InPort" connectedTo="B6-S13-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S13-VRAAG-p" multiplier="82000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S14-MS" name="S14 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17074905" lon="4.488152504"/>
          <port xsi:type="esdl:InPort" id="B6-S14-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K14-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S14-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S14-in B6-K15-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S14" name="Stationskwartier S14" description="Liander: capaciteit 630, gemeten piek 95 kW; 170 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9022887-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17074905" lon="4.488152504"/>
          <port xsi:type="esdl:InPort" id="B6-S14-in" name="InPort" connectedTo="B6-S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S14-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S14-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S14-LS" name="S14 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17074905" lon="4.488152504"/>
          <port xsi:type="esdl:InPort" id="B6-S14-LS-in" name="InPort" connectedTo="B6-S14-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S14-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S14-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S14-VRAAG" name="Bestaande vraag S14 (170 woningen)" power="95000.0">
          <geometry xsi:type="esdl:Point" lat="52.170629049999995" lon="4.488152504"/>
          <port xsi:type="esdl:InPort" id="B6-S14-VRAAG-in" name="InPort" connectedTo="B6-S14-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S14-VRAAG-p" multiplier="95000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S15-MS" name="S15 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16879666" lon="4.486158493"/>
          <port xsi:type="esdl:InPort" id="B6-S15-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K15-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S15-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S15-in B6-K16-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S15" name="Stationskwartier S15" description="Liander: capaciteit 400, gemeten piek 71 kW; 3 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002790-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16879666" lon="4.486158493"/>
          <port xsi:type="esdl:InPort" id="B6-S15-in" name="InPort" connectedTo="B6-S15-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S15-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S15-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S15-LS" name="S15 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16879666" lon="4.486158493"/>
          <port xsi:type="esdl:InPort" id="B6-S15-LS-in" name="InPort" connectedTo="B6-S15-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S15-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S15-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S15-VRAAG" name="Bestaande vraag S15 (3 woningen)" power="71000.0">
          <geometry xsi:type="esdl:Point" lat="52.168676659999996" lon="4.486158493"/>
          <port xsi:type="esdl:InPort" id="B6-S15-VRAAG-in" name="InPort" connectedTo="B6-S15-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S15-VRAAG-p" multiplier="71000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S16-MS" name="S16 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16689551" lon="4.483518488"/>
          <port xsi:type="esdl:InPort" id="B6-S16-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K16-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S16-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S16-in B6-K17-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S16" name="Stationskwartier S16" description="Liander: capaciteit 400, gemeten piek 88 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002780-EL-T02" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16689551" lon="4.483518488"/>
          <port xsi:type="esdl:InPort" id="B6-S16-in" name="InPort" connectedTo="B6-S16-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S16-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S16-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S16-LS" name="S16 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16689551" lon="4.483518488"/>
          <port xsi:type="esdl:InPort" id="B6-S16-LS-in" name="InPort" connectedTo="B6-S16-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S16-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S16-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S16-VRAAG" name="Bestaande vraag S16 (0 woningen)" power="88000.0">
          <geometry xsi:type="esdl:Point" lat="52.16677551" lon="4.483518488"/>
          <port xsi:type="esdl:InPort" id="B6-S16-VRAAG-in" name="InPort" connectedTo="B6-S16-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S16-VRAAG-p" multiplier="88000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S17-MS" name="S17 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16689545" lon="4.483509719"/>
          <port xsi:type="esdl:InPort" id="B6-S17-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K17-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S17-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S17-in B6-K18-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S17" name="Stationskwartier S17" description="Liander: capaciteit 400, gemeten piek 88 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002780-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16689545" lon="4.483509719"/>
          <port xsi:type="esdl:InPort" id="B6-S17-in" name="InPort" connectedTo="B6-S17-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S17-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S17-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S17-LS" name="S17 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16689545" lon="4.483509719"/>
          <port xsi:type="esdl:InPort" id="B6-S17-LS-in" name="InPort" connectedTo="B6-S17-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S17-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S17-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S17-VRAAG" name="Bestaande vraag S17 (0 woningen)" power="88000.0">
          <geometry xsi:type="esdl:Point" lat="52.166775449999996" lon="4.483509719"/>
          <port xsi:type="esdl:InPort" id="B6-S17-VRAAG-in" name="InPort" connectedTo="B6-S17-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S17-VRAAG-p" multiplier="88000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S18-MS" name="S18 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16951386" lon="4.488658344"/>
          <port xsi:type="esdl:InPort" id="B6-S18-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K18-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S18-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S18-in B6-K19-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S18" name="Stationskwartier S18" description="Liander: capaciteit 630, gemeten piek 228 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002810-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16951386" lon="4.488658344"/>
          <port xsi:type="esdl:InPort" id="B6-S18-in" name="InPort" connectedTo="B6-S18-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S18-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S18-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S18-LS" name="S18 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16951386" lon="4.488658344"/>
          <port xsi:type="esdl:InPort" id="B6-S18-LS-in" name="InPort" connectedTo="B6-S18-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S18-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S18-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S18-VRAAG" name="Bestaande vraag S18 (0 woningen)" power="228000.0">
          <geometry xsi:type="esdl:Point" lat="52.16939386" lon="4.488658344"/>
          <port xsi:type="esdl:InPort" id="B6-S18-VRAAG-in" name="InPort" connectedTo="B6-S18-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S18-VRAAG-p" multiplier="228000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S19-MS" name="S19 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16951393" lon="4.488667113"/>
          <port xsi:type="esdl:InPort" id="B6-S19-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K19-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S19-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S19-in B6-K20-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S19" name="Stationskwartier S19" description="Liander: capaciteit 630, gemeten piek 228 kW; 127 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002810-EL-T02" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16951393" lon="4.488667113"/>
          <port xsi:type="esdl:InPort" id="B6-S19-in" name="InPort" connectedTo="B6-S19-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S19-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S19-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S19-LS" name="S19 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16951393" lon="4.488667113"/>
          <port xsi:type="esdl:InPort" id="B6-S19-LS-in" name="InPort" connectedTo="B6-S19-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S19-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S19-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S19-VRAAG" name="Bestaande vraag S19 (127 woningen)" power="228000.0">
          <geometry xsi:type="esdl:Point" lat="52.16939393" lon="4.488667113"/>
          <port xsi:type="esdl:InPort" id="B6-S19-VRAAG-in" name="InPort" connectedTo="B6-S19-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S19-VRAAG-p" multiplier="228000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S20-MS" name="S20 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.1681526" lon="4.487392875"/>
          <port xsi:type="esdl:InPort" id="B6-S20-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K20-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S20-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S20-in B6-K21-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S20" name="Stationskwartier S20" description="Liander: capaciteit 630, gemeten piek 200 kW; 65 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002787-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.1681526" lon="4.487392875"/>
          <port xsi:type="esdl:InPort" id="B6-S20-in" name="InPort" connectedTo="B6-S20-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S20-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S20-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S20-LS" name="S20 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1681526" lon="4.487392875"/>
          <port xsi:type="esdl:InPort" id="B6-S20-LS-in" name="InPort" connectedTo="B6-S20-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S20-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S20-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S20-VRAAG" name="Bestaande vraag S20 (65 woningen)" power="200000.0">
          <geometry xsi:type="esdl:Point" lat="52.1680326" lon="4.487392875"/>
          <port xsi:type="esdl:InPort" id="B6-S20-VRAAG-in" name="InPort" connectedTo="B6-S20-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S20-VRAAG-p" multiplier="200000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S21-MS" name="S21 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16723799" lon="4.485744303"/>
          <port xsi:type="esdl:InPort" id="B6-S21-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K21-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S21-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S21-in B6-K22-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S21" name="Stationskwartier S21" description="Liander: capaciteit 400, gemeten piek 147 kW; 6 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002778-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16723799" lon="4.485744303"/>
          <port xsi:type="esdl:InPort" id="B6-S21-in" name="InPort" connectedTo="B6-S21-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S21-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S21-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S21-LS" name="S21 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16723799" lon="4.485744303"/>
          <port xsi:type="esdl:InPort" id="B6-S21-LS-in" name="InPort" connectedTo="B6-S21-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S21-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S21-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S21-VRAAG" name="Bestaande vraag S21 (6 woningen)" power="147000.0">
          <geometry xsi:type="esdl:Point" lat="52.167117989999994" lon="4.485744303"/>
          <port xsi:type="esdl:InPort" id="B6-S21-VRAAG-in" name="InPort" connectedTo="B6-S21-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S21-VRAAG-p" multiplier="147000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S22-MS" name="S22 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16723806" lon="4.485753072"/>
          <port xsi:type="esdl:InPort" id="B6-S22-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K22-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S22-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S22-in B6-K23-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S22" name="Stationskwartier S22" description="Liander: capaciteit 400, gemeten piek 147 kW; 35 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002778-EL-T02" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16723806" lon="4.485753072"/>
          <port xsi:type="esdl:InPort" id="B6-S22-in" name="InPort" connectedTo="B6-S22-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S22-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S22-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S22-LS" name="S22 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16723806" lon="4.485753072"/>
          <port xsi:type="esdl:InPort" id="B6-S22-LS-in" name="InPort" connectedTo="B6-S22-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S22-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S22-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S22-VRAAG" name="Bestaande vraag S22 (35 woningen)" power="147000.0">
          <geometry xsi:type="esdl:Point" lat="52.16711806" lon="4.485753072"/>
          <port xsi:type="esdl:InPort" id="B6-S22-VRAAG-in" name="InPort" connectedTo="B6-S22-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S22-VRAAG-p" multiplier="147000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S23-MS" name="S23 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16737287" lon="4.486244737"/>
          <port xsi:type="esdl:InPort" id="B6-S23-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K23-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S23-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S23-in B6-K24-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S23" name="Stationskwartier S23" description="Liander: capaciteit 400, gemeten piek 168 kW; 22 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002776-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16737287" lon="4.486244737"/>
          <port xsi:type="esdl:InPort" id="B6-S23-in" name="InPort" connectedTo="B6-S23-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S23-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S23-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S23-LS" name="S23 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16737287" lon="4.486244737"/>
          <port xsi:type="esdl:InPort" id="B6-S23-LS-in" name="InPort" connectedTo="B6-S23-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S23-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S23-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S23-VRAAG" name="Bestaande vraag S23 (22 woningen)" power="168000.0">
          <geometry xsi:type="esdl:Point" lat="52.16725287" lon="4.486244737"/>
          <port xsi:type="esdl:InPort" id="B6-S23-VRAAG-in" name="InPort" connectedTo="B6-S23-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S23-VRAAG-p" multiplier="168000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S24-MS" name="S24 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.168937" lon="4.487643831"/>
          <port xsi:type="esdl:InPort" id="B6-S24-MS-in" name="InPort" carrier="elektriciteit" connectedTo="B6-K24-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-S24-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S24-in B6-K25-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="B6-S24" name="Stationskwartier S24" description="Liander: capaciteit 400, gemeten piek 115 kW; 9 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002788-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.168937" lon="4.487643831"/>
          <port xsi:type="esdl:InPort" id="B6-S24-in" name="InPort" connectedTo="B6-S24-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S24-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S24-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="B6-S24-LS" name="S24 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.168937" lon="4.487643831"/>
          <port xsi:type="esdl:InPort" id="B6-S24-LS-in" name="InPort" connectedTo="B6-S24-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-S24-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="B6-S24-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="B6-S24-VRAAG" name="Bestaande vraag S24 (9 woningen)" power="115000.0">
          <geometry xsi:type="esdl:Point" lat="52.168817" lon="4.487643831"/>
          <port xsi:type="esdl:InPort" id="B6-S24-VRAAG-in" name="InPort" connectedTo="B6-S24-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="B6-S24-VRAAG-p" multiplier="115000.0" reference="B6-vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K01" name="Ringkabel 1" capacity="6928203.230275509" length="233.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.167547" lon="4.493173"/>
            <point xsi:type="esdl:Point" lat="52.167419" lon="4.493287"/>
            <point xsi:type="esdl:Point" lat="52.167405" lon="4.493284"/>
            <point xsi:type="esdl:Point" lat="52.16741" lon="4.493191"/>
            <point xsi:type="esdl:Point" lat="52.167409" lon="4.493172"/>
            <point xsi:type="esdl:Point" lat="52.167408" lon="4.493064"/>
            <point xsi:type="esdl:Point" lat="52.167412" lon="4.493029"/>
            <point xsi:type="esdl:Point" lat="52.167461" lon="4.492837"/>
            <point xsi:type="esdl:Point" lat="52.167594" lon="4.492844"/>
            <point xsi:type="esdl:Point" lat="52.167635" lon="4.492856"/>
            <point xsi:type="esdl:Point" lat="52.167677" lon="4.492703"/>
            <point xsi:type="esdl:Point" lat="52.16768" lon="4.492626"/>
            <point xsi:type="esdl:Point" lat="52.167695" lon="4.492494"/>
            <point xsi:type="esdl:Point" lat="52.167702" lon="4.492473"/>
            <point xsi:type="esdl:Point" lat="52.167715" lon="4.492372"/>
            <point xsi:type="esdl:Point" lat="52.167722" lon="4.492315"/>
            <point xsi:type="esdl:Point" lat="52.167762" lon="4.491942"/>
            <point xsi:type="esdl:Point" lat="52.167766" lon="4.491891"/>
            <point xsi:type="esdl:Point" lat="52.167787" lon="4.491739"/>
            <point xsi:type="esdl:Point" lat="52.167804" lon="4.491592"/>
            <point xsi:type="esdl:Point" lat="52.167811" lon="4.491523"/>
            <point xsi:type="esdl:Point" lat="52.167816" lon="4.491465"/>
            <point xsi:type="esdl:Point" lat="52.167829" lon="4.49134"/>
            <point xsi:type="esdl:Point" lat="52.167841" lon="4.491352"/>
            <point xsi:type="esdl:Point" lat="52.167711" lon="4.491311"/>
            <point xsi:type="esdl:Point" lat="52.167581" lon="4.491266"/>
            <point xsi:type="esdl:Point" lat="52.167539" lon="4.491252"/>
            <point xsi:type="esdl:Point" lat="52.167529" lon="4.491251"/>
            <point xsi:type="esdl:Point" lat="52.167507" lon="4.491253"/>
            <point xsi:type="esdl:Point" lat="52.167452" lon="4.491191"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K01-in" name="InPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-uit"/>
          <port xsi:type="esdl:OutPort" id="B6-K01-uit" name="OutPort" connectedTo="B6-S01-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K02" name="Ringkabel 2" capacity="6928203.230275509" length="1297.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.167452" lon="4.491191"/>
            <point xsi:type="esdl:Point" lat="52.167502" lon="4.491252"/>
            <point xsi:type="esdl:Point" lat="52.167529" lon="4.491251"/>
            <point xsi:type="esdl:Point" lat="52.167539" lon="4.491252"/>
            <point xsi:type="esdl:Point" lat="52.167581" lon="4.491266"/>
            <point xsi:type="esdl:Point" lat="52.167377" lon="4.491196"/>
            <point xsi:type="esdl:Point" lat="52.167308" lon="4.491175"/>
            <point xsi:type="esdl:Point" lat="52.167259" lon="4.49116"/>
            <point xsi:type="esdl:Point" lat="52.167201" lon="4.491142"/>
            <point xsi:type="esdl:Point" lat="52.167162" lon="4.49113"/>
            <point xsi:type="esdl:Point" lat="52.167105" lon="4.491117"/>
            <point xsi:type="esdl:Point" lat="52.167069" lon="4.491108"/>
            <point xsi:type="esdl:Point" lat="52.167018" lon="4.491098"/>
            <point xsi:type="esdl:Point" lat="52.166925" lon="4.491078"/>
            <point xsi:type="esdl:Point" lat="52.16682" lon="4.491056"/>
            <point xsi:type="esdl:Point" lat="52.166792" lon="4.491051"/>
            <point xsi:type="esdl:Point" lat="52.16678" lon="4.491048"/>
            <point xsi:type="esdl:Point" lat="52.166753" lon="4.491393"/>
            <point xsi:type="esdl:Point" lat="52.166739" lon="4.491567"/>
            <point xsi:type="esdl:Point" lat="52.166736" lon="4.491612"/>
            <point xsi:type="esdl:Point" lat="52.166727" lon="4.491732"/>
            <point xsi:type="esdl:Point" lat="52.166725" lon="4.491757"/>
            <point xsi:type="esdl:Point" lat="52.166686" lon="4.49175"/>
            <point xsi:type="esdl:Point" lat="52.166573" lon="4.491729"/>
            <point xsi:type="esdl:Point" lat="52.166564" lon="4.491726"/>
            <point xsi:type="esdl:Point" lat="52.166487" lon="4.491711"/>
            <point xsi:type="esdl:Point" lat="52.166447" lon="4.491702"/>
            <point xsi:type="esdl:Point" lat="52.166319" lon="4.491677"/>
            <point xsi:type="esdl:Point" lat="52.166084" lon="4.491631"/>
            <point xsi:type="esdl:Point" lat="52.165975" lon="4.491608"/>
            <point xsi:type="esdl:Point" lat="52.165933" lon="4.4916"/>
            <point xsi:type="esdl:Point" lat="52.165916" lon="4.491599"/>
            <point xsi:type="esdl:Point" lat="52.16585" lon="4.491607"/>
            <point xsi:type="esdl:Point" lat="52.165676" lon="4.49163"/>
            <point xsi:type="esdl:Point" lat="52.165659" lon="4.491632"/>
            <point xsi:type="esdl:Point" lat="52.165547" lon="4.491637"/>
            <point xsi:type="esdl:Point" lat="52.165514" lon="4.49164"/>
            <point xsi:type="esdl:Point" lat="52.165471" lon="4.491643"/>
            <point xsi:type="esdl:Point" lat="52.165412" lon="4.491653"/>
            <point xsi:type="esdl:Point" lat="52.165328" lon="4.491652"/>
            <point xsi:type="esdl:Point" lat="52.165302" lon="4.491654"/>
            <point xsi:type="esdl:Point" lat="52.165284" lon="4.491658"/>
            <point xsi:type="esdl:Point" lat="52.165257" lon="4.491665"/>
            <point xsi:type="esdl:Point" lat="52.165223" lon="4.491672"/>
            <point xsi:type="esdl:Point" lat="52.165071" lon="4.491706"/>
            <point xsi:type="esdl:Point" lat="52.165035" lon="4.49171"/>
            <point xsi:type="esdl:Point" lat="52.165007" lon="4.491713"/>
            <point xsi:type="esdl:Point" lat="52.164989" lon="4.491715"/>
            <point xsi:type="esdl:Point" lat="52.164905" lon="4.491656"/>
            <point xsi:type="esdl:Point" lat="52.164761" lon="4.491378"/>
            <point xsi:type="esdl:Point" lat="52.164741" lon="4.491267"/>
            <point xsi:type="esdl:Point" lat="52.164744" lon="4.491039"/>
            <point xsi:type="esdl:Point" lat="52.164745" lon="4.490996"/>
            <point xsi:type="esdl:Point" lat="52.164748" lon="4.490877"/>
            <point xsi:type="esdl:Point" lat="52.164751" lon="4.490779"/>
            <point xsi:type="esdl:Point" lat="52.164755" lon="4.490622"/>
            <point xsi:type="esdl:Point" lat="52.164764" lon="4.490196"/>
            <point xsi:type="esdl:Point" lat="52.164775" lon="4.489869"/>
            <point xsi:type="esdl:Point" lat="52.16478" lon="4.489722"/>
            <point xsi:type="esdl:Point" lat="52.164785" lon="4.489628"/>
            <point xsi:type="esdl:Point" lat="52.16479" lon="4.48947"/>
            <point xsi:type="esdl:Point" lat="52.164792" lon="4.489301"/>
            <point xsi:type="esdl:Point" lat="52.164795" lon="4.489021"/>
            <point xsi:type="esdl:Point" lat="52.164704" lon="4.489007"/>
            <point xsi:type="esdl:Point" lat="52.164703" lon="4.48896"/>
            <point xsi:type="esdl:Point" lat="52.164725" lon="4.48834"/>
            <point xsi:type="esdl:Point" lat="52.164733" lon="4.488138"/>
            <point xsi:type="esdl:Point" lat="52.164737" lon="4.488078"/>
            <point xsi:type="esdl:Point" lat="52.164744" lon="4.488026"/>
            <point xsi:type="esdl:Point" lat="52.164752" lon="4.487982"/>
            <point xsi:type="esdl:Point" lat="52.164765" lon="4.487938"/>
            <point xsi:type="esdl:Point" lat="52.164782" lon="4.487895"/>
            <point xsi:type="esdl:Point" lat="52.164871" lon="4.487695"/>
            <point xsi:type="esdl:Point" lat="52.164956" lon="4.487502"/>
            <point xsi:type="esdl:Point" lat="52.165013" lon="4.487373"/>
            <point xsi:type="esdl:Point" lat="52.165031" lon="4.487333"/>
            <point xsi:type="esdl:Point" lat="52.165218" lon="4.486918"/>
            <point xsi:type="esdl:Point" lat="52.165229" lon="4.486894"/>
            <point xsi:type="esdl:Point" lat="52.165296" lon="4.486741"/>
            <point xsi:type="esdl:Point" lat="52.16533" lon="4.486667"/>
            <point xsi:type="esdl:Point" lat="52.165339" lon="4.48664"/>
            <point xsi:type="esdl:Point" lat="52.165344" lon="4.486626"/>
            <point xsi:type="esdl:Point" lat="52.165349" lon="4.486612"/>
            <point xsi:type="esdl:Point" lat="52.165354" lon="4.486597"/>
            <point xsi:type="esdl:Point" lat="52.165359" lon="4.486582"/>
            <point xsi:type="esdl:Point" lat="52.165363" lon="4.486568"/>
            <point xsi:type="esdl:Point" lat="52.165368" lon="4.486553"/>
            <point xsi:type="esdl:Point" lat="52.165372" lon="4.486538"/>
            <point xsi:type="esdl:Point" lat="52.165376" lon="4.486523"/>
            <point xsi:type="esdl:Point" lat="52.165381" lon="4.486497"/>
            <point xsi:type="esdl:Point" lat="52.165385" lon="4.486473"/>
            <point xsi:type="esdl:Point" lat="52.165388" lon="4.486455"/>
            <point xsi:type="esdl:Point" lat="52.16539" lon="4.486438"/>
            <point xsi:type="esdl:Point" lat="52.165391" lon="4.48642"/>
            <point xsi:type="esdl:Point" lat="52.165392" lon="4.486402"/>
            <point xsi:type="esdl:Point" lat="52.165393" lon="4.486385"/>
            <point xsi:type="esdl:Point" lat="52.165393" lon="4.486367"/>
            <point xsi:type="esdl:Point" lat="52.165392" lon="4.486349"/>
            <point xsi:type="esdl:Point" lat="52.165392" lon="4.486331"/>
            <point xsi:type="esdl:Point" lat="52.165391" lon="4.486314"/>
            <point xsi:type="esdl:Point" lat="52.165389" lon="4.486296"/>
            <point xsi:type="esdl:Point" lat="52.165387" lon="4.486279"/>
            <point xsi:type="esdl:Point" lat="52.165384" lon="4.486261"/>
            <point xsi:type="esdl:Point" lat="52.165381" lon="4.486244"/>
            <point xsi:type="esdl:Point" lat="52.165378" lon="4.486227"/>
            <point xsi:type="esdl:Point" lat="52.165374" lon="4.486211"/>
            <point xsi:type="esdl:Point" lat="52.16537" lon="4.486194"/>
            <point xsi:type="esdl:Point" lat="52.165365" lon="4.486178"/>
            <point xsi:type="esdl:Point" lat="52.16536" lon="4.486162"/>
            <point xsi:type="esdl:Point" lat="52.165355" lon="4.486147"/>
            <point xsi:type="esdl:Point" lat="52.165349" lon="4.486132"/>
            <point xsi:type="esdl:Point" lat="52.165343" lon="4.486117"/>
            <point xsi:type="esdl:Point" lat="52.165336" lon="4.486103"/>
            <point xsi:type="esdl:Point" lat="52.165329" lon="4.486089"/>
            <point xsi:type="esdl:Point" lat="52.165322" lon="4.486076"/>
            <point xsi:type="esdl:Point" lat="52.165314" lon="4.486063"/>
            <point xsi:type="esdl:Point" lat="52.165306" lon="4.486051"/>
            <point xsi:type="esdl:Point" lat="52.165298" lon="4.486039"/>
            <point xsi:type="esdl:Point" lat="52.16529" lon="4.486028"/>
            <point xsi:type="esdl:Point" lat="52.165281" lon="4.486017"/>
            <point xsi:type="esdl:Point" lat="52.165272" lon="4.486007"/>
            <point xsi:type="esdl:Point" lat="52.165261" lon="4.485997"/>
            <point xsi:type="esdl:Point" lat="52.165213" lon="4.485941"/>
            <point xsi:type="esdl:Point" lat="52.165173" lon="4.485895"/>
            <point xsi:type="esdl:Point" lat="52.16513" lon="4.485851"/>
            <point xsi:type="esdl:Point" lat="52.165101" lon="4.485824"/>
            <point xsi:type="esdl:Point" lat="52.165074" lon="4.485799"/>
            <point xsi:type="esdl:Point" lat="52.165024" lon="4.485749"/>
            <point xsi:type="esdl:Point" lat="52.164913" lon="4.485641"/>
            <point xsi:type="esdl:Point" lat="52.16489" lon="4.485619"/>
            <point xsi:type="esdl:Point" lat="52.164874" lon="4.485604"/>
            <point xsi:type="esdl:Point" lat="52.164764" lon="4.485496"/>
            <point xsi:type="esdl:Point" lat="52.16474" lon="4.485473"/>
            <point xsi:type="esdl:Point" lat="52.164695" lon="4.485429"/>
            <point xsi:type="esdl:Point" lat="52.164643" lon="4.485377"/>
            <point xsi:type="esdl:Point" lat="52.164596" lon="4.485332"/>
            <point xsi:type="esdl:Point" lat="52.164575" lon="4.485311"/>
            <point xsi:type="esdl:Point" lat="52.164538" lon="4.485277"/>
            <point xsi:type="esdl:Point" lat="52.164489" lon="4.485231"/>
            <point xsi:type="esdl:Point" lat="52.16448" lon="4.485222"/>
            <point xsi:type="esdl:Point" lat="52.164449" lon="4.485192"/>
            <point xsi:type="esdl:Point" lat="52.164425" lon="4.485169"/>
            <point xsi:type="esdl:Point" lat="52.164414" lon="4.485158"/>
            <point xsi:type="esdl:Point" lat="52.164403" lon="4.485146"/>
            <point xsi:type="esdl:Point" lat="52.164384" lon="4.485126"/>
            <point xsi:type="esdl:Point" lat="52.164367" lon="4.485108"/>
            <point xsi:type="esdl:Point" lat="52.164353" lon="4.485083"/>
            <point xsi:type="esdl:Point" lat="52.164333" lon="4.485045"/>
            <point xsi:type="esdl:Point" lat="52.164309" lon="4.48498"/>
            <point xsi:type="esdl:Point" lat="52.164304" lon="4.484966"/>
            <point xsi:type="esdl:Point" lat="52.164279" lon="4.484889"/>
            <point xsi:type="esdl:Point" lat="52.16427" lon="4.484864"/>
            <point xsi:type="esdl:Point" lat="52.16421" lon="4.484684"/>
            <point xsi:type="esdl:Point" lat="52.164204" lon="4.484666"/>
            <point xsi:type="esdl:Point" lat="52.163981" lon="4.483978"/>
            <point xsi:type="esdl:Point" lat="52.163901" lon="4.483731"/>
            <point xsi:type="esdl:Point" lat="52.163867" lon="4.483626"/>
            <point xsi:type="esdl:Point" lat="52.163843" lon="4.483548"/>
            <point xsi:type="esdl:Point" lat="52.163834" lon="4.483511"/>
            <point xsi:type="esdl:Point" lat="52.163831" lon="4.483492"/>
            <point xsi:type="esdl:Point" lat="52.163812" lon="4.483377"/>
            <point xsi:type="esdl:Point" lat="52.163809" lon="4.483356"/>
            <point xsi:type="esdl:Point" lat="52.163806" lon="4.483317"/>
            <point xsi:type="esdl:Point" lat="52.163801" lon="4.483246"/>
            <point xsi:type="esdl:Point" lat="52.163796" lon="4.483169"/>
            <point xsi:type="esdl:Point" lat="52.163791" lon="4.483086"/>
            <point xsi:type="esdl:Point" lat="52.163783" lon="4.482973"/>
            <point xsi:type="esdl:Point" lat="52.163779" lon="4.482925"/>
            <point xsi:type="esdl:Point" lat="52.163766" lon="4.482728"/>
            <point xsi:type="esdl:Point" lat="52.163758" lon="4.48261"/>
            <point xsi:type="esdl:Point" lat="52.163755" lon="4.482556"/>
            <point xsi:type="esdl:Point" lat="52.16375" lon="4.482462"/>
            <point xsi:type="esdl:Point" lat="52.163732" lon="4.482241"/>
            <point xsi:type="esdl:Point" lat="52.163729" lon="4.482193"/>
            <point xsi:type="esdl:Point" lat="52.163695" lon="4.481683"/>
            <point xsi:type="esdl:Point" lat="52.163687" lon="4.481575"/>
            <point xsi:type="esdl:Point" lat="52.163683" lon="4.481532"/>
            <point xsi:type="esdl:Point" lat="52.163687" lon="4.481493"/>
            <point xsi:type="esdl:Point" lat="52.163689" lon="4.481475"/>
            <point xsi:type="esdl:Point" lat="52.163691" lon="4.481538"/>
            <point xsi:type="esdl:Point" lat="52.163695" lon="4.481593"/>
            <point xsi:type="esdl:Point" lat="52.163703" lon="4.481698"/>
            <point xsi:type="esdl:Point" lat="52.163709" lon="4.481799"/>
            <point xsi:type="esdl:Point" lat="52.163727" lon="4.48206"/>
            <point xsi:type="esdl:Point" lat="52.163735" lon="4.482181"/>
            <point xsi:type="esdl:Point" lat="52.16375" lon="4.482182"/>
            <point xsi:type="esdl:Point" lat="52.163796" lon="4.482171"/>
            <point xsi:type="esdl:Point" lat="52.16381" lon="4.482167"/>
            <point xsi:type="esdl:Point" lat="52.16392" lon="4.482147"/>
            <point xsi:type="esdl:Point" lat="52.164007" lon="4.482128"/>
            <point xsi:type="esdl:Point" lat="52.164023" lon="4.482244"/>
            <point xsi:type="esdl:Point" lat="52.164017" lon="4.48226"/>
            <point xsi:type="esdl:Point" lat="52.164014" lon="4.482276"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K02-in" name="InPort" connectedTo="B6-S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K02-uit" name="OutPort" connectedTo="B6-S02-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K03" name="Ringkabel 3" capacity="6928203.230275509" length="1080.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.164014" lon="4.482276"/>
            <point xsi:type="esdl:Point" lat="52.164017" lon="4.48226"/>
            <point xsi:type="esdl:Point" lat="52.164023" lon="4.482244"/>
            <point xsi:type="esdl:Point" lat="52.164015" lon="4.482135"/>
            <point xsi:type="esdl:Point" lat="52.16392" lon="4.482147"/>
            <point xsi:type="esdl:Point" lat="52.16381" lon="4.482167"/>
            <point xsi:type="esdl:Point" lat="52.163796" lon="4.482171"/>
            <point xsi:type="esdl:Point" lat="52.16375" lon="4.482182"/>
            <point xsi:type="esdl:Point" lat="52.163738" lon="4.482185"/>
            <point xsi:type="esdl:Point" lat="52.163727" lon="4.48206"/>
            <point xsi:type="esdl:Point" lat="52.163709" lon="4.481799"/>
            <point xsi:type="esdl:Point" lat="52.163703" lon="4.481698"/>
            <point xsi:type="esdl:Point" lat="52.163695" lon="4.481593"/>
            <point xsi:type="esdl:Point" lat="52.163691" lon="4.481538"/>
            <point xsi:type="esdl:Point" lat="52.163689" lon="4.481475"/>
            <point xsi:type="esdl:Point" lat="52.163676" lon="4.48134"/>
            <point xsi:type="esdl:Point" lat="52.163672" lon="4.481317"/>
            <point xsi:type="esdl:Point" lat="52.163666" lon="4.481294"/>
            <point xsi:type="esdl:Point" lat="52.163661" lon="4.481271"/>
            <point xsi:type="esdl:Point" lat="52.163654" lon="4.481249"/>
            <point xsi:type="esdl:Point" lat="52.163647" lon="4.481227"/>
            <point xsi:type="esdl:Point" lat="52.163639" lon="4.481206"/>
            <point xsi:type="esdl:Point" lat="52.163631" lon="4.481185"/>
            <point xsi:type="esdl:Point" lat="52.163622" lon="4.481165"/>
            <point xsi:type="esdl:Point" lat="52.163614" lon="4.48115"/>
            <point xsi:type="esdl:Point" lat="52.163603" lon="4.481126"/>
            <point xsi:type="esdl:Point" lat="52.163596" lon="4.481114"/>
            <point xsi:type="esdl:Point" lat="52.163589" lon="4.481102"/>
            <point xsi:type="esdl:Point" lat="52.163581" lon="4.481091"/>
            <point xsi:type="esdl:Point" lat="52.163574" lon="4.48108"/>
            <point xsi:type="esdl:Point" lat="52.163566" lon="4.481069"/>
            <point xsi:type="esdl:Point" lat="52.16355" lon="4.481053"/>
            <point xsi:type="esdl:Point" lat="52.163535" lon="4.481037"/>
            <point xsi:type="esdl:Point" lat="52.163519" lon="4.481022"/>
            <point xsi:type="esdl:Point" lat="52.163503" lon="4.481008"/>
            <point xsi:type="esdl:Point" lat="52.163487" lon="4.480995"/>
            <point xsi:type="esdl:Point" lat="52.163471" lon="4.480982"/>
            <point xsi:type="esdl:Point" lat="52.163454" lon="4.48097"/>
            <point xsi:type="esdl:Point" lat="52.163433" lon="4.480952"/>
            <point xsi:type="esdl:Point" lat="52.163443" lon="4.480901"/>
            <point xsi:type="esdl:Point" lat="52.163489" lon="4.480811"/>
            <point xsi:type="esdl:Point" lat="52.163512" lon="4.480796"/>
            <point xsi:type="esdl:Point" lat="52.163528" lon="4.480791"/>
            <point xsi:type="esdl:Point" lat="52.163534" lon="4.480772"/>
            <point xsi:type="esdl:Point" lat="52.163626" lon="4.480619"/>
            <point xsi:type="esdl:Point" lat="52.163633" lon="4.480608"/>
            <point xsi:type="esdl:Point" lat="52.16364" lon="4.480598"/>
            <point xsi:type="esdl:Point" lat="52.163648" lon="4.480588"/>
            <point xsi:type="esdl:Point" lat="52.163657" lon="4.480579"/>
            <point xsi:type="esdl:Point" lat="52.163665" lon="4.480571"/>
            <point xsi:type="esdl:Point" lat="52.163674" lon="4.480564"/>
            <point xsi:type="esdl:Point" lat="52.163683" lon="4.480558"/>
            <point xsi:type="esdl:Point" lat="52.163692" lon="4.480552"/>
            <point xsi:type="esdl:Point" lat="52.163761" lon="4.480521"/>
            <point xsi:type="esdl:Point" lat="52.163837" lon="4.480481"/>
            <point xsi:type="esdl:Point" lat="52.163847" lon="4.480477"/>
            <point xsi:type="esdl:Point" lat="52.163858" lon="4.480473"/>
            <point xsi:type="esdl:Point" lat="52.163868" lon="4.480471"/>
            <point xsi:type="esdl:Point" lat="52.163879" lon="4.480469"/>
            <point xsi:type="esdl:Point" lat="52.163992" lon="4.480457"/>
            <point xsi:type="esdl:Point" lat="52.164131" lon="4.480503"/>
            <point xsi:type="esdl:Point" lat="52.164275" lon="4.480647"/>
            <point xsi:type="esdl:Point" lat="52.164304" lon="4.480702"/>
            <point xsi:type="esdl:Point" lat="52.164561" lon="4.481039"/>
            <point xsi:type="esdl:Point" lat="52.164692" lon="4.481221"/>
            <point xsi:type="esdl:Point" lat="52.164711" lon="4.481227"/>
            <point xsi:type="esdl:Point" lat="52.164796" lon="4.481187"/>
            <point xsi:type="esdl:Point" lat="52.164835" lon="4.481169"/>
            <point xsi:type="esdl:Point" lat="52.164888" lon="4.481115"/>
            <point xsi:type="esdl:Point" lat="52.16493" lon="4.481037"/>
            <point xsi:type="esdl:Point" lat="52.165387" lon="4.480106"/>
            <point xsi:type="esdl:Point" lat="52.165407" lon="4.480069"/>
            <point xsi:type="esdl:Point" lat="52.165429" lon="4.480018"/>
            <point xsi:type="esdl:Point" lat="52.165364" lon="4.48015"/>
            <point xsi:type="esdl:Point" lat="52.165348" lon="4.480182"/>
            <point xsi:type="esdl:Point" lat="52.165172" lon="4.480535"/>
            <point xsi:type="esdl:Point" lat="52.16515" lon="4.480579"/>
            <point xsi:type="esdl:Point" lat="52.164974" lon="4.48093"/>
            <point xsi:type="esdl:Point" lat="52.164933" lon="4.481007"/>
            <point xsi:type="esdl:Point" lat="52.164907" lon="4.481058"/>
            <point xsi:type="esdl:Point" lat="52.164896" lon="4.481058"/>
            <point xsi:type="esdl:Point" lat="52.16488" lon="4.481089"/>
            <point xsi:type="esdl:Point" lat="52.164871" lon="4.481101"/>
            <point xsi:type="esdl:Point" lat="52.164977" lon="4.481304"/>
            <point xsi:type="esdl:Point" lat="52.164985" lon="4.481339"/>
            <point xsi:type="esdl:Point" lat="52.165008" lon="4.481353"/>
            <point xsi:type="esdl:Point" lat="52.165191" lon="4.4815"/>
            <point xsi:type="esdl:Point" lat="52.16521" lon="4.481517"/>
            <point xsi:type="esdl:Point" lat="52.165229" lon="4.481535"/>
            <point xsi:type="esdl:Point" lat="52.165247" lon="4.481554"/>
            <point xsi:type="esdl:Point" lat="52.165265" lon="4.481573"/>
            <point xsi:type="esdl:Point" lat="52.165282" lon="4.481593"/>
            <point xsi:type="esdl:Point" lat="52.165299" lon="4.481614"/>
            <point xsi:type="esdl:Point" lat="52.165316" lon="4.481636"/>
            <point xsi:type="esdl:Point" lat="52.165333" lon="4.481658"/>
            <point xsi:type="esdl:Point" lat="52.165349" lon="4.481681"/>
            <point xsi:type="esdl:Point" lat="52.165365" lon="4.481704"/>
            <point xsi:type="esdl:Point" lat="52.16538" lon="4.481729"/>
            <point xsi:type="esdl:Point" lat="52.165395" lon="4.481754"/>
            <point xsi:type="esdl:Point" lat="52.16541" lon="4.481779"/>
            <point xsi:type="esdl:Point" lat="52.165424" lon="4.481805"/>
            <point xsi:type="esdl:Point" lat="52.165438" lon="4.481832"/>
            <point xsi:type="esdl:Point" lat="52.165454" lon="4.481865"/>
            <point xsi:type="esdl:Point" lat="52.165487" lon="4.481943"/>
            <point xsi:type="esdl:Point" lat="52.165502" lon="4.481979"/>
            <point xsi:type="esdl:Point" lat="52.165544" lon="4.48212"/>
            <point xsi:type="esdl:Point" lat="52.165574" lon="4.482161"/>
            <point xsi:type="esdl:Point" lat="52.165608" lon="4.482094"/>
            <point xsi:type="esdl:Point" lat="52.165623" lon="4.482066"/>
            <point xsi:type="esdl:Point" lat="52.165624" lon="4.48205"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K03-in" name="InPort" connectedTo="B6-S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K03-uit" name="OutPort" connectedTo="B6-S03-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K04" name="Ringkabel 4" capacity="6928203.230275509" length="1088.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.165624" lon="4.48205"/>
            <point xsi:type="esdl:Point" lat="52.165623" lon="4.482066"/>
            <point xsi:type="esdl:Point" lat="52.165608" lon="4.482094"/>
            <point xsi:type="esdl:Point" lat="52.165574" lon="4.482161"/>
            <point xsi:type="esdl:Point" lat="52.165544" lon="4.48212"/>
            <point xsi:type="esdl:Point" lat="52.165502" lon="4.481979"/>
            <point xsi:type="esdl:Point" lat="52.165487" lon="4.481943"/>
            <point xsi:type="esdl:Point" lat="52.165454" lon="4.481865"/>
            <point xsi:type="esdl:Point" lat="52.165438" lon="4.481832"/>
            <point xsi:type="esdl:Point" lat="52.165424" lon="4.481805"/>
            <point xsi:type="esdl:Point" lat="52.16541" lon="4.481779"/>
            <point xsi:type="esdl:Point" lat="52.165395" lon="4.481754"/>
            <point xsi:type="esdl:Point" lat="52.16538" lon="4.481729"/>
            <point xsi:type="esdl:Point" lat="52.165365" lon="4.481704"/>
            <point xsi:type="esdl:Point" lat="52.165349" lon="4.481681"/>
            <point xsi:type="esdl:Point" lat="52.165333" lon="4.481658"/>
            <point xsi:type="esdl:Point" lat="52.165316" lon="4.481636"/>
            <point xsi:type="esdl:Point" lat="52.165299" lon="4.481614"/>
            <point xsi:type="esdl:Point" lat="52.165282" lon="4.481593"/>
            <point xsi:type="esdl:Point" lat="52.165265" lon="4.481573"/>
            <point xsi:type="esdl:Point" lat="52.165247" lon="4.481554"/>
            <point xsi:type="esdl:Point" lat="52.165229" lon="4.481535"/>
            <point xsi:type="esdl:Point" lat="52.16521" lon="4.481517"/>
            <point xsi:type="esdl:Point" lat="52.165191" lon="4.4815"/>
            <point xsi:type="esdl:Point" lat="52.165008" lon="4.481353"/>
            <point xsi:type="esdl:Point" lat="52.164985" lon="4.481339"/>
            <point xsi:type="esdl:Point" lat="52.164981" lon="4.481325"/>
            <point xsi:type="esdl:Point" lat="52.164868" lon="4.481108"/>
            <point xsi:type="esdl:Point" lat="52.164858" lon="4.481096"/>
            <point xsi:type="esdl:Point" lat="52.164851" lon="4.481081"/>
            <point xsi:type="esdl:Point" lat="52.164829" lon="4.481052"/>
            <point xsi:type="esdl:Point" lat="52.164821" lon="4.48106"/>
            <point xsi:type="esdl:Point" lat="52.164644" lon="4.481216"/>
            <point xsi:type="esdl:Point" lat="52.164617" lon="4.481206"/>
            <point xsi:type="esdl:Point" lat="52.164462" lon="4.481019"/>
            <point xsi:type="esdl:Point" lat="52.164393" lon="4.480934"/>
            <point xsi:type="esdl:Point" lat="52.164168" lon="4.48062"/>
            <point xsi:type="esdl:Point" lat="52.16398" lon="4.480359"/>
            <point xsi:type="esdl:Point" lat="52.163963" lon="4.480342"/>
            <point xsi:type="esdl:Point" lat="52.163848" lon="4.480546"/>
            <point xsi:type="esdl:Point" lat="52.163772" lon="4.48068"/>
            <point xsi:type="esdl:Point" lat="52.163764" lon="4.48073"/>
            <point xsi:type="esdl:Point" lat="52.163988" lon="4.481028"/>
            <point xsi:type="esdl:Point" lat="52.164004" lon="4.48105"/>
            <point xsi:type="esdl:Point" lat="52.164062" lon="4.481127"/>
            <point xsi:type="esdl:Point" lat="52.164154" lon="4.481261"/>
            <point xsi:type="esdl:Point" lat="52.164519" lon="4.481737"/>
            <point xsi:type="esdl:Point" lat="52.164532" lon="4.481761"/>
            <point xsi:type="esdl:Point" lat="52.164548" lon="4.481782"/>
            <point xsi:type="esdl:Point" lat="52.165025" lon="4.482412"/>
            <point xsi:type="esdl:Point" lat="52.165084" lon="4.48249"/>
            <point xsi:type="esdl:Point" lat="52.16517" lon="4.482604"/>
            <point xsi:type="esdl:Point" lat="52.165184" lon="4.482623"/>
            <point xsi:type="esdl:Point" lat="52.165218" lon="4.482668"/>
            <point xsi:type="esdl:Point" lat="52.165376" lon="4.482877"/>
            <point xsi:type="esdl:Point" lat="52.165454" lon="4.48298"/>
            <point xsi:type="esdl:Point" lat="52.165496" lon="4.483019"/>
            <point xsi:type="esdl:Point" lat="52.165422" lon="4.48295"/>
            <point xsi:type="esdl:Point" lat="52.165361" lon="4.482868"/>
            <point xsi:type="esdl:Point" lat="52.165204" lon="4.482661"/>
            <point xsi:type="esdl:Point" lat="52.165186" lon="4.482637"/>
            <point xsi:type="esdl:Point" lat="52.165104" lon="4.482529"/>
            <point xsi:type="esdl:Point" lat="52.165049" lon="4.482457"/>
            <point xsi:type="esdl:Point" lat="52.164892" lon="4.482772"/>
            <point xsi:type="esdl:Point" lat="52.164857" lon="4.482726"/>
            <point xsi:type="esdl:Point" lat="52.164868" lon="4.482707"/>
            <point xsi:type="esdl:Point" lat="52.164853" lon="4.482736"/>
            <point xsi:type="esdl:Point" lat="52.164765" lon="4.482877"/>
            <point xsi:type="esdl:Point" lat="52.164774" lon="4.482889"/>
            <point xsi:type="esdl:Point" lat="52.16474" lon="4.482968"/>
            <point xsi:type="esdl:Point" lat="52.164744" lon="4.482985"/>
            <point xsi:type="esdl:Point" lat="52.164792" lon="4.483048"/>
            <point xsi:type="esdl:Point" lat="52.164839" lon="4.483109"/>
            <point xsi:type="esdl:Point" lat="52.164891" lon="4.483182"/>
            <point xsi:type="esdl:Point" lat="52.164898" lon="4.483195"/>
            <point xsi:type="esdl:Point" lat="52.164915" lon="4.483226"/>
            <point xsi:type="esdl:Point" lat="52.164939" lon="4.483226"/>
            <point xsi:type="esdl:Point" lat="52.164892" lon="4.483248"/>
            <point xsi:type="esdl:Point" lat="52.164883" lon="4.483252"/>
            <point xsi:type="esdl:Point" lat="52.164874" lon="4.483254"/>
            <point xsi:type="esdl:Point" lat="52.164807" lon="4.483275"/>
            <point xsi:type="esdl:Point" lat="52.164725" lon="4.483294"/>
            <point xsi:type="esdl:Point" lat="52.164696" lon="4.483301"/>
            <point xsi:type="esdl:Point" lat="52.164668" lon="4.483308"/>
            <point xsi:type="esdl:Point" lat="52.164641" lon="4.483315"/>
            <point xsi:type="esdl:Point" lat="52.164627" lon="4.483318"/>
            <point xsi:type="esdl:Point" lat="52.164615" lon="4.483322"/>
            <point xsi:type="esdl:Point" lat="52.164602" lon="4.483325"/>
            <point xsi:type="esdl:Point" lat="52.164591" lon="4.483328"/>
            <point xsi:type="esdl:Point" lat="52.16458" lon="4.483331"/>
            <point xsi:type="esdl:Point" lat="52.164569" lon="4.483334"/>
            <point xsi:type="esdl:Point" lat="52.164559" lon="4.483337"/>
            <point xsi:type="esdl:Point" lat="52.16455" lon="4.483339"/>
            <point xsi:type="esdl:Point" lat="52.164513" lon="4.483462"/>
            <point xsi:type="esdl:Point" lat="52.164516" lon="4.483511"/>
            <point xsi:type="esdl:Point" lat="52.164521" lon="4.483579"/>
            <point xsi:type="esdl:Point" lat="52.164554" lon="4.484087"/>
            <point xsi:type="esdl:Point" lat="52.164526" lon="4.484246"/>
            <point xsi:type="esdl:Point" lat="52.164356" lon="4.484256"/>
            <point xsi:type="esdl:Point" lat="52.164315" lon="4.484238"/>
            <point xsi:type="esdl:Point" lat="52.16427" lon="4.484201"/>
            <point xsi:type="esdl:Point" lat="52.164262" lon="4.484193"/>
            <point xsi:type="esdl:Point" lat="52.164225" lon="4.48415"/>
            <point xsi:type="esdl:Point" lat="52.164214" lon="4.484136"/>
            <point xsi:type="esdl:Point" lat="52.164189" lon="4.4841"/>
            <point xsi:type="esdl:Point" lat="52.16412" lon="4.483988"/>
            <point xsi:type="esdl:Point" lat="52.164058" lon="4.48386"/>
            <point xsi:type="esdl:Point" lat="52.163991" lon="4.483642"/>
            <point xsi:type="esdl:Point" lat="52.163986" lon="4.483624"/>
            <point xsi:type="esdl:Point" lat="52.16398" lon="4.483606"/>
            <point xsi:type="esdl:Point" lat="52.163974" lon="4.483588"/>
            <point xsi:type="esdl:Point" lat="52.163969" lon="4.483572"/>
            <point xsi:type="esdl:Point" lat="52.163951" lon="4.483518"/>
            <point xsi:type="esdl:Point" lat="52.163978" lon="4.483459"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K04-in" name="InPort" connectedTo="B6-S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K04-uit" name="OutPort" connectedTo="B6-S04-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K05" name="Ringkabel 5" capacity="6928203.230275509" length="77.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.163978" lon="4.483459"/>
            <point xsi:type="esdl:Point" lat="52.163951" lon="4.483518"/>
            <point xsi:type="esdl:Point" lat="52.163963" lon="4.483548"/>
            <point xsi:type="esdl:Point" lat="52.163974" lon="4.483588"/>
            <point xsi:type="esdl:Point" lat="52.16398" lon="4.483606"/>
            <point xsi:type="esdl:Point" lat="52.163986" lon="4.483624"/>
            <point xsi:type="esdl:Point" lat="52.163991" lon="4.483642"/>
            <point xsi:type="esdl:Point" lat="52.164" lon="4.483671"/>
            <point xsi:type="esdl:Point" lat="52.164096" lon="4.483954"/>
            <point xsi:type="esdl:Point" lat="52.164185" lon="4.484095"/>
            <point xsi:type="esdl:Point" lat="52.164196" lon="4.48411"/>
            <point xsi:type="esdl:Point" lat="52.164225" lon="4.48415"/>
            <point xsi:type="esdl:Point" lat="52.164255" lon="4.484185"/>
            <point xsi:type="esdl:Point" lat="52.16427" lon="4.484201"/>
            <point xsi:type="esdl:Point" lat="52.164278" lon="4.484209"/>
            <point xsi:type="esdl:Point" lat="52.16433" lon="4.484245"/>
            <point xsi:type="esdl:Point" lat="52.164481" lon="4.48426"/>
            <point xsi:type="esdl:Point" lat="52.164428" lon="4.4844"/>
            <point xsi:type="esdl:Point" lat="52.164431" lon="4.484425"/>
            <point xsi:type="esdl:Point" lat="52.164451" lon="4.484584"/>
            <point xsi:type="esdl:Point" lat="52.164521" lon="4.484712"/>
            <point xsi:type="esdl:Point" lat="52.164534" lon="4.484716"/>
            <point xsi:type="esdl:Point" lat="52.164552" lon="4.484719"/>
            <point xsi:type="esdl:Point" lat="52.164562" lon="4.484722"/>
            <point xsi:type="esdl:Point" lat="52.164641" lon="4.484725"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K05-in" name="InPort" connectedTo="B6-S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K05-uit" name="OutPort" connectedTo="B6-S05-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K06" name="Ringkabel 6" capacity="6928203.230275509" length="257.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.164641" lon="4.484725"/>
            <point xsi:type="esdl:Point" lat="52.164562" lon="4.484722"/>
            <point xsi:type="esdl:Point" lat="52.164552" lon="4.484719"/>
            <point xsi:type="esdl:Point" lat="52.16454" lon="4.484717"/>
            <point xsi:type="esdl:Point" lat="52.164521" lon="4.484712"/>
            <point xsi:type="esdl:Point" lat="52.164453" lon="4.484599"/>
            <point xsi:type="esdl:Point" lat="52.164446" lon="4.48454"/>
            <point xsi:type="esdl:Point" lat="52.164428" lon="4.4844"/>
            <point xsi:type="esdl:Point" lat="52.164481" lon="4.48426"/>
            <point xsi:type="esdl:Point" lat="52.16456" lon="4.484177"/>
            <point xsi:type="esdl:Point" lat="52.164549" lon="4.484012"/>
            <point xsi:type="esdl:Point" lat="52.164516" lon="4.483511"/>
            <point xsi:type="esdl:Point" lat="52.164513" lon="4.483462"/>
            <point xsi:type="esdl:Point" lat="52.16455" lon="4.483339"/>
            <point xsi:type="esdl:Point" lat="52.164559" lon="4.483337"/>
            <point xsi:type="esdl:Point" lat="52.164569" lon="4.483334"/>
            <point xsi:type="esdl:Point" lat="52.16458" lon="4.483331"/>
            <point xsi:type="esdl:Point" lat="52.164591" lon="4.483328"/>
            <point xsi:type="esdl:Point" lat="52.164602" lon="4.483325"/>
            <point xsi:type="esdl:Point" lat="52.164615" lon="4.483322"/>
            <point xsi:type="esdl:Point" lat="52.164627" lon="4.483318"/>
            <point xsi:type="esdl:Point" lat="52.164641" lon="4.483315"/>
            <point xsi:type="esdl:Point" lat="52.164668" lon="4.483308"/>
            <point xsi:type="esdl:Point" lat="52.164696" lon="4.483301"/>
            <point xsi:type="esdl:Point" lat="52.164725" lon="4.483294"/>
            <point xsi:type="esdl:Point" lat="52.164753" lon="4.483288"/>
            <point xsi:type="esdl:Point" lat="52.164832" lon="4.483268"/>
            <point xsi:type="esdl:Point" lat="52.164883" lon="4.483252"/>
            <point xsi:type="esdl:Point" lat="52.164892" lon="4.483248"/>
            <point xsi:type="esdl:Point" lat="52.164944" lon="4.483225"/>
            <point xsi:type="esdl:Point" lat="52.164915" lon="4.483226"/>
            <point xsi:type="esdl:Point" lat="52.164902" lon="4.483203"/>
            <point xsi:type="esdl:Point" lat="52.164891" lon="4.483182"/>
            <point xsi:type="esdl:Point" lat="52.164839" lon="4.483109"/>
            <point xsi:type="esdl:Point" lat="52.164792" lon="4.483048"/>
            <point xsi:type="esdl:Point" lat="52.164744" lon="4.482985"/>
            <point xsi:type="esdl:Point" lat="52.16474" lon="4.482968"/>
            <point xsi:type="esdl:Point" lat="52.164774" lon="4.482889"/>
            <point xsi:type="esdl:Point" lat="52.164765" lon="4.482877"/>
            <point xsi:type="esdl:Point" lat="52.164853" lon="4.482736"/>
            <point xsi:type="esdl:Point" lat="52.164868" lon="4.482707"/>
            <point xsi:type="esdl:Point" lat="52.164896" lon="4.482706"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K06-in" name="InPort" connectedTo="B6-S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K06-uit" name="OutPort" connectedTo="B6-S06-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K07" name="Ringkabel 7" capacity="6928203.230275509" length="673.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.164896" lon="4.482706"/>
            <point xsi:type="esdl:Point" lat="52.164868" lon="4.482707"/>
            <point xsi:type="esdl:Point" lat="52.164857" lon="4.482726"/>
            <point xsi:type="esdl:Point" lat="52.164892" lon="4.482772"/>
            <point xsi:type="esdl:Point" lat="52.165049" lon="4.482457"/>
            <point xsi:type="esdl:Point" lat="52.165104" lon="4.482529"/>
            <point xsi:type="esdl:Point" lat="52.165186" lon="4.482637"/>
            <point xsi:type="esdl:Point" lat="52.165204" lon="4.482661"/>
            <point xsi:type="esdl:Point" lat="52.165361" lon="4.482868"/>
            <point xsi:type="esdl:Point" lat="52.165422" lon="4.48295"/>
            <point xsi:type="esdl:Point" lat="52.165496" lon="4.483019"/>
            <point xsi:type="esdl:Point" lat="52.165899" lon="4.483527"/>
            <point xsi:type="esdl:Point" lat="52.165903" lon="4.483542"/>
            <point xsi:type="esdl:Point" lat="52.165911" lon="4.483567"/>
            <point xsi:type="esdl:Point" lat="52.166105" lon="4.483832"/>
            <point xsi:type="esdl:Point" lat="52.16634" lon="4.484151"/>
            <point xsi:type="esdl:Point" lat="52.166371" lon="4.484179"/>
            <point xsi:type="esdl:Point" lat="52.166382" lon="4.484192"/>
            <point xsi:type="esdl:Point" lat="52.166477" lon="4.484316"/>
            <point xsi:type="esdl:Point" lat="52.166494" lon="4.484337"/>
            <point xsi:type="esdl:Point" lat="52.166518" lon="4.484371"/>
            <point xsi:type="esdl:Point" lat="52.166523" lon="4.484385"/>
            <point xsi:type="esdl:Point" lat="52.166523" lon="4.484401"/>
            <point xsi:type="esdl:Point" lat="52.16652" lon="4.484415"/>
            <point xsi:type="esdl:Point" lat="52.166479" lon="4.484508"/>
            <point xsi:type="esdl:Point" lat="52.166436" lon="4.484592"/>
            <point xsi:type="esdl:Point" lat="52.166412" lon="4.48461"/>
            <point xsi:type="esdl:Point" lat="52.166401" lon="4.484618"/>
            <point xsi:type="esdl:Point" lat="52.166393" lon="4.484627"/>
            <point xsi:type="esdl:Point" lat="52.166381" lon="4.484644"/>
            <point xsi:type="esdl:Point" lat="52.166366" lon="4.484671"/>
            <point xsi:type="esdl:Point" lat="52.166358" lon="4.484685"/>
            <point xsi:type="esdl:Point" lat="52.166329" lon="4.484738"/>
            <point xsi:type="esdl:Point" lat="52.1663" lon="4.484799"/>
            <point xsi:type="esdl:Point" lat="52.166229" lon="4.485037"/>
            <point xsi:type="esdl:Point" lat="52.166144" lon="4.485267"/>
            <point xsi:type="esdl:Point" lat="52.166064" lon="4.485475"/>
            <point xsi:type="esdl:Point" lat="52.166036" lon="4.485547"/>
            <point xsi:type="esdl:Point" lat="52.166018" lon="4.485535"/>
            <point xsi:type="esdl:Point" lat="52.165944" lon="4.485452"/>
            <point xsi:type="esdl:Point" lat="52.165878" lon="4.485365"/>
            <point xsi:type="esdl:Point" lat="52.165864" lon="4.485348"/>
            <point xsi:type="esdl:Point" lat="52.16584" lon="4.485318"/>
            <point xsi:type="esdl:Point" lat="52.165803" lon="4.485386"/>
            <point xsi:type="esdl:Point" lat="52.165797" lon="4.485356"/>
            <point xsi:type="esdl:Point" lat="52.165753" lon="4.48522"/>
            <point xsi:type="esdl:Point" lat="52.165737" lon="4.485166"/>
            <point xsi:type="esdl:Point" lat="52.165722" lon="4.485116"/>
            <point xsi:type="esdl:Point" lat="52.165612" lon="4.485303"/>
            <point xsi:type="esdl:Point" lat="52.165536" lon="4.485454"/>
            <point xsi:type="esdl:Point" lat="52.165495" lon="4.485536"/>
            <point xsi:type="esdl:Point" lat="52.165482" lon="4.485549"/>
            <point xsi:type="esdl:Point" lat="52.165469" lon="4.485533"/>
            <point xsi:type="esdl:Point" lat="52.165474" lon="4.485532"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K07-in" name="InPort" connectedTo="B6-S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K07-uit" name="OutPort" connectedTo="B6-S07-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K08" name="Ringkabel 8" capacity="6928203.230275509" length="371.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.165474" lon="4.485532"/>
            <point xsi:type="esdl:Point" lat="52.165482" lon="4.485549"/>
            <point xsi:type="esdl:Point" lat="52.165495" lon="4.485536"/>
            <point xsi:type="esdl:Point" lat="52.165536" lon="4.485454"/>
            <point xsi:type="esdl:Point" lat="52.165612" lon="4.485303"/>
            <point xsi:type="esdl:Point" lat="52.165722" lon="4.485116"/>
            <point xsi:type="esdl:Point" lat="52.165737" lon="4.485166"/>
            <point xsi:type="esdl:Point" lat="52.165753" lon="4.48522"/>
            <point xsi:type="esdl:Point" lat="52.165797" lon="4.485356"/>
            <point xsi:type="esdl:Point" lat="52.165803" lon="4.485386"/>
            <point xsi:type="esdl:Point" lat="52.16584" lon="4.485318"/>
            <point xsi:type="esdl:Point" lat="52.165864" lon="4.485348"/>
            <point xsi:type="esdl:Point" lat="52.165878" lon="4.485365"/>
            <point xsi:type="esdl:Point" lat="52.165944" lon="4.485452"/>
            <point xsi:type="esdl:Point" lat="52.165748" lon="4.485191"/>
            <point xsi:type="esdl:Point" lat="52.165742" lon="4.485176"/>
            <point xsi:type="esdl:Point" lat="52.165728" lon="4.485106"/>
            <point xsi:type="esdl:Point" lat="52.165738" lon="4.485081"/>
            <point xsi:type="esdl:Point" lat="52.165849" lon="4.484827"/>
            <point xsi:type="esdl:Point" lat="52.165912" lon="4.484686"/>
            <point xsi:type="esdl:Point" lat="52.165983" lon="4.484544"/>
            <point xsi:type="esdl:Point" lat="52.166043" lon="4.484426"/>
            <point xsi:type="esdl:Point" lat="52.165988" lon="4.484507"/>
            <point xsi:type="esdl:Point" lat="52.165979" lon="4.484496"/>
            <point xsi:type="esdl:Point" lat="52.165967" lon="4.484486"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K08-in" name="InPort" connectedTo="B6-S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K08-uit" name="OutPort" connectedTo="B6-S08-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K09" name="Ringkabel 9" capacity="6928203.230275509" length="275.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.165967" lon="4.484486"/>
            <point xsi:type="esdl:Point" lat="52.165979" lon="4.484496"/>
            <point xsi:type="esdl:Point" lat="52.165988" lon="4.484507"/>
            <point xsi:type="esdl:Point" lat="52.166043" lon="4.484426"/>
            <point xsi:type="esdl:Point" lat="52.165983" lon="4.484544"/>
            <point xsi:type="esdl:Point" lat="52.165912" lon="4.484686"/>
            <point xsi:type="esdl:Point" lat="52.165849" lon="4.484827"/>
            <point xsi:type="esdl:Point" lat="52.165738" lon="4.485081"/>
            <point xsi:type="esdl:Point" lat="52.165728" lon="4.485106"/>
            <point xsi:type="esdl:Point" lat="52.165742" lon="4.485176"/>
            <point xsi:type="esdl:Point" lat="52.165748" lon="4.485191"/>
            <point xsi:type="esdl:Point" lat="52.165944" lon="4.485452"/>
            <point xsi:type="esdl:Point" lat="52.165985" lon="4.485516"/>
            <point xsi:type="esdl:Point" lat="52.165995" lon="4.485613"/>
            <point xsi:type="esdl:Point" lat="52.166001" lon="4.48567"/>
            <point xsi:type="esdl:Point" lat="52.165987" lon="4.485722"/>
            <point xsi:type="esdl:Point" lat="52.165959" lon="4.485765"/>
            <point xsi:type="esdl:Point" lat="52.1659" lon="4.485885"/>
            <point xsi:type="esdl:Point" lat="52.165832" lon="4.486002"/>
            <point xsi:type="esdl:Point" lat="52.165759" lon="4.486069"/>
            <point xsi:type="esdl:Point" lat="52.165703" lon="4.486086"/>
            <point xsi:type="esdl:Point" lat="52.165673" lon="4.486106"/>
            <point xsi:type="esdl:Point" lat="52.165732" lon="4.486474"/>
            <point xsi:type="esdl:Point" lat="52.165713" lon="4.486518"/>
            <point xsi:type="esdl:Point" lat="52.165673" lon="4.486543"/>
            <point xsi:type="esdl:Point" lat="52.165559" lon="4.486573"/>
            <point xsi:type="esdl:Point" lat="52.165516" lon="4.486589"/>
            <point xsi:type="esdl:Point" lat="52.165456" lon="4.486695"/>
            <point xsi:type="esdl:Point" lat="52.165386" lon="4.486839"/>
            <point xsi:type="esdl:Point" lat="52.16532" lon="4.48699"/>
            <point xsi:type="esdl:Point" lat="52.165329" lon="4.487013"/>
            <point xsi:type="esdl:Point" lat="52.165447" lon="4.487152"/>
            <point xsi:type="esdl:Point" lat="52.165475" lon="4.487186"/>
            <point xsi:type="esdl:Point" lat="52.165463" lon="4.487211"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K09-in" name="InPort" connectedTo="B6-S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K09-uit" name="OutPort" connectedTo="B6-S09-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K10" name="Ringkabel 10" capacity="6928203.230275509" length="304.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.165463" lon="4.487211"/>
            <point xsi:type="esdl:Point" lat="52.165475" lon="4.487186"/>
            <point xsi:type="esdl:Point" lat="52.165447" lon="4.487152"/>
            <point xsi:type="esdl:Point" lat="52.165329" lon="4.487013"/>
            <point xsi:type="esdl:Point" lat="52.16532" lon="4.487002"/>
            <point xsi:type="esdl:Point" lat="52.165255" lon="4.487149"/>
            <point xsi:type="esdl:Point" lat="52.165219" lon="4.487231"/>
            <point xsi:type="esdl:Point" lat="52.165166" lon="4.487352"/>
            <point xsi:type="esdl:Point" lat="52.165095" lon="4.487513"/>
            <point xsi:type="esdl:Point" lat="52.164978" lon="4.487769"/>
            <point xsi:type="esdl:Point" lat="52.164916" lon="4.487906"/>
            <point xsi:type="esdl:Point" lat="52.164876" lon="4.487994"/>
            <point xsi:type="esdl:Point" lat="52.164849" lon="4.488091"/>
            <point xsi:type="esdl:Point" lat="52.164846" lon="4.488191"/>
            <point xsi:type="esdl:Point" lat="52.16483" lon="4.48863"/>
            <point xsi:type="esdl:Point" lat="52.164822" lon="4.488904"/>
            <point xsi:type="esdl:Point" lat="52.164817" lon="4.488998"/>
            <point xsi:type="esdl:Point" lat="52.164814" lon="4.489025"/>
            <point xsi:type="esdl:Point" lat="52.164808" lon="4.489128"/>
            <point xsi:type="esdl:Point" lat="52.164814" lon="4.489141"/>
            <point xsi:type="esdl:Point" lat="52.164812" lon="4.489164"/>
            <point xsi:type="esdl:Point" lat="52.164804" lon="4.489303"/>
            <point xsi:type="esdl:Point" lat="52.164802" lon="4.489397"/>
            <point xsi:type="esdl:Point" lat="52.164801" lon="4.48944"/>
            <point xsi:type="esdl:Point" lat="52.1648" lon="4.489471"/>
            <point xsi:type="esdl:Point" lat="52.164795" lon="4.489602"/>
            <point xsi:type="esdl:Point" lat="52.164794" lon="4.489629"/>
            <point xsi:type="esdl:Point" lat="52.164794" lon="4.489654"/>
            <point xsi:type="esdl:Point" lat="52.16481" lon="4.489707"/>
            <point xsi:type="esdl:Point" lat="52.164809" lon="4.489726"/>
            <point xsi:type="esdl:Point" lat="52.164804" lon="4.489901"/>
            <point xsi:type="esdl:Point" lat="52.164769" lon="4.490014"/>
            <point xsi:type="esdl:Point" lat="52.164766" lon="4.490105"/>
            <point xsi:type="esdl:Point" lat="52.164764" lon="4.490169"/>
            <point xsi:type="esdl:Point" lat="52.16476" lon="4.490182"/>
            <point xsi:type="esdl:Point" lat="52.164751" lon="4.490457"/>
            <point xsi:type="esdl:Point" lat="52.164757" lon="4.490553"/>
            <point xsi:type="esdl:Point" lat="52.164755" lon="4.490622"/>
            <point xsi:type="esdl:Point" lat="52.164663" lon="4.490622"/>
            <point xsi:type="esdl:Point" lat="52.164653" lon="4.49064"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K10-in" name="InPort" connectedTo="B6-S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K10-uit" name="OutPort" connectedTo="B6-S10-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K11" name="Ringkabel 11 (netopening)" capacity="6928203.230275509" length="640.0" state="DISABLED">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.164653" lon="4.49064"/>
            <point xsi:type="esdl:Point" lat="52.164663" lon="4.490622"/>
            <point xsi:type="esdl:Point" lat="52.164755" lon="4.490622"/>
            <point xsi:type="esdl:Point" lat="52.164757" lon="4.490553"/>
            <point xsi:type="esdl:Point" lat="52.164757" lon="4.490481"/>
            <point xsi:type="esdl:Point" lat="52.164758" lon="4.490446"/>
            <point xsi:type="esdl:Point" lat="52.164764" lon="4.490253"/>
            <point xsi:type="esdl:Point" lat="52.164782" lon="4.489906"/>
            <point xsi:type="esdl:Point" lat="52.164818" lon="4.489914"/>
            <point xsi:type="esdl:Point" lat="52.164965" lon="4.489918"/>
            <point xsi:type="esdl:Point" lat="52.164987" lon="4.489918"/>
            <point xsi:type="esdl:Point" lat="52.165004" lon="4.489918"/>
            <point xsi:type="esdl:Point" lat="52.165444" lon="4.489926"/>
            <point xsi:type="esdl:Point" lat="52.165569" lon="4.489938"/>
            <point xsi:type="esdl:Point" lat="52.165598" lon="4.489941"/>
            <point xsi:type="esdl:Point" lat="52.165609" lon="4.489946"/>
            <point xsi:type="esdl:Point" lat="52.165651" lon="4.489951"/>
            <point xsi:type="esdl:Point" lat="52.165845" lon="4.489977"/>
            <point xsi:type="esdl:Point" lat="52.165888" lon="4.489979"/>
            <point xsi:type="esdl:Point" lat="52.165931" lon="4.489986"/>
            <point xsi:type="esdl:Point" lat="52.165946" lon="4.489988"/>
            <point xsi:type="esdl:Point" lat="52.165975" lon="4.489991"/>
            <point xsi:type="esdl:Point" lat="52.166026" lon="4.489995"/>
            <point xsi:type="esdl:Point" lat="52.166069" lon="4.49"/>
            <point xsi:type="esdl:Point" lat="52.166082" lon="4.490001"/>
            <point xsi:type="esdl:Point" lat="52.166143" lon="4.490009"/>
            <point xsi:type="esdl:Point" lat="52.166263" lon="4.490016"/>
            <point xsi:type="esdl:Point" lat="52.166304" lon="4.490019"/>
            <point xsi:type="esdl:Point" lat="52.166319" lon="4.490024"/>
            <point xsi:type="esdl:Point" lat="52.166412" lon="4.490028"/>
            <point xsi:type="esdl:Point" lat="52.166492" lon="4.490045"/>
            <point xsi:type="esdl:Point" lat="52.166522" lon="4.490052"/>
            <point xsi:type="esdl:Point" lat="52.166553" lon="4.490059"/>
            <point xsi:type="esdl:Point" lat="52.166611" lon="4.490074"/>
            <point xsi:type="esdl:Point" lat="52.166623" lon="4.489909"/>
            <point xsi:type="esdl:Point" lat="52.166643" lon="4.489628"/>
            <point xsi:type="esdl:Point" lat="52.166643" lon="4.489609"/>
            <point xsi:type="esdl:Point" lat="52.166643" lon="4.489584"/>
            <point xsi:type="esdl:Point" lat="52.166642" lon="4.489566"/>
            <point xsi:type="esdl:Point" lat="52.166661" lon="4.489537"/>
            <point xsi:type="esdl:Point" lat="52.166659" lon="4.489421"/>
            <point xsi:type="esdl:Point" lat="52.166659" lon="4.489381"/>
            <point xsi:type="esdl:Point" lat="52.166659" lon="4.489293"/>
            <point xsi:type="esdl:Point" lat="52.166659" lon="4.489194"/>
            <point xsi:type="esdl:Point" lat="52.166659" lon="4.489169"/>
            <point xsi:type="esdl:Point" lat="52.166692" lon="4.489168"/>
            <point xsi:type="esdl:Point" lat="52.166711" lon="4.489167"/>
            <point xsi:type="esdl:Point" lat="52.166773" lon="4.489164"/>
            <point xsi:type="esdl:Point" lat="52.166811" lon="4.489165"/>
            <point xsi:type="esdl:Point" lat="52.166845" lon="4.489164"/>
            <point xsi:type="esdl:Point" lat="52.166859" lon="4.489169"/>
            <point xsi:type="esdl:Point" lat="52.166889" lon="4.489179"/>
            <point xsi:type="esdl:Point" lat="52.167008" lon="4.489219"/>
            <point xsi:type="esdl:Point" lat="52.167135" lon="4.48926"/>
            <point xsi:type="esdl:Point" lat="52.167155" lon="4.489267"/>
            <point xsi:type="esdl:Point" lat="52.167168" lon="4.489271"/>
            <point xsi:type="esdl:Point" lat="52.167197" lon="4.489281"/>
            <point xsi:type="esdl:Point" lat="52.167217" lon="4.489073"/>
            <point xsi:type="esdl:Point" lat="52.167211" lon="4.488935"/>
            <point xsi:type="esdl:Point" lat="52.167205" lon="4.488755"/>
            <point xsi:type="esdl:Point" lat="52.167193" lon="4.488367"/>
            <point xsi:type="esdl:Point" lat="52.16719" lon="4.488272"/>
            <point xsi:type="esdl:Point" lat="52.167186" lon="4.48816"/>
            <point xsi:type="esdl:Point" lat="52.167183" lon="4.488057"/>
            <point xsi:type="esdl:Point" lat="52.16718" lon="4.487954"/>
            <point xsi:type="esdl:Point" lat="52.167179" lon="4.487938"/>
            <point xsi:type="esdl:Point" lat="52.167177" lon="4.487856"/>
            <point xsi:type="esdl:Point" lat="52.167187" lon="4.487851"/>
            <point xsi:type="esdl:Point" lat="52.16724" lon="4.48782"/>
            <point xsi:type="esdl:Point" lat="52.167276" lon="4.487817"/>
            <point xsi:type="esdl:Point" lat="52.167368" lon="4.487812"/>
            <point xsi:type="esdl:Point" lat="52.167429" lon="4.487817"/>
            <point xsi:type="esdl:Point" lat="52.167474" lon="4.487814"/>
            <point xsi:type="esdl:Point" lat="52.167507" lon="4.487812"/>
            <point xsi:type="esdl:Point" lat="52.167541" lon="4.487742"/>
            <point xsi:type="esdl:Point" lat="52.167632" lon="4.487551"/>
            <point xsi:type="esdl:Point" lat="52.167689" lon="4.487454"/>
            <point xsi:type="esdl:Point" lat="52.167691" lon="4.487411"/>
            <point xsi:type="esdl:Point" lat="52.167698" lon="4.487397"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K11-in" name="InPort" connectedTo="B6-S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K11-uit" name="OutPort" connectedTo="B6-S11-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K12" name="Ringkabel 12" capacity="6928203.230275509" length="395.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.167698" lon="4.487397"/>
            <point xsi:type="esdl:Point" lat="52.167691" lon="4.487411"/>
            <point xsi:type="esdl:Point" lat="52.167689" lon="4.487454"/>
            <point xsi:type="esdl:Point" lat="52.167632" lon="4.487551"/>
            <point xsi:type="esdl:Point" lat="52.167541" lon="4.487742"/>
            <point xsi:type="esdl:Point" lat="52.167507" lon="4.487812"/>
            <point xsi:type="esdl:Point" lat="52.167474" lon="4.487814"/>
            <point xsi:type="esdl:Point" lat="52.167429" lon="4.487817"/>
            <point xsi:type="esdl:Point" lat="52.167373" lon="4.48782"/>
            <point xsi:type="esdl:Point" lat="52.167276" lon="4.487817"/>
            <point xsi:type="esdl:Point" lat="52.16724" lon="4.48782"/>
            <point xsi:type="esdl:Point" lat="52.167187" lon="4.487851"/>
            <point xsi:type="esdl:Point" lat="52.167177" lon="4.487856"/>
            <point xsi:type="esdl:Point" lat="52.167179" lon="4.487938"/>
            <point xsi:type="esdl:Point" lat="52.16718" lon="4.487954"/>
            <point xsi:type="esdl:Point" lat="52.167183" lon="4.488057"/>
            <point xsi:type="esdl:Point" lat="52.167186" lon="4.48816"/>
            <point xsi:type="esdl:Point" lat="52.16719" lon="4.488272"/>
            <point xsi:type="esdl:Point" lat="52.167193" lon="4.488367"/>
            <point xsi:type="esdl:Point" lat="52.167205" lon="4.488755"/>
            <point xsi:type="esdl:Point" lat="52.167211" lon="4.488935"/>
            <point xsi:type="esdl:Point" lat="52.167217" lon="4.489073"/>
            <point xsi:type="esdl:Point" lat="52.167197" lon="4.489281"/>
            <point xsi:type="esdl:Point" lat="52.167225" lon="4.489292"/>
            <point xsi:type="esdl:Point" lat="52.16724" lon="4.489296"/>
            <point xsi:type="esdl:Point" lat="52.16729" lon="4.48931"/>
            <point xsi:type="esdl:Point" lat="52.167398" lon="4.489347"/>
            <point xsi:type="esdl:Point" lat="52.167449" lon="4.489364"/>
            <point xsi:type="esdl:Point" lat="52.167511" lon="4.48938"/>
            <point xsi:type="esdl:Point" lat="52.167646" lon="4.489408"/>
            <point xsi:type="esdl:Point" lat="52.167851" lon="4.48945"/>
            <point xsi:type="esdl:Point" lat="52.167896" lon="4.489465"/>
            <point xsi:type="esdl:Point" lat="52.167907" lon="4.489464"/>
            <point xsi:type="esdl:Point" lat="52.167988" lon="4.4895"/>
            <point xsi:type="esdl:Point" lat="52.167998" lon="4.489506"/>
            <point xsi:type="esdl:Point" lat="52.168134" lon="4.489566"/>
            <point xsi:type="esdl:Point" lat="52.168217" lon="4.489603"/>
            <point xsi:type="esdl:Point" lat="52.168355" lon="4.48966"/>
            <point xsi:type="esdl:Point" lat="52.168478" lon="4.489717"/>
            <point xsi:type="esdl:Point" lat="52.168474" lon="4.489738"/>
            <point xsi:type="esdl:Point" lat="52.168474" lon="4.489764"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K12-in" name="InPort" connectedTo="B6-S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K12-uit" name="OutPort" connectedTo="B6-S12-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K13" name="Ringkabel 13" capacity="6928203.230275509" length="320.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.168474" lon="4.489764"/>
            <point xsi:type="esdl:Point" lat="52.168474" lon="4.489738"/>
            <point xsi:type="esdl:Point" lat="52.168478" lon="4.489717"/>
            <point xsi:type="esdl:Point" lat="52.168355" lon="4.48966"/>
            <point xsi:type="esdl:Point" lat="52.168217" lon="4.489603"/>
            <point xsi:type="esdl:Point" lat="52.168134" lon="4.489566"/>
            <point xsi:type="esdl:Point" lat="52.167998" lon="4.489506"/>
            <point xsi:type="esdl:Point" lat="52.167988" lon="4.4895"/>
            <point xsi:type="esdl:Point" lat="52.167907" lon="4.489464"/>
            <point xsi:type="esdl:Point" lat="52.167896" lon="4.489465"/>
            <point xsi:type="esdl:Point" lat="52.167851" lon="4.48945"/>
            <point xsi:type="esdl:Point" lat="52.167646" lon="4.489408"/>
            <point xsi:type="esdl:Point" lat="52.167511" lon="4.48938"/>
            <point xsi:type="esdl:Point" lat="52.167449" lon="4.489364"/>
            <point xsi:type="esdl:Point" lat="52.167398" lon="4.489347"/>
            <point xsi:type="esdl:Point" lat="52.16729" lon="4.48931"/>
            <point xsi:type="esdl:Point" lat="52.16724" lon="4.489296"/>
            <point xsi:type="esdl:Point" lat="52.167225" lon="4.489292"/>
            <point xsi:type="esdl:Point" lat="52.167197" lon="4.489281"/>
            <point xsi:type="esdl:Point" lat="52.167168" lon="4.489271"/>
            <point xsi:type="esdl:Point" lat="52.167155" lon="4.489267"/>
            <point xsi:type="esdl:Point" lat="52.167135" lon="4.48926"/>
            <point xsi:type="esdl:Point" lat="52.167008" lon="4.489219"/>
            <point xsi:type="esdl:Point" lat="52.166889" lon="4.489179"/>
            <point xsi:type="esdl:Point" lat="52.166859" lon="4.489169"/>
            <point xsi:type="esdl:Point" lat="52.166845" lon="4.489164"/>
            <point xsi:type="esdl:Point" lat="52.166811" lon="4.489165"/>
            <point xsi:type="esdl:Point" lat="52.166773" lon="4.489164"/>
            <point xsi:type="esdl:Point" lat="52.166711" lon="4.489167"/>
            <point xsi:type="esdl:Point" lat="52.166692" lon="4.489168"/>
            <point xsi:type="esdl:Point" lat="52.166659" lon="4.489169"/>
            <point xsi:type="esdl:Point" lat="52.166659" lon="4.489194"/>
            <point xsi:type="esdl:Point" lat="52.166659" lon="4.489293"/>
            <point xsi:type="esdl:Point" lat="52.166659" lon="4.489381"/>
            <point xsi:type="esdl:Point" lat="52.166659" lon="4.489421"/>
            <point xsi:type="esdl:Point" lat="52.166661" lon="4.489537"/>
            <point xsi:type="esdl:Point" lat="52.166642" lon="4.489566"/>
            <point xsi:type="esdl:Point" lat="52.166643" lon="4.489584"/>
            <point xsi:type="esdl:Point" lat="52.166643" lon="4.489609"/>
            <point xsi:type="esdl:Point" lat="52.166643" lon="4.489628"/>
            <point xsi:type="esdl:Point" lat="52.166623" lon="4.489909"/>
            <point xsi:type="esdl:Point" lat="52.166611" lon="4.490074"/>
            <point xsi:type="esdl:Point" lat="52.166553" lon="4.490059"/>
            <point xsi:type="esdl:Point" lat="52.166646" lon="4.490086"/>
            <point xsi:type="esdl:Point" lat="52.166694" lon="4.4901"/>
            <point xsi:type="esdl:Point" lat="52.166761" lon="4.49012"/>
            <point xsi:type="esdl:Point" lat="52.166783" lon="4.490127"/>
            <point xsi:type="esdl:Point" lat="52.166844" lon="4.490144"/>
            <point xsi:type="esdl:Point" lat="52.166877" lon="4.490154"/>
            <point xsi:type="esdl:Point" lat="52.166874" lon="4.490173"/>
            <point xsi:type="esdl:Point" lat="52.166874" lon="4.490244"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K13-in" name="InPort" connectedTo="B6-S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K13-uit" name="OutPort" connectedTo="B6-S13-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K14" name="Ringkabel 14" capacity="6928203.230275509" length="554.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.166874" lon="4.490244"/>
            <point xsi:type="esdl:Point" lat="52.166888" lon="4.490158"/>
            <point xsi:type="esdl:Point" lat="52.166943" lon="4.490176"/>
            <point xsi:type="esdl:Point" lat="52.166975" lon="4.490185"/>
            <point xsi:type="esdl:Point" lat="52.167074" lon="4.490211"/>
            <point xsi:type="esdl:Point" lat="52.16709" lon="4.490215"/>
            <point xsi:type="esdl:Point" lat="52.167104" lon="4.490218"/>
            <point xsi:type="esdl:Point" lat="52.167319" lon="4.490267"/>
            <point xsi:type="esdl:Point" lat="52.167329" lon="4.490241"/>
            <point xsi:type="esdl:Point" lat="52.167362" lon="4.490251"/>
            <point xsi:type="esdl:Point" lat="52.16742" lon="4.490297"/>
            <point xsi:type="esdl:Point" lat="52.167493" lon="4.490316"/>
            <point xsi:type="esdl:Point" lat="52.16755" lon="4.49033"/>
            <point xsi:type="esdl:Point" lat="52.167698" lon="4.490368"/>
            <point xsi:type="esdl:Point" lat="52.167805" lon="4.490398"/>
            <point xsi:type="esdl:Point" lat="52.167855" lon="4.490412"/>
            <point xsi:type="esdl:Point" lat="52.167936" lon="4.490439"/>
            <point xsi:type="esdl:Point" lat="52.168102" lon="4.49051"/>
            <point xsi:type="esdl:Point" lat="52.168191" lon="4.490547"/>
            <point xsi:type="esdl:Point" lat="52.168211" lon="4.490556"/>
            <point xsi:type="esdl:Point" lat="52.168227" lon="4.490567"/>
            <point xsi:type="esdl:Point" lat="52.168242" lon="4.490578"/>
            <point xsi:type="esdl:Point" lat="52.168271" lon="4.4906"/>
            <point xsi:type="esdl:Point" lat="52.168327" lon="4.490639"/>
            <point xsi:type="esdl:Point" lat="52.168416" lon="4.490709"/>
            <point xsi:type="esdl:Point" lat="52.168458" lon="4.490736"/>
            <point xsi:type="esdl:Point" lat="52.168489" lon="4.490753"/>
            <point xsi:type="esdl:Point" lat="52.168525" lon="4.490759"/>
            <point xsi:type="esdl:Point" lat="52.168573" lon="4.490763"/>
            <point xsi:type="esdl:Point" lat="52.168583" lon="4.490771"/>
            <point xsi:type="esdl:Point" lat="52.168626" lon="4.490804"/>
            <point xsi:type="esdl:Point" lat="52.168687" lon="4.490849"/>
            <point xsi:type="esdl:Point" lat="52.168702" lon="4.49086"/>
            <point xsi:type="esdl:Point" lat="52.16872" lon="4.49087"/>
            <point xsi:type="esdl:Point" lat="52.168729" lon="4.490876"/>
            <point xsi:type="esdl:Point" lat="52.168745" lon="4.490889"/>
            <point xsi:type="esdl:Point" lat="52.168758" lon="4.4909"/>
            <point xsi:type="esdl:Point" lat="52.16878" lon="4.490916"/>
            <point xsi:type="esdl:Point" lat="52.168836" lon="4.490951"/>
            <point xsi:type="esdl:Point" lat="52.168868" lon="4.490975"/>
            <point xsi:type="esdl:Point" lat="52.168876" lon="4.490981"/>
            <point xsi:type="esdl:Point" lat="52.168939" lon="4.491081"/>
            <point xsi:type="esdl:Point" lat="52.16895" lon="4.491098"/>
            <point xsi:type="esdl:Point" lat="52.168971" lon="4.491131"/>
            <point xsi:type="esdl:Point" lat="52.168982" lon="4.491149"/>
            <point xsi:type="esdl:Point" lat="52.168998" lon="4.491179"/>
            <point xsi:type="esdl:Point" lat="52.169008" lon="4.491198"/>
            <point xsi:type="esdl:Point" lat="52.169037" lon="4.491164"/>
            <point xsi:type="esdl:Point" lat="52.169081" lon="4.491007"/>
            <point xsi:type="esdl:Point" lat="52.169087" lon="4.490983"/>
            <point xsi:type="esdl:Point" lat="52.169124" lon="4.490849"/>
            <point xsi:type="esdl:Point" lat="52.169204" lon="4.490558"/>
            <point xsi:type="esdl:Point" lat="52.169212" lon="4.490523"/>
            <point xsi:type="esdl:Point" lat="52.169218" lon="4.490481"/>
            <point xsi:type="esdl:Point" lat="52.169258" lon="4.490328"/>
            <point xsi:type="esdl:Point" lat="52.169279" lon="4.490248"/>
            <point xsi:type="esdl:Point" lat="52.169315" lon="4.490111"/>
            <point xsi:type="esdl:Point" lat="52.169351" lon="4.489975"/>
            <point xsi:type="esdl:Point" lat="52.169392" lon="4.489814"/>
            <point xsi:type="esdl:Point" lat="52.169403" lon="4.489773"/>
            <point xsi:type="esdl:Point" lat="52.169409" lon="4.489753"/>
            <point xsi:type="esdl:Point" lat="52.169441" lon="4.489657"/>
            <point xsi:type="esdl:Point" lat="52.169453" lon="4.489611"/>
            <point xsi:type="esdl:Point" lat="52.169482" lon="4.489509"/>
            <point xsi:type="esdl:Point" lat="52.169523" lon="4.489397"/>
            <point xsi:type="esdl:Point" lat="52.169545" lon="4.489328"/>
            <point xsi:type="esdl:Point" lat="52.169565" lon="4.489282"/>
            <point xsi:type="esdl:Point" lat="52.1696" lon="4.48921"/>
            <point xsi:type="esdl:Point" lat="52.169638" lon="4.489136"/>
            <point xsi:type="esdl:Point" lat="52.169702" lon="4.489005"/>
            <point xsi:type="esdl:Point" lat="52.169733" lon="4.488942"/>
            <point xsi:type="esdl:Point" lat="52.169749" lon="4.488906"/>
            <point xsi:type="esdl:Point" lat="52.169754" lon="4.488889"/>
            <point xsi:type="esdl:Point" lat="52.169763" lon="4.488804"/>
            <point xsi:type="esdl:Point" lat="52.169823" lon="4.488772"/>
            <point xsi:type="esdl:Point" lat="52.169889" lon="4.488725"/>
            <point xsi:type="esdl:Point" lat="52.169934" lon="4.488693"/>
            <point xsi:type="esdl:Point" lat="52.16996" lon="4.488669"/>
            <point xsi:type="esdl:Point" lat="52.169984" lon="4.488646"/>
            <point xsi:type="esdl:Point" lat="52.170106" lon="4.488562"/>
            <point xsi:type="esdl:Point" lat="52.170129" lon="4.488561"/>
            <point xsi:type="esdl:Point" lat="52.170184" lon="4.488559"/>
            <point xsi:type="esdl:Point" lat="52.170238" lon="4.488552"/>
            <point xsi:type="esdl:Point" lat="52.170344" lon="4.488539"/>
            <point xsi:type="esdl:Point" lat="52.170445" lon="4.488527"/>
            <point xsi:type="esdl:Point" lat="52.170477" lon="4.488537"/>
            <point xsi:type="esdl:Point" lat="52.17049" lon="4.488535"/>
            <point xsi:type="esdl:Point" lat="52.170515" lon="4.488496"/>
            <point xsi:type="esdl:Point" lat="52.170531" lon="4.488472"/>
            <point xsi:type="esdl:Point" lat="52.170596" lon="4.48833"/>
            <point xsi:type="esdl:Point" lat="52.170662" lon="4.488196"/>
            <point xsi:type="esdl:Point" lat="52.170749" lon="4.488153"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K14-in" name="InPort" connectedTo="B6-S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K14-uit" name="OutPort" connectedTo="B6-S14-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K15" name="Ringkabel 15" capacity="6928203.230275509" length="325.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.170749" lon="4.488153"/>
            <point xsi:type="esdl:Point" lat="52.170662" lon="4.488196"/>
            <point xsi:type="esdl:Point" lat="52.170596" lon="4.48833"/>
            <point xsi:type="esdl:Point" lat="52.170531" lon="4.488472"/>
            <point xsi:type="esdl:Point" lat="52.170515" lon="4.488496"/>
            <point xsi:type="esdl:Point" lat="52.170504" lon="4.488521"/>
            <point xsi:type="esdl:Point" lat="52.170477" lon="4.488537"/>
            <point xsi:type="esdl:Point" lat="52.170445" lon="4.488527"/>
            <point xsi:type="esdl:Point" lat="52.170399" lon="4.48851"/>
            <point xsi:type="esdl:Point" lat="52.170366" lon="4.488495"/>
            <point xsi:type="esdl:Point" lat="52.170327" lon="4.488469"/>
            <point xsi:type="esdl:Point" lat="52.170289" lon="4.488441"/>
            <point xsi:type="esdl:Point" lat="52.170256" lon="4.48841"/>
            <point xsi:type="esdl:Point" lat="52.170222" lon="4.488371"/>
            <point xsi:type="esdl:Point" lat="52.170186" lon="4.48833"/>
            <point xsi:type="esdl:Point" lat="52.170164" lon="4.488301"/>
            <point xsi:type="esdl:Point" lat="52.170151" lon="4.488281"/>
            <point xsi:type="esdl:Point" lat="52.170129" lon="4.488251"/>
            <point xsi:type="esdl:Point" lat="52.170096" lon="4.488209"/>
            <point xsi:type="esdl:Point" lat="52.170066" lon="4.488166"/>
            <point xsi:type="esdl:Point" lat="52.170049" lon="4.488147"/>
            <point xsi:type="esdl:Point" lat="52.170019" lon="4.48811"/>
            <point xsi:type="esdl:Point" lat="52.169985" lon="4.488065"/>
            <point xsi:type="esdl:Point" lat="52.169961" lon="4.488034"/>
            <point xsi:type="esdl:Point" lat="52.169922" lon="4.487986"/>
            <point xsi:type="esdl:Point" lat="52.169883" lon="4.487936"/>
            <point xsi:type="esdl:Point" lat="52.169849" lon="4.487894"/>
            <point xsi:type="esdl:Point" lat="52.169809" lon="4.487844"/>
            <point xsi:type="esdl:Point" lat="52.169772" lon="4.487796"/>
            <point xsi:type="esdl:Point" lat="52.169733" lon="4.487746"/>
            <point xsi:type="esdl:Point" lat="52.169701" lon="4.487705"/>
            <point xsi:type="esdl:Point" lat="52.169654" lon="4.487654"/>
            <point xsi:type="esdl:Point" lat="52.169596" lon="4.487525"/>
            <point xsi:type="esdl:Point" lat="52.169546" lon="4.48744"/>
            <point xsi:type="esdl:Point" lat="52.169489" lon="4.487368"/>
            <point xsi:type="esdl:Point" lat="52.169242" lon="4.487132"/>
            <point xsi:type="esdl:Point" lat="52.169072" lon="4.486912"/>
            <point xsi:type="esdl:Point" lat="52.169064" lon="4.486893"/>
            <point xsi:type="esdl:Point" lat="52.169054" lon="4.486865"/>
            <point xsi:type="esdl:Point" lat="52.169036" lon="4.486858"/>
            <point xsi:type="esdl:Point" lat="52.168797" lon="4.486557"/>
            <point xsi:type="esdl:Point" lat="52.16878" lon="4.486536"/>
            <point xsi:type="esdl:Point" lat="52.168709" lon="4.486438"/>
            <point xsi:type="esdl:Point" lat="52.168772" lon="4.486269"/>
            <point xsi:type="esdl:Point" lat="52.168797" lon="4.486158"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K15-in" name="InPort" connectedTo="B6-S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K15-uit" name="OutPort" connectedTo="B6-S15-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K16" name="Ringkabel 16" capacity="6928203.230275509" length="953.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.168797" lon="4.486158"/>
            <point xsi:type="esdl:Point" lat="52.16884" lon="4.486133"/>
            <point xsi:type="esdl:Point" lat="52.168852" lon="4.486108"/>
            <point xsi:type="esdl:Point" lat="52.168885" lon="4.486029"/>
            <point xsi:type="esdl:Point" lat="52.168892" lon="4.485991"/>
            <point xsi:type="esdl:Point" lat="52.168883" lon="4.48598"/>
            <point xsi:type="esdl:Point" lat="52.168791" lon="4.485882"/>
            <point xsi:type="esdl:Point" lat="52.168753" lon="4.48584"/>
            <point xsi:type="esdl:Point" lat="52.168705" lon="4.48579"/>
            <point xsi:type="esdl:Point" lat="52.168677" lon="4.485757"/>
            <point xsi:type="esdl:Point" lat="52.168654" lon="4.485742"/>
            <point xsi:type="esdl:Point" lat="52.168693" lon="4.485786"/>
            <point xsi:type="esdl:Point" lat="52.168711" lon="4.485806"/>
            <point xsi:type="esdl:Point" lat="52.168722" lon="4.485816"/>
            <point xsi:type="esdl:Point" lat="52.168763" lon="4.485863"/>
            <point xsi:type="esdl:Point" lat="52.168663" lon="4.485815"/>
            <point xsi:type="esdl:Point" lat="52.168659" lon="4.485783"/>
            <point xsi:type="esdl:Point" lat="52.16866" lon="4.485761"/>
            <point xsi:type="esdl:Point" lat="52.168644" lon="4.485755"/>
            <point xsi:type="esdl:Point" lat="52.168616" lon="4.485786"/>
            <point xsi:type="esdl:Point" lat="52.168561" lon="4.485856"/>
            <point xsi:type="esdl:Point" lat="52.168528" lon="4.485899"/>
            <point xsi:type="esdl:Point" lat="52.168502" lon="4.485933"/>
            <point xsi:type="esdl:Point" lat="52.16827" lon="4.486277"/>
            <point xsi:type="esdl:Point" lat="52.168185" lon="4.486416"/>
            <point xsi:type="esdl:Point" lat="52.168086" lon="4.486577"/>
            <point xsi:type="esdl:Point" lat="52.167987" lon="4.486778"/>
            <point xsi:type="esdl:Point" lat="52.16794" lon="4.486874"/>
            <point xsi:type="esdl:Point" lat="52.167922" lon="4.486901"/>
            <point xsi:type="esdl:Point" lat="52.167977" lon="4.486776"/>
            <point xsi:type="esdl:Point" lat="52.167995" lon="4.48674"/>
            <point xsi:type="esdl:Point" lat="52.16802" lon="4.486692"/>
            <point xsi:type="esdl:Point" lat="52.168039" lon="4.486653"/>
            <point xsi:type="esdl:Point" lat="52.168055" lon="4.486622"/>
            <point xsi:type="esdl:Point" lat="52.168067" lon="4.486598"/>
            <point xsi:type="esdl:Point" lat="52.168076" lon="4.486578"/>
            <point xsi:type="esdl:Point" lat="52.168083" lon="4.486563"/>
            <point xsi:type="esdl:Point" lat="52.168089" lon="4.48655"/>
            <point xsi:type="esdl:Point" lat="52.168132" lon="4.486399"/>
            <point xsi:type="esdl:Point" lat="52.168142" lon="4.486329"/>
            <point xsi:type="esdl:Point" lat="52.168145" lon="4.486311"/>
            <point xsi:type="esdl:Point" lat="52.168149" lon="4.48629"/>
            <point xsi:type="esdl:Point" lat="52.168153" lon="4.486265"/>
            <point xsi:type="esdl:Point" lat="52.168159" lon="4.486236"/>
            <point xsi:type="esdl:Point" lat="52.168165" lon="4.486202"/>
            <point xsi:type="esdl:Point" lat="52.168173" lon="4.486162"/>
            <point xsi:type="esdl:Point" lat="52.168183" lon="4.486116"/>
            <point xsi:type="esdl:Point" lat="52.168194" lon="4.486062"/>
            <point xsi:type="esdl:Point" lat="52.168214" lon="4.48597"/>
            <point xsi:type="esdl:Point" lat="52.168051" lon="4.485756"/>
            <point xsi:type="esdl:Point" lat="52.168022" lon="4.485721"/>
            <point xsi:type="esdl:Point" lat="52.168001" lon="4.485696"/>
            <point xsi:type="esdl:Point" lat="52.167982" lon="4.485674"/>
            <point xsi:type="esdl:Point" lat="52.167965" lon="4.485653"/>
            <point xsi:type="esdl:Point" lat="52.16795" lon="4.485634"/>
            <point xsi:type="esdl:Point" lat="52.167936" lon="4.485616"/>
            <point xsi:type="esdl:Point" lat="52.167923" lon="4.4856"/>
            <point xsi:type="esdl:Point" lat="52.167912" lon="4.485586"/>
            <point xsi:type="esdl:Point" lat="52.167901" lon="4.485572"/>
            <point xsi:type="esdl:Point" lat="52.167892" lon="4.485559"/>
            <point xsi:type="esdl:Point" lat="52.167883" lon="4.485548"/>
            <point xsi:type="esdl:Point" lat="52.167848" lon="4.485502"/>
            <point xsi:type="esdl:Point" lat="52.167838" lon="4.48549"/>
            <point xsi:type="esdl:Point" lat="52.167829" lon="4.485478"/>
            <point xsi:type="esdl:Point" lat="52.167819" lon="4.485465"/>
            <point xsi:type="esdl:Point" lat="52.167809" lon="4.485452"/>
            <point xsi:type="esdl:Point" lat="52.167798" lon="4.485439"/>
            <point xsi:type="esdl:Point" lat="52.167788" lon="4.485425"/>
            <point xsi:type="esdl:Point" lat="52.167777" lon="4.485412"/>
            <point xsi:type="esdl:Point" lat="52.167766" lon="4.485398"/>
            <point xsi:type="esdl:Point" lat="52.167755" lon="4.485384"/>
            <point xsi:type="esdl:Point" lat="52.167743" lon="4.48537"/>
            <point xsi:type="esdl:Point" lat="52.167732" lon="4.485355"/>
            <point xsi:type="esdl:Point" lat="52.16772" lon="4.485341"/>
            <point xsi:type="esdl:Point" lat="52.167709" lon="4.485327"/>
            <point xsi:type="esdl:Point" lat="52.167697" lon="4.485313"/>
            <point xsi:type="esdl:Point" lat="52.167685" lon="4.485299"/>
            <point xsi:type="esdl:Point" lat="52.167674" lon="4.485285"/>
            <point xsi:type="esdl:Point" lat="52.16765" lon="4.485258"/>
            <point xsi:type="esdl:Point" lat="52.167637" lon="4.485243"/>
            <point xsi:type="esdl:Point" lat="52.167623" lon="4.485226"/>
            <point xsi:type="esdl:Point" lat="52.167608" lon="4.485208"/>
            <point xsi:type="esdl:Point" lat="52.167594" lon="4.48519"/>
            <point xsi:type="esdl:Point" lat="52.167518" lon="4.485033"/>
            <point xsi:type="esdl:Point" lat="52.167513" lon="4.485004"/>
            <point xsi:type="esdl:Point" lat="52.167452" lon="4.484922"/>
            <point xsi:type="esdl:Point" lat="52.167377" lon="4.484815"/>
            <point xsi:type="esdl:Point" lat="52.167059" lon="4.48443"/>
            <point xsi:type="esdl:Point" lat="52.16706" lon="4.484356"/>
            <point xsi:type="esdl:Point" lat="52.167076" lon="4.484334"/>
            <point xsi:type="esdl:Point" lat="52.167109" lon="4.484264"/>
            <point xsi:type="esdl:Point" lat="52.167128" lon="4.484225"/>
            <point xsi:type="esdl:Point" lat="52.167163" lon="4.484156"/>
            <point xsi:type="esdl:Point" lat="52.167196" lon="4.484085"/>
            <point xsi:type="esdl:Point" lat="52.167227" lon="4.484027"/>
            <point xsi:type="esdl:Point" lat="52.167237" lon="4.484008"/>
            <point xsi:type="esdl:Point" lat="52.167236" lon="4.483987"/>
            <point xsi:type="esdl:Point" lat="52.16719" lon="4.483868"/>
            <point xsi:type="esdl:Point" lat="52.167131" lon="4.483793"/>
            <point xsi:type="esdl:Point" lat="52.167102" lon="4.483797"/>
            <point xsi:type="esdl:Point" lat="52.166917" lon="4.483565"/>
            <point xsi:type="esdl:Point" lat="52.166952" lon="4.483481"/>
            <point xsi:type="esdl:Point" lat="52.166906" lon="4.483489"/>
            <point xsi:type="esdl:Point" lat="52.166896" lon="4.483518"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K16-in" name="InPort" connectedTo="B6-S15-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K16-uit" name="OutPort" connectedTo="B6-S16-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K17" name="Ringkabel 17" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.166896" lon="4.483518"/>
            <point xsi:type="esdl:Point" lat="52.166906" lon="4.483489"/>
            <point xsi:type="esdl:Point" lat="52.166895" lon="4.48351"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K17-in" name="InPort" connectedTo="B6-S16-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K17-uit" name="OutPort" connectedTo="B6-S17-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K18" name="Ringkabel 18" capacity="6928203.230275509" length="1239.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.166895" lon="4.48351"/>
            <point xsi:type="esdl:Point" lat="52.166906" lon="4.483489"/>
            <point xsi:type="esdl:Point" lat="52.166952" lon="4.483481"/>
            <point xsi:type="esdl:Point" lat="52.166912" lon="4.483557"/>
            <point xsi:type="esdl:Point" lat="52.167102" lon="4.483797"/>
            <point xsi:type="esdl:Point" lat="52.167131" lon="4.483793"/>
            <point xsi:type="esdl:Point" lat="52.16719" lon="4.483868"/>
            <point xsi:type="esdl:Point" lat="52.167236" lon="4.483987"/>
            <point xsi:type="esdl:Point" lat="52.167237" lon="4.484008"/>
            <point xsi:type="esdl:Point" lat="52.167227" lon="4.484027"/>
            <point xsi:type="esdl:Point" lat="52.167196" lon="4.484085"/>
            <point xsi:type="esdl:Point" lat="52.167163" lon="4.484156"/>
            <point xsi:type="esdl:Point" lat="52.167128" lon="4.484225"/>
            <point xsi:type="esdl:Point" lat="52.167109" lon="4.484264"/>
            <point xsi:type="esdl:Point" lat="52.167076" lon="4.484334"/>
            <point xsi:type="esdl:Point" lat="52.16706" lon="4.484356"/>
            <point xsi:type="esdl:Point" lat="52.167059" lon="4.48443"/>
            <point xsi:type="esdl:Point" lat="52.167377" lon="4.484815"/>
            <point xsi:type="esdl:Point" lat="52.167452" lon="4.484922"/>
            <point xsi:type="esdl:Point" lat="52.167513" lon="4.485004"/>
            <point xsi:type="esdl:Point" lat="52.167518" lon="4.485033"/>
            <point xsi:type="esdl:Point" lat="52.167594" lon="4.48519"/>
            <point xsi:type="esdl:Point" lat="52.167608" lon="4.485208"/>
            <point xsi:type="esdl:Point" lat="52.167623" lon="4.485226"/>
            <point xsi:type="esdl:Point" lat="52.167637" lon="4.485243"/>
            <point xsi:type="esdl:Point" lat="52.16765" lon="4.485258"/>
            <point xsi:type="esdl:Point" lat="52.167674" lon="4.485285"/>
            <point xsi:type="esdl:Point" lat="52.167685" lon="4.485299"/>
            <point xsi:type="esdl:Point" lat="52.167697" lon="4.485313"/>
            <point xsi:type="esdl:Point" lat="52.167709" lon="4.485327"/>
            <point xsi:type="esdl:Point" lat="52.16772" lon="4.485341"/>
            <point xsi:type="esdl:Point" lat="52.167732" lon="4.485355"/>
            <point xsi:type="esdl:Point" lat="52.167743" lon="4.48537"/>
            <point xsi:type="esdl:Point" lat="52.167755" lon="4.485384"/>
            <point xsi:type="esdl:Point" lat="52.167766" lon="4.485398"/>
            <point xsi:type="esdl:Point" lat="52.167777" lon="4.485412"/>
            <point xsi:type="esdl:Point" lat="52.167788" lon="4.485425"/>
            <point xsi:type="esdl:Point" lat="52.167798" lon="4.485439"/>
            <point xsi:type="esdl:Point" lat="52.167809" lon="4.485452"/>
            <point xsi:type="esdl:Point" lat="52.167819" lon="4.485465"/>
            <point xsi:type="esdl:Point" lat="52.167829" lon="4.485478"/>
            <point xsi:type="esdl:Point" lat="52.167838" lon="4.48549"/>
            <point xsi:type="esdl:Point" lat="52.167848" lon="4.485502"/>
            <point xsi:type="esdl:Point" lat="52.167883" lon="4.485548"/>
            <point xsi:type="esdl:Point" lat="52.167892" lon="4.485559"/>
            <point xsi:type="esdl:Point" lat="52.167901" lon="4.485572"/>
            <point xsi:type="esdl:Point" lat="52.167912" lon="4.485586"/>
            <point xsi:type="esdl:Point" lat="52.167923" lon="4.4856"/>
            <point xsi:type="esdl:Point" lat="52.167936" lon="4.485616"/>
            <point xsi:type="esdl:Point" lat="52.16795" lon="4.485634"/>
            <point xsi:type="esdl:Point" lat="52.167965" lon="4.485653"/>
            <point xsi:type="esdl:Point" lat="52.167982" lon="4.485674"/>
            <point xsi:type="esdl:Point" lat="52.168001" lon="4.485696"/>
            <point xsi:type="esdl:Point" lat="52.168022" lon="4.485721"/>
            <point xsi:type="esdl:Point" lat="52.168044" lon="4.485747"/>
            <point xsi:type="esdl:Point" lat="52.168214" lon="4.48597"/>
            <point xsi:type="esdl:Point" lat="52.168194" lon="4.486062"/>
            <point xsi:type="esdl:Point" lat="52.168183" lon="4.486116"/>
            <point xsi:type="esdl:Point" lat="52.168173" lon="4.486162"/>
            <point xsi:type="esdl:Point" lat="52.168165" lon="4.486202"/>
            <point xsi:type="esdl:Point" lat="52.168159" lon="4.486236"/>
            <point xsi:type="esdl:Point" lat="52.168153" lon="4.486265"/>
            <point xsi:type="esdl:Point" lat="52.168149" lon="4.48629"/>
            <point xsi:type="esdl:Point" lat="52.168145" lon="4.486311"/>
            <point xsi:type="esdl:Point" lat="52.168142" lon="4.486329"/>
            <point xsi:type="esdl:Point" lat="52.168139" lon="4.486345"/>
            <point xsi:type="esdl:Point" lat="52.16813" lon="4.486416"/>
            <point xsi:type="esdl:Point" lat="52.168083" lon="4.486563"/>
            <point xsi:type="esdl:Point" lat="52.168076" lon="4.486578"/>
            <point xsi:type="esdl:Point" lat="52.168067" lon="4.486598"/>
            <point xsi:type="esdl:Point" lat="52.168055" lon="4.486622"/>
            <point xsi:type="esdl:Point" lat="52.168039" lon="4.486653"/>
            <point xsi:type="esdl:Point" lat="52.16802" lon="4.486692"/>
            <point xsi:type="esdl:Point" lat="52.167995" lon="4.48674"/>
            <point xsi:type="esdl:Point" lat="52.167977" lon="4.486776"/>
            <point xsi:type="esdl:Point" lat="52.167922" lon="4.486901"/>
            <point xsi:type="esdl:Point" lat="52.167921" lon="4.486997"/>
            <point xsi:type="esdl:Point" lat="52.167916" lon="4.487068"/>
            <point xsi:type="esdl:Point" lat="52.167921" lon="4.487122"/>
            <point xsi:type="esdl:Point" lat="52.167923" lon="4.48716"/>
            <point xsi:type="esdl:Point" lat="52.16794" lon="4.48726"/>
            <point xsi:type="esdl:Point" lat="52.167954" lon="4.487332"/>
            <point xsi:type="esdl:Point" lat="52.16799" lon="4.487387"/>
            <point xsi:type="esdl:Point" lat="52.168007" lon="4.48742"/>
            <point xsi:type="esdl:Point" lat="52.168232" lon="4.487701"/>
            <point xsi:type="esdl:Point" lat="52.168248" lon="4.487723"/>
            <point xsi:type="esdl:Point" lat="52.168399" lon="4.487915"/>
            <point xsi:type="esdl:Point" lat="52.168646" lon="4.488227"/>
            <point xsi:type="esdl:Point" lat="52.168789" lon="4.488379"/>
            <point xsi:type="esdl:Point" lat="52.168798" lon="4.488404"/>
            <point xsi:type="esdl:Point" lat="52.168799" lon="4.488428"/>
            <point xsi:type="esdl:Point" lat="52.168973" lon="4.488652"/>
            <point xsi:type="esdl:Point" lat="52.168981" lon="4.488661"/>
            <point xsi:type="esdl:Point" lat="52.168995" lon="4.48868"/>
            <point xsi:type="esdl:Point" lat="52.169017" lon="4.488707"/>
            <point xsi:type="esdl:Point" lat="52.16903" lon="4.488724"/>
            <point xsi:type="esdl:Point" lat="52.169046" lon="4.488746"/>
            <point xsi:type="esdl:Point" lat="52.169077" lon="4.488784"/>
            <point xsi:type="esdl:Point" lat="52.169093" lon="4.488805"/>
            <point xsi:type="esdl:Point" lat="52.169158" lon="4.488835"/>
            <point xsi:type="esdl:Point" lat="52.169216" lon="4.488732"/>
            <point xsi:type="esdl:Point" lat="52.169248" lon="4.488666"/>
            <point xsi:type="esdl:Point" lat="52.169255" lon="4.488655"/>
            <point xsi:type="esdl:Point" lat="52.169369" lon="4.488499"/>
            <point xsi:type="esdl:Point" lat="52.16938" lon="4.488517"/>
            <point xsi:type="esdl:Point" lat="52.169403" lon="4.488549"/>
            <point xsi:type="esdl:Point" lat="52.169505" lon="4.488669"/>
            <point xsi:type="esdl:Point" lat="52.169514" lon="4.488658"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K18-in" name="InPort" connectedTo="B6-S17-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K18-uit" name="OutPort" connectedTo="B6-S18-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K19" name="Ringkabel 19" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.169514" lon="4.488658"/>
            <point xsi:type="esdl:Point" lat="52.169505" lon="4.488669"/>
            <point xsi:type="esdl:Point" lat="52.169514" lon="4.488667"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K19-in" name="InPort" connectedTo="B6-S18-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K19-uit" name="OutPort" connectedTo="B6-S19-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K20" name="Ringkabel 20" capacity="6928203.230275509" length="528.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.169514" lon="4.488667"/>
            <point xsi:type="esdl:Point" lat="52.169505" lon="4.488669"/>
            <point xsi:type="esdl:Point" lat="52.169403" lon="4.488549"/>
            <point xsi:type="esdl:Point" lat="52.16938" lon="4.488517"/>
            <point xsi:type="esdl:Point" lat="52.169369" lon="4.488499"/>
            <point xsi:type="esdl:Point" lat="52.169255" lon="4.488655"/>
            <point xsi:type="esdl:Point" lat="52.169248" lon="4.488666"/>
            <point xsi:type="esdl:Point" lat="52.169216" lon="4.488732"/>
            <point xsi:type="esdl:Point" lat="52.169158" lon="4.488835"/>
            <point xsi:type="esdl:Point" lat="52.169093" lon="4.488805"/>
            <point xsi:type="esdl:Point" lat="52.169077" lon="4.488784"/>
            <point xsi:type="esdl:Point" lat="52.169046" lon="4.488746"/>
            <point xsi:type="esdl:Point" lat="52.16903" lon="4.488724"/>
            <point xsi:type="esdl:Point" lat="52.169017" lon="4.488707"/>
            <point xsi:type="esdl:Point" lat="52.168995" lon="4.48868"/>
            <point xsi:type="esdl:Point" lat="52.168981" lon="4.488661"/>
            <point xsi:type="esdl:Point" lat="52.168973" lon="4.488652"/>
            <point xsi:type="esdl:Point" lat="52.168799" lon="4.488428"/>
            <point xsi:type="esdl:Point" lat="52.168798" lon="4.488404"/>
            <point xsi:type="esdl:Point" lat="52.168789" lon="4.488379"/>
            <point xsi:type="esdl:Point" lat="52.168646" lon="4.488227"/>
            <point xsi:type="esdl:Point" lat="52.168399" lon="4.487915"/>
            <point xsi:type="esdl:Point" lat="52.168248" lon="4.487723"/>
            <point xsi:type="esdl:Point" lat="52.168232" lon="4.487701"/>
            <point xsi:type="esdl:Point" lat="52.168245" lon="4.487659"/>
            <point xsi:type="esdl:Point" lat="52.168273" lon="4.487596"/>
            <point xsi:type="esdl:Point" lat="52.168194" lon="4.487472"/>
            <point xsi:type="esdl:Point" lat="52.168153" lon="4.487393"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K20-in" name="InPort" connectedTo="B6-S19-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K20-uit" name="OutPort" connectedTo="B6-S20-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K21" name="Ringkabel 21" capacity="6928203.230275509" length="278.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.168153" lon="4.487393"/>
            <point xsi:type="esdl:Point" lat="52.168132" lon="4.487404"/>
            <point xsi:type="esdl:Point" lat="52.168072" lon="4.487328"/>
            <point xsi:type="esdl:Point" lat="52.168055" lon="4.487252"/>
            <point xsi:type="esdl:Point" lat="52.168035" lon="4.487079"/>
            <point xsi:type="esdl:Point" lat="52.16821" lon="4.48672"/>
            <point xsi:type="esdl:Point" lat="52.16819" lon="4.486744"/>
            <point xsi:type="esdl:Point" lat="52.16817" lon="4.486786"/>
            <point xsi:type="esdl:Point" lat="52.168084" lon="4.486965"/>
            <point xsi:type="esdl:Point" lat="52.168049" lon="4.487033"/>
            <point xsi:type="esdl:Point" lat="52.16804" lon="4.487049"/>
            <point xsi:type="esdl:Point" lat="52.16799" lon="4.487071"/>
            <point xsi:type="esdl:Point" lat="52.16798" lon="4.487043"/>
            <point xsi:type="esdl:Point" lat="52.167955" lon="4.486999"/>
            <point xsi:type="esdl:Point" lat="52.167878" lon="4.48697"/>
            <point xsi:type="esdl:Point" lat="52.167829" lon="4.486962"/>
            <point xsi:type="esdl:Point" lat="52.167763" lon="4.486884"/>
            <point xsi:type="esdl:Point" lat="52.167689" lon="4.486797"/>
            <point xsi:type="esdl:Point" lat="52.16776" lon="4.486656"/>
            <point xsi:type="esdl:Point" lat="52.167798" lon="4.486579"/>
            <point xsi:type="esdl:Point" lat="52.167728" lon="4.486489"/>
            <point xsi:type="esdl:Point" lat="52.167507" lon="4.486201"/>
            <point xsi:type="esdl:Point" lat="52.167413" lon="4.486066"/>
            <point xsi:type="esdl:Point" lat="52.167175" lon="4.485753"/>
            <point xsi:type="esdl:Point" lat="52.167206" lon="4.485789"/>
            <point xsi:type="esdl:Point" lat="52.167224" lon="4.485812"/>
            <point xsi:type="esdl:Point" lat="52.167238" lon="4.485744"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K21-in" name="InPort" connectedTo="B6-S20-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K21-uit" name="OutPort" connectedTo="B6-S21-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K22" name="Ringkabel 22" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.167238" lon="4.485744"/>
            <point xsi:type="esdl:Point" lat="52.167226" lon="4.48575"/>
            <point xsi:type="esdl:Point" lat="52.167238" lon="4.485753"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K22-in" name="InPort" connectedTo="B6-S21-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K22-uit" name="OutPort" connectedTo="B6-S22-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K23" name="Ringkabel 23" capacity="6928203.230275509" length="69.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.167238" lon="4.485753"/>
            <point xsi:type="esdl:Point" lat="52.167224" lon="4.485812"/>
            <point xsi:type="esdl:Point" lat="52.167206" lon="4.485789"/>
            <point xsi:type="esdl:Point" lat="52.167175" lon="4.485753"/>
            <point xsi:type="esdl:Point" lat="52.167413" lon="4.486066"/>
            <point xsi:type="esdl:Point" lat="52.167433" lon="4.486095"/>
            <point xsi:type="esdl:Point" lat="52.167441" lon="4.486107"/>
            <point xsi:type="esdl:Point" lat="52.167447" lon="4.486129"/>
            <point xsi:type="esdl:Point" lat="52.167437" lon="4.486171"/>
            <point xsi:type="esdl:Point" lat="52.167414" lon="4.486211"/>
            <point xsi:type="esdl:Point" lat="52.167373" lon="4.486245"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K23-in" name="InPort" connectedTo="B6-S22-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K23-uit" name="OutPort" connectedTo="B6-S23-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K24" name="Ringkabel 24" capacity="6928203.230275509" length="280.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.167373" lon="4.486245"/>
            <point xsi:type="esdl:Point" lat="52.167414" lon="4.486211"/>
            <point xsi:type="esdl:Point" lat="52.16743" lon="4.486177"/>
            <point xsi:type="esdl:Point" lat="52.167446" lon="4.486173"/>
            <point xsi:type="esdl:Point" lat="52.167445" lon="4.486112"/>
            <point xsi:type="esdl:Point" lat="52.167433" lon="4.486095"/>
            <point xsi:type="esdl:Point" lat="52.167418" lon="4.486073"/>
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
            <point xsi:type="esdl:Point" lat="52.168262" lon="4.486705"/>
            <point xsi:type="esdl:Point" lat="52.168337" lon="4.486749"/>
            <point xsi:type="esdl:Point" lat="52.168347" lon="4.486767"/>
            <point xsi:type="esdl:Point" lat="52.168589" lon="4.487066"/>
            <point xsi:type="esdl:Point" lat="52.168684" lon="4.487173"/>
            <point xsi:type="esdl:Point" lat="52.168729" lon="4.487221"/>
            <point xsi:type="esdl:Point" lat="52.168806" lon="4.487315"/>
            <point xsi:type="esdl:Point" lat="52.168854" lon="4.487376"/>
            <point xsi:type="esdl:Point" lat="52.168954" lon="4.487515"/>
            <point xsi:type="esdl:Point" lat="52.168937" lon="4.487644"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="B6-K24-in" name="InPort" connectedTo="B6-S23-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K24-uit" name="OutPort" connectedTo="B6-S24-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="B6-K25" name="Ringkabel 25" capacity="6928203.230275509" length="755.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.168937" lon="4.487644"/>
            <point xsi:type="esdl:Point" lat="52.16902" lon="4.487606"/>
            <point xsi:type="esdl:Point" lat="52.169032" lon="4.487613"/>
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
          <port xsi:type="esdl:InPort" id="B6-K25-in" name="InPort" connectedTo="B6-S24-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="B6-K25-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
      </area>
      <asset xsi:type="esdl:Import" id="NET-HS" name="Net 50 kV" power="40000000.0">
        <geometry xsi:type="esdl:Point" lat="52.1679465" lon="4.4931732"/>
        <port xsi:type="esdl:OutPort" id="NET-HS-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-T1-in OS-T2-in"/>
      </asset>
      <asset xsi:type="esdl:Bus" id="OS-MS-RAIL" name="OS Leiden Noord 10 kV-rail" voltage="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1675465" lon="4.4931732"/>
        <port xsi:type="esdl:InPort" id="OS-MS-RAIL-in" name="InPort" connectedTo="B1-K17-uit OS-T1-uit OS-T2-uit B2-K06-uit B3-K18-uit B4-K15-uit B5-K13-uit B6-K25-uit" carrier="elektriciteit"/>
        <port xsi:type="esdl:OutPort" id="OS-MS-RAIL-uit" name="OutPort" connectedTo="B1-K01-in B2-K01-in B3-K01-in B4-K01-in B5-K01-in B6-K01-in" carrier="elektriciteit"/>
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
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Noorderkwartier, kwartier, 1 = jaarpiek (Noorderkwartier)" id="B1-vorm-afname" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.3339 0.3269 0.3074 0.2968 0.2968 0.2774 0.2703 0.2739 0.2615 0.2562 0.2562 0.2509 0.2473 0.2456 0.2403 0.2491 0.2438 0.242 0.242 0.2438 0.258 0.258 0.2597 0.2809 0.3074 0.3269 0.3304 0.3463 0.3481 0.3587 0.3587 0.3799 0.3975 0.4011 0.3869 0.3993 0.4046 0.4134 0.4258 0.4134 0.4311 0.4134 0.4081 0.4187 0.4081 0.4223 0.4117 0.4329 0.4364 0.4329 0.4293 0.4152 0.417 0.4134 0.4134 0.4028 0.3958 0.4046 0.4028 0.4134 0.394 0.3958 0.3887 0.3958 0.4064 0.417 0.4488 0.4558 0.4912 0.5512 0.5724 0.5972 0.5919 0.5795 0.5654 0.5618 0.5495 0.5424 0.5442 0.5442 0.5601 0.5565 0.5689 0.5565 0.5919 0.5742 0.5601 0.5442 0.5212 0.5053 0.4788 0.47 0.4276 0.4134 0.3852 0.3746 0.3481 0.3428 0.318 0.3127 0.2951 0.2933 0.2774 0.2774 0.2668 0.2597 0.2668 0.2527 0.2527 0.2527 0.2473 0.242 0.242 0.2544 0.2438 0.2473 0.2544 0.2686 0.2633 0.2862 0.311 0.3269 0.3481 0.3604 0.3551 0.3763 0.3746 0.3852 0.3869 0.3975 0.3869 0.4011 0.3852 0.394 0.3869 0.3905 0.3958 0.3887 0.3958 0.3763 0.371 0.364 0.364 0.3746 0.3746 0.4028 0.3763 0.3834 0.3675 0.3763 0.3693 0.3622 0.3587 0.3498 0.3534 0.3498 0.3551 0.3516 0.3604 0.3604 0.3657 0.3799 0.394 0.4187 0.4417 0.4841 0.5124 0.5548 0.5424 0.5495 0.5406 0.5265 0.5336 0.5124 0.5159 0.5124 0.5159 0.523 0.5141 0.5318 0.5495 0.5548 0.5459 0.5318 0.5177 0.4929 0.4894 0.4541 0.4346 0.4046 0.3975 0.364 0.3622 0.3339 0.3269 0.3092 0.3057 0.288 0.2774 0.2774 0.265 0.2562 0.2615 0.2527 0.2527 0.2473 0.2544 0.2438 0.2473 0.2473 0.2562 0.2491 0.2509 0.2615 0.265 0.2915 0.311 0.3233 0.3445 0.3498 0.3498 0.3604 0.3763 0.3852 0.3993 0.3887 0.4081 0.4011 0.4011 0.3993 0.3993 0.4011 0.3975 0.4099 0.3975 0.3887 0.3781 0.3675 0.3781 0.3693 0.3869 0.3905 0.3869 0.3852 0.371 0.3834 0.364 0.3675 0.364 0.3587 0.3551 0.3516 0.3534 0.3569 0.3534 0.3569 0.3675 0.3746 0.4064 0.4152 0.4523 0.477 0.5212 0.5371 0.5424 0.5353 0.5283 0.5177 0.5124 0.5071 0.5035 0.5 0.5106 0.4982 0.5141 0.5124 0.5389 0.5459 0.5318 0.5318 0.5071 0.5 0.4753 0.4664 0.4293 0.4117 0.3763 0.3693 0.3445 0.3357 0.3127 0.3039 0.2951 0.2809 0.2827 0.2668 0.258 0.2544 0.258 0.2456 0.2438 0.2509 0.2385 0.2385 0.2367 0.2385 0.2438 0.242 0.2456 0.2527 0.2615 0.2809 0.2986 0.3145 0.3286 0.3463 0.3428 0.3569 0.3746 0.3816 0.3958 0.3922 0.3975 0.3799 0.3887 0.3852 0.3887 0.3834 0.3816 0.3869 0.3887 0.3869 0.3816 0.3675 0.3728 0.3657 0.3869 0.3781 0.3781 0.3693 0.3781 0.3746 0.371 0.364 0.3587 0.3622 0.3481 0.3534 0.3516 0.3569 0.3551 0.3587 0.3728 0.3781 0.3869 0.4046 0.4293 0.47 0.4965 0.5283 0.5406 0.5371 0.5247 0.5194 0.5071 0.5124 0.4912 0.5035 0.5 0.5071 0.5053 0.5106 0.5442 0.5406 0.5371 0.5212 0.5177 0.4876 0.4859 0.4629 0.4452 0.4134 0.4011 0.3657 0.3622 0.3357 0.3286 0.3057 0.3004 0.2915 0.2809 0.2792 0.265 0.2597 0.2544 0.2597 0.2527 0.2473 0.2438 0.2491 0.2456 0.2456 0.2491 0.2544 0.2544 0.2615 0.2597 0.2845 0.3145 0.318 0.3198 0.3375 0.3463 0.3498 0.3622 0.3746 0.394 0.3958 0.3958 0.4081 0.4152 0.4064 0.417 0.4064 0.417 0.4081 0.4099 0.3993 0.3887 0.3922 0.3852 0.394 0.3887 0.3993 0.3993 0.4028 0.3958 0.3975 0.3869 0.3816 0.3799 0.371 0.3728 0.3587 0.371 0.3604 0.371 0.3622 0.3852 0.371 0.4028 0.3993 0.4293 0.4488 0.4894 0.5088 0.53 0.5212 0.5212 0.5035 0.5035 0.4823 0.4929 0.4876 0.4965 0.4841 0.5 0.4929 0.5247 0.5265 0.523 0.5088 0.5 0.4806 0.4717 0.4558 0.4311 0.4152 0.3922 0.3799 0.3693 0.3498 0.3445 0.3216 0.3198 0.3021 0.2915 0.2915 0.2792 0.2686 0.2739 0.258 0.258 0.2615 0.2527 0.2491 0.2491 0.2509 0.2491 0.2473 0.2509 0.2509 0.2597 0.2544 0.2933 0.3004 0.2986 0.3074 0.3198 0.3286 0.3445 0.3481 0.371 0.3905 0.4117 0.4311 0.4346 0.4364 0.4594 0.4558 0.4629 0.4629 0.4488 0.447 0.4382 0.4505 0.4435 0.4435 0.4505 0.4523 0.4523 0.4364 0.447 0.4329 0.4293 0.4258 0.4064 0.4134 0.394 0.4011 0.3958 0.3869 0.3887 0.3887 0.3975 0.3905 0.4099 0.4152 0.4346 0.4452 0.4735 0.4929 0.5159 0.5106 0.523 0.5053 0.5106 0.4982 0.5018 0.5053 0.5035 0.5018 0.5071 0.5071 0.5071 0.5088 0.5018 0.4965 0.477 0.4664 0.4435 0.4382 0.4134 0.394 0.3763 0.3657 0.3498 0.3322 0.3233 0.3057 0.3039 0.2845 0.2774 0.2792 0.265 0.258 0.2615 0.2509 0.2491 0.2509 0.2473 0.2473 0.242 0.2491 0.242 0.242 0.2438 0.2491 0.2473 0.2456 0.2615 0.2774 0.2703 0.2686 0.2951 0.2951 0.3004 0.3145 0.3357 0.364 0.3728 0.3887 0.4064 0.4099 0.4346 0.4311 0.4541 0.4611 0.47 0.4505 0.4541 0.4488 0.4435 0.4576 0.4505 0.4594 0.4417 0.4523 0.4417 0.4346 0.4329 0.417 0.424 0.4064 0.4081 0.4011 0.3993 0.4011 0.3922 0.4028 0.3975 0.4011 0.4134 0.424 0.4382 0.477 0.4929 0.5353 0.53 0.5424 0.5265 0.523 0.5124 0.5141 0.5088 0.5124 0.5035 0.5106 0.5088 0.5035 0.5071 0.5071 0.5035 0.4912 0.4753 0.4629 0.4452 0.4276 0.3975 0.3869 0.3622 0.3534">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B1-vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid (Noorderkwartier)" id="B1-vorm-zon" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.0051 0.0146 0.0241 0.0336 0.0431 0.0623 0.0814 0.1005 0.1197 0.1402 0.1607 0.1812 0.2018 0.2364 0.2711 0.3058 0.3405 0.3391 0.3377 0.3363 0.3349 0.361 0.387 0.4131 0.4392 0.4194 0.3996 0.3799 0.3601 0.3834 0.4068 0.4301 0.4534 0.4343 0.4152 0.3961 0.3771 0.3761 0.3751 0.3742 0.3732 0.3605 0.3478 0.3351 0.3224 0.299 0.2756 0.2522 0.2288 0.1919 0.1551 0.1182 0.0813 0.0666 0.0518 0.037 0.0222 0.0167 0.0111 0.0056 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0025 0.0111 0.0197 0.0284 0.037 0.0768 0.1166 0.1564 0.1962 0.241 0.2858 0.3306 0.3755 0.4164 0.4572 0.4981 0.539 0.5723 0.6056 0.6389 0.6722 0.6936 0.7149 0.7363 0.7577 0.7653 0.7729 0.7805 0.7881 0.7844 0.7807 0.7771 0.7734 0.7582 0.743 0.7278 0.7126 0.6843 0.656 0.6277 0.5994 0.5621 0.5248 0.4875 0.4502 0.4058 0.3613 0.3169 0.2724 0.2279 0.1833 0.1388 0.0942 0.0737 0.0532 0.0327 0.0123 0.0092 0.0061 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0056 0.0075 0.0171 0.0267 0.0362 0.0458 0.0864 0.1269 0.1675 0.2081 0.2539 0.2998 0.3457 0.3916 0.4323 0.4731 0.5139 0.5547 0.5855 0.6163 0.6471 0.6779 0.6987 0.7195 0.7403 0.7611 0.7682 0.7752 0.7823 0.7894 0.783 0.7767 0.7704 0.7641 0.7492 0.7342 0.7193 0.7044 0.6772 0.65 0.6228 0.5956 0.558 0.5205 0.4829 0.4453 0.4022 0.359 0.3158 0.2727 0.2285 0.1843 0.1401 0.0958 0.075 0.0542 0.0333 0.0125 0.0094 0.0063 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0128 0.0207 0.0285 0.0363 0.0742 0.112 0.1498 0.1876 0.2415 0.2955 0.3494 0.4034 0.4429 0.4824 0.5219 0.5614 0.5925 0.6236 0.6547 0.6858 0.7055 0.7251 0.7448 0.7645 0.7745 0.7846 0.7947 0.8047 0.8002 0.7957 0.7912 0.7867 0.7695 0.7522 0.735 0.7178 0.6919 0.6661 0.6403 0.6144 0.5769 0.5393 0.5017 0.4641 0.4197 0.3752 0.3308 0.2864 0.2405 0.1946 0.1487 0.1028 0.081 0.0592 0.0373 0.0155 0.0116 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0057 0.0076 0.0163 0.025 0.0336 0.0423 0.0705 0.0987 0.1269 0.1551 0.1944 0.2337 0.2729 0.3122 0.374 0.4358 0.4976 0.5595 0.5877 0.6159 0.6441 0.6723 0.6937 0.7151 0.7365 0.7579 0.7704 0.783 0.7955 0.808 0.8014 0.7948 0.7881 0.7815 0.7676 0.7536 0.7396 0.7256 0.7 0.6743 0.6486 0.6229 0.5835 0.5441 0.5047 0.4654 0.4205 0.3756 0.3307 0.2858 0.2404 0.195 0.1496 0.1042 0.082 0.0599 0.0377 0.0155 0.0117 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0101 0.0152 0.0203 0.0254 0.0505 0.0756 0.1007 0.1257 0.1964 0.267 0.3377 0.4083 0.4471 0.486 0.5248 0.5637 0.5966 0.6295 0.6624 0.6954 0.7159 0.7364 0.7569 0.7774 0.7853 0.7931 0.801 0.8089 0.8052 0.8015 0.7978 0.7941 0.7784 0.7627 0.747 0.7313 0.704 0.6767 0.6494 0.6222 0.5834 0.5446 0.5058 0.467 0.4198 0.3726 0.3253 0.2781 0.2326 0.1871 0.1417 0.0962 0.0753 0.0543 0.0334 0.0125 0.0094 0.0062 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.005 0.0075 0.01 0.0168 0.0236 0.0304 0.0372 0.0663 0.0954 0.1245 0.1536 0.206 0.2585 0.3109 0.3634 0.3958 0.4282 0.4606 0.4931 0.5274 0.5617 0.596 0.6304 0.658 0.6857 0.7134 0.7411 0.7499 0.7587 0.7675 0.7763 0.7726 0.769 0.7654 0.7617 0.7413 0.7208 0.7003 0.6798 0.6473 0.6147 0.5822 0.5496 0.5227 0.4958 0.4689 0.442 0.3986 0.3551 0.3117 0.2683 0.2212 0.174 0.1268 0.0796 0.064 0.0484 0.0328 0.0172 0.0129 0.0086 0.0043 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B1-vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Noorderkwartier x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 2889 woningen (Noorderkwartier)" id="B1-vorm-warmtepomp" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="54.7664 54.7664 54.7664 54.7664 51.4804 51.4804 51.4804 51.4804 56.957 56.957 56.957 56.957 69.0056 69.0056 69.0056 69.0056 87.6262 87.6262 87.6262 87.6262 136.9159 136.9159 136.9159 136.9159 244.2579 244.2579 244.2579 244.2579 322.0262 322.0262 322.0262 322.0262 283.6897 283.6897 283.6897 283.6897 216.8748 216.8748 216.8748 216.8748 173.0617 173.0617 173.0617 173.0617 154.4411 154.4411 154.4411 154.4411 127.0579 127.0579 127.0579 127.0579 90.9121 90.9121 90.9121 90.9121 85.4355 85.4355 85.4355 85.4355 111.7234 111.7234 111.7234 111.7234 147.8692 147.8692 147.8692 147.8692 198.2542 198.2542 198.2542 198.2542 203.7308 203.7308 203.7308 203.7308 202.6355 202.6355 202.6355 202.6355 215.7794 215.7794 215.7794 215.7794 186.2056 186.2056 186.2056 186.2056 135.8206 135.8206 135.8206 135.8206 84.3402 84.3402 84.3402 84.3402 65.7196 65.7196 65.7196 65.7196 69.0056 69.0056 69.0056 69.0056 74.4822 74.4822 74.4822 74.4822 83.2449 83.2449 83.2449 83.2449 107.3421 107.3421 107.3421 107.3421 166.4897 166.4897 166.4897 166.4897 285.8804 285.8804 285.8804 285.8804 359.2673 359.2673 359.2673 359.2673 301.215 301.215 301.215 301.215 221.2561 221.2561 221.2561 221.2561 155.5364 155.5364 155.5364 155.5364 95.2935 95.2935 95.2935 95.2935 87.6262 87.6262 87.6262 87.6262 77.7682 77.7682 77.7682 77.7682 64.6243 64.6243 64.6243 64.6243 71.1963 71.1963 71.1963 71.1963 100.7701 100.7701 100.7701 100.7701 150.0598 150.0598 150.0598 150.0598 166.4897 166.4897 166.4897 166.4897 166.4897 166.4897 166.4897 166.4897 167.585 167.585 167.585 167.585 157.7271 157.7271 157.7271 157.7271 118.2953 118.2953 118.2953 118.2953 74.4822 74.4822 74.4822 74.4822 56.957 56.957 56.957 56.957 58.0523 58.0523 58.0523 58.0523 65.7196 65.7196 65.7196 65.7196 77.7682 77.7682 77.7682 77.7682 100.7701 100.7701 100.7701 100.7701 153.3458 153.3458 153.3458 153.3458 266.1645 266.1645 266.1645 266.1645 327.5028 327.5028 327.5028 327.5028 271.6411 271.6411 271.6411 271.6411 184.015 184.015 184.015 184.015 102.9607 102.9607 102.9607 102.9607 83.2449 83.2449 83.2449 83.2449 74.4822 74.4822 74.4822 74.4822 66.815 66.815 66.815 66.815 56.957 56.957 56.957 56.957 69.0056 69.0056 69.0056 69.0056 85.4355 85.4355 85.4355 85.4355 122.6766 122.6766 122.6766 122.6766 147.8692 147.8692 147.8692 147.8692 144.5832 144.5832 144.5832 144.5832 140.2019 140.2019 140.2019 140.2019 129.2486 129.2486 129.2486 129.2486 99.6748 99.6748 99.6748 99.6748 61.3383 61.3383 61.3383 61.3383 44.9084 44.9084 44.9084 44.9084 46.0037 46.0037 46.0037 46.0037 51.4804 51.4804 51.4804 51.4804 59.1477 59.1477 59.1477 59.1477 74.4822 74.4822 74.4822 74.4822 116.1047 116.1047 116.1047 116.1047 210.3028 210.3028 210.3028 210.3028 283.6897 283.6897 283.6897 283.6897 256.3065 256.3065 256.3065 256.3065 179.6336 179.6336 179.6336 179.6336 100.7701 100.7701 100.7701 100.7701 90.9121 90.9121 90.9121 90.9121 84.3402 84.3402 84.3402 84.3402 77.7682 77.7682 77.7682 77.7682 71.1963 71.1963 71.1963 71.1963 81.0542 81.0542 81.0542 81.0542 100.7701 100.7701 100.7701 100.7701 136.9159 136.9159 136.9159 136.9159 158.8224 158.8224 158.8224 158.8224 157.7271 157.7271 157.7271 157.7271 154.4411 154.4411 154.4411 154.4411 145.6785 145.6785 145.6785 145.6785 110.628 110.628 110.628 110.628 72.2916 72.2916 72.2916 72.2916 55.8617 55.8617 55.8617 55.8617 55.8617 55.8617 55.8617 55.8617 62.4336 62.4336 62.4336 62.4336 74.4822 74.4822 74.4822 74.4822 93.1028 93.1028 93.1028 93.1028 141.2972 141.2972 141.2972 141.2972 240.972 240.972 240.972 240.972 303.4056 303.4056 303.4056 303.4056 286.9757 286.9757 286.9757 286.9757 224.5421 224.5421 224.5421 224.5421 118.2953 118.2953 118.2953 118.2953 92.0075 92.0075 92.0075 92.0075 85.4355 85.4355 85.4355 85.4355 84.3402 84.3402 84.3402 84.3402 76.6729 76.6729 76.6729 76.6729 85.4355 85.4355 85.4355 85.4355 111.7234 111.7234 111.7234 111.7234 144.5832 144.5832 144.5832 144.5832 163.2037 163.2037 163.2037 163.2037 168.6804 168.6804 168.6804 168.6804 167.585 167.585 167.585 167.585 156.6318 156.6318 156.6318 156.6318 120.486 120.486 120.486 120.486 85.4355 85.4355 85.4355 85.4355 74.4822 74.4822 74.4822 74.4822 73.3869 73.3869 73.3869 73.3869 81.0542 81.0542 81.0542 81.0542 86.5308 86.5308 86.5308 86.5308 95.2935 95.2935 95.2935 95.2935 121.5813 121.5813 121.5813 121.5813 192.7776 192.7776 192.7776 192.7776 293.5477 293.5477 293.5477 293.5477 343.9327 343.9327 343.9327 343.9327 286.9757 286.9757 286.9757 286.9757 178.5383 178.5383 178.5383 178.5383 111.7234 111.7234 111.7234 111.7234 110.628 110.628 110.628 110.628 92.0075 92.0075 92.0075 92.0075 76.6729 76.6729 76.6729 76.6729 86.5308 86.5308 86.5308 86.5308 90.9121 90.9121 90.9121 90.9121 111.7234 111.7234 111.7234 111.7234 138.0112 138.0112 138.0112 138.0112 154.4411 154.4411 154.4411 154.4411 151.1551 151.1551 151.1551 151.1551 136.9159 136.9159 136.9159 136.9159 107.3421 107.3421 107.3421 107.3421 76.6729 76.6729 76.6729 76.6729 62.4336 62.4336 62.4336 62.4336 58.0523 58.0523 58.0523 58.0523 64.6243 64.6243 64.6243 64.6243 71.1963 71.1963 71.1963 71.1963 82.1495 82.1495 82.1495 82.1495 105.1514 105.1514 105.1514 105.1514 156.6318 156.6318 156.6318 156.6318 239.8766 239.8766 239.8766 239.8766 270.5458 270.5458 270.5458 270.5458 240.972 240.972 240.972 240.972 184.015 184.015 184.015 184.015 118.2953 118.2953 118.2953 118.2953 90.9121 90.9121 90.9121 90.9121 86.5308 86.5308 86.5308 86.5308 63.529 63.529 63.529 63.529 75.5776 75.5776 75.5776 75.5776 67.9103 67.9103 67.9103 67.9103 83.2449 83.2449 83.2449 83.2449 109.5327 109.5327 109.5327 109.5327 123.772 123.772 123.772 123.772 123.772 123.772 123.772 123.772 116.1047 116.1047 116.1047 116.1047 92.0075 92.0075 92.0075 92.0075 65.7196 65.7196 65.7196 65.7196">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B1-vorm-warmtepomp-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Groenoord, kwartier, 1 = jaarpiek (Groenoord)" id="B2-vorm-afname" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.3486 0.3297 0.3216 0.3081 0.3 0.2892 0.2784 0.2703 0.2649 0.2649 0.2649 0.2649 0.2568 0.2541 0.2486 0.2568 0.2595 0.2514 0.2568 0.2568 0.2649 0.273 0.2703 0.2784 0.3 0.3135 0.3243 0.3351 0.3405 0.3486 0.3595 0.3676 0.3757 0.3919 0.3946 0.3973 0.3946 0.3973 0.4 0.3973 0.3973 0.4027 0.3946 0.4 0.3919 0.3919 0.3973 0.4 0.4081 0.4054 0.4081 0.4 0.4027 0.3892 0.3865 0.3811 0.3892 0.3892 0.3865 0.3865 0.3784 0.3757 0.3757 0.373 0.3811 0.3865 0.4027 0.4135 0.4541 0.5108 0.5405 0.5568 0.5541 0.5405 0.5297 0.5297 0.5297 0.5297 0.5189 0.5297 0.5297 0.5432 0.5486 0.5432 0.5757 0.5568 0.5486 0.5378 0.5189 0.5 0.4811 0.4541 0.4351 0.4162 0.4 0.3811 0.3595 0.3405 0.327 0.3216 0.3081 0.2973 0.2865 0.2892 0.2784 0.2811 0.2757 0.273 0.2676 0.2622 0.2622 0.2595 0.2595 0.2514 0.2541 0.2649 0.2676 0.2703 0.2784 0.2838 0.3054 0.3162 0.327 0.3432 0.3486 0.3622 0.3622 0.3784 0.3838 0.3892 0.3865 0.3865 0.3865 0.3757 0.3865 0.3838 0.3757 0.3649 0.3649 0.3568 0.3595 0.3568 0.3514 0.3622 0.3568 0.3622 0.3622 0.3459 0.3514 0.3541 0.3486 0.3432 0.3432 0.3405 0.3351 0.3405 0.3432 0.3405 0.3351 0.3432 0.3459 0.3541 0.3649 0.3919 0.4162 0.4514 0.5 0.5189 0.5108 0.5108 0.5054 0.4865 0.4919 0.4973 0.4946 0.4892 0.4973 0.5054 0.5135 0.5243 0.5432 0.5432 0.527 0.5216 0.5081 0.5 0.473 0.4514 0.4324 0.4135 0.3973 0.3703 0.3622 0.3324 0.3216 0.3054 0.3054 0.2946 0.2811 0.2703 0.2676 0.2649 0.2622 0.2622 0.2541 0.2541 0.2568 0.2514 0.2514 0.2514 0.2514 0.2568 0.2595 0.2622 0.2703 0.2811 0.3 0.3054 0.3243 0.3297 0.3351 0.3405 0.3568 0.3757 0.3838 0.3865 0.3892 0.3838 0.3865 0.3919 0.3919 0.3838 0.3784 0.373 0.3703 0.3676 0.3676 0.3703 0.3676 0.3757 0.3703 0.3703 0.3784 0.3676 0.3622 0.3622 0.3541 0.3486 0.3486 0.3459 0.3405 0.3486 0.3432 0.3378 0.3432 0.3541 0.3459 0.3541 0.3649 0.3838 0.4162 0.4541 0.4865 0.5 0.5027 0.5081 0.5054 0.5027 0.4838 0.4757 0.4946 0.4865 0.4784 0.4865 0.4919 0.5054 0.5324 0.5324 0.5297 0.5243 0.5054 0.4865 0.4676 0.4595 0.4405 0.4108 0.3973 0.373 0.3568 0.3405 0.3189 0.3054 0.3054 0.2973 0.2838 0.2784 0.2703 0.2649 0.2622 0.2568 0.2595 0.2486 0.2541 0.2486 0.2459 0.2514 0.2459 0.2514 0.2622 0.2622 0.2649 0.2757 0.2973 0.3 0.3162 0.327 0.3324 0.3351 0.3514 0.373 0.3757 0.3784 0.373 0.3838 0.3676 0.3622 0.3676 0.3676 0.3676 0.3595 0.3622 0.3622 0.3568 0.3514 0.3459 0.3568 0.3595 0.3514 0.3486 0.3459 0.3486 0.3568 0.3486 0.3541 0.3486 0.3432 0.3432 0.3432 0.3378 0.3378 0.3405 0.3405 0.3432 0.3486 0.3568 0.3784 0.4054 0.4405 0.473 0.4946 0.4973 0.5 0.4919 0.4838 0.4811 0.4811 0.4838 0.4865 0.4892 0.4946 0.5 0.4973 0.5324 0.5432 0.5351 0.5243 0.5135 0.4946 0.4784 0.4649 0.4405 0.4189 0.4 0.3757 0.3595 0.3459 0.3297 0.3189 0.3108 0.2946 0.2865 0.2784 0.2757 0.2757 0.2703 0.2649 0.2622 0.2568 0.2568 0.2595 0.2595 0.2568 0.2568 0.2622 0.2703 0.2622 0.2703 0.2838 0.2973 0.3108 0.3162 0.3243 0.327 0.3324 0.3568 0.3676 0.3838 0.3919 0.3892 0.3946 0.3973 0.4 0.3919 0.3973 0.3892 0.3784 0.3703 0.3703 0.3676 0.3649 0.3649 0.3703 0.3757 0.3676 0.3784 0.3676 0.3676 0.3676 0.3649 0.3676 0.3676 0.3649 0.3649 0.3622 0.3622 0.3568 0.3541 0.3676 0.373 0.3595 0.3676 0.3865 0.4027 0.4378 0.4676 0.4811 0.4865 0.4838 0.4784 0.4703 0.4703 0.4595 0.4676 0.4649 0.4703 0.473 0.4757 0.4757 0.5108 0.5189 0.5189 0.5 0.4919 0.4757 0.4595 0.4486 0.4351 0.4162 0.4 0.3865 0.3757 0.3568 0.3432 0.3297 0.3189 0.3135 0.3054 0.2919 0.2865 0.2784 0.2784 0.2703 0.2703 0.273 0.2622 0.2676 0.2622 0.2595 0.2595 0.2568 0.2649 0.2622 0.2622 0.2676 0.273 0.2784 0.2811 0.2919 0.2919 0.3027 0.3108 0.3243 0.3486 0.3676 0.3811 0.4027 0.4081 0.4135 0.4189 0.4243 0.4243 0.4162 0.4189 0.4189 0.4189 0.4162 0.4135 0.4162 0.4216 0.4243 0.4216 0.4162 0.4135 0.4054 0.4 0.3919 0.3838 0.3784 0.3757 0.3757 0.373 0.3676 0.3649 0.3703 0.3703 0.3784 0.3811 0.4 0.4054 0.4216 0.4405 0.4595 0.4757 0.4838 0.4865 0.4757 0.4838 0.4703 0.4838 0.4838 0.4757 0.4811 0.4838 0.4892 0.4973 0.4973 0.4784 0.4757 0.4676 0.4595 0.4459 0.4324 0.4162 0.4054 0.3865 0.3757 0.3622 0.3486 0.3297 0.327 0.3108 0.2973 0.2919 0.2892 0.2811 0.2703 0.2676 0.2622 0.2649 0.2595 0.2514 0.2541 0.2486 0.2568 0.2541 0.2486 0.2541 0.2486 0.2568 0.2541 0.2595 0.2595 0.2649 0.2649 0.2676 0.2676 0.273 0.2865 0.3162 0.3351 0.3486 0.3568 0.3676 0.3838 0.3973 0.4081 0.4108 0.4162 0.4108 0.4108 0.4108 0.4162 0.4243 0.4243 0.4216 0.4243 0.4135 0.4162 0.4081 0.4 0.4027 0.3946 0.3946 0.3919 0.3838 0.3811 0.3784 0.3703 0.3703 0.373 0.373 0.3676 0.3784 0.3892 0.4189 0.4568 0.4784 0.5027 0.4946 0.4919 0.5 0.4892 0.4811 0.4811 0.4811 0.4892 0.4838 0.4919 0.4865 0.4865 0.4919 0.4919 0.4892 0.4676 0.4595 0.4514 0.4351 0.4189 0.4054 0.3946 0.3757 0.3649">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B2-vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid (Groenoord)" id="B2-vorm-zon" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.0051 0.0146 0.0241 0.0336 0.0431 0.0623 0.0814 0.1005 0.1197 0.1402 0.1607 0.1812 0.2018 0.2364 0.2711 0.3058 0.3405 0.3391 0.3377 0.3363 0.3349 0.361 0.387 0.4131 0.4392 0.4194 0.3996 0.3799 0.3601 0.3834 0.4068 0.4301 0.4534 0.4343 0.4152 0.3961 0.3771 0.3761 0.3751 0.3742 0.3732 0.3605 0.3478 0.3351 0.3224 0.299 0.2756 0.2522 0.2288 0.1919 0.1551 0.1182 0.0813 0.0666 0.0518 0.037 0.0222 0.0167 0.0111 0.0056 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0025 0.0111 0.0197 0.0284 0.037 0.0768 0.1166 0.1564 0.1962 0.241 0.2858 0.3306 0.3755 0.4164 0.4572 0.4981 0.539 0.5723 0.6056 0.6389 0.6722 0.6936 0.7149 0.7363 0.7577 0.7653 0.7729 0.7805 0.7881 0.7844 0.7807 0.7771 0.7734 0.7582 0.743 0.7278 0.7126 0.6843 0.656 0.6277 0.5994 0.5621 0.5248 0.4875 0.4502 0.4058 0.3613 0.3169 0.2724 0.2279 0.1833 0.1388 0.0942 0.0737 0.0532 0.0327 0.0123 0.0092 0.0061 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0056 0.0075 0.0171 0.0267 0.0362 0.0458 0.0864 0.1269 0.1675 0.2081 0.2539 0.2998 0.3457 0.3916 0.4323 0.4731 0.5139 0.5547 0.5855 0.6163 0.6471 0.6779 0.6987 0.7195 0.7403 0.7611 0.7682 0.7752 0.7823 0.7894 0.783 0.7767 0.7704 0.7641 0.7492 0.7342 0.7193 0.7044 0.6772 0.65 0.6228 0.5956 0.558 0.5205 0.4829 0.4453 0.4022 0.359 0.3158 0.2727 0.2285 0.1843 0.1401 0.0958 0.075 0.0542 0.0333 0.0125 0.0094 0.0063 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0128 0.0207 0.0285 0.0363 0.0742 0.112 0.1498 0.1876 0.2415 0.2955 0.3494 0.4034 0.4429 0.4824 0.5219 0.5614 0.5925 0.6236 0.6547 0.6858 0.7055 0.7251 0.7448 0.7645 0.7745 0.7846 0.7947 0.8047 0.8002 0.7957 0.7912 0.7867 0.7695 0.7522 0.735 0.7178 0.6919 0.6661 0.6403 0.6144 0.5769 0.5393 0.5017 0.4641 0.4197 0.3752 0.3308 0.2864 0.2405 0.1946 0.1487 0.1028 0.081 0.0592 0.0373 0.0155 0.0116 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0057 0.0076 0.0163 0.025 0.0336 0.0423 0.0705 0.0987 0.1269 0.1551 0.1944 0.2337 0.2729 0.3122 0.374 0.4358 0.4976 0.5595 0.5877 0.6159 0.6441 0.6723 0.6937 0.7151 0.7365 0.7579 0.7704 0.783 0.7955 0.808 0.8014 0.7948 0.7881 0.7815 0.7676 0.7536 0.7396 0.7256 0.7 0.6743 0.6486 0.6229 0.5835 0.5441 0.5047 0.4654 0.4205 0.3756 0.3307 0.2858 0.2404 0.195 0.1496 0.1042 0.082 0.0599 0.0377 0.0155 0.0117 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0101 0.0152 0.0203 0.0254 0.0505 0.0756 0.1007 0.1257 0.1964 0.267 0.3377 0.4083 0.4471 0.486 0.5248 0.5637 0.5966 0.6295 0.6624 0.6954 0.7159 0.7364 0.7569 0.7774 0.7853 0.7931 0.801 0.8089 0.8052 0.8015 0.7978 0.7941 0.7784 0.7627 0.747 0.7313 0.704 0.6767 0.6494 0.6222 0.5834 0.5446 0.5058 0.467 0.4198 0.3726 0.3253 0.2781 0.2326 0.1871 0.1417 0.0962 0.0753 0.0543 0.0334 0.0125 0.0094 0.0062 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.005 0.0075 0.01 0.0168 0.0236 0.0304 0.0372 0.0663 0.0954 0.1245 0.1536 0.206 0.2585 0.3109 0.3634 0.3958 0.4282 0.4606 0.4931 0.5274 0.5617 0.596 0.6304 0.658 0.6857 0.7134 0.7411 0.7499 0.7587 0.7675 0.7763 0.7726 0.769 0.7654 0.7617 0.7413 0.7208 0.7003 0.6798 0.6473 0.6147 0.5822 0.5496 0.5227 0.4958 0.4689 0.442 0.3986 0.3551 0.3117 0.2683 0.2212 0.174 0.1268 0.0796 0.064 0.0484 0.0328 0.0172 0.0129 0.0086 0.0043 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B2-vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Groenoord x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 1492 woningen (Groenoord)" id="B2-vorm-warmtepomp" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="48.781 48.781 48.781 48.781 42.4182 42.4182 42.4182 42.4182 46.6601 46.6601 46.6601 46.6601 55.1437 55.1437 55.1437 55.1437 67.8692 67.8692 67.8692 67.8692 101.8038 101.8038 101.8038 101.8038 176.0357 176.0357 176.0357 176.0357 233.3003 233.3003 233.3003 233.3003 199.3657 199.3657 199.3657 199.3657 159.0684 159.0684 159.0684 159.0684 137.8592 137.8592 137.8592 137.8592 131.4965 131.4965 131.4965 131.4965 118.771 118.771 118.771 118.771 99.6828 99.6828 99.6828 99.6828 99.6828 99.6828 99.6828 99.6828 101.8038 101.8038 101.8038 101.8038 101.8038 101.8038 101.8038 101.8038 131.4965 131.4965 131.4965 131.4965 137.8592 137.8592 137.8592 137.8592 135.7383 135.7383 135.7383 135.7383 150.5847 150.5847 150.5847 150.5847 137.8592 137.8592 137.8592 137.8592 108.1665 108.1665 108.1665 108.1665 72.111 72.111 72.111 72.111 57.2646 57.2646 57.2646 57.2646 57.2646 57.2646 57.2646 57.2646 59.3855 59.3855 59.3855 59.3855 65.7483 65.7483 65.7483 65.7483 82.7155 82.7155 82.7155 82.7155 123.0129 123.0129 123.0129 123.0129 205.7284 205.7284 205.7284 205.7284 260.8721 260.8721 260.8721 260.8721 212.0912 212.0912 212.0912 212.0912 159.0684 159.0684 159.0684 159.0684 123.0129 123.0129 123.0129 123.0129 103.9247 103.9247 103.9247 103.9247 93.3201 93.3201 93.3201 93.3201 82.7155 82.7155 82.7155 82.7155 69.9901 69.9901 69.9901 69.9901 67.8692 67.8692 67.8692 67.8692 76.3528 76.3528 76.3528 76.3528 97.5619 97.5619 97.5619 97.5619 110.2874 110.2874 110.2874 110.2874 112.4083 112.4083 112.4083 112.4083 116.6501 116.6501 116.6501 116.6501 116.6501 116.6501 116.6501 116.6501 93.3201 93.3201 93.3201 93.3201 63.6273 63.6273 63.6273 63.6273 48.781 48.781 48.781 48.781 48.781 48.781 48.781 48.781 53.0228 53.0228 53.0228 53.0228 61.5064 61.5064 61.5064 61.5064 76.3528 76.3528 76.3528 76.3528 112.4083 112.4083 112.4083 112.4083 193.0029 193.0029 193.0029 193.0029 237.5421 237.5421 237.5421 237.5421 190.882 190.882 190.882 190.882 139.9802 139.9802 139.9802 139.9802 103.9247 103.9247 103.9247 103.9247 84.8365 84.8365 84.8365 84.8365 74.2319 74.2319 74.2319 74.2319 61.5064 61.5064 61.5064 61.5064 55.1437 55.1437 55.1437 55.1437 53.0228 53.0228 53.0228 53.0228 61.5064 61.5064 61.5064 61.5064 82.7155 82.7155 82.7155 82.7155 95.441 95.441 95.441 95.441 95.441 95.441 95.441 95.441 97.5619 97.5619 97.5619 97.5619 95.441 95.441 95.441 95.441 80.5946 80.5946 80.5946 80.5946 53.0228 53.0228 53.0228 53.0228 40.2973 40.2973 40.2973 40.2973 38.1764 38.1764 38.1764 38.1764 42.4182 42.4182 42.4182 42.4182 46.6601 46.6601 46.6601 46.6601 57.2646 57.2646 57.2646 57.2646 86.9574 86.9574 86.9574 86.9574 152.7056 152.7056 152.7056 152.7056 205.7284 205.7284 205.7284 205.7284 180.2775 180.2775 180.2775 180.2775 133.6174 133.6174 133.6174 133.6174 103.9247 103.9247 103.9247 103.9247 89.0783 89.0783 89.0783 89.0783 78.4737 78.4737 78.4737 78.4737 67.8692 67.8692 67.8692 67.8692 61.5064 61.5064 61.5064 61.5064 61.5064 61.5064 61.5064 61.5064 69.9901 69.9901 69.9901 69.9901 91.1992 91.1992 91.1992 91.1992 101.8038 101.8038 101.8038 101.8038 103.9247 103.9247 103.9247 103.9247 108.1665 108.1665 108.1665 108.1665 108.1665 108.1665 108.1665 108.1665 89.0783 89.0783 89.0783 89.0783 61.5064 61.5064 61.5064 61.5064 48.781 48.781 48.781 48.781 46.6601 46.6601 46.6601 46.6601 50.9019 50.9019 50.9019 50.9019 59.3855 59.3855 59.3855 59.3855 74.2319 74.2319 74.2319 74.2319 106.0456 106.0456 106.0456 106.0456 173.9147 173.9147 173.9147 173.9147 220.5748 220.5748 220.5748 220.5748 201.4866 201.4866 201.4866 201.4866 163.3102 163.3102 163.3102 163.3102 116.6501 116.6501 116.6501 116.6501 95.441 95.441 95.441 95.441 84.8365 84.8365 84.8365 84.8365 78.4737 78.4737 78.4737 78.4737 69.9901 69.9901 69.9901 69.9901 69.9901 69.9901 69.9901 69.9901 78.4737 78.4737 78.4737 78.4737 95.441 95.441 95.441 95.441 106.0456 106.0456 106.0456 106.0456 112.4083 112.4083 112.4083 112.4083 116.6501 116.6501 116.6501 116.6501 114.5292 114.5292 114.5292 114.5292 97.5619 97.5619 97.5619 97.5619 74.2319 74.2319 74.2319 74.2319 63.6273 63.6273 63.6273 63.6273 61.5064 61.5064 61.5064 61.5064 63.6273 63.6273 63.6273 63.6273 67.8692 67.8692 67.8692 67.8692 72.111 72.111 72.111 72.111 91.1992 91.1992 91.1992 91.1992 133.6174 133.6174 133.6174 133.6174 190.882 190.882 190.882 190.882 216.333 216.333 216.333 216.333 186.6402 186.6402 186.6402 186.6402 135.7383 135.7383 135.7383 135.7383 108.1665 108.1665 108.1665 108.1665 93.3201 93.3201 93.3201 93.3201 80.5946 80.5946 80.5946 80.5946 69.9901 69.9901 69.9901 69.9901 67.8692 67.8692 67.8692 67.8692 67.8692 67.8692 67.8692 67.8692 78.4737 78.4737 78.4737 78.4737 91.1992 91.1992 91.1992 91.1992 97.5619 97.5619 97.5619 97.5619 101.8038 101.8038 101.8038 101.8038 97.5619 97.5619 97.5619 97.5619 80.5946 80.5946 80.5946 80.5946 61.5064 61.5064 61.5064 61.5064 50.9019 50.9019 50.9019 50.9019 46.6601 46.6601 46.6601 46.6601 50.9019 50.9019 50.9019 50.9019 55.1437 55.1437 55.1437 55.1437 61.5064 61.5064 61.5064 61.5064 78.4737 78.4737 78.4737 78.4737 108.1665 108.1665 108.1665 108.1665 150.5847 150.5847 150.5847 150.5847 165.4311 165.4311 165.4311 165.4311 150.5847 150.5847 150.5847 150.5847 127.2547 127.2547 127.2547 127.2547 106.0456 106.0456 106.0456 106.0456 91.1992 91.1992 91.1992 91.1992 76.3528 76.3528 76.3528 76.3528 65.7483 65.7483 65.7483 65.7483 61.5064 61.5064 61.5064 61.5064 61.5064 61.5064 61.5064 61.5064 76.3528 76.3528 76.3528 76.3528 84.8365 84.8365 84.8365 84.8365 89.0783 89.0783 89.0783 89.0783 91.1992 91.1992 91.1992 91.1992 89.0783 89.0783 89.0783 89.0783 76.3528 76.3528 76.3528 76.3528 57.2646 57.2646 57.2646 57.2646">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B2-vorm-warmtepomp-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Slaaghwijk, kwartier, 1 = jaarpiek (Slaaghwijk)" id="B3-vorm-afname" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.4179 0.4018 0.3946 0.3786 0.3714 0.3571 0.3464 0.3429 0.3393 0.3304 0.3179 0.3179 0.3089 0.2875 0.2893 0.2857 0.2893 0.2768 0.2679 0.2625 0.2768 0.2786 0.275 0.2893 0.2982 0.3089 0.325 0.3286 0.3607 0.375 0.3821 0.3893 0.4054 0.425 0.4143 0.4446 0.4732 0.5107 0.5071 0.5107 0.5143 0.5232 0.5625 0.5304 0.5339 0.5375 0.5339 0.5411 0.5393 0.5304 0.5214 0.5196 0.5161 0.5196 0.5179 0.5161 0.5054 0.4964 0.5214 0.5321 0.5214 0.5268 0.5286 0.5196 0.5089 0.5089 0.5429 0.5375 0.5643 0.6179 0.6357 0.65 0.6464 0.6554 0.6357 0.6393 0.6196 0.6107 0.6125 0.6089 0.6125 0.6161 0.6268 0.6339 0.6286 0.6304 0.6214 0.6018 0.5857 0.5714 0.5518 0.5286 0.5036 0.5018 0.4786 0.4625 0.4554 0.45 0.4464 0.4286 0.4107 0.3893 0.3768 0.3732 0.3661 0.3607 0.3446 0.3571 0.3393 0.3429 0.3464 0.3286 0.3196 0.3125 0.3125 0.3036 0.2982 0.3071 0.3071 0.325 0.3268 0.3429 0.3482 0.3696 0.3893 0.4107 0.4357 0.4393 0.4679 0.4679 0.4679 0.4714 0.4821 0.4875 0.4893 0.4946 0.4893 0.5036 0.5161 0.5321 0.5304 0.5321 0.5196 0.5054 0.5143 0.5143 0.5 0.5 0.5054 0.5089 0.5036 0.5 0.4786 0.4482 0.4482 0.4732 0.4857 0.4911 0.4964 0.5018 0.4946 0.4929 0.4857 0.4946 0.5107 0.5286 0.5536 0.5857 0.5839 0.5804 0.5911 0.5911 0.5875 0.6 0.5893 0.6036 0.6089 0.6089 0.6036 0.6 0.5732 0.5679 0.5679 0.5643 0.5696 0.5518 0.5429 0.5339 0.5196 0.4946 0.4643 0.4321 0.4107 0.4107 0.4 0.3929 0.3786 0.3625 0.3339 0.3268 0.3429 0.3232 0.3071 0.3036 0.2893 0.2821 0.2661 0.2679 0.2571 0.2643 0.2732 0.2821 0.2643 0.2643 0.2696 0.2821 0.2893 0.2893 0.3071 0.3232 0.3339 0.3589 0.3857 0.3982 0.4107 0.4036 0.4196 0.4393 0.4446 0.4518 0.4571 0.4589 0.4696 0.4768 0.4946 0.5125 0.5232 0.5286 0.5268 0.525 0.5179 0.5125 0.5018 0.5018 0.5 0.5125 0.5089 0.5089 0.4857 0.4482 0.4482 0.475 0.4911 0.5036 0.5125 0.5 0.5054 0.4875 0.4821 0.4804 0.4857 0.5214 0.5571 0.5946 0.5946 0.5821 0.5768 0.5679 0.575 0.575 0.5821 0.5875 0.6018 0.6071 0.5982 0.6018 0.5893 0.5804 0.5732 0.5696 0.5714 0.55 0.5446 0.5339 0.5232 0.5071 0.4768 0.4357 0.425 0.4036 0.3946 0.3661 0.3607 0.3536 0.3446 0.3429 0.3143 0.3036 0.2964 0.3054 0.2946 0.2786 0.2768 0.2643 0.2821 0.2714 0.2821 0.2732 0.2661 0.2625 0.2679 0.2857 0.2821 0.2821 0.2911 0.3125 0.3464 0.3661 0.3929 0.4071 0.4268 0.4179 0.4232 0.4446 0.4429 0.4482 0.4571 0.4446 0.4554 0.4589 0.4696 0.475 0.4875 0.4839 0.4911 0.5018 0.5036 0.4946 0.4875 0.4804 0.475 0.4696 0.4679 0.4696 0.4679 0.4321 0.45 0.475 0.5071 0.5179 0.5125 0.4857 0.4714 0.4625 0.4589 0.4696 0.4893 0.5018 0.5357 0.5607 0.5661 0.5607 0.5607 0.5661 0.5643 0.5589 0.5625 0.5589 0.5786 0.5982 0.6054 0.6107 0.5893 0.5786 0.5625 0.5482 0.5375 0.5304 0.5268 0.5107 0.4875 0.4696 0.4839 0.4714 0.4661 0.4429 0.4071 0.3929 0.3696 0.35 0.3214 0.3179 0.3214 0.2964 0.2875 0.2786 0.2821 0.2839 0.2786 0.2768 0.2679 0.2661 0.2536 0.2589 0.2696 0.2643 0.2607 0.2643 0.2839 0.2839 0.2893 0.3036 0.3339 0.3464 0.3536 0.3732 0.3839 0.4071 0.4089 0.4107 0.4446 0.4464 0.4464 0.4518 0.4589 0.4661 0.4696 0.4875 0.4893 0.5071 0.5286 0.5375 0.5446 0.5268 0.5161 0.5089 0.4964 0.5 0.4946 0.4946 0.4946 0.4518 0.4607 0.4929 0.5125 0.5125 0.5036 0.5036 0.4839 0.4857 0.4964 0.4982 0.5036 0.5179 0.5393 0.5643 0.5625 0.5643 0.5589 0.5661 0.5607 0.55 0.5518 0.5786 0.6 0.5929 0.5679 0.5661 0.5696 0.5679 0.5554 0.5393 0.5268 0.5268 0.5125 0.4893 0.4732 0.4804 0.4839 0.4714 0.4482 0.4089 0.3946 0.3929 0.3768 0.3607 0.3375 0.3411 0.3375 0.3286 0.3107 0.2982 0.3018 0.2964 0.2982 0.2929 0.2786 0.2857 0.2839 0.2786 0.2714 0.2607 0.2768 0.2821 0.2821 0.2714 0.2839 0.2786 0.2911 0.2893 0.3071 0.3196 0.3268 0.3464 0.3643 0.3804 0.3982 0.3982 0.4089 0.4196 0.4375 0.4393 0.4411 0.4393 0.45 0.4571 0.4696 0.4875 0.5018 0.5214 0.5232 0.5339 0.5214 0.5179 0.4982 0.5018 0.4911 0.4571 0.4696 0.4875 0.5018 0.5089 0.5 0.5018 0.4821 0.4732 0.4696 0.475 0.475 0.4804 0.4821 0.5071 0.5143 0.525 0.5286 0.5286 0.5268 0.5268 0.5268 0.5268 0.5339 0.5321 0.5232 0.5018 0.4964 0.4946 0.5143 0.5143 0.5107 0.4911 0.475 0.4661 0.4589 0.4304 0.4125 0.3982 0.3911 0.3714 0.3732 0.3625 0.3554 0.3571 0.3304 0.3214 0.2982 0.3018 0.3036 0.2946 0.2786 0.2804 0.2982 0.2929 0.2839 0.2804 0.2786 0.2661 0.2571 0.2643 0.2786 0.2821 0.2857 0.2714 0.275 0.2661 0.2875 0.2893 0.2929 0.2946 0.2857 0.3036 0.325 0.3339 0.3536 0.3643 0.3786 0.3946 0.4089 0.4054 0.4107 0.4196 0.4304 0.4357 0.4482 0.4554 0.4625 0.4696 0.4821 0.5018 0.5089 0.5143 0.5125 0.5 0.4911 0.4357 0.4446 0.4679 0.4625 0.4696 0.4786 0.4893 0.4875 0.4929 0.4929 0.4982 0.4982 0.5232 0.5339 0.5482 0.5554 0.5268 0.5071 0.5054 0.5179 0.5286 0.5214 0.5214 0.5179 0.5339 0.5393 0.5446 0.5339 0.5393 0.5268 0.5107 0.4857 0.4768 0.4786 0.4696 0.4446 0.4214 0.4143 0.4107">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B3-vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid (Slaaghwijk)" id="B3-vorm-zon" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.0051 0.0146 0.0241 0.0336 0.0431 0.0623 0.0814 0.1005 0.1197 0.1402 0.1607 0.1812 0.2018 0.2364 0.2711 0.3058 0.3405 0.3391 0.3377 0.3363 0.3349 0.361 0.387 0.4131 0.4392 0.4194 0.3996 0.3799 0.3601 0.3834 0.4068 0.4301 0.4534 0.4343 0.4152 0.3961 0.3771 0.3761 0.3751 0.3742 0.3732 0.3605 0.3478 0.3351 0.3224 0.299 0.2756 0.2522 0.2288 0.1919 0.1551 0.1182 0.0813 0.0666 0.0518 0.037 0.0222 0.0167 0.0111 0.0056 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0025 0.0111 0.0197 0.0284 0.037 0.0768 0.1166 0.1564 0.1962 0.241 0.2858 0.3306 0.3755 0.4164 0.4572 0.4981 0.539 0.5723 0.6056 0.6389 0.6722 0.6936 0.7149 0.7363 0.7577 0.7653 0.7729 0.7805 0.7881 0.7844 0.7807 0.7771 0.7734 0.7582 0.743 0.7278 0.7126 0.6843 0.656 0.6277 0.5994 0.5621 0.5248 0.4875 0.4502 0.4058 0.3613 0.3169 0.2724 0.2279 0.1833 0.1388 0.0942 0.0737 0.0532 0.0327 0.0123 0.0092 0.0061 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0056 0.0075 0.0171 0.0267 0.0362 0.0458 0.0864 0.1269 0.1675 0.2081 0.2539 0.2998 0.3457 0.3916 0.4323 0.4731 0.5139 0.5547 0.5855 0.6163 0.6471 0.6779 0.6987 0.7195 0.7403 0.7611 0.7682 0.7752 0.7823 0.7894 0.783 0.7767 0.7704 0.7641 0.7492 0.7342 0.7193 0.7044 0.6772 0.65 0.6228 0.5956 0.558 0.5205 0.4829 0.4453 0.4022 0.359 0.3158 0.2727 0.2285 0.1843 0.1401 0.0958 0.075 0.0542 0.0333 0.0125 0.0094 0.0063 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0128 0.0207 0.0285 0.0363 0.0742 0.112 0.1498 0.1876 0.2415 0.2955 0.3494 0.4034 0.4429 0.4824 0.5219 0.5614 0.5925 0.6236 0.6547 0.6858 0.7055 0.7251 0.7448 0.7645 0.7745 0.7846 0.7947 0.8047 0.8002 0.7957 0.7912 0.7867 0.7695 0.7522 0.735 0.7178 0.6919 0.6661 0.6403 0.6144 0.5769 0.5393 0.5017 0.4641 0.4197 0.3752 0.3308 0.2864 0.2405 0.1946 0.1487 0.1028 0.081 0.0592 0.0373 0.0155 0.0116 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0057 0.0076 0.0163 0.025 0.0336 0.0423 0.0705 0.0987 0.1269 0.1551 0.1944 0.2337 0.2729 0.3122 0.374 0.4358 0.4976 0.5595 0.5877 0.6159 0.6441 0.6723 0.6937 0.7151 0.7365 0.7579 0.7704 0.783 0.7955 0.808 0.8014 0.7948 0.7881 0.7815 0.7676 0.7536 0.7396 0.7256 0.7 0.6743 0.6486 0.6229 0.5835 0.5441 0.5047 0.4654 0.4205 0.3756 0.3307 0.2858 0.2404 0.195 0.1496 0.1042 0.082 0.0599 0.0377 0.0155 0.0117 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0101 0.0152 0.0203 0.0254 0.0505 0.0756 0.1007 0.1257 0.1964 0.267 0.3377 0.4083 0.4471 0.486 0.5248 0.5637 0.5966 0.6295 0.6624 0.6954 0.7159 0.7364 0.7569 0.7774 0.7853 0.7931 0.801 0.8089 0.8052 0.8015 0.7978 0.7941 0.7784 0.7627 0.747 0.7313 0.704 0.6767 0.6494 0.6222 0.5834 0.5446 0.5058 0.467 0.4198 0.3726 0.3253 0.2781 0.2326 0.1871 0.1417 0.0962 0.0753 0.0543 0.0334 0.0125 0.0094 0.0062 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.005 0.0075 0.01 0.0168 0.0236 0.0304 0.0372 0.0663 0.0954 0.1245 0.1536 0.206 0.2585 0.3109 0.3634 0.3958 0.4282 0.4606 0.4931 0.5274 0.5617 0.596 0.6304 0.658 0.6857 0.7134 0.7411 0.7499 0.7587 0.7675 0.7763 0.7726 0.769 0.7654 0.7617 0.7413 0.7208 0.7003 0.6798 0.6473 0.6147 0.5822 0.5496 0.5227 0.4958 0.4689 0.442 0.3986 0.3551 0.3117 0.2683 0.2212 0.174 0.1268 0.0796 0.064 0.0484 0.0328 0.0172 0.0129 0.0086 0.0043 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B3-vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Slaaghwijk x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 1848 woningen (Slaaghwijk)" id="B3-vorm-warmtepomp" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="47.9455 47.9455 47.9455 47.9455 42.8084 42.8084 42.8084 42.8084 46.2331 46.2331 46.2331 46.2331 54.7948 54.7948 54.7948 54.7948 70.2058 70.2058 70.2058 70.2058 104.4526 104.4526 104.4526 104.4526 181.5078 181.5078 181.5078 181.5078 241.4396 241.4396 241.4396 241.4396 205.4805 205.4805 205.4805 205.4805 162.6721 162.6721 162.6721 162.6721 140.4117 140.4117 140.4117 140.4117 131.85 131.85 131.85 131.85 118.1513 118.1513 118.1513 118.1513 97.6032 97.6032 97.6032 97.6032 97.6032 97.6032 97.6032 97.6032 101.0279 101.0279 101.0279 101.0279 106.1649 106.1649 106.1649 106.1649 136.987 136.987 136.987 136.987 142.124 142.124 142.124 142.124 142.124 142.124 142.124 142.124 155.8227 155.8227 155.8227 155.8227 140.4117 140.4117 140.4117 140.4117 109.5896 109.5896 109.5896 109.5896 73.6305 73.6305 73.6305 73.6305 58.2195 58.2195 58.2195 58.2195 58.2195 58.2195 58.2195 58.2195 59.9318 59.9318 59.9318 59.9318 66.7812 66.7812 66.7812 66.7812 83.9045 83.9045 83.9045 83.9045 125.0006 125.0006 125.0006 125.0006 212.3299 212.3299 212.3299 212.3299 267.1247 267.1247 267.1247 267.1247 217.4669 217.4669 217.4669 217.4669 162.6721 162.6721 162.6721 162.6721 125.0006 125.0006 125.0006 125.0006 102.7403 102.7403 102.7403 102.7403 92.4662 92.4662 92.4662 92.4662 80.4799 80.4799 80.4799 80.4799 68.4935 68.4935 68.4935 68.4935 66.7812 66.7812 66.7812 66.7812 78.7675 78.7675 78.7675 78.7675 101.0279 101.0279 101.0279 101.0279 114.7266 114.7266 114.7266 114.7266 116.439 116.439 116.439 116.439 119.8636 119.8636 119.8636 119.8636 119.8636 119.8636 119.8636 119.8636 95.8909 95.8909 95.8909 95.8909 65.0688 65.0688 65.0688 65.0688 49.6578 49.6578 49.6578 49.6578 47.9455 47.9455 47.9455 47.9455 53.0825 53.0825 53.0825 53.0825 61.6442 61.6442 61.6442 61.6442 78.7675 78.7675 78.7675 78.7675 116.439 116.439 116.439 116.439 196.9188 196.9188 196.9188 196.9188 244.8643 244.8643 244.8643 244.8643 196.9188 196.9188 196.9188 196.9188 142.124 142.124 142.124 142.124 102.7403 102.7403 102.7403 102.7403 82.1922 82.1922 82.1922 82.1922 71.9182 71.9182 71.9182 71.9182 61.6442 61.6442 61.6442 61.6442 54.7948 54.7948 54.7948 54.7948 54.7948 54.7948 54.7948 54.7948 63.3565 63.3565 63.3565 63.3565 85.6169 85.6169 85.6169 85.6169 99.3156 99.3156 99.3156 99.3156 99.3156 99.3156 99.3156 99.3156 101.0279 101.0279 101.0279 101.0279 97.6032 97.6032 97.6032 97.6032 80.4799 80.4799 80.4799 80.4799 53.0825 53.0825 53.0825 53.0825 39.3838 39.3838 39.3838 39.3838 39.3838 39.3838 39.3838 39.3838 42.8084 42.8084 42.8084 42.8084 47.9455 47.9455 47.9455 47.9455 58.2195 58.2195 58.2195 58.2195 87.3292 87.3292 87.3292 87.3292 155.8227 155.8227 155.8227 155.8227 210.6175 210.6175 210.6175 210.6175 184.9325 184.9325 184.9325 184.9325 136.987 136.987 136.987 136.987 102.7403 102.7403 102.7403 102.7403 87.3292 87.3292 87.3292 87.3292 78.7675 78.7675 78.7675 78.7675 68.4935 68.4935 68.4935 68.4935 61.6442 61.6442 61.6442 61.6442 63.3565 63.3565 63.3565 63.3565 73.6305 73.6305 73.6305 73.6305 94.1786 94.1786 94.1786 94.1786 107.8773 107.8773 107.8773 107.8773 107.8773 107.8773 107.8773 107.8773 111.3019 111.3019 111.3019 111.3019 109.5896 109.5896 109.5896 109.5896 89.0416 89.0416 89.0416 89.0416 63.3565 63.3565 63.3565 63.3565 49.6578 49.6578 49.6578 49.6578 47.9455 47.9455 47.9455 47.9455 51.3701 51.3701 51.3701 51.3701 59.9318 59.9318 59.9318 59.9318 75.3429 75.3429 75.3429 75.3429 107.8773 107.8773 107.8773 107.8773 179.7955 179.7955 179.7955 179.7955 226.0286 226.0286 226.0286 226.0286 207.1929 207.1929 207.1929 207.1929 166.0968 166.0968 166.0968 166.0968 114.7266 114.7266 114.7266 114.7266 92.4662 92.4662 92.4662 92.4662 83.9045 83.9045 83.9045 83.9045 78.7675 78.7675 78.7675 78.7675 70.2058 70.2058 70.2058 70.2058 70.2058 70.2058 70.2058 70.2058 80.4799 80.4799 80.4799 80.4799 99.3156 99.3156 99.3156 99.3156 111.3019 111.3019 111.3019 111.3019 116.439 116.439 116.439 116.439 119.8636 119.8636 119.8636 119.8636 118.1513 118.1513 118.1513 118.1513 97.6032 97.6032 97.6032 97.6032 73.6305 73.6305 73.6305 73.6305 63.3565 63.3565 63.3565 63.3565 61.6442 61.6442 61.6442 61.6442 65.0688 65.0688 65.0688 65.0688 68.4935 68.4935 68.4935 68.4935 73.6305 73.6305 73.6305 73.6305 92.4662 92.4662 92.4662 92.4662 138.6994 138.6994 138.6994 138.6994 198.6312 198.6312 198.6312 198.6312 226.0286 226.0286 226.0286 226.0286 195.2065 195.2065 195.2065 195.2065 138.6994 138.6994 138.6994 138.6994 107.8773 107.8773 107.8773 107.8773 94.1786 94.1786 94.1786 94.1786 82.1922 82.1922 82.1922 82.1922 70.2058 70.2058 70.2058 70.2058 68.4935 68.4935 68.4935 68.4935 70.2058 70.2058 70.2058 70.2058 80.4799 80.4799 80.4799 80.4799 94.1786 94.1786 94.1786 94.1786 101.0279 101.0279 101.0279 101.0279 104.4526 104.4526 104.4526 104.4526 101.0279 101.0279 101.0279 101.0279 82.1922 82.1922 82.1922 82.1922 63.3565 63.3565 63.3565 63.3565 51.3701 51.3701 51.3701 51.3701 47.9455 47.9455 47.9455 47.9455 51.3701 51.3701 51.3701 51.3701 54.7948 54.7948 54.7948 54.7948 63.3565 63.3565 63.3565 63.3565 78.7675 78.7675 78.7675 78.7675 113.0143 113.0143 113.0143 113.0143 159.2474 159.2474 159.2474 159.2474 172.9461 172.9461 172.9461 172.9461 157.5351 157.5351 157.5351 157.5351 131.85 131.85 131.85 131.85 106.1649 106.1649 106.1649 106.1649 89.0416 89.0416 89.0416 89.0416 77.0552 77.0552 77.0552 77.0552 65.0688 65.0688 65.0688 65.0688 61.6442 61.6442 61.6442 61.6442 61.6442 61.6442 61.6442 61.6442 75.3429 75.3429 75.3429 75.3429 85.6169 85.6169 85.6169 85.6169 90.7539 90.7539 90.7539 90.7539 92.4662 92.4662 92.4662 92.4662 90.7539 90.7539 90.7539 90.7539 77.0552 77.0552 77.0552 77.0552 58.2195 58.2195 58.2195 58.2195">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B3-vorm-warmtepomp-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Marewijk, kwartier, 1 = jaarpiek (Marewijk)" id="B4-vorm-afname" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.3273 0.3039 0.2909 0.2805 0.2675 0.2649 0.2545 0.2519 0.2494 0.2442 0.239 0.2338 0.2364 0.2338 0.2338 0.2338 0.2338 0.2312 0.2364 0.2364 0.239 0.2416 0.2468 0.2545 0.2857 0.3091 0.3247 0.3532 0.4338 0.4442 0.4519 0.4649 0.4935 0.5013 0.5195 0.5403 0.5455 0.5532 0.5532 0.5558 0.5584 0.5481 0.5455 0.5481 0.5558 0.561 0.5662 0.5818 0.5948 0.5896 0.587 0.5766 0.5818 0.587 0.5662 0.5558 0.5636 0.5714 0.5766 0.5792 0.5584 0.5636 0.561 0.574 0.561 0.5792 0.5974 0.6026 0.6234 0.6675 0.6961 0.7221 0.6961 0.6597 0.6234 0.6156 0.6052 0.587 0.5792 0.5766 0.5662 0.5766 0.5714 0.5688 0.5169 0.5143 0.5013 0.4857 0.4597 0.4494 0.439 0.426 0.3974 0.3844 0.3662 0.3481 0.3351 0.3247 0.3039 0.2935 0.2831 0.2805 0.2649 0.2597 0.2545 0.2519 0.2468 0.2468 0.2416 0.2416 0.2364 0.2364 0.2364 0.2364 0.239 0.2416 0.2442 0.2442 0.2494 0.2597 0.2805 0.2987 0.3143 0.3429 0.4234 0.4519 0.4701 0.4805 0.4935 0.5117 0.5299 0.5351 0.5403 0.5481 0.5506 0.5844 0.587 0.5714 0.5714 0.5714 0.5662 0.5688 0.5662 0.5636 0.5714 0.5766 0.5558 0.561 0.5558 0.5532 0.5532 0.5506 0.5429 0.5429 0.5455 0.5351 0.5377 0.5403 0.5455 0.5558 0.5455 0.5506 0.5584 0.574 0.6078 0.6234 0.6597 0.6805 0.6753 0.6338 0.626 0.6026 0.5922 0.5844 0.5818 0.5844 0.5818 0.5714 0.5636 0.5636 0.5039 0.5065 0.4987 0.4831 0.4623 0.4442 0.439 0.4208 0.4052 0.3844 0.3688 0.3506 0.3325 0.3169 0.3013 0.2883 0.2779 0.2675 0.2623 0.2545 0.2545 0.2442 0.2442 0.2416 0.239 0.2364 0.2338 0.2312 0.2338 0.2338 0.2364 0.2416 0.2442 0.2468 0.2494 0.2597 0.2935 0.3065 0.3221 0.3481 0.4364 0.4442 0.4701 0.4831 0.5117 0.5273 0.5532 0.5481 0.5714 0.5792 0.5792 0.5766 0.5688 0.5792 0.574 0.5714 0.5662 0.5714 0.574 0.5792 0.5844 0.5792 0.587 0.5844 0.5844 0.5662 0.5584 0.574 0.5558 0.5532 0.5558 0.5481 0.5429 0.5558 0.5481 0.5403 0.5584 0.5558 0.5662 0.5896 0.6 0.6312 0.6701 0.6727 0.6623 0.6571 0.6234 0.6026 0.5896 0.5714 0.5584 0.5506 0.5455 0.5455 0.5429 0.5403 0.4935 0.4935 0.4883 0.4857 0.4779 0.4519 0.4338 0.413 0.3974 0.387 0.3688 0.3481 0.3377 0.3169 0.3065 0.2935 0.2831 0.2701 0.2597 0.2545 0.2494 0.2442 0.2416 0.239 0.2364 0.2338 0.2312 0.2286 0.2312 0.2286 0.2312 0.239 0.239 0.2442 0.2494 0.2571 0.2805 0.3039 0.3221 0.3403 0.4156 0.4182 0.4416 0.4623 0.4883 0.4935 0.5091 0.5273 0.5325 0.5351 0.5299 0.5558 0.5688 0.561 0.5532 0.5584 0.5532 0.5584 0.5636 0.5584 0.5558 0.5636 0.5662 0.5532 0.5636 0.5532 0.5506 0.5558 0.5584 0.5429 0.5403 0.5299 0.5351 0.5403 0.5506 0.5429 0.5584 0.5481 0.5584 0.5766 0.5948 0.626 0.6494 0.6701 0.6753 0.6753 0.6545 0.6519 0.6468 0.6286 0.6286 0.6286 0.6234 0.6182 0.613 0.6078 0.5558 0.5351 0.5065 0.4883 0.4649 0.4519 0.4442 0.4312 0.4208 0.4026 0.3818 0.3584 0.3429 0.3273 0.3117 0.2987 0.2909 0.2779 0.2675 0.2597 0.2571 0.2519 0.2468 0.2442 0.239 0.2416 0.239 0.239 0.239 0.2416 0.2416 0.2468 0.2468 0.2494 0.2519 0.2649 0.2857 0.3065 0.3221 0.3403 0.4208 0.4234 0.4364 0.4597 0.5039 0.5195 0.5403 0.5558 0.5896 0.5792 0.5844 0.5844 0.5792 0.587 0.5818 0.5766 0.5818 0.5766 0.5844 0.574 0.5818 0.5896 0.587 0.5792 0.5844 0.5714 0.5662 0.5662 0.5662 0.5688 0.5688 0.5532 0.5481 0.5429 0.5481 0.5506 0.5636 0.5506 0.561 0.5688 0.5844 0.6078 0.639 0.6494 0.6442 0.6156 0.5974 0.5844 0.574 0.561 0.5506 0.5481 0.5429 0.5403 0.5351 0.5351 0.4909 0.4909 0.4857 0.4753 0.4545 0.4494 0.4364 0.426 0.413 0.3948 0.3792 0.3714 0.3532 0.3429 0.3299 0.3143 0.3013 0.2961 0.2883 0.2805 0.2701 0.2675 0.2623 0.2545 0.2494 0.2442 0.2442 0.2442 0.2442 0.239 0.2416 0.2468 0.2442 0.2468 0.2468 0.2494 0.2701 0.2805 0.2909 0.3117 0.3403 0.3455 0.3506 0.374 0.3922 0.4026 0.4364 0.4623 0.4857 0.4935 0.5039 0.5195 0.5351 0.5351 0.5325 0.5299 0.5377 0.5351 0.5351 0.5351 0.5377 0.5481 0.5455 0.5429 0.5325 0.5299 0.5221 0.5221 0.5273 0.5117 0.5013 0.5039 0.4935 0.4987 0.5091 0.4961 0.4857 0.4909 0.5013 0.5013 0.5065 0.5221 0.5429 0.5688 0.5584 0.5325 0.5195 0.4987 0.5065 0.4935 0.4779 0.4805 0.4805 0.4831 0.4857 0.4701 0.4727 0.4649 0.4545 0.4519 0.4442 0.4286 0.4208 0.4078 0.3948 0.3766 0.361 0.3506 0.3299 0.3117 0.3013 0.2935 0.2831 0.2753 0.2701 0.2623 0.2623 0.2597 0.2545 0.2442 0.2468 0.239 0.2364 0.2364 0.2338 0.2364 0.239 0.239 0.2338 0.2364 0.239 0.239 0.2494 0.2545 0.2545 0.2571 0.2675 0.2727 0.2909 0.3117 0.3455 0.3584 0.3688 0.4 0.4156 0.4312 0.4286 0.4675 0.4935 0.4961 0.4883 0.4831 0.4831 0.4909 0.4857 0.5143 0.5143 0.5169 0.5169 0.5195 0.5065 0.5013 0.4935 0.4883 0.5013 0.5039 0.4805 0.4727 0.4805 0.4779 0.4909 0.4675 0.4701 0.4753 0.4753 0.4935 0.4935 0.4883 0.5013 0.5143 0.5195 0.5195 0.5013 0.4961 0.4935 0.4909 0.4857 0.4831 0.4779 0.4779 0.4675 0.4597 0.4649 0.4649 0.4545 0.4416 0.4312 0.4182 0.4156 0.3922 0.3792 0.3662 0.3558 0.3455">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B4-vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid (Marewijk)" id="B4-vorm-zon" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.0051 0.0146 0.0241 0.0336 0.0431 0.0623 0.0814 0.1005 0.1197 0.1402 0.1607 0.1812 0.2018 0.2364 0.2711 0.3058 0.3405 0.3391 0.3377 0.3363 0.3349 0.361 0.387 0.4131 0.4392 0.4194 0.3996 0.3799 0.3601 0.3834 0.4068 0.4301 0.4534 0.4343 0.4152 0.3961 0.3771 0.3761 0.3751 0.3742 0.3732 0.3605 0.3478 0.3351 0.3224 0.299 0.2756 0.2522 0.2288 0.1919 0.1551 0.1182 0.0813 0.0666 0.0518 0.037 0.0222 0.0167 0.0111 0.0056 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0025 0.0111 0.0197 0.0284 0.037 0.0768 0.1166 0.1564 0.1962 0.241 0.2858 0.3306 0.3755 0.4164 0.4572 0.4981 0.539 0.5723 0.6056 0.6389 0.6722 0.6936 0.7149 0.7363 0.7577 0.7653 0.7729 0.7805 0.7881 0.7844 0.7807 0.7771 0.7734 0.7582 0.743 0.7278 0.7126 0.6843 0.656 0.6277 0.5994 0.5621 0.5248 0.4875 0.4502 0.4058 0.3613 0.3169 0.2724 0.2279 0.1833 0.1388 0.0942 0.0737 0.0532 0.0327 0.0123 0.0092 0.0061 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0056 0.0075 0.0171 0.0267 0.0362 0.0458 0.0864 0.1269 0.1675 0.2081 0.2539 0.2998 0.3457 0.3916 0.4323 0.4731 0.5139 0.5547 0.5855 0.6163 0.6471 0.6779 0.6987 0.7195 0.7403 0.7611 0.7682 0.7752 0.7823 0.7894 0.783 0.7767 0.7704 0.7641 0.7492 0.7342 0.7193 0.7044 0.6772 0.65 0.6228 0.5956 0.558 0.5205 0.4829 0.4453 0.4022 0.359 0.3158 0.2727 0.2285 0.1843 0.1401 0.0958 0.075 0.0542 0.0333 0.0125 0.0094 0.0063 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0128 0.0207 0.0285 0.0363 0.0742 0.112 0.1498 0.1876 0.2415 0.2955 0.3494 0.4034 0.4429 0.4824 0.5219 0.5614 0.5925 0.6236 0.6547 0.6858 0.7055 0.7251 0.7448 0.7645 0.7745 0.7846 0.7947 0.8047 0.8002 0.7957 0.7912 0.7867 0.7695 0.7522 0.735 0.7178 0.6919 0.6661 0.6403 0.6144 0.5769 0.5393 0.5017 0.4641 0.4197 0.3752 0.3308 0.2864 0.2405 0.1946 0.1487 0.1028 0.081 0.0592 0.0373 0.0155 0.0116 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0057 0.0076 0.0163 0.025 0.0336 0.0423 0.0705 0.0987 0.1269 0.1551 0.1944 0.2337 0.2729 0.3122 0.374 0.4358 0.4976 0.5595 0.5877 0.6159 0.6441 0.6723 0.6937 0.7151 0.7365 0.7579 0.7704 0.783 0.7955 0.808 0.8014 0.7948 0.7881 0.7815 0.7676 0.7536 0.7396 0.7256 0.7 0.6743 0.6486 0.6229 0.5835 0.5441 0.5047 0.4654 0.4205 0.3756 0.3307 0.2858 0.2404 0.195 0.1496 0.1042 0.082 0.0599 0.0377 0.0155 0.0117 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0101 0.0152 0.0203 0.0254 0.0505 0.0756 0.1007 0.1257 0.1964 0.267 0.3377 0.4083 0.4471 0.486 0.5248 0.5637 0.5966 0.6295 0.6624 0.6954 0.7159 0.7364 0.7569 0.7774 0.7853 0.7931 0.801 0.8089 0.8052 0.8015 0.7978 0.7941 0.7784 0.7627 0.747 0.7313 0.704 0.6767 0.6494 0.6222 0.5834 0.5446 0.5058 0.467 0.4198 0.3726 0.3253 0.2781 0.2326 0.1871 0.1417 0.0962 0.0753 0.0543 0.0334 0.0125 0.0094 0.0062 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.005 0.0075 0.01 0.0168 0.0236 0.0304 0.0372 0.0663 0.0954 0.1245 0.1536 0.206 0.2585 0.3109 0.3634 0.3958 0.4282 0.4606 0.4931 0.5274 0.5617 0.596 0.6304 0.658 0.6857 0.7134 0.7411 0.7499 0.7587 0.7675 0.7763 0.7726 0.769 0.7654 0.7617 0.7413 0.7208 0.7003 0.6798 0.6473 0.6147 0.5822 0.5496 0.5227 0.4958 0.4689 0.442 0.3986 0.3551 0.3117 0.2683 0.2212 0.174 0.1268 0.0796 0.064 0.0484 0.0328 0.0172 0.0129 0.0086 0.0043 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B4-vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Marewijk x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 1477 woningen (Marewijk)" id="B4-vorm-warmtepomp" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="92.1254 92.1254 92.1254 92.1254 83.5556 83.5556 83.5556 83.5556 89.9829 89.9829 89.9829 89.9829 107.1225 107.1225 107.1225 107.1225 134.9744 134.9744 134.9744 134.9744 203.5328 203.5328 203.5328 203.5328 355.6469 355.6469 355.6469 355.6469 471.3392 471.3392 471.3392 471.3392 404.9232 404.9232 404.9232 404.9232 319.2252 319.2252 319.2252 319.2252 269.9488 269.9488 269.9488 269.9488 252.8092 252.8092 252.8092 252.8092 222.8149 222.8149 222.8149 222.8149 182.1083 182.1083 182.1083 182.1083 179.9659 179.9659 179.9659 179.9659 190.6781 190.6781 190.6781 190.6781 209.9602 209.9602 209.9602 209.9602 272.0913 272.0913 272.0913 272.0913 282.8035 282.8035 282.8035 282.8035 280.6611 280.6611 280.6611 280.6611 306.3705 306.3705 306.3705 306.3705 274.2337 274.2337 274.2337 274.2337 212.1026 212.1026 212.1026 212.1026 139.2593 139.2593 139.2593 139.2593 111.4074 111.4074 111.4074 111.4074 111.4074 111.4074 111.4074 111.4074 117.8348 117.8348 117.8348 117.8348 128.5471 128.5471 128.5471 128.5471 162.8263 162.8263 162.8263 162.8263 244.2394 244.2394 244.2394 244.2394 415.6355 415.6355 415.6355 415.6355 524.9005 524.9005 524.9005 524.9005 428.4902 428.4902 428.4902 428.4902 319.2252 319.2252 319.2252 319.2252 242.097 242.097 242.097 242.097 190.6781 190.6781 190.6781 190.6781 171.3961 171.3961 171.3961 171.3961 149.9716 149.9716 149.9716 149.9716 128.5471 128.5471 128.5471 128.5471 126.4046 126.4046 126.4046 126.4046 152.114 152.114 152.114 152.114 203.5328 203.5328 203.5328 203.5328 227.0998 227.0998 227.0998 227.0998 229.2422 229.2422 229.2422 229.2422 237.8121 237.8121 237.8121 237.8121 233.5271 233.5271 233.5271 233.5271 184.2508 184.2508 184.2508 184.2508 122.1197 122.1197 122.1197 122.1197 94.2678 94.2678 94.2678 94.2678 94.2678 94.2678 94.2678 94.2678 102.8376 102.8376 102.8376 102.8376 119.9773 119.9773 119.9773 119.9773 152.114 152.114 152.114 152.114 224.9573 224.9573 224.9573 224.9573 387.7836 387.7836 387.7836 387.7836 479.909 479.909 479.909 479.909 387.7836 387.7836 387.7836 387.7836 276.3762 276.3762 276.3762 276.3762 192.8206 192.8206 192.8206 192.8206 154.2565 154.2565 154.2565 154.2565 137.1169 137.1169 137.1169 137.1169 117.8348 117.8348 117.8348 117.8348 102.8376 102.8376 102.8376 102.8376 104.9801 104.9801 104.9801 104.9801 122.1197 122.1197 122.1197 122.1197 169.2536 169.2536 169.2536 169.2536 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 190.6781 190.6781 190.6781 190.6781 156.3989 156.3989 156.3989 156.3989 102.8376 102.8376 102.8376 102.8376 74.9858 74.9858 74.9858 74.9858 74.9858 74.9858 74.9858 74.9858 81.4131 81.4131 81.4131 81.4131 92.1254 92.1254 92.1254 92.1254 113.5499 113.5499 113.5499 113.5499 171.3961 171.3961 171.3961 171.3961 306.3705 306.3705 306.3705 306.3705 413.493 413.493 413.493 413.493 366.3591 366.3591 366.3591 366.3591 267.8064 267.8064 267.8064 267.8064 190.6781 190.6781 190.6781 190.6781 164.9687 164.9687 164.9687 164.9687 147.8291 147.8291 147.8291 147.8291 130.6895 130.6895 130.6895 130.6895 117.8348 117.8348 117.8348 117.8348 122.1197 122.1197 122.1197 122.1197 143.5442 143.5442 143.5442 143.5442 188.5357 188.5357 188.5357 188.5357 214.2451 214.2451 214.2451 214.2451 214.2451 214.2451 214.2451 214.2451 218.53 218.53 218.53 218.53 214.2451 214.2451 214.2451 214.2451 173.5385 173.5385 173.5385 173.5385 119.9773 119.9773 119.9773 119.9773 94.2678 94.2678 94.2678 94.2678 92.1254 92.1254 92.1254 92.1254 98.5527 98.5527 98.5527 98.5527 115.6923 115.6923 115.6923 115.6923 145.6867 145.6867 145.6867 145.6867 212.1026 212.1026 212.1026 212.1026 351.3619 351.3619 351.3619 351.3619 443.4873 443.4873 443.4873 443.4873 409.2081 409.2081 409.2081 409.2081 327.795 327.795 327.795 327.795 216.3875 216.3875 216.3875 216.3875 173.5385 173.5385 173.5385 173.5385 158.5414 158.5414 158.5414 158.5414 147.8291 147.8291 147.8291 147.8291 132.832 132.832 132.832 132.832 137.1169 137.1169 137.1169 137.1169 160.6838 160.6838 160.6838 160.6838 197.1055 197.1055 197.1055 197.1055 220.6724 220.6724 220.6724 220.6724 231.3847 231.3847 231.3847 231.3847 237.8121 237.8121 237.8121 237.8121 231.3847 231.3847 231.3847 231.3847 188.5357 188.5357 188.5357 188.5357 141.4018 141.4018 141.4018 141.4018 122.1197 122.1197 122.1197 122.1197 117.8348 117.8348 117.8348 117.8348 126.4046 126.4046 126.4046 126.4046 132.832 132.832 132.832 132.832 145.6867 145.6867 145.6867 145.6867 179.9659 179.9659 179.9659 179.9659 272.0913 272.0913 272.0913 272.0913 396.3534 396.3534 396.3534 396.3534 454.1996 454.1996 454.1996 454.1996 387.7836 387.7836 387.7836 387.7836 267.8064 267.8064 267.8064 267.8064 203.5328 203.5328 203.5328 203.5328 179.9659 179.9659 179.9659 179.9659 156.3989 156.3989 156.3989 156.3989 132.832 132.832 132.832 132.832 132.832 132.832 132.832 132.832 134.9744 134.9744 134.9744 134.9744 160.6838 160.6838 160.6838 160.6838 186.3932 186.3932 186.3932 186.3932 203.5328 203.5328 203.5328 203.5328 207.8177 207.8177 207.8177 207.8177 197.1055 197.1055 197.1055 197.1055 160.6838 160.6838 160.6838 160.6838 122.1197 122.1197 122.1197 122.1197 100.6952 100.6952 100.6952 100.6952 92.1254 92.1254 92.1254 92.1254 98.5527 98.5527 98.5527 98.5527 107.1225 107.1225 107.1225 107.1225 124.2622 124.2622 124.2622 124.2622 154.2565 154.2565 154.2565 154.2565 222.8149 222.8149 222.8149 222.8149 317.0827 317.0827 317.0827 317.0827 349.2195 349.2195 349.2195 349.2195 317.0827 317.0827 317.0827 317.0827 261.379 261.379 261.379 261.379 203.5328 203.5328 203.5328 203.5328 169.2536 169.2536 169.2536 169.2536 145.6867 145.6867 145.6867 145.6867 119.9773 119.9773 119.9773 119.9773 117.8348 117.8348 117.8348 117.8348 117.8348 117.8348 117.8348 117.8348 143.5442 143.5442 143.5442 143.5442 167.1112 167.1112 167.1112 167.1112 177.8234 177.8234 177.8234 177.8234 182.1083 182.1083 182.1083 182.1083 175.681 175.681 175.681 175.681 147.8291 147.8291 147.8291 147.8291 111.4074 111.4074 111.4074 111.4074">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B4-vorm-warmtepomp-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname De Camp, kwartier, 1 = jaarpiek (De Camp)" id="B5-vorm-afname" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.2853 0.279 0.2696 0.2602 0.2571 0.2508 0.2414 0.2382 0.2414 0.2414 0.2382 0.2382 0.2351 0.2288 0.232 0.2351 0.2351 0.232 0.2351 0.2382 0.2382 0.2445 0.2476 0.2539 0.2947 0.3009 0.3166 0.3323 0.4013 0.4232 0.4389 0.4483 0.4765 0.4922 0.4984 0.5141 0.5361 0.5643 0.5862 0.5956 0.6082 0.6082 0.627 0.6426 0.6301 0.6207 0.6301 0.6395 0.6489 0.652 0.6395 0.6238 0.6238 0.6238 0.6238 0.6176 0.6301 0.6238 0.627 0.6332 0.6207 0.6207 0.6301 0.6364 0.6395 0.6426 0.652 0.6552 0.6646 0.6897 0.6959 0.7147 0.6865 0.6332 0.5768 0.558 0.5361 0.5172 0.5047 0.4984 0.4922 0.4922 0.4953 0.5016 0.4357 0.4357 0.4169 0.4044 0.3918 0.373 0.3636 0.3542 0.348 0.3386 0.3229 0.3103 0.3009 0.2915 0.279 0.2727 0.2696 0.2633 0.2571 0.2539 0.2476 0.2445 0.2445 0.2508 0.2445 0.2414 0.232 0.2382 0.2382 0.2382 0.2414 0.2414 0.2445 0.2445 0.2476 0.2602 0.2978 0.3103 0.3166 0.3354 0.3918 0.4075 0.4232 0.4326 0.4639 0.4796 0.4922 0.5047 0.5549 0.5705 0.5705 0.605 0.6113 0.6113 0.6113 0.6207 0.6332 0.6238 0.627 0.627 0.6458 0.652 0.6332 0.6238 0.6332 0.6332 0.627 0.6144 0.6113 0.6113 0.6238 0.6238 0.6238 0.6238 0.6144 0.6301 0.6207 0.6238 0.6364 0.6332 0.6552 0.674 0.6897 0.7022 0.6614 0.6082 0.5705 0.5517 0.5423 0.5235 0.5172 0.511 0.5141 0.511 0.5047 0.5047 0.4483 0.442 0.4389 0.4263 0.4201 0.3918 0.3856 0.3668 0.3511 0.3417 0.326 0.3103 0.3041 0.2915 0.2759 0.2665 0.2633 0.2602 0.2539 0.2476 0.2414 0.2351 0.2414 0.2414 0.2414 0.2382 0.2382 0.232 0.232 0.2351 0.2414 0.2414 0.2476 0.2508 0.2508 0.2602 0.2853 0.3009 0.3135 0.3292 0.3856 0.4013 0.4232 0.4326 0.4545 0.4796 0.4984 0.5016 0.5392 0.5768 0.5831 0.5987 0.5987 0.6019 0.6113 0.6207 0.6238 0.6301 0.6301 0.6332 0.6395 0.6395 0.6332 0.6458 0.6364 0.6332 0.6332 0.6364 0.627 0.6332 0.6332 0.6238 0.6301 0.6395 0.6395 0.6207 0.6332 0.6364 0.6395 0.6489 0.6583 0.6677 0.6928 0.7147 0.6677 0.5925 0.5643 0.5549 0.5423 0.5141 0.511 0.5141 0.5016 0.5016 0.5078 0.5016 0.442 0.4389 0.4263 0.4295 0.4107 0.4044 0.3918 0.3668 0.3542 0.3386 0.3229 0.3072 0.3041 0.2915 0.279 0.2759 0.2665 0.2602 0.2539 0.2476 0.2445 0.2445 0.2445 0.2445 0.2414 0.2414 0.2351 0.232 0.232 0.2351 0.232 0.2414 0.2445 0.2539 0.2539 0.2539 0.2884 0.2978 0.3166 0.3292 0.395 0.4389 0.4702 0.4859 0.5172 0.5298 0.5298 0.5486 0.5611 0.5674 0.5674 0.5987 0.5987 0.5987 0.6144 0.627 0.627 0.6301 0.627 0.6364 0.6426 0.6614 0.6458 0.6395 0.6426 0.6489 0.6301 0.6301 0.6364 0.6489 0.6426 0.6426 0.6332 0.6395 0.6301 0.6395 0.6395 0.6332 0.6426 0.6458 0.6646 0.6928 0.6991 0.721 0.7179 0.7304 0.7179 0.7179 0.7085 0.6959 0.6865 0.674 0.6614 0.6677 0.6677 0.6646 0.5737 0.5329 0.4859 0.4483 0.4232 0.4075 0.3981 0.3824 0.373 0.3668 0.3417 0.3229 0.3197 0.3072 0.2947 0.2884 0.2821 0.2759 0.2727 0.2633 0.2633 0.2571 0.2539 0.2508 0.2508 0.2539 0.2476 0.2414 0.2382 0.2445 0.2476 0.2476 0.2571 0.2571 0.2539 0.2696 0.3009 0.3103 0.3166 0.3292 0.3856 0.4013 0.4138 0.4357 0.4671 0.489 0.4984 0.5141 0.5643 0.5925 0.5956 0.6144 0.6238 0.6332 0.6458 0.6395 0.6332 0.6364 0.6332 0.6395 0.6489 0.6426 0.6332 0.6301 0.6364 0.6458 0.6426 0.6332 0.6364 0.6458 0.6301 0.627 0.627 0.6332 0.6458 0.6771 0.6677 0.6426 0.6489 0.6489 0.6677 0.6865 0.6928 0.7085 0.652 0.6176 0.5643 0.5486 0.5392 0.511 0.511 0.5078 0.5016 0.4953 0.5016 0.4953 0.4357 0.4451 0.4326 0.4263 0.4138 0.3981 0.3887 0.3762 0.3605 0.3448 0.3292 0.3197 0.3135 0.3072 0.2978 0.2947 0.2947 0.2821 0.2696 0.2665 0.2633 0.2602 0.2571 0.2571 0.2539 0.2445 0.2445 0.2445 0.2414 0.2445 0.2445 0.2508 0.2476 0.2445 0.2476 0.2508 0.2759 0.2853 0.2947 0.2947 0.2947 0.2978 0.3135 0.326 0.348 0.3636 0.3762 0.3918 0.4483 0.4859 0.4953 0.5298 0.5423 0.5455 0.5486 0.5549 0.5705 0.5674 0.5893 0.5987 0.6082 0.6019 0.6019 0.6019 0.5987 0.5799 0.5893 0.5893 0.5831 0.5893 0.5768 0.5799 0.5705 0.5799 0.5956 0.5893 0.5799 0.5862 0.5831 0.5831 0.5831 0.5799 0.5893 0.5925 0.5611 0.5235 0.5204 0.5016 0.4639 0.442 0.4483 0.4483 0.4451 0.4483 0.4514 0.4483 0.4451 0.4389 0.4232 0.4075 0.4075 0.395 0.3793 0.373 0.3511 0.3417 0.3229 0.3072 0.3041 0.2947 0.2821 0.2727 0.2696 0.2633 0.2602 0.2571 0.2539 0.2508 0.2539 0.2508 0.2414 0.2414 0.2382 0.2382 0.2382 0.2445 0.2414 0.2476 0.2414 0.2414 0.2414 0.2414 0.2665 0.2759 0.2727 0.2727 0.2821 0.2884 0.2915 0.3072 0.3166 0.3323 0.3542 0.3636 0.3668 0.3856 0.3981 0.4044 0.4201 0.4263 0.4671 0.4671 0.4922 0.5078 0.5204 0.5611 0.5737 0.5486 0.5455 0.5674 0.5611 0.558 0.5611 0.558 0.5517 0.5423 0.5517 0.5486 0.5455 0.5455 0.5643 0.5549 0.5517 0.5486 0.558 0.5549 0.5235 0.5047 0.5047 0.5047 0.5047 0.4577 0.4639 0.4357 0.442 0.4326 0.4201 0.4232 0.4201 0.4169 0.4044 0.4013 0.3918 0.395 0.3981 0.3824 0.3762 0.373 0.3636 0.3511 0.3448 0.3323 0.3072 0.3009">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B5-vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid (De Camp)" id="B5-vorm-zon" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.0051 0.0146 0.0241 0.0336 0.0431 0.0623 0.0814 0.1005 0.1197 0.1402 0.1607 0.1812 0.2018 0.2364 0.2711 0.3058 0.3405 0.3391 0.3377 0.3363 0.3349 0.361 0.387 0.4131 0.4392 0.4194 0.3996 0.3799 0.3601 0.3834 0.4068 0.4301 0.4534 0.4343 0.4152 0.3961 0.3771 0.3761 0.3751 0.3742 0.3732 0.3605 0.3478 0.3351 0.3224 0.299 0.2756 0.2522 0.2288 0.1919 0.1551 0.1182 0.0813 0.0666 0.0518 0.037 0.0222 0.0167 0.0111 0.0056 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0025 0.0111 0.0197 0.0284 0.037 0.0768 0.1166 0.1564 0.1962 0.241 0.2858 0.3306 0.3755 0.4164 0.4572 0.4981 0.539 0.5723 0.6056 0.6389 0.6722 0.6936 0.7149 0.7363 0.7577 0.7653 0.7729 0.7805 0.7881 0.7844 0.7807 0.7771 0.7734 0.7582 0.743 0.7278 0.7126 0.6843 0.656 0.6277 0.5994 0.5621 0.5248 0.4875 0.4502 0.4058 0.3613 0.3169 0.2724 0.2279 0.1833 0.1388 0.0942 0.0737 0.0532 0.0327 0.0123 0.0092 0.0061 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0056 0.0075 0.0171 0.0267 0.0362 0.0458 0.0864 0.1269 0.1675 0.2081 0.2539 0.2998 0.3457 0.3916 0.4323 0.4731 0.5139 0.5547 0.5855 0.6163 0.6471 0.6779 0.6987 0.7195 0.7403 0.7611 0.7682 0.7752 0.7823 0.7894 0.783 0.7767 0.7704 0.7641 0.7492 0.7342 0.7193 0.7044 0.6772 0.65 0.6228 0.5956 0.558 0.5205 0.4829 0.4453 0.4022 0.359 0.3158 0.2727 0.2285 0.1843 0.1401 0.0958 0.075 0.0542 0.0333 0.0125 0.0094 0.0063 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0128 0.0207 0.0285 0.0363 0.0742 0.112 0.1498 0.1876 0.2415 0.2955 0.3494 0.4034 0.4429 0.4824 0.5219 0.5614 0.5925 0.6236 0.6547 0.6858 0.7055 0.7251 0.7448 0.7645 0.7745 0.7846 0.7947 0.8047 0.8002 0.7957 0.7912 0.7867 0.7695 0.7522 0.735 0.7178 0.6919 0.6661 0.6403 0.6144 0.5769 0.5393 0.5017 0.4641 0.4197 0.3752 0.3308 0.2864 0.2405 0.1946 0.1487 0.1028 0.081 0.0592 0.0373 0.0155 0.0116 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0057 0.0076 0.0163 0.025 0.0336 0.0423 0.0705 0.0987 0.1269 0.1551 0.1944 0.2337 0.2729 0.3122 0.374 0.4358 0.4976 0.5595 0.5877 0.6159 0.6441 0.6723 0.6937 0.7151 0.7365 0.7579 0.7704 0.783 0.7955 0.808 0.8014 0.7948 0.7881 0.7815 0.7676 0.7536 0.7396 0.7256 0.7 0.6743 0.6486 0.6229 0.5835 0.5441 0.5047 0.4654 0.4205 0.3756 0.3307 0.2858 0.2404 0.195 0.1496 0.1042 0.082 0.0599 0.0377 0.0155 0.0117 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0101 0.0152 0.0203 0.0254 0.0505 0.0756 0.1007 0.1257 0.1964 0.267 0.3377 0.4083 0.4471 0.486 0.5248 0.5637 0.5966 0.6295 0.6624 0.6954 0.7159 0.7364 0.7569 0.7774 0.7853 0.7931 0.801 0.8089 0.8052 0.8015 0.7978 0.7941 0.7784 0.7627 0.747 0.7313 0.704 0.6767 0.6494 0.6222 0.5834 0.5446 0.5058 0.467 0.4198 0.3726 0.3253 0.2781 0.2326 0.1871 0.1417 0.0962 0.0753 0.0543 0.0334 0.0125 0.0094 0.0062 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.005 0.0075 0.01 0.0168 0.0236 0.0304 0.0372 0.0663 0.0954 0.1245 0.1536 0.206 0.2585 0.3109 0.3634 0.3958 0.4282 0.4606 0.4931 0.5274 0.5617 0.596 0.6304 0.658 0.6857 0.7134 0.7411 0.7499 0.7587 0.7675 0.7763 0.7726 0.769 0.7654 0.7617 0.7413 0.7208 0.7003 0.6798 0.6473 0.6147 0.5822 0.5496 0.5227 0.4958 0.4689 0.442 0.3986 0.3551 0.3117 0.2683 0.2212 0.174 0.1268 0.0796 0.064 0.0484 0.0328 0.0172 0.0129 0.0086 0.0043 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B5-vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas De Camp x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 622 woningen (De Camp)" id="B5-vorm-warmtepomp" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="193.3235 193.3235 193.3235 193.3235 167.8862 167.8862 167.8862 167.8862 172.9736 172.9736 172.9736 172.9736 203.4984 203.4984 203.4984 203.4984 244.1981 244.1981 244.1981 244.1981 340.8598 340.8598 340.8598 340.8598 574.883 574.883 574.883 574.883 763.119 763.119 763.119 763.119 620.6701 620.6701 620.6701 620.6701 524.0084 524.0084 524.0084 524.0084 503.6585 503.6585 503.6585 503.6585 513.8334 513.8334 513.8334 513.8334 503.6585 503.6585 503.6585 503.6585 488.3961 488.3961 488.3961 488.3961 503.6585 503.6585 503.6585 503.6585 422.2592 422.2592 422.2592 422.2592 310.335 310.335 310.335 310.335 366.2971 366.2971 366.2971 366.2971 391.7344 391.7344 391.7344 391.7344 396.8219 396.8219 396.8219 396.8219 457.8714 457.8714 457.8714 457.8714 457.8714 457.8714 457.8714 457.8714 396.8219 396.8219 396.8219 396.8219 289.9852 289.9852 289.9852 289.9852 234.0232 234.0232 234.0232 234.0232 218.7608 218.7608 218.7608 218.7608 218.7608 218.7608 218.7608 218.7608 234.0232 234.0232 234.0232 234.0232 289.9852 289.9852 289.9852 289.9852 406.9968 406.9968 406.9968 406.9968 666.4572 666.4572 666.4572 666.4572 844.5183 844.5183 844.5183 844.5183 656.2823 656.2823 656.2823 656.2823 503.6585 503.6585 503.6585 503.6585 447.6965 447.6965 447.6965 447.6965 508.746 508.746 508.746 508.746 452.7839 452.7839 452.7839 452.7839 386.6469 386.6469 386.6469 386.6469 340.8598 340.8598 340.8598 340.8598 295.0727 295.0727 295.0727 295.0727 264.5479 264.5479 264.5479 264.5479 264.5479 264.5479 264.5479 264.5479 310.335 310.335 310.335 310.335 320.51 320.51 320.51 320.51 356.1222 356.1222 356.1222 356.1222 386.6469 386.6469 386.6469 386.6469 345.9473 345.9473 345.9473 345.9473 254.373 254.373 254.373 254.373 198.4109 198.4109 198.4109 198.4109 183.1486 183.1486 183.1486 183.1486 193.3235 193.3235 193.3235 193.3235 218.7608 218.7608 218.7608 218.7608 269.6354 269.6354 269.6354 269.6354 371.3846 371.3846 371.3846 371.3846 620.6701 620.6701 620.6701 620.6701 773.2939 773.2939 773.2939 773.2939 595.2328 595.2328 595.2328 595.2328 478.2212 478.2212 478.2212 478.2212 478.2212 478.2212 478.2212 478.2212 386.6469 386.6469 386.6469 386.6469 330.6849 330.6849 330.6849 330.6849 264.5479 264.5479 264.5479 264.5479 239.1106 239.1106 239.1106 239.1106 188.236 188.236 188.236 188.236 188.236 188.236 188.236 188.236 234.0232 234.0232 234.0232 234.0232 254.373 254.373 254.373 254.373 264.5479 264.5479 264.5479 264.5479 295.0727 295.0727 295.0727 295.0727 320.51 320.51 320.51 320.51 295.0727 295.0727 295.0727 295.0727 213.6733 213.6733 213.6733 213.6733 157.7113 157.7113 157.7113 157.7113 147.5363 147.5363 147.5363 147.5363 152.6238 152.6238 152.6238 152.6238 167.8862 167.8862 167.8862 167.8862 203.4984 203.4984 203.4984 203.4984 284.8977 284.8977 284.8977 284.8977 493.4836 493.4836 493.4836 493.4836 666.4572 666.4572 666.4572 666.4572 559.6206 559.6206 559.6206 559.6206 447.6965 447.6965 447.6965 447.6965 478.2212 478.2212 478.2212 478.2212 386.6469 386.6469 386.6469 386.6469 335.7723 335.7723 335.7723 335.7723 279.8103 279.8103 279.8103 279.8103 254.373 254.373 254.373 254.373 208.5859 208.5859 208.5859 208.5859 223.8482 223.8482 223.8482 223.8482 259.4605 259.4605 259.4605 259.4605 274.7228 274.7228 274.7228 274.7228 289.9852 289.9852 289.9852 289.9852 325.5974 325.5974 325.5974 325.5974 356.1222 356.1222 356.1222 356.1222 325.5974 325.5974 325.5974 325.5974 249.2855 249.2855 249.2855 249.2855 198.4109 198.4109 198.4109 198.4109 183.1486 183.1486 183.1486 183.1486 188.236 188.236 188.236 188.236 218.7608 218.7608 218.7608 218.7608 269.6354 269.6354 269.6354 269.6354 356.1222 356.1222 356.1222 356.1222 569.7955 569.7955 569.7955 569.7955 717.3318 717.3318 717.3318 717.3318 620.6701 620.6701 620.6701 620.6701 524.0084 524.0084 524.0084 524.0084 513.8334 513.8334 513.8334 513.8334 437.5215 437.5215 437.5215 437.5215 386.6469 386.6469 386.6469 386.6469 335.7723 335.7723 335.7723 335.7723 300.1601 300.1601 300.1601 300.1601 264.5479 264.5479 264.5479 264.5479 244.1981 244.1981 244.1981 244.1981 264.5479 264.5479 264.5479 264.5479 289.9852 289.9852 289.9852 289.9852 315.4225 315.4225 315.4225 315.4225 356.1222 356.1222 356.1222 356.1222 381.5595 381.5595 381.5595 381.5595 356.1222 356.1222 356.1222 356.1222 295.0727 295.0727 295.0727 295.0727 244.1981 244.1981 244.1981 244.1981 234.0232 234.0232 234.0232 234.0232 234.0232 234.0232 234.0232 234.0232 239.1106 239.1106 239.1106 239.1106 254.373 254.373 254.373 254.373 305.2476 305.2476 305.2476 305.2476 406.9968 406.9968 406.9968 406.9968 513.8334 513.8334 513.8334 513.8334 549.4457 549.4457 549.4457 549.4457 503.6585 503.6585 503.6585 503.6585 468.0463 468.0463 468.0463 468.0463 483.3087 483.3087 483.3087 483.3087 366.2971 366.2971 366.2971 366.2971 335.7723 335.7723 335.7723 335.7723 300.1601 300.1601 300.1601 300.1601 239.1106 239.1106 239.1106 239.1106 228.9357 228.9357 228.9357 228.9357 244.1981 244.1981 244.1981 244.1981 244.1981 244.1981 244.1981 244.1981 244.1981 244.1981 244.1981 244.1981 289.9852 289.9852 289.9852 289.9852 310.335 310.335 310.335 310.335 279.8103 279.8103 279.8103 279.8103 234.0232 234.0232 234.0232 234.0232 193.3235 193.3235 193.3235 193.3235 172.9736 172.9736 172.9736 172.9736 183.1486 183.1486 183.1486 183.1486 188.236 188.236 188.236 188.236 213.6733 213.6733 213.6733 213.6733 259.4605 259.4605 259.4605 259.4605 330.6849 330.6849 330.6849 330.6849 386.6469 386.6469 386.6469 386.6469 386.6469 386.6469 386.6469 386.6469 376.472 376.472 376.472 376.472 386.6469 386.6469 386.6469 386.6469 447.6965 447.6965 447.6965 447.6965 412.0842 412.0842 412.0842 412.0842 315.4225 315.4225 315.4225 315.4225 300.1601 300.1601 300.1601 300.1601 218.7608 218.7608 218.7608 218.7608 259.4605 259.4605 259.4605 259.4605 320.51 320.51 320.51 320.51 295.0727 295.0727 295.0727 295.0727 279.8103 279.8103 279.8103 279.8103 295.0727 295.0727 295.0727 295.0727 305.2476 305.2476 305.2476 305.2476 284.8977 284.8977 284.8977 284.8977 239.1106 239.1106 239.1106 239.1106">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B5-vorm-warmtepomp-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Stationskwartier, kwartier, 1 = jaarpiek (Stationskwartier)" id="B6-vorm-afname" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.412 0.4059 0.3947 0.3906 0.3723 0.3896 0.3998 0.3754 0.3632 0.3672 0.3713 0.3672 0.3642 0.3642 0.3937 0.3988 0.3978 0.3967 0.3978 0.409 0.4069 0.4273 0.4527 0.4669 0.473 0.4893 0.5137 0.5392 0.5646 0.5534 0.586 0.6317 0.6409 0.6877 0.7009 0.7457 0.7111 0.7274 0.7294 0.7152 0.6958 0.7182 0.7284 0.7447 0.7263 0.7528 0.7589 0.7579 0.7467 0.7182 0.7284 0.7477 0.7182 0.7141 0.7121 0.6521 0.6612 0.6592 0.6867 0.6775 0.6602 0.6643 0.6551 0.6256 0.6226 0.6226 0.6338 0.6236 0.6287 0.645 0.647 0.6175 0.59 0.5809 0.586 0.5768 0.5646 0.5738 0.5768 0.5605 0.5219 0.5432 0.5483 0.5412 0.5137 0.5127 0.4964 0.4954 0.4863 0.4863 0.4903 0.4517 0.4242 0.4181 0.4222 0.414 0.4242 0.4151 0.4151 0.3917 0.3795 0.3703 0.3723 0.3805 0.3764 0.3622 0.3744 0.3561 0.352 0.3581 0.3601 0.3469 0.3591 0.3591 0.3591 0.3947 0.409 0.3978 0.4181 0.4273 0.4578 0.4761 0.5036 0.5646 0.5982 0.6053 0.6389 0.6592 0.6714 0.706 0.7172 0.6948 0.705 0.7467 0.7233 0.7172 0.7121 0.706 0.6968 0.7162 0.7009 0.7223 0.6816 0.6745 0.6531 0.6562 0.6582 0.6429 0.6663 0.6643 0.6592 0.6541 0.6419 0.6358 0.6267 0.6399 0.6144 0.5992 0.6165 0.6012 0.6033 0.6073 0.6063 0.59 0.6053 0.6012 0.588 0.5799 0.5788 0.5687 0.5453 0.5636 0.5717 0.5585 0.5381 0.5158 0.5137 0.5086 0.5107 0.5025 0.4903 0.471 0.473 0.4639 0.4619 0.4568 0.4537 0.4496 0.4252 0.4222 0.4435 0.4273 0.4018 0.3988 0.3815 0.4008 0.3886 0.3795 0.3886 0.3815 0.3622 0.3591 0.3672 0.3683 0.3703 0.353 0.351 0.3672 0.3723 0.3571 0.3723 0.3845 0.4028 0.4212 0.4303 0.4435 0.4466 0.4761 0.5076 0.5453 0.5849 0.6144 0.5951 0.587 0.5951 0.6277 0.6429 0.6653 0.6775 0.6775 0.6623 0.6663 0.6602 0.6307 0.6409 0.6348 0.6256 0.6205 0.6338 0.6378 0.6205 0.6094 0.6033 0.6287 0.6439 0.6043 0.6104 0.6134 0.586 0.5829 0.5921 0.587 0.589 0.5738 0.5758 0.5778 0.591 0.5707 0.591 0.6063 0.5788 0.5839 0.6033 0.6114 0.5575 0.5544 0.5219 0.5198 0.5178 0.53 0.5524 0.5402 0.531 0.5066 0.4822 0.5005 0.4883 0.4751 0.4649 0.4344 0.4303 0.4273 0.4212 0.409 0.3927 0.4079 0.4374 0.4313 0.4222 0.4222 0.4059 0.3795 0.354 0.3662 0.3906 0.3672 0.3693 0.3784 0.3571 0.3408 0.3601 0.353 0.3591 0.3642 0.3398 0.3428 0.3713 0.3703 0.3723 0.3988 0.4018 0.3947 0.4069 0.4425 0.4791 0.531 0.5666 0.5961 0.6185 0.6612 0.703 0.6918 0.7009 0.7131 0.7416 0.7172 0.7121 0.7111 0.6989 0.7182 0.7152 0.6867 0.6694 0.6633 0.6541 0.6612 0.6592 0.6429 0.648 0.6348 0.6439 0.6205 0.6236 0.6297 0.6144 0.6124 0.6236 0.6165 0.6368 0.6175 0.6236 0.6083 0.6195 0.5829 0.6073 0.6165 0.6083 0.6216 0.6043 0.5677 0.5666 0.5687 0.5432 0.5534 0.5504 0.5443 0.5198 0.5402 0.5036 0.5219 0.5453 0.5209 0.5015 0.4964 0.5097 0.4934 0.468 0.4496 0.4364 0.4466 0.4557 0.4456 0.4334 0.409 0.412 0.3957 0.409 0.4242 0.3988 0.3917 0.3866 0.3906 0.4039 0.3917 0.3754 0.3703 0.3713 0.3774 0.3998 0.3906 0.3611 0.3632 0.3815 0.3978 0.4018 0.412 0.4201 0.4212 0.4303 0.4527 0.4964 0.5137 0.528 0.5483 0.5748 0.5514 0.5921 0.6175 0.648 0.6328 0.6704 0.6704 0.645 0.6389 0.6521 0.7416 0.7467 0.6673 0.6562 0.6633 0.6775 0.6816 0.6165 0.6317 0.6022 0.6165 0.6022 0.6124 0.6216 0.6033 0.6012 0.588 0.6063 0.6256 0.5931 0.6012 0.5799 0.5605 0.5748 0.5778 0.5758 0.5809 0.5605 0.6083 0.6053 0.6226 0.59 0.5565 0.5554 0.5392 0.5392 0.528 0.5524 0.5493 0.5107 0.5076 0.4954 0.5015 0.4802 0.473 0.4822 0.5036 0.5015 0.4802 0.4527 0.4547 0.4639 0.4527 0.4395 0.4283 0.4262 0.4354 0.4364 0.4201 0.4242 0.4181 0.3754 0.3886 0.4212 0.4171 0.4059 0.4323 0.3703 0.3469 0.3683 0.3815 0.4059 0.4008 0.4201 0.3795 0.3408 0.3815 0.3906 0.3957 0.4191 0.4283 0.4242 0.3723 0.41 0.413 0.4344 0.471 0.4873 0.4863 0.4323 0.4201 0.4405 0.4588 0.4791 0.473 0.473 0.4293 0.4273 0.4425 0.4313 0.4425 0.4374 0.4385 0.4385 0.4415 0.4334 0.4212 0.4252 0.4425 0.4364 0.4354 0.4242 0.4293 0.4303 0.4191 0.4323 0.4466 0.4557 0.4293 0.412 0.4151 0.4283 0.4079 0.413 0.409 0.4354 0.4639 0.4435 0.4435 0.4527 0.4608 0.4568 0.4568 0.4598 0.4456 0.4425 0.4486 0.4517 0.4425 0.4557 0.4649 0.4446 0.4476 0.469 0.4649 0.4791 0.4303 0.4232 0.414 0.3917 0.4049 0.412 0.4212 0.4018 0.3754 0.3642 0.3622 0.354 0.3672 0.3672 0.3622 0.3784 0.3978 0.3825 0.3652 0.3723 0.3795 0.355 0.3428 0.351 0.3693 0.3876 0.3927 0.3784 0.3856 0.3662 0.3398 0.352 0.3774 0.4008 0.4161 0.4161 0.4201 0.3856 0.3683 0.3978 0.4151 0.4232 0.4374 0.4385 0.4415 0.4578 0.4517 0.4547 0.4557 0.4446 0.4334 0.4435 0.4385 0.4262 0.4252 0.4252 0.4334 0.4191 0.411 0.4151 0.4151 0.4222 0.4334 0.4252 0.4242 0.414 0.4171 0.4262 0.4181 0.414 0.4435 0.4344 0.4191 0.4191 0.4344 0.4385 0.4578 0.4527 0.4507 0.4598 0.4741 0.4334 0.4466 0.4425 0.4446 0.4385 0.4232 0.4273 0.4323 0.4364 0.4252 0.4435 0.4405 0.4395 0.4201 0.41 0.4151 0.412 0.4293 0.4629 0.4547">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B6-vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid (Stationskwartier)" id="B6-vorm-zon" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.0051 0.0146 0.0241 0.0336 0.0431 0.0623 0.0814 0.1005 0.1197 0.1402 0.1607 0.1812 0.2018 0.2364 0.2711 0.3058 0.3405 0.3391 0.3377 0.3363 0.3349 0.361 0.387 0.4131 0.4392 0.4194 0.3996 0.3799 0.3601 0.3834 0.4068 0.4301 0.4534 0.4343 0.4152 0.3961 0.3771 0.3761 0.3751 0.3742 0.3732 0.3605 0.3478 0.3351 0.3224 0.299 0.2756 0.2522 0.2288 0.1919 0.1551 0.1182 0.0813 0.0666 0.0518 0.037 0.0222 0.0167 0.0111 0.0056 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0025 0.0111 0.0197 0.0284 0.037 0.0768 0.1166 0.1564 0.1962 0.241 0.2858 0.3306 0.3755 0.4164 0.4572 0.4981 0.539 0.5723 0.6056 0.6389 0.6722 0.6936 0.7149 0.7363 0.7577 0.7653 0.7729 0.7805 0.7881 0.7844 0.7807 0.7771 0.7734 0.7582 0.743 0.7278 0.7126 0.6843 0.656 0.6277 0.5994 0.5621 0.5248 0.4875 0.4502 0.4058 0.3613 0.3169 0.2724 0.2279 0.1833 0.1388 0.0942 0.0737 0.0532 0.0327 0.0123 0.0092 0.0061 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0056 0.0075 0.0171 0.0267 0.0362 0.0458 0.0864 0.1269 0.1675 0.2081 0.2539 0.2998 0.3457 0.3916 0.4323 0.4731 0.5139 0.5547 0.5855 0.6163 0.6471 0.6779 0.6987 0.7195 0.7403 0.7611 0.7682 0.7752 0.7823 0.7894 0.783 0.7767 0.7704 0.7641 0.7492 0.7342 0.7193 0.7044 0.6772 0.65 0.6228 0.5956 0.558 0.5205 0.4829 0.4453 0.4022 0.359 0.3158 0.2727 0.2285 0.1843 0.1401 0.0958 0.075 0.0542 0.0333 0.0125 0.0094 0.0063 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0128 0.0207 0.0285 0.0363 0.0742 0.112 0.1498 0.1876 0.2415 0.2955 0.3494 0.4034 0.4429 0.4824 0.5219 0.5614 0.5925 0.6236 0.6547 0.6858 0.7055 0.7251 0.7448 0.7645 0.7745 0.7846 0.7947 0.8047 0.8002 0.7957 0.7912 0.7867 0.7695 0.7522 0.735 0.7178 0.6919 0.6661 0.6403 0.6144 0.5769 0.5393 0.5017 0.4641 0.4197 0.3752 0.3308 0.2864 0.2405 0.1946 0.1487 0.1028 0.081 0.0592 0.0373 0.0155 0.0116 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0057 0.0076 0.0163 0.025 0.0336 0.0423 0.0705 0.0987 0.1269 0.1551 0.1944 0.2337 0.2729 0.3122 0.374 0.4358 0.4976 0.5595 0.5877 0.6159 0.6441 0.6723 0.6937 0.7151 0.7365 0.7579 0.7704 0.783 0.7955 0.808 0.8014 0.7948 0.7881 0.7815 0.7676 0.7536 0.7396 0.7256 0.7 0.6743 0.6486 0.6229 0.5835 0.5441 0.5047 0.4654 0.4205 0.3756 0.3307 0.2858 0.2404 0.195 0.1496 0.1042 0.082 0.0599 0.0377 0.0155 0.0117 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0101 0.0152 0.0203 0.0254 0.0505 0.0756 0.1007 0.1257 0.1964 0.267 0.3377 0.4083 0.4471 0.486 0.5248 0.5637 0.5966 0.6295 0.6624 0.6954 0.7159 0.7364 0.7569 0.7774 0.7853 0.7931 0.801 0.8089 0.8052 0.8015 0.7978 0.7941 0.7784 0.7627 0.747 0.7313 0.704 0.6767 0.6494 0.6222 0.5834 0.5446 0.5058 0.467 0.4198 0.3726 0.3253 0.2781 0.2326 0.1871 0.1417 0.0962 0.0753 0.0543 0.0334 0.0125 0.0094 0.0062 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.005 0.0075 0.01 0.0168 0.0236 0.0304 0.0372 0.0663 0.0954 0.1245 0.1536 0.206 0.2585 0.3109 0.3634 0.3958 0.4282 0.4606 0.4931 0.5274 0.5617 0.596 0.6304 0.658 0.6857 0.7134 0.7411 0.7499 0.7587 0.7675 0.7763 0.7726 0.769 0.7654 0.7617 0.7413 0.7208 0.7003 0.6798 0.6473 0.6147 0.5822 0.5496 0.5227 0.4958 0.4689 0.442 0.3986 0.3551 0.3117 0.2683 0.2212 0.174 0.1268 0.0796 0.064 0.0484 0.0328 0.0172 0.0129 0.0086 0.0043 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B6-vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Stationskwartier x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 1912 woningen (Stationskwartier)" id="B6-vorm-warmtepomp" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="47.9956 47.9956 47.9956 47.9956 43.0305 43.0305 43.0305 43.0305 44.6856 44.6856 44.6856 44.6856 52.9607 52.9607 52.9607 52.9607 66.2008 66.2008 66.2008 66.2008 97.6462 97.6462 97.6462 97.6462 168.8121 168.8121 168.8121 168.8121 223.4278 223.4278 223.4278 223.4278 188.6724 188.6724 188.6724 188.6724 152.2619 152.2619 152.2619 152.2619 134.0567 134.0567 134.0567 134.0567 129.0916 129.0916 129.0916 129.0916 119.1615 119.1615 119.1615 119.1615 104.2663 104.2663 104.2663 104.2663 104.2663 104.2663 104.2663 104.2663 100.9563 100.9563 100.9563 100.9563 95.9912 95.9912 95.9912 95.9912 122.4715 122.4715 122.4715 122.4715 127.4366 127.4366 127.4366 127.4366 127.4366 127.4366 127.4366 127.4366 140.6768 140.6768 140.6768 140.6768 130.7467 130.7467 130.7467 130.7467 105.9213 105.9213 105.9213 105.9213 72.8209 72.8209 72.8209 72.8209 57.9257 57.9257 57.9257 57.9257 56.2707 56.2707 56.2707 56.2707 57.9257 57.9257 57.9257 57.9257 62.8908 62.8908 62.8908 62.8908 79.441 79.441 79.441 79.441 117.5065 117.5065 117.5065 117.5065 196.9475 196.9475 196.9475 196.9475 248.2531 248.2531 248.2531 248.2531 200.2575 200.2575 200.2575 200.2575 150.6069 150.6069 150.6069 150.6069 120.8165 120.8165 120.8165 120.8165 109.2314 109.2314 109.2314 109.2314 97.6462 97.6462 97.6462 97.6462 84.4061 84.4061 84.4061 84.4061 72.8209 72.8209 72.8209 72.8209 67.8559 67.8559 67.8559 67.8559 72.8209 72.8209 72.8209 72.8209 89.3711 89.3711 89.3711 89.3711 102.6113 102.6113 102.6113 102.6113 104.2663 104.2663 104.2663 104.2663 109.2314 109.2314 109.2314 109.2314 110.8864 110.8864 110.8864 110.8864 91.0262 91.0262 91.0262 91.0262 62.8908 62.8908 62.8908 62.8908 49.6506 49.6506 49.6506 49.6506 47.9956 47.9956 47.9956 47.9956 51.3056 51.3056 51.3056 51.3056 59.5808 59.5808 59.5808 59.5808 74.4759 74.4759 74.4759 74.4759 107.5764 107.5764 107.5764 107.5764 183.7073 183.7073 183.7073 183.7073 226.7379 226.7379 226.7379 226.7379 182.0523 182.0523 182.0523 182.0523 134.0567 134.0567 134.0567 134.0567 105.9213 105.9213 105.9213 105.9213 86.0611 86.0611 86.0611 86.0611 74.4759 74.4759 74.4759 74.4759 62.8908 62.8908 62.8908 62.8908 56.2707 56.2707 56.2707 56.2707 51.3056 51.3056 51.3056 51.3056 57.9257 57.9257 57.9257 57.9257 76.131 76.131 76.131 76.131 87.7161 87.7161 87.7161 87.7161 89.3711 89.3711 89.3711 89.3711 91.0262 91.0262 91.0262 91.0262 91.0262 91.0262 91.0262 91.0262 77.786 77.786 77.786 77.786 52.9607 52.9607 52.9607 52.9607 39.7205 39.7205 39.7205 39.7205 38.0655 38.0655 38.0655 38.0655 39.7205 39.7205 39.7205 39.7205 44.6856 44.6856 44.6856 44.6856 56.2707 56.2707 56.2707 56.2707 82.751 82.751 82.751 82.751 145.6418 145.6418 145.6418 145.6418 195.2925 195.2925 195.2925 195.2925 170.4672 170.4672 170.4672 170.4672 129.0916 129.0916 129.0916 129.0916 105.9213 105.9213 105.9213 105.9213 89.3711 89.3711 89.3711 89.3711 79.441 79.441 79.441 79.441 67.8559 67.8559 67.8559 67.8559 61.2358 61.2358 61.2358 61.2358 59.5808 59.5808 59.5808 59.5808 67.8559 67.8559 67.8559 67.8559 84.4061 84.4061 84.4061 84.4061 94.3362 94.3362 94.3362 94.3362 95.9912 95.9912 95.9912 95.9912 100.9563 100.9563 100.9563 100.9563 102.6113 102.6113 102.6113 102.6113 86.0611 86.0611 86.0611 86.0611 61.2358 61.2358 61.2358 61.2358 47.9956 47.9956 47.9956 47.9956 46.3406 46.3406 46.3406 46.3406 49.6506 49.6506 49.6506 49.6506 57.9257 57.9257 57.9257 57.9257 71.1659 71.1659 71.1659 71.1659 102.6113 102.6113 102.6113 102.6113 167.1571 167.1571 167.1571 167.1571 210.1877 210.1877 210.1877 210.1877 190.3274 190.3274 190.3274 190.3274 155.572 155.572 155.572 155.572 117.5065 117.5065 117.5065 117.5065 97.6462 97.6462 97.6462 97.6462 87.7161 87.7161 87.7161 87.7161 79.441 79.441 79.441 79.441 71.1659 71.1659 71.1659 71.1659 69.5109 69.5109 69.5109 69.5109 74.4759 74.4759 74.4759 74.4759 87.7161 87.7161 87.7161 87.7161 99.3013 99.3013 99.3013 99.3013 104.2663 104.2663 104.2663 104.2663 109.2314 109.2314 109.2314 109.2314 110.8864 110.8864 110.8864 110.8864 94.3362 94.3362 94.3362 94.3362 72.8209 72.8209 72.8209 72.8209 61.2358 61.2358 61.2358 61.2358 59.5808 59.5808 59.5808 59.5808 62.8908 62.8908 62.8908 62.8908 66.2008 66.2008 66.2008 66.2008 71.1659 71.1659 71.1659 71.1659 87.7161 87.7161 87.7161 87.7161 125.7816 125.7816 125.7816 125.7816 177.0872 177.0872 177.0872 177.0872 198.6025 198.6025 198.6025 198.6025 172.1222 172.1222 172.1222 172.1222 130.7467 130.7467 130.7467 130.7467 110.8864 110.8864 110.8864 110.8864 92.6812 92.6812 92.6812 92.6812 81.096 81.096 81.096 81.096 71.1659 71.1659 71.1659 71.1659 64.5458 64.5458 64.5458 64.5458 64.5458 64.5458 64.5458 64.5458 74.4759 74.4759 74.4759 74.4759 82.751 82.751 82.751 82.751 89.3711 89.3711 89.3711 89.3711 94.3362 94.3362 94.3362 94.3362 92.6812 92.6812 92.6812 92.6812 77.786 77.786 77.786 77.786 61.2358 61.2358 61.2358 61.2358 49.6506 49.6506 49.6506 49.6506 46.3406 46.3406 46.3406 46.3406 49.6506 49.6506 49.6506 49.6506 52.9607 52.9607 52.9607 52.9607 59.5808 59.5808 59.5808 59.5808 74.4759 74.4759 74.4759 74.4759 102.6113 102.6113 102.6113 102.6113 139.0218 139.0218 139.0218 139.0218 148.9519 148.9519 148.9519 148.9519 137.3667 137.3667 137.3667 137.3667 120.8165 120.8165 120.8165 120.8165 107.5764 107.5764 107.5764 107.5764 92.6812 92.6812 92.6812 92.6812 76.131 76.131 76.131 76.131 66.2008 66.2008 66.2008 66.2008 59.5808 59.5808 59.5808 59.5808 62.8908 62.8908 62.8908 62.8908 76.131 76.131 76.131 76.131 81.096 81.096 81.096 81.096 84.4061 84.4061 84.4061 84.4061 86.0611 86.0611 86.0611 86.0611 86.0611 86.0611 86.0611 86.0611 74.4759 74.4759 74.4759 74.4759 57.9257 57.9257 57.9257 57.9257">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="B6-vorm-warmtepomp-qau"/>
      </profile>
    </profiles>
  </energySystemInformation>
</esdl:EnergySystem>

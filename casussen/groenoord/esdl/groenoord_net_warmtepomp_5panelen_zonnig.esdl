<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="Groenoord Leiden (net, zonnigste week 20-26 april 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (straling KNMI, zelfde jaar). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="f6010fb4-c9c9-4271-bda7-0f96d7755b8e">
  <instance xsi:type="esdl:Instance" id="e6404979-6724-4381-9e59-d889d783f39e" name="Instance">
    <area xsi:type="esdl:Area" id="74da65eb-25ac-4cab-97a4-502797983e25" name="Leiden">
      <area xsi:type="esdl:Area" id="BU05460300" name="Groenoord" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17072722" lon="4.496461326"/>
          <port xsi:type="esdl:InPort" id="S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-in K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S01" name="Groenoord S01" description="Liander: capaciteit 630, gemeten piek 162 kW; 100 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9021603-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17072722" lon="4.496461326"/>
          <port xsi:type="esdl:InPort" id="S01-in" name="InPort" connectedTo="S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17072722" lon="4.496461326"/>
          <port xsi:type="esdl:InPort" id="S01-LS-in" name="InPort" connectedTo="S01-uit NIEUW-001-S01-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-VRAAG-in NIEUW-002-S01-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S01-VRAAG" name="Bestaande vraag S01 (100 woningen)" power="162000.0">
          <geometry xsi:type="esdl:Point" lat="52.17060722" lon="4.496461326"/>
          <port xsi:type="esdl:InPort" id="S01-VRAAG-in" name="InPort" connectedTo="S01-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S01-VRAAG-p" multiplier="162000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-MS" name="S02 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16739935" lon="4.495113989"/>
          <port xsi:type="esdl:InPort" id="S02-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K02-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-in K03-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S02" name="Groenoord S02" description="Liander: capaciteit 250, gemeten piek 120 kW; 116 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002802-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16739935" lon="4.495113989"/>
          <port xsi:type="esdl:InPort" id="S02-in" name="InPort" connectedTo="S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16739935" lon="4.495113989"/>
          <port xsi:type="esdl:InPort" id="S02-LS-in" name="InPort" connectedTo="S02-uit NIEUW-003-S02-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-VRAAG-in NIEUW-004-S02-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S02-VRAAG" name="Bestaande vraag S02 (116 woningen)" power="120000.0">
          <geometry xsi:type="esdl:Point" lat="52.167279349999994" lon="4.495113989"/>
          <port xsi:type="esdl:InPort" id="S02-VRAAG-in" name="InPort" connectedTo="S02-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S02-VRAAG-p" multiplier="120000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-MS" name="S03 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.1674559" lon="4.492883386"/>
          <port xsi:type="esdl:InPort" id="S03-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K03-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-in K04-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S03" name="Groenoord S03" description="Liander: capaciteit 630, gemeten piek 241 kW; 8 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9003993-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.1674559" lon="4.492883386"/>
          <port xsi:type="esdl:InPort" id="S03-in" name="InPort" connectedTo="S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1674559" lon="4.492883386"/>
          <port xsi:type="esdl:InPort" id="S03-LS-in" name="InPort" connectedTo="S03-uit NIEUW-005-S03-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-VRAAG-in NIEUW-006-S03-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S03-VRAAG" name="Bestaande vraag S03 (8 woningen)" power="241000.0">
          <geometry xsi:type="esdl:Point" lat="52.1673359" lon="4.492883386"/>
          <port xsi:type="esdl:InPort" id="S03-VRAAG-in" name="InPort" connectedTo="S03-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S03-VRAAG-p" multiplier="241000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-MS" name="S04 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16979946" lon="4.491943683"/>
          <port xsi:type="esdl:InPort" id="S04-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K04-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-in K05-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S04" name="Groenoord S04" description="Liander: capaciteit 250, gemeten piek 96 kW; 111 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002813-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16979946" lon="4.491943683"/>
          <port xsi:type="esdl:InPort" id="S04-in" name="InPort" connectedTo="S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16979946" lon="4.491943683"/>
          <port xsi:type="esdl:InPort" id="S04-LS-in" name="InPort" connectedTo="S04-uit NIEUW-007-S04-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-VRAAG-in NIEUW-008-S04-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S04-VRAAG" name="Bestaande vraag S04 (111 woningen)" power="96000.0">
          <geometry xsi:type="esdl:Point" lat="52.16967946" lon="4.491943683"/>
          <port xsi:type="esdl:InPort" id="S04-VRAAG-in" name="InPort" connectedTo="S04-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S04-VRAAG-p" multiplier="96000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-MS" name="S05 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.1722255" lon="4.491253703"/>
          <port xsi:type="esdl:InPort" id="S05-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K05-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-in K06-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S05" name="Groenoord S05" description="Liander: capaciteit 630, gemeten piek 261 kW; 128 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2011621-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.1722255" lon="4.491253703"/>
          <port xsi:type="esdl:InPort" id="S05-in" name="InPort" connectedTo="S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1722255" lon="4.491253703"/>
          <port xsi:type="esdl:InPort" id="S05-LS-in" name="InPort" connectedTo="S05-uit NIEUW-009-S05-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-VRAAG-in NIEUW-010-S05-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S05-VRAAG" name="Bestaande vraag S05 (128 woningen)" power="261000.0">
          <geometry xsi:type="esdl:Point" lat="52.1721055" lon="4.491253703"/>
          <port xsi:type="esdl:InPort" id="S05-VRAAG-in" name="InPort" connectedTo="S05-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S05-VRAAG-p" multiplier="261000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K01" name="Ringkabel 1" capacity="6928203.230275509" length="1000.9999999999999">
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
          <port xsi:type="esdl:InPort" id="K01-in" name="InPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-uit"/>
          <port xsi:type="esdl:OutPort" id="K01-uit" name="OutPort" connectedTo="S01-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K02" name="Ringkabel 2" capacity="6928203.230275509" length="769.0">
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
          <port xsi:type="esdl:InPort" id="K02-in" name="InPort" connectedTo="S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K02-uit" name="OutPort" connectedTo="S02-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K03" name="Ringkabel 3 (netopening)" capacity="6928203.230275509" length="502.0" state="DISABLED">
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
          <port xsi:type="esdl:InPort" id="K03-in" name="InPort" connectedTo="S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K03-uit" name="OutPort" connectedTo="S03-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K04" name="Ringkabel 4" capacity="6928203.230275509" length="622.0">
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
          <port xsi:type="esdl:InPort" id="K04-in" name="InPort" connectedTo="S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K04-uit" name="OutPort" connectedTo="S04-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K05" name="Ringkabel 5" capacity="6928203.230275509" length="721.0">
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
          <port xsi:type="esdl:InPort" id="K05-in" name="InPort" connectedTo="S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K05-uit" name="OutPort" connectedTo="S05-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K06" name="Ringkabel 6" capacity="6928203.230275509" length="1022.0">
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
          <port xsi:type="esdl:InPort" id="K06-in" name="InPort" connectedTo="S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K06-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 222 kWp bij S01" power="222499.99999999997" id="NIEUW-001-S01">
          <geometry xsi:type="esdl:Point" lat="52.17060722" lon="4.496661326000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-001-S01-uit" carrier="elektriciteit" connectedTo="S01-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-001-S01-uit-p" multiplier="222499.99999999997" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="100 warmtepompen bij S01" power="65218.024999999994" COP="2.5" id="NIEUW-002-S01">
          <geometry xsi:type="esdl:Point" lat="52.17072722" lon="4.496661326000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-002-S01-in" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-002-S01-in-p" multiplier="100.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 258 kWp bij S02" power="258099.99999999997" id="NIEUW-003-S02">
          <geometry xsi:type="esdl:Point" lat="52.16751935" lon="4.4953139890000005"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-003-S02-uit" carrier="elektriciteit" connectedTo="S02-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-003-S02-uit-p" multiplier="258099.99999999997" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="116 warmtepompen bij S02" power="75652.90899999999" COP="2.5" id="NIEUW-004-S02">
          <geometry xsi:type="esdl:Point" lat="52.167639349999995" lon="4.4953139890000005"/>
          <port xsi:type="esdl:InPort" id="NIEUW-004-S02-in" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-004-S02-in-p" multiplier="115.99999999999999" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 18 kWp bij S03" power="17800.0" id="NIEUW-005-S03">
          <geometry xsi:type="esdl:Point" lat="52.1672159" lon="4.493083386"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-005-S03-uit" carrier="elektriciteit" connectedTo="S03-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-005-S03-uit-p" multiplier="17800.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="8 warmtepompen bij S03" power="5217.442" COP="2.5" id="NIEUW-006-S03">
          <geometry xsi:type="esdl:Point" lat="52.1673359" lon="4.493083386"/>
          <port xsi:type="esdl:InPort" id="NIEUW-006-S03-in" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-006-S03-in-p" multiplier="8.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 247 kWp bij S04" power="246975.0" id="NIEUW-007-S04">
          <geometry xsi:type="esdl:Point" lat="52.16979946" lon="4.492143683"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-007-S04-uit" carrier="elektriciteit" connectedTo="S04-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-007-S04-uit-p" multiplier="246975.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="111 warmtepompen bij S04" power="72392.00774999999" COP="2.5" id="NIEUW-008-S04">
          <geometry xsi:type="esdl:Point" lat="52.16991946" lon="4.492143683"/>
          <port xsi:type="esdl:InPort" id="NIEUW-008-S04-in" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-008-S04-in-p" multiplier="111.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 285 kWp bij S05" power="284800.0" id="NIEUW-009-S05">
          <geometry xsi:type="esdl:Point" lat="52.1724655" lon="4.491453703"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-009-S05-uit" carrier="elektriciteit" connectedTo="S05-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-009-S05-uit-p" multiplier="284800.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="128 warmtepompen bij S05" power="83479.072" COP="2.5" id="NIEUW-010-S05">
          <geometry xsi:type="esdl:Point" lat="52.171985500000005" lon="4.491453703"/>
          <port xsi:type="esdl:InPort" id="NIEUW-010-S05-in" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-010-S05-in-p" multiplier="128.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
      </area>
      <asset xsi:type="esdl:Import" id="NET-HS" name="Net 50 kV" power="40000000.0">
        <geometry xsi:type="esdl:Point" lat="52.1679465" lon="4.4931732"/>
        <port xsi:type="esdl:OutPort" id="NET-HS-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-T1-in OS-T2-in"/>
      </asset>
      <asset xsi:type="esdl:Bus" id="OS-MS-RAIL" name="OS Leiden Noord 10 kV-rail" voltage="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1675465" lon="4.4931732"/>
        <port xsi:type="esdl:InPort" id="OS-MS-RAIL-in" name="InPort" connectedTo="K06-uit OS-T1-uit OS-T2-uit" carrier="elektriciteit"/>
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
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Groenoord, kwartier, 1 = jaarpiek" id="vorm-afname" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.3486 0.3297 0.3216 0.3081 0.3 0.2892 0.2784 0.2703 0.2649 0.2649 0.2649 0.2649 0.2568 0.2541 0.2486 0.2568 0.2595 0.2514 0.2568 0.2568 0.2649 0.273 0.2703 0.2784 0.3 0.3135 0.3243 0.3351 0.3405 0.3486 0.3595 0.3676 0.3757 0.3919 0.3946 0.3973 0.3946 0.3973 0.4 0.3973 0.3973 0.4027 0.3946 0.4 0.3919 0.3919 0.3973 0.4 0.4081 0.4054 0.4081 0.4 0.4027 0.3892 0.3865 0.3811 0.3892 0.3892 0.3865 0.3865 0.3784 0.3757 0.3757 0.373 0.3811 0.3865 0.4027 0.4135 0.4541 0.5108 0.5405 0.5568 0.5541 0.5405 0.5297 0.5297 0.5297 0.5297 0.5189 0.5297 0.5297 0.5432 0.5486 0.5432 0.5757 0.5568 0.5486 0.5378 0.5189 0.5 0.4811 0.4541 0.4351 0.4162 0.4 0.3811 0.3595 0.3405 0.327 0.3216 0.3081 0.2973 0.2865 0.2892 0.2784 0.2811 0.2757 0.273 0.2676 0.2622 0.2622 0.2595 0.2595 0.2514 0.2541 0.2649 0.2676 0.2703 0.2784 0.2838 0.3054 0.3162 0.327 0.3432 0.3486 0.3622 0.3622 0.3784 0.3838 0.3892 0.3865 0.3865 0.3865 0.3757 0.3865 0.3838 0.3757 0.3649 0.3649 0.3568 0.3595 0.3568 0.3514 0.3622 0.3568 0.3622 0.3622 0.3459 0.3514 0.3541 0.3486 0.3432 0.3432 0.3405 0.3351 0.3405 0.3432 0.3405 0.3351 0.3432 0.3459 0.3541 0.3649 0.3919 0.4162 0.4514 0.5 0.5189 0.5108 0.5108 0.5054 0.4865 0.4919 0.4973 0.4946 0.4892 0.4973 0.5054 0.5135 0.5243 0.5432 0.5432 0.527 0.5216 0.5081 0.5 0.473 0.4514 0.4324 0.4135 0.3973 0.3703 0.3622 0.3324 0.3216 0.3054 0.3054 0.2946 0.2811 0.2703 0.2676 0.2649 0.2622 0.2622 0.2541 0.2541 0.2568 0.2514 0.2514 0.2514 0.2514 0.2568 0.2595 0.2622 0.2703 0.2811 0.3 0.3054 0.3243 0.3297 0.3351 0.3405 0.3568 0.3757 0.3838 0.3865 0.3892 0.3838 0.3865 0.3919 0.3919 0.3838 0.3784 0.373 0.3703 0.3676 0.3676 0.3703 0.3676 0.3757 0.3703 0.3703 0.3784 0.3676 0.3622 0.3622 0.3541 0.3486 0.3486 0.3459 0.3405 0.3486 0.3432 0.3378 0.3432 0.3541 0.3459 0.3541 0.3649 0.3838 0.4162 0.4541 0.4865 0.5 0.5027 0.5081 0.5054 0.5027 0.4838 0.4757 0.4946 0.4865 0.4784 0.4865 0.4919 0.5054 0.5324 0.5324 0.5297 0.5243 0.5054 0.4865 0.4676 0.4595 0.4405 0.4108 0.3973 0.373 0.3568 0.3405 0.3189 0.3054 0.3054 0.2973 0.2838 0.2784 0.2703 0.2649 0.2622 0.2568 0.2595 0.2486 0.2541 0.2486 0.2459 0.2514 0.2459 0.2514 0.2622 0.2622 0.2649 0.2757 0.2973 0.3 0.3162 0.327 0.3324 0.3351 0.3514 0.373 0.3757 0.3784 0.373 0.3838 0.3676 0.3622 0.3676 0.3676 0.3676 0.3595 0.3622 0.3622 0.3568 0.3514 0.3459 0.3568 0.3595 0.3514 0.3486 0.3459 0.3486 0.3568 0.3486 0.3541 0.3486 0.3432 0.3432 0.3432 0.3378 0.3378 0.3405 0.3405 0.3432 0.3486 0.3568 0.3784 0.4054 0.4405 0.473 0.4946 0.4973 0.5 0.4919 0.4838 0.4811 0.4811 0.4838 0.4865 0.4892 0.4946 0.5 0.4973 0.5324 0.5432 0.5351 0.5243 0.5135 0.4946 0.4784 0.4649 0.4405 0.4189 0.4 0.3757 0.3595 0.3459 0.3297 0.3189 0.3108 0.2946 0.2865 0.2784 0.2757 0.2757 0.2703 0.2649 0.2622 0.2568 0.2568 0.2595 0.2595 0.2568 0.2568 0.2622 0.2703 0.2622 0.2703 0.2838 0.2973 0.3108 0.3162 0.3243 0.327 0.3324 0.3568 0.3676 0.3838 0.3919 0.3892 0.3946 0.3973 0.4 0.3919 0.3973 0.3892 0.3784 0.3703 0.3703 0.3676 0.3649 0.3649 0.3703 0.3757 0.3676 0.3784 0.3676 0.3676 0.3676 0.3649 0.3676 0.3676 0.3649 0.3649 0.3622 0.3622 0.3568 0.3541 0.3676 0.373 0.3595 0.3676 0.3865 0.4027 0.4378 0.4676 0.4811 0.4865 0.4838 0.4784 0.4703 0.4703 0.4595 0.4676 0.4649 0.4703 0.473 0.4757 0.4757 0.5108 0.5189 0.5189 0.5 0.4919 0.4757 0.4595 0.4486 0.4351 0.4162 0.4 0.3865 0.3757 0.3568 0.3432 0.3297 0.3189 0.3135 0.3054 0.2919 0.2865 0.2784 0.2784 0.2703 0.2703 0.273 0.2622 0.2676 0.2622 0.2595 0.2595 0.2568 0.2649 0.2622 0.2622 0.2676 0.273 0.2784 0.2811 0.2919 0.2919 0.3027 0.3108 0.3243 0.3486 0.3676 0.3811 0.4027 0.4081 0.4135 0.4189 0.4243 0.4243 0.4162 0.4189 0.4189 0.4189 0.4162 0.4135 0.4162 0.4216 0.4243 0.4216 0.4162 0.4135 0.4054 0.4 0.3919 0.3838 0.3784 0.3757 0.3757 0.373 0.3676 0.3649 0.3703 0.3703 0.3784 0.3811 0.4 0.4054 0.4216 0.4405 0.4595 0.4757 0.4838 0.4865 0.4757 0.4838 0.4703 0.4838 0.4838 0.4757 0.4811 0.4838 0.4892 0.4973 0.4973 0.4784 0.4757 0.4676 0.4595 0.4459 0.4324 0.4162 0.4054 0.3865 0.3757 0.3622 0.3486 0.3297 0.327 0.3108 0.2973 0.2919 0.2892 0.2811 0.2703 0.2676 0.2622 0.2649 0.2595 0.2514 0.2541 0.2486 0.2568 0.2541 0.2486 0.2541 0.2486 0.2568 0.2541 0.2595 0.2595 0.2649 0.2649 0.2676 0.2676 0.273 0.2865 0.3162 0.3351 0.3486 0.3568 0.3676 0.3838 0.3973 0.4081 0.4108 0.4162 0.4108 0.4108 0.4108 0.4162 0.4243 0.4243 0.4216 0.4243 0.4135 0.4162 0.4081 0.4 0.4027 0.3946 0.3946 0.3919 0.3838 0.3811 0.3784 0.3703 0.3703 0.373 0.373 0.3676 0.3784 0.3892 0.4189 0.4568 0.4784 0.5027 0.4946 0.4919 0.5 0.4892 0.4811 0.4811 0.4811 0.4892 0.4838 0.4919 0.4865 0.4865 0.4919 0.4919 0.4892 0.4676 0.4595 0.4514 0.4351 0.4189 0.4054 0.3946 0.3757 0.3649">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid" id="vorm-zon" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.0051 0.0146 0.0241 0.0336 0.0431 0.0623 0.0814 0.1005 0.1197 0.1402 0.1607 0.1812 0.2018 0.2364 0.2711 0.3058 0.3405 0.3391 0.3377 0.3363 0.3349 0.361 0.387 0.4131 0.4392 0.4194 0.3996 0.3799 0.3601 0.3834 0.4068 0.4301 0.4534 0.4343 0.4152 0.3961 0.3771 0.3761 0.3751 0.3742 0.3732 0.3605 0.3478 0.3351 0.3224 0.299 0.2756 0.2522 0.2288 0.1919 0.1551 0.1182 0.0813 0.0666 0.0518 0.037 0.0222 0.0167 0.0111 0.0056 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0025 0.0111 0.0197 0.0284 0.037 0.0768 0.1166 0.1564 0.1962 0.241 0.2858 0.3306 0.3755 0.4164 0.4572 0.4981 0.539 0.5723 0.6056 0.6389 0.6722 0.6936 0.7149 0.7363 0.7577 0.7653 0.7729 0.7805 0.7881 0.7844 0.7807 0.7771 0.7734 0.7582 0.743 0.7278 0.7126 0.6843 0.656 0.6277 0.5994 0.5621 0.5248 0.4875 0.4502 0.4058 0.3613 0.3169 0.2724 0.2279 0.1833 0.1388 0.0942 0.0737 0.0532 0.0327 0.0123 0.0092 0.0061 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0056 0.0075 0.0171 0.0267 0.0362 0.0458 0.0864 0.1269 0.1675 0.2081 0.2539 0.2998 0.3457 0.3916 0.4323 0.4731 0.5139 0.5547 0.5855 0.6163 0.6471 0.6779 0.6987 0.7195 0.7403 0.7611 0.7682 0.7752 0.7823 0.7894 0.783 0.7767 0.7704 0.7641 0.7492 0.7342 0.7193 0.7044 0.6772 0.65 0.6228 0.5956 0.558 0.5205 0.4829 0.4453 0.4022 0.359 0.3158 0.2727 0.2285 0.1843 0.1401 0.0958 0.075 0.0542 0.0333 0.0125 0.0094 0.0063 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0128 0.0207 0.0285 0.0363 0.0742 0.112 0.1498 0.1876 0.2415 0.2955 0.3494 0.4034 0.4429 0.4824 0.5219 0.5614 0.5925 0.6236 0.6547 0.6858 0.7055 0.7251 0.7448 0.7645 0.7745 0.7846 0.7947 0.8047 0.8002 0.7957 0.7912 0.7867 0.7695 0.7522 0.735 0.7178 0.6919 0.6661 0.6403 0.6144 0.5769 0.5393 0.5017 0.4641 0.4197 0.3752 0.3308 0.2864 0.2405 0.1946 0.1487 0.1028 0.081 0.0592 0.0373 0.0155 0.0116 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0057 0.0076 0.0163 0.025 0.0336 0.0423 0.0705 0.0987 0.1269 0.1551 0.1944 0.2337 0.2729 0.3122 0.374 0.4358 0.4976 0.5595 0.5877 0.6159 0.6441 0.6723 0.6937 0.7151 0.7365 0.7579 0.7704 0.783 0.7955 0.808 0.8014 0.7948 0.7881 0.7815 0.7676 0.7536 0.7396 0.7256 0.7 0.6743 0.6486 0.6229 0.5835 0.5441 0.5047 0.4654 0.4205 0.3756 0.3307 0.2858 0.2404 0.195 0.1496 0.1042 0.082 0.0599 0.0377 0.0155 0.0117 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0101 0.0152 0.0203 0.0254 0.0505 0.0756 0.1007 0.1257 0.1964 0.267 0.3377 0.4083 0.4471 0.486 0.5248 0.5637 0.5966 0.6295 0.6624 0.6954 0.7159 0.7364 0.7569 0.7774 0.7853 0.7931 0.801 0.8089 0.8052 0.8015 0.7978 0.7941 0.7784 0.7627 0.747 0.7313 0.704 0.6767 0.6494 0.6222 0.5834 0.5446 0.5058 0.467 0.4198 0.3726 0.3253 0.2781 0.2326 0.1871 0.1417 0.0962 0.0753 0.0543 0.0334 0.0125 0.0094 0.0062 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.005 0.0075 0.01 0.0168 0.0236 0.0304 0.0372 0.0663 0.0954 0.1245 0.1536 0.206 0.2585 0.3109 0.3634 0.3958 0.4282 0.4606 0.4931 0.5274 0.5617 0.596 0.6304 0.658 0.6857 0.7134 0.7411 0.7499 0.7587 0.7675 0.7763 0.7726 0.769 0.7654 0.7617 0.7413 0.7208 0.7003 0.6798 0.6473 0.6147 0.5822 0.5496 0.5227 0.4958 0.4689 0.442 0.3986 0.3551 0.3117 0.2683 0.2212 0.174 0.1268 0.0796 0.064 0.0484 0.0328 0.0172 0.0129 0.0086 0.0043 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Groenoord x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 1492 woningen" id="vorm-warmtepomp" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="48.781 48.781 48.781 48.781 42.4182 42.4182 42.4182 42.4182 46.6601 46.6601 46.6601 46.6601 55.1437 55.1437 55.1437 55.1437 67.8692 67.8692 67.8692 67.8692 101.8038 101.8038 101.8038 101.8038 176.0357 176.0357 176.0357 176.0357 233.3003 233.3003 233.3003 233.3003 199.3657 199.3657 199.3657 199.3657 159.0684 159.0684 159.0684 159.0684 137.8592 137.8592 137.8592 137.8592 131.4965 131.4965 131.4965 131.4965 118.771 118.771 118.771 118.771 99.6828 99.6828 99.6828 99.6828 99.6828 99.6828 99.6828 99.6828 101.8038 101.8038 101.8038 101.8038 101.8038 101.8038 101.8038 101.8038 131.4965 131.4965 131.4965 131.4965 137.8592 137.8592 137.8592 137.8592 135.7383 135.7383 135.7383 135.7383 150.5847 150.5847 150.5847 150.5847 137.8592 137.8592 137.8592 137.8592 108.1665 108.1665 108.1665 108.1665 72.111 72.111 72.111 72.111 57.2646 57.2646 57.2646 57.2646 57.2646 57.2646 57.2646 57.2646 59.3855 59.3855 59.3855 59.3855 65.7483 65.7483 65.7483 65.7483 82.7155 82.7155 82.7155 82.7155 123.0129 123.0129 123.0129 123.0129 205.7284 205.7284 205.7284 205.7284 260.8721 260.8721 260.8721 260.8721 212.0912 212.0912 212.0912 212.0912 159.0684 159.0684 159.0684 159.0684 123.0129 123.0129 123.0129 123.0129 103.9247 103.9247 103.9247 103.9247 93.3201 93.3201 93.3201 93.3201 82.7155 82.7155 82.7155 82.7155 69.9901 69.9901 69.9901 69.9901 67.8692 67.8692 67.8692 67.8692 76.3528 76.3528 76.3528 76.3528 97.5619 97.5619 97.5619 97.5619 110.2874 110.2874 110.2874 110.2874 112.4083 112.4083 112.4083 112.4083 116.6501 116.6501 116.6501 116.6501 116.6501 116.6501 116.6501 116.6501 93.3201 93.3201 93.3201 93.3201 63.6273 63.6273 63.6273 63.6273 48.781 48.781 48.781 48.781 48.781 48.781 48.781 48.781 53.0228 53.0228 53.0228 53.0228 61.5064 61.5064 61.5064 61.5064 76.3528 76.3528 76.3528 76.3528 112.4083 112.4083 112.4083 112.4083 193.0029 193.0029 193.0029 193.0029 237.5421 237.5421 237.5421 237.5421 190.882 190.882 190.882 190.882 139.9802 139.9802 139.9802 139.9802 103.9247 103.9247 103.9247 103.9247 84.8365 84.8365 84.8365 84.8365 74.2319 74.2319 74.2319 74.2319 61.5064 61.5064 61.5064 61.5064 55.1437 55.1437 55.1437 55.1437 53.0228 53.0228 53.0228 53.0228 61.5064 61.5064 61.5064 61.5064 82.7155 82.7155 82.7155 82.7155 95.441 95.441 95.441 95.441 95.441 95.441 95.441 95.441 97.5619 97.5619 97.5619 97.5619 95.441 95.441 95.441 95.441 80.5946 80.5946 80.5946 80.5946 53.0228 53.0228 53.0228 53.0228 40.2973 40.2973 40.2973 40.2973 38.1764 38.1764 38.1764 38.1764 42.4182 42.4182 42.4182 42.4182 46.6601 46.6601 46.6601 46.6601 57.2646 57.2646 57.2646 57.2646 86.9574 86.9574 86.9574 86.9574 152.7056 152.7056 152.7056 152.7056 205.7284 205.7284 205.7284 205.7284 180.2775 180.2775 180.2775 180.2775 133.6174 133.6174 133.6174 133.6174 103.9247 103.9247 103.9247 103.9247 89.0783 89.0783 89.0783 89.0783 78.4737 78.4737 78.4737 78.4737 67.8692 67.8692 67.8692 67.8692 61.5064 61.5064 61.5064 61.5064 61.5064 61.5064 61.5064 61.5064 69.9901 69.9901 69.9901 69.9901 91.1992 91.1992 91.1992 91.1992 101.8038 101.8038 101.8038 101.8038 103.9247 103.9247 103.9247 103.9247 108.1665 108.1665 108.1665 108.1665 108.1665 108.1665 108.1665 108.1665 89.0783 89.0783 89.0783 89.0783 61.5064 61.5064 61.5064 61.5064 48.781 48.781 48.781 48.781 46.6601 46.6601 46.6601 46.6601 50.9019 50.9019 50.9019 50.9019 59.3855 59.3855 59.3855 59.3855 74.2319 74.2319 74.2319 74.2319 106.0456 106.0456 106.0456 106.0456 173.9147 173.9147 173.9147 173.9147 220.5748 220.5748 220.5748 220.5748 201.4866 201.4866 201.4866 201.4866 163.3102 163.3102 163.3102 163.3102 116.6501 116.6501 116.6501 116.6501 95.441 95.441 95.441 95.441 84.8365 84.8365 84.8365 84.8365 78.4737 78.4737 78.4737 78.4737 69.9901 69.9901 69.9901 69.9901 69.9901 69.9901 69.9901 69.9901 78.4737 78.4737 78.4737 78.4737 95.441 95.441 95.441 95.441 106.0456 106.0456 106.0456 106.0456 112.4083 112.4083 112.4083 112.4083 116.6501 116.6501 116.6501 116.6501 114.5292 114.5292 114.5292 114.5292 97.5619 97.5619 97.5619 97.5619 74.2319 74.2319 74.2319 74.2319 63.6273 63.6273 63.6273 63.6273 61.5064 61.5064 61.5064 61.5064 63.6273 63.6273 63.6273 63.6273 67.8692 67.8692 67.8692 67.8692 72.111 72.111 72.111 72.111 91.1992 91.1992 91.1992 91.1992 133.6174 133.6174 133.6174 133.6174 190.882 190.882 190.882 190.882 216.333 216.333 216.333 216.333 186.6402 186.6402 186.6402 186.6402 135.7383 135.7383 135.7383 135.7383 108.1665 108.1665 108.1665 108.1665 93.3201 93.3201 93.3201 93.3201 80.5946 80.5946 80.5946 80.5946 69.9901 69.9901 69.9901 69.9901 67.8692 67.8692 67.8692 67.8692 67.8692 67.8692 67.8692 67.8692 78.4737 78.4737 78.4737 78.4737 91.1992 91.1992 91.1992 91.1992 97.5619 97.5619 97.5619 97.5619 101.8038 101.8038 101.8038 101.8038 97.5619 97.5619 97.5619 97.5619 80.5946 80.5946 80.5946 80.5946 61.5064 61.5064 61.5064 61.5064 50.9019 50.9019 50.9019 50.9019 46.6601 46.6601 46.6601 46.6601 50.9019 50.9019 50.9019 50.9019 55.1437 55.1437 55.1437 55.1437 61.5064 61.5064 61.5064 61.5064 78.4737 78.4737 78.4737 78.4737 108.1665 108.1665 108.1665 108.1665 150.5847 150.5847 150.5847 150.5847 165.4311 165.4311 165.4311 165.4311 150.5847 150.5847 150.5847 150.5847 127.2547 127.2547 127.2547 127.2547 106.0456 106.0456 106.0456 106.0456 91.1992 91.1992 91.1992 91.1992 76.3528 76.3528 76.3528 76.3528 65.7483 65.7483 65.7483 65.7483 61.5064 61.5064 61.5064 61.5064 61.5064 61.5064 61.5064 61.5064 76.3528 76.3528 76.3528 76.3528 84.8365 84.8365 84.8365 84.8365 89.0783 89.0783 89.0783 89.0783 91.1992 91.1992 91.1992 91.1992 89.0783 89.0783 89.0783 89.0783 76.3528 76.3528 76.3528 76.3528 57.2646 57.2646 57.2646 57.2646">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-warmtepomp-qau"/>
      </profile>
    </profiles>
  </energySystemInformation>
</esdl:EnergySystem>

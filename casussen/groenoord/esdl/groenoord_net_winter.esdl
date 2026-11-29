<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="Groenoord Leiden (net, winterweek 5-11 januari 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (PVGIS). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="bdc82f18-2b83-454f-a255-454700396995">
  <instance xsi:type="esdl:Instance" id="cd30e68e-d3c6-44b6-a5e0-ac34998aba22" name="Instance">
    <area xsi:type="esdl:Area" id="c274299b-c2c1-4d54-a523-c1c8026284eb" name="Leiden">
      <area xsi:type="esdl:Area" id="BU05460300" name="Groenoord" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17072722" lon="4.496461326"/>
          <port xsi:type="esdl:InPort" id="S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-in K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S01" name="Groenoord S01" description="Liander: capaciteit 630, gemeten piek 162 kW; 100 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9021603-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17072722" lon="4.496461326"/>
          <port xsi:type="esdl:InPort" id="S01-in" name="InPort" carrier="elektriciteit" connectedTo="S01-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17072722" lon="4.496461326"/>
          <port xsi:type="esdl:InPort" id="S01-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S01-VRAAG" name="Bestaande vraag S01 (100 woningen)" power="162000.0">
          <geometry xsi:type="esdl:Point" lat="52.17060722" lon="4.496461326"/>
          <port xsi:type="esdl:InPort" id="S01-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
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
          <port xsi:type="esdl:InPort" id="S02-in" name="InPort" carrier="elektriciteit" connectedTo="S02-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16739935" lon="4.495113989"/>
          <port xsi:type="esdl:InPort" id="S02-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S02-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S02-VRAAG" name="Bestaande vraag S02 (116 woningen)" power="120000.0">
          <geometry xsi:type="esdl:Point" lat="52.167279349999994" lon="4.495113989"/>
          <port xsi:type="esdl:InPort" id="S02-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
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
          <port xsi:type="esdl:InPort" id="S03-in" name="InPort" carrier="elektriciteit" connectedTo="S03-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1674559" lon="4.492883386"/>
          <port xsi:type="esdl:InPort" id="S03-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S03-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S03-VRAAG" name="Bestaande vraag S03 (8 woningen)" power="241000.0">
          <geometry xsi:type="esdl:Point" lat="52.1673359" lon="4.492883386"/>
          <port xsi:type="esdl:InPort" id="S03-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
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
          <port xsi:type="esdl:InPort" id="S04-in" name="InPort" carrier="elektriciteit" connectedTo="S04-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16979946" lon="4.491943683"/>
          <port xsi:type="esdl:InPort" id="S04-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S04-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S04-VRAAG" name="Bestaande vraag S04 (111 woningen)" power="96000.0">
          <geometry xsi:type="esdl:Point" lat="52.16967946" lon="4.491943683"/>
          <port xsi:type="esdl:InPort" id="S04-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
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
          <port xsi:type="esdl:InPort" id="S05-in" name="InPort" carrier="elektriciteit" connectedTo="S05-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1722255" lon="4.491253703"/>
          <port xsi:type="esdl:InPort" id="S05-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S05-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S05-VRAAG" name="Bestaande vraag S05 (128 woningen)" power="261000.0">
          <geometry xsi:type="esdl:Point" lat="52.1721055" lon="4.491253703"/>
          <port xsi:type="esdl:InPort" id="S05-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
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
          <port xsi:type="esdl:OutPort" id="K01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K02-in" name="InPort" carrier="elektriciteit" connectedTo="S01-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K03-in" name="InPort" carrier="elektriciteit" connectedTo="S02-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K04-in" name="InPort" carrier="elektriciteit" connectedTo="S03-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K05-in" name="InPort" carrier="elektriciteit" connectedTo="S04-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K06-in" name="InPort" carrier="elektriciteit" connectedTo="S05-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K06-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
      </area>
      <asset xsi:type="esdl:Import" id="NET-HS" name="Net 50 kV" power="40000000.0">
        <geometry xsi:type="esdl:Point" lat="52.1679465" lon="4.4931732"/>
        <port xsi:type="esdl:OutPort" id="NET-HS-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-T1-in OS-T2-in"/>
      </asset>
      <asset xsi:type="esdl:Bus" id="OS-MS-RAIL" name="OS Leiden Noord 10 kV-rail" voltage="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1675465" lon="4.4931732"/>
        <port xsi:type="esdl:InPort" id="OS-MS-RAIL-in" name="InPort" carrier="elektriciteit" connectedTo="OS-T1-uit OS-T2-uit K06-uit"/>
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
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Groenoord, kwartier, 1 = jaarpiek" id="vorm-afname" startDateTime="2026-01-05T00:00:00.000000" timestep="900" values="0.4568 0.4486 0.427 0.4162 0.4 0.3865 0.3919 0.3811 0.373 0.3703 0.3622 0.3595 0.3595 0.3595 0.3486 0.3459 0.3541 0.3541 0.3595 0.3595 0.3622 0.3622 0.373 0.3838 0.4 0.427 0.4459 0.4784 0.4865 0.5027 0.5378 0.5595 0.5649 0.573 0.5919 0.6108 0.6108 0.6162 0.6405 0.6405 0.6541 0.6676 0.6703 0.6595 0.6622 0.6676 0.6595 0.6622 0.6622 0.6595 0.6568 0.6459 0.6405 0.6162 0.6108 0.6135 0.6081 0.6054 0.6 0.6 0.6243 0.6351 0.6432 0.6486 0.6676 0.6865 0.7162 0.7622 0.8108 0.873 0.927 0.9324 0.9027 0.8919 0.8973 0.8676 0.8459 0.8405 0.8243 0.7946 0.7865 0.7676 0.7541 0.7405 0.7595 0.7514 0.7324 0.7135 0.6784 0.6622 0.6405 0.6 0.5595 0.5324 0.5081 0.4865 0.4703 0.4568 0.4351 0.427 0.4189 0.4108 0.4054 0.3892 0.3811 0.3811 0.373 0.373 0.373 0.3703 0.3676 0.3757 0.3649 0.3649 0.3595 0.3676 0.3676 0.3703 0.3811 0.3946 0.4054 0.4297 0.4541 0.473 0.4838 0.527 0.5459 0.5811 0.5865 0.5973 0.6135 0.6216 0.627 0.6378 0.6432 0.6595 0.6676 0.6595 0.6676 0.6514 0.6514 0.6459 0.6432 0.6486 0.6432 0.6432 0.6432 0.6297 0.6216 0.6135 0.6027 0.5919 0.5838 0.5703 0.5757 0.5676 0.5811 0.5865 0.5973 0.6054 0.627 0.6459 0.6784 0.7243 0.7703 0.8243 0.8784 0.8838 0.8757 0.8622 0.8514 0.8378 0.8216 0.8054 0.7973 0.7946 0.7757 0.7514 0.7459 0.7405 0.7595 0.7324 0.7243 0.7027 0.6757 0.6568 0.6351 0.6162 0.5784 0.5649 0.5297 0.5108 0.4892 0.4568 0.4514 0.4405 0.4189 0.4135 0.4054 0.3973 0.3865 0.3865 0.3784 0.3676 0.3757 0.3784 0.3784 0.3622 0.3784 0.373 0.3784 0.373 0.3784 0.3757 0.3919 0.4081 0.4081 0.4216 0.4514 0.473 0.4757 0.5027 0.5378 0.5486 0.5865 0.6081 0.6189 0.6459 0.6595 0.6757 0.6838 0.7135 0.7081 0.7027 0.7162 0.727 0.7216 0.7243 0.7189 0.7216 0.7324 0.7486 0.7486 0.7405 0.7514 0.7486 0.7324 0.7297 0.7297 0.7135 0.7162 0.727 0.727 0.727 0.7297 0.7243 0.727 0.727 0.7514 0.773 0.8297 0.8784 0.9162 0.9243 0.9162 0.8919 0.8649 0.8541 0.8297 0.8162 0.7919 0.7811 0.7703 0.7486 0.7162 0.7081 0.7351 0.7189 0.7054 0.6865 0.6541 0.6351 0.6081 0.5838 0.5514 0.5297 0.5081 0.4865 0.4676 0.4351 0.4216 0.4135 0.3946 0.3865 0.3784 0.3676 0.3595 0.3595 0.3541 0.3514 0.3486 0.3486 0.3486 0.3459 0.3405 0.3378 0.3541 0.3432 0.3432 0.3568 0.3622 0.3703 0.3865 0.4054 0.4297 0.4595 0.4676 0.4865 0.5135 0.5405 0.5595 0.5676 0.5919 0.6054 0.6081 0.6216 0.6243 0.6351 0.6351 0.6189 0.6216 0.6189 0.6189 0.6162 0.6216 0.6108 0.6297 0.6351 0.6216 0.6135 0.6 0.6 0.5919 0.5811 0.5892 0.5865 0.5838 0.5892 0.6 0.6135 0.6189 0.6324 0.6459 0.6676 0.6946 0.7243 0.7784 0.8324 0.873 0.8892 0.8811 0.8622 0.8486 0.8378 0.8216 0.8081 0.7838 0.7811 0.7703 0.7568 0.7297 0.7216 0.7514 0.7324 0.7081 0.6838 0.6595 0.6459 0.627 0.6054 0.5676 0.5459 0.5189 0.4973 0.4919 0.4838 0.4568 0.4378 0.4216 0.4216 0.4054 0.3919 0.3919 0.3784 0.3865 0.3784 0.373 0.3595 0.373 0.3622 0.3568 0.3622 0.3649 0.3676 0.3703 0.373 0.3811 0.3919 0.4135 0.427 0.4459 0.4784 0.4811 0.5 0.5324 0.5541 0.5757 0.5838 0.5892 0.6216 0.6297 0.6514 0.6405 0.6432 0.6459 0.6432 0.6324 0.6324 0.6243 0.627 0.6189 0.6243 0.6351 0.6595 0.6568 0.6568 0.6459 0.6622 0.6595 0.6514 0.6514 0.6514 0.6649 0.6622 0.6649 0.6838 0.6973 0.6946 0.7027 0.7108 0.7216 0.7486 0.7811 0.827 0.8622 0.8811 0.8784 0.8757 0.8486 0.8324 0.7946 0.7838 0.773 0.7676 0.7541 0.7432 0.7189 0.6892 0.7243 0.7189 0.6946 0.6919 0.6676 0.6703 0.6378 0.6216 0.6 0.5838 0.5649 0.5405 0.5243 0.5054 0.4838 0.4703 0.4595 0.4459 0.4297 0.4243 0.4216 0.4081 0.4027 0.3973 0.3919 0.3865 0.3865 0.3865 0.3784 0.3757 0.3784 0.3784 0.373 0.3784 0.3892 0.3892 0.4 0.4081 0.4216 0.4216 0.4378 0.4541 0.4703 0.4973 0.5297 0.5514 0.5811 0.6108 0.6378 0.6757 0.6919 0.7108 0.727 0.7405 0.7486 0.7595 0.7568 0.7568 0.7622 0.7676 0.7757 0.7919 0.7892 0.7919 0.7838 0.7784 0.773 0.773 0.773 0.7757 0.7838 0.7811 0.773 0.7811 0.7676 0.7595 0.7622 0.7811 0.8054 0.8216 0.8568 0.9189 0.9459 0.9541 0.9541 0.9324 0.9216 0.8919 0.8703 0.8486 0.8324 0.8405 0.8108 0.7946 0.773 0.7595 0.7405 0.7297 0.7054 0.7027 0.6865 0.6676 0.6622 0.6432 0.6081 0.5919 0.5784 0.5595 0.5351 0.5162 0.5081 0.4919 0.4811 0.4622 0.4541 0.4405 0.4351 0.4216 0.4189 0.4081 0.4054 0.4027 0.4 0.3973 0.3973 0.4 0.4 0.3946 0.3973 0.4027 0.4027 0.4 0.4189 0.4189 0.4216 0.4324 0.4432 0.4568 0.4676 0.4892 0.5162 0.5378 0.5757 0.6 0.6135 0.6378 0.6622 0.6838 0.6865 0.7054 0.7324 0.7432 0.7568 0.7757 0.7865 0.7865 0.7973 0.7973 0.7973 0.8027 0.8027 0.7865 0.7919 0.7838 0.7811 0.773 0.7622 0.7595 0.773 0.7649 0.773 0.7838 0.7919 0.8027 0.8108 0.8432 0.9027 0.9324 0.9784 1.0 0.9838 0.9676 0.9405 0.927 0.9108 0.9 0.8919 0.8757 0.8622 0.8514 0.8351 0.8054 0.7838 0.7703 0.7568 0.7162 0.6919 0.6676 0.6432 0.6135 0.5703 0.5568 0.5405 0.5054">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, PVGIS Leiden weerjaar 2023, kwartier" id="vorm-zon" startDateTime="2026-01-05T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0102 0.0204 0.0306 0.0408 0.0613 0.0818 0.1024 0.1229 0.2097 0.2966 0.3834 0.4703 0.3923 0.3143 0.2364 0.1584 0.1469 0.1354 0.1239 0.1123 0.0889 0.0655 0.042 0.0186 0.0139 0.0093 0.0046 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0677 0.1354 0.203 0.2707 0.3124 0.354 0.3956 0.4372 0.3998 0.3624 0.325 0.2875 0.2875 0.2876 0.2876 0.2876 0.2409 0.1942 0.1475 0.1009 0.0872 0.0735 0.0599 0.0462 0.0509 0.0556 0.0603 0.065 0.0488 0.0325 0.0163 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0122 0.0245 0.0367 0.0489 0.0524 0.0558 0.0592 0.0626 0.1296 0.1966 0.2636 0.3306 0.3031 0.2755 0.248 0.2205 0.1968 0.1731 0.1494 0.1257 0.0981 0.0704 0.0428 0.0151 0.0113 0.0076 0.0038 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0002 0.0004 0.0005 0.0007 0.0736 0.1464 0.2192 0.2921 0.3244 0.3568 0.3891 0.4215 0.424 0.4265 0.4291 0.4316 0.4124 0.3933 0.3741 0.355 0.3799 0.4048 0.4297 0.4546 0.3752 0.2959 0.2166 0.1373 0.1322 0.127 0.1218 0.1167 0.0875 0.0583 0.0292 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0018 0.0035 0.0053 0.007 0.0073 0.0076 0.0079 0.0082 0.0406 0.0729 0.1052 0.1376 0.1554 0.1731 0.1909 0.2087 0.2502 0.2918 0.3333 0.3748 0.3614 0.348 0.3346 0.3212 0.2729 0.2245 0.1762 0.1279 0.0959 0.064 0.032 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0161 0.0322 0.0483 0.0644 0.0656 0.0668 0.068 0.0693 0.0716 0.0739 0.0762 0.0785 0.0689 0.0592 0.0495 0.0398 0.0342 0.0287 0.0231 0.0175 0.0165 0.0155 0.0144 0.0134 0.0101 0.0067 0.0034 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0003 0.0006 0.0009 0.0011 0.0728 0.1446 0.2163 0.288 0.2858 0.2836 0.2814 0.2792 0.2385 0.1979 0.1572 0.1166 0.2125 0.3085 0.4045 0.5005 0.4527 0.405 0.3572 0.3095 0.3094 0.3094 0.3093 0.3093 0.2378 0.1662 0.0947 0.0231 0.0173 0.0116 0.0058 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Groenoord x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 1492 woningen" id="vorm-warmtepomp" startDateTime="2026-01-05T00:00:00.000000" timestep="900" values="239.663 239.663 239.663 239.663 243.9048 243.9048 243.9048 243.9048 256.6303 256.6303 256.6303 256.6303 273.5976 273.5976 273.5976 273.5976 307.5322 307.5322 307.5322 307.5322 381.7641 381.7641 381.7641 381.7641 511.1397 511.1397 511.1397 511.1397 627.7898 627.7898 627.7898 627.7898 668.0871 668.0871 668.0871 668.0871 689.2962 689.2962 689.2962 689.2962 670.208 670.208 670.208 670.208 617.1853 617.1853 617.1853 617.1853 517.5024 517.5024 517.5024 517.5024 430.545 430.545 430.545 430.545 441.1496 441.1496 441.1496 441.1496 525.9861 525.9861 525.9861 525.9861 619.3062 619.3062 619.3062 619.3062 659.6035 659.6035 659.6035 659.6035 623.548 623.548 623.548 623.548 589.6134 589.6134 589.6134 589.6134 536.5906 536.5906 536.5906 536.5906 462.3587 462.3587 462.3587 462.3587 349.9504 349.9504 349.9504 349.9504 256.6303 256.6303 256.6303 256.6303 233.3003 233.3003 233.3003 233.3003 241.7839 241.7839 241.7839 241.7839 260.8721 260.8721 260.8721 260.8721 286.3231 286.3231 286.3231 286.3231 318.1367 318.1367 318.1367 318.1367 379.6432 379.6432 379.6432 379.6432 511.1397 511.1397 511.1397 511.1397 638.3944 638.3944 638.3944 638.3944 687.1753 687.1753 687.1753 687.1753 689.2962 689.2962 689.2962 689.2962 642.6362 642.6362 642.6362 642.6362 559.9206 559.9206 559.9206 559.9206 500.5351 500.5351 500.5351 500.5351 432.666 432.666 432.666 432.666 409.3359 409.3359 409.3359 409.3359 470.8424 470.8424 470.8424 470.8424 589.6134 589.6134 589.6134 589.6134 648.9989 648.9989 648.9989 648.9989 619.3062 619.3062 619.3062 619.3062 604.4598 604.4598 604.4598 604.4598 557.7997 557.7997 557.7997 557.7997 492.0515 492.0515 492.0515 492.0515 386.0059 386.0059 386.0059 386.0059 286.3231 286.3231 286.3231 286.3231 256.6303 256.6303 256.6303 256.6303 262.993 262.993 262.993 262.993 275.7185 275.7185 275.7185 275.7185 292.6858 292.6858 292.6858 292.6858 335.104 335.104 335.104 335.104 409.3359 409.3359 409.3359 409.3359 547.1952 547.1952 547.1952 547.1952 685.0544 685.0544 685.0544 685.0544 761.4072 761.4072 761.4072 761.4072 795.3418 795.3418 795.3418 795.3418 778.3745 778.3745 778.3745 778.3745 733.8354 733.8354 733.8354 733.8354 702.0217 702.0217 702.0217 702.0217 672.329 672.329 672.329 672.329 657.4826 657.4826 657.4826 657.4826 665.9662 665.9662 665.9662 665.9662 678.6917 678.6917 678.6917 678.6917 663.8453 663.8453 663.8453 663.8453 606.5807 606.5807 606.5807 606.5807 562.0416 562.0416 562.0416 562.0416 502.656 502.656 502.656 502.656 424.1823 424.1823 424.1823 424.1823 322.3786 322.3786 322.3786 322.3786 229.0584 229.0584 229.0584 229.0584 197.2448 197.2448 197.2448 197.2448 195.1239 195.1239 195.1239 195.1239 201.4866 201.4866 201.4866 201.4866 218.4539 218.4539 218.4539 218.4539 248.1466 248.1466 248.1466 248.1466 316.0158 316.0158 316.0158 316.0158 441.1496 441.1496 441.1496 441.1496 564.1625 564.1625 564.1625 564.1625 595.9761 595.9761 595.9761 595.9761 602.3389 602.3389 602.3389 602.3389 574.767 574.767 574.767 574.767 542.9534 542.9534 542.9534 542.9534 511.1397 511.1397 511.1397 511.1397 464.4796 464.4796 464.4796 464.4796 451.7542 451.7542 451.7542 451.7542 515.3815 515.3815 515.3815 515.3815 589.6134 589.6134 589.6134 589.6134 623.548 623.548 623.548 623.548 591.7343 591.7343 591.7343 591.7343 566.2834 566.2834 566.2834 566.2834 521.7442 521.7442 521.7442 521.7442 451.7542 451.7542 451.7542 451.7542 347.8295 347.8295 347.8295 347.8295 260.8721 260.8721 260.8721 260.8721 233.3003 233.3003 233.3003 233.3003 231.1794 231.1794 231.1794 231.1794 239.663 239.663 239.663 239.663 250.2676 250.2676 250.2676 250.2676 277.8394 277.8394 277.8394 277.8394 341.4668 341.4668 341.4668 341.4668 462.3587 462.3587 462.3587 462.3587 574.767 574.767 574.767 574.767 612.9434 612.9434 612.9434 612.9434 623.548 623.548 623.548 623.548 593.8552 593.8552 593.8552 593.8552 553.5579 553.5579 553.5579 553.5579 530.2279 530.2279 530.2279 530.2279 530.2279 530.2279 530.2279 530.2279 549.3161 549.3161 549.3161 549.3161 589.6134 589.6134 589.6134 589.6134 627.7898 627.7898 627.7898 627.7898 634.1525 634.1525 634.1525 634.1525 602.3389 602.3389 602.3389 602.3389 579.0088 579.0088 579.0088 579.0088 540.8324 540.8324 540.8324 540.8324 487.8097 487.8097 487.8097 487.8097 396.6105 396.6105 396.6105 396.6105 307.5322 307.5322 307.5322 307.5322 273.5976 273.5976 273.5976 273.5976 271.4767 271.4767 271.4767 271.4767 288.444 288.444 288.444 288.444 309.6531 309.6531 309.6531 309.6531 339.3458 339.3458 339.3458 339.3458 390.2477 390.2477 390.2477 390.2477 485.6887 485.6887 485.6887 485.6887 604.4598 604.4598 604.4598 604.4598 721.1099 721.1099 721.1099 721.1099 793.2209 793.2209 793.2209 793.2209 791.1 791.1 791.1 791.1 767.77 767.77 767.77 767.77 727.4727 727.4727 727.4727 727.4727 699.9008 699.9008 699.9008 699.9008 682.9335 682.9335 682.9335 682.9335 674.4499 674.4499 674.4499 674.4499 685.0544 685.0544 685.0544 685.0544 699.9008 699.9008 699.9008 699.9008 668.0871 668.0871 668.0871 668.0871 642.6362 642.6362 642.6362 642.6362 602.3389 602.3389 602.3389 602.3389 540.8324 540.8324 540.8324 540.8324 453.8751 453.8751 453.8751 453.8751 360.555 360.555 360.555 360.555 326.6204 326.6204 326.6204 326.6204 320.2576 320.2576 320.2576 320.2576 332.9831 332.9831 332.9831 332.9831 360.555 360.555 360.555 360.555 398.7314 398.7314 398.7314 398.7314 462.3587 462.3587 462.3587 462.3587 557.7997 557.7997 557.7997 557.7997 670.208 670.208 670.208 670.208 784.7373 784.7373 784.7373 784.7373 850.4855 850.4855 850.4855 850.4855 837.7601 837.7601 837.7601 837.7601 820.7928 820.7928 820.7928 820.7928 772.0118 772.0118 772.0118 772.0118 721.1099 721.1099 721.1099 721.1099 695.659 695.659 695.659 695.659 682.9335 682.9335 682.9335 682.9335 702.0217 702.0217 702.0217 702.0217 706.2635 706.2635 706.2635 706.2635 674.4499 674.4499 674.4499 674.4499 651.1198 651.1198 651.1198 651.1198 600.218 600.218 600.218 600.218 523.8651 523.8651 523.8651 523.8651 405.0941 405.0941 405.0941 405.0941 309.6531 309.6531 309.6531 309.6531">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-warmtepomp-qau"/>
      </profile>
    </profiles>
  </energySystemInformation>
</esdl:EnergySystem>

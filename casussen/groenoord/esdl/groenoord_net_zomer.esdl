<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="Groenoord Leiden (net, zomerweek 1-7 juni 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (PVGIS). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="983b0597-9701-47ed-9451-b2b80ada8fa2">
  <instance xsi:type="esdl:Instance" id="e6c4af82-c788-487c-b4fa-686a94289df1" name="Instance">
    <area xsi:type="esdl:Area" id="dd5860cd-3cc9-4b3b-a9b9-5d58725ac26b" name="Leiden">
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
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Groenoord, kwartier, 1 = jaarpiek" id="vorm-afname" startDateTime="2026-06-01T00:00:00.000000" timestep="900" values="0.3649 0.3595 0.3405 0.3378 0.3243 0.3189 0.3054 0.3054 0.3027 0.2865 0.2838 0.2784 0.2811 0.2703 0.2757 0.273 0.2622 0.2622 0.2649 0.2649 0.2649 0.2622 0.273 0.2676 0.2676 0.2784 0.2811 0.2946 0.2919 0.3027 0.3189 0.3351 0.3378 0.3486 0.3622 0.3595 0.3649 0.3649 0.3784 0.3784 0.3973 0.3892 0.3838 0.3946 0.3919 0.3919 0.3892 0.3865 0.3838 0.3892 0.3865 0.3973 0.3946 0.3865 0.3811 0.3865 0.3757 0.373 0.3811 0.3838 0.3757 0.373 0.3784 0.3865 0.3892 0.3919 0.4 0.4135 0.4351 0.473 0.5027 0.5189 0.5135 0.527 0.5216 0.5081 0.5027 0.4838 0.4892 0.4892 0.4946 0.5027 0.4973 0.4838 0.5054 0.5081 0.4946 0.4946 0.4838 0.473 0.473 0.4595 0.4486 0.4297 0.4108 0.3946 0.3703 0.3595 0.3514 0.3297 0.327 0.3108 0.3027 0.3 0.2946 0.2892 0.2784 0.2865 0.2676 0.2757 0.2703 0.2703 0.2676 0.2649 0.2649 0.2595 0.2595 0.2541 0.2676 0.2622 0.2703 0.273 0.2865 0.2973 0.3054 0.3135 0.3324 0.3405 0.3568 0.3568 0.3676 0.3757 0.3676 0.3676 0.3892 0.3973 0.3919 0.3784 0.3784 0.4027 0.3946 0.3973 0.3811 0.3919 0.3811 0.3784 0.3757 0.3838 0.3811 0.3676 0.3892 0.4135 0.4135 0.427 0.4216 0.4108 0.3865 0.3811 0.3865 0.3811 0.3784 0.3973 0.4243 0.4405 0.4568 0.4946 0.5243 0.5459 0.5243 0.5216 0.5189 0.5081 0.4973 0.4676 0.4676 0.4595 0.4703 0.4568 0.4649 0.4622 0.4865 0.4811 0.4811 0.4784 0.4703 0.4703 0.4514 0.4459 0.4351 0.4216 0.4027 0.3838 0.3649 0.3405 0.3324 0.3135 0.3081 0.3 0.2946 0.2838 0.2784 0.273 0.2811 0.2703 0.2703 0.2622 0.2595 0.2514 0.2568 0.2568 0.2486 0.2541 0.2541 0.2486 0.2514 0.2541 0.2514 0.2622 0.2784 0.2865 0.2838 0.2946 0.3162 0.327 0.3405 0.3432 0.3514 0.3514 0.3622 0.3568 0.3622 0.3595 0.3649 0.3595 0.3676 0.3568 0.3649 0.3676 0.3676 0.373 0.3784 0.3811 0.3784 0.3865 0.3946 0.3919 0.3892 0.4027 0.3946 0.3892 0.3865 0.3892 0.3784 0.3784 0.3892 0.3919 0.3973 0.3973 0.4135 0.4378 0.4757 0.5 0.5189 0.5324 0.5162 0.4973 0.5054 0.5027 0.5081 0.5027 0.5 0.5162 0.5054 0.4946 0.4919 0.4811 0.4973 0.4892 0.4919 0.4946 0.4919 0.4757 0.4568 0.4459 0.4351 0.4162 0.3946 0.3892 0.3595 0.3486 0.3324 0.3243 0.3135 0.3 0.2946 0.2892 0.2865 0.2838 0.2757 0.273 0.2703 0.2676 0.2649 0.2568 0.2622 0.2514 0.2568 0.2459 0.2486 0.2514 0.2568 0.2622 0.2595 0.2568 0.2703 0.2838 0.2838 0.2973 0.3027 0.3243 0.327 0.3324 0.3595 0.373 0.373 0.3676 0.3757 0.3811 0.3919 0.3919 0.3892 0.373 0.3703 0.3703 0.3703 0.3676 0.3811 0.3838 0.3892 0.4054 0.4 0.3811 0.3757 0.373 0.3838 0.3757 0.3757 0.373 0.3649 0.3703 0.3649 0.3676 0.3676 0.3811 0.3865 0.3973 0.4162 0.4405 0.4676 0.4838 0.4838 0.5 0.5 0.4838 0.4676 0.4676 0.4757 0.4676 0.4541 0.4649 0.4595 0.4622 0.4919 0.4784 0.4838 0.4811 0.473 0.4676 0.4622 0.4514 0.4378 0.4216 0.4054 0.3811 0.3676 0.3541 0.3459 0.327 0.3135 0.3027 0.2919 0.2865 0.2865 0.2784 0.273 0.2622 0.2595 0.2541 0.2595 0.2595 0.2541 0.2514 0.2486 0.2486 0.2541 0.2486 0.2486 0.2514 0.2514 0.2703 0.273 0.2784 0.2784 0.2946 0.3081 0.3297 0.327 0.3459 0.3486 0.3622 0.3622 0.3649 0.3703 0.3649 0.3784 0.3811 0.3784 0.3784 0.3838 0.3838 0.3811 0.3865 0.3892 0.3919 0.3973 0.3892 0.3919 0.3811 0.3838 0.3865 0.3784 0.3865 0.3838 0.3784 0.3892 0.3703 0.3811 0.3838 0.3838 0.3973 0.3892 0.4054 0.4216 0.4405 0.4649 0.4676 0.473 0.4784 0.4649 0.4622 0.4541 0.4514 0.4405 0.4486 0.4459 0.4432 0.4297 0.4135 0.4351 0.4541 0.4595 0.4568 0.4568 0.4541 0.4514 0.4378 0.4216 0.4162 0.4081 0.3757 0.3649 0.3486 0.3378 0.3378 0.327 0.3135 0.3054 0.2919 0.2811 0.2784 0.2676 0.2649 0.2676 0.2676 0.2568 0.2486 0.2486 0.2514 0.2459 0.2432 0.2459 0.2486 0.2378 0.2405 0.2459 0.2378 0.2378 0.2324 0.2432 0.2486 0.2649 0.2892 0.3054 0.3162 0.3297 0.3486 0.3541 0.373 0.3784 0.3865 0.3865 0.3919 0.4 0.4081 0.4135 0.4108 0.427 0.4324 0.4459 0.4541 0.4514 0.4405 0.4324 0.427 0.4297 0.4324 0.4378 0.4486 0.4432 0.427 0.4297 0.4297 0.4324 0.4297 0.4432 0.4459 0.4486 0.4595 0.4622 0.473 0.4973 0.5081 0.5054 0.4865 0.4784 0.4757 0.4676 0.4595 0.4514 0.4432 0.4378 0.4351 0.4432 0.4405 0.4486 0.4405 0.4405 0.4351 0.4243 0.4216 0.4135 0.4081 0.3973 0.3946 0.3784 0.3649 0.3568 0.3405 0.3324 0.3297 0.3108 0.3 0.2973 0.2892 0.2784 0.273 0.2703 0.2757 0.273 0.2649 0.2595 0.2595 0.2541 0.2486 0.2541 0.2486 0.2459 0.2459 0.2459 0.2486 0.2486 0.2432 0.2486 0.2568 0.2568 0.2622 0.2676 0.2865 0.3054 0.3216 0.3351 0.3541 0.3514 0.3676 0.3784 0.3946 0.4135 0.4162 0.4135 0.4054 0.4081 0.4189 0.4216 0.4351 0.4378 0.4514 0.4405 0.4351 0.4324 0.427 0.4243 0.4351 0.4297 0.427 0.4297 0.4243 0.4243 0.4243 0.4162 0.4216 0.4189 0.4135 0.4162 0.4405 0.4649 0.4892 0.5054 0.5162 0.5243 0.5216 0.5108 0.5054 0.5108 0.4919 0.4784 0.473 0.4811 0.4676 0.4784 0.4649 0.4649 0.4568 0.4595 0.4541 0.4622 0.4568 0.4405 0.4351 0.4081 0.3946 0.3811 0.3649">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, PVGIS Leiden weerjaar 2023, kwartier" id="vorm-zon" startDateTime="2026-06-01T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0086 0.0172 0.0259 0.0345 0.0513 0.0681 0.0849 0.1017 0.1301 0.1584 0.1868 0.2151 0.2654 0.3157 0.3659 0.4162 0.4865 0.5568 0.627 0.6973 0.721 0.7446 0.7682 0.7919 0.807 0.8221 0.8373 0.8524 0.849 0.8456 0.8421 0.8387 0.7264 0.6141 0.5017 0.3894 0.3333 0.2772 0.2212 0.1651 0.1901 0.2152 0.2403 0.2654 0.2458 0.2263 0.2068 0.1872 0.1639 0.1405 0.1172 0.0938 0.0781 0.0624 0.0466 0.0309 0.0234 0.0159 0.0084 0.0009 0.0007 0.0004 0.0002 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0055 0.011 0.0166 0.0221 0.0347 0.0472 0.0598 0.0724 0.097 0.1216 0.1463 0.1709 0.1982 0.2256 0.2529 0.2803 0.2555 0.2307 0.2059 0.1811 0.1932 0.2054 0.2175 0.2297 0.2249 0.2201 0.2153 0.2105 0.212 0.2135 0.215 0.2165 0.248 0.2796 0.3111 0.3427 0.3488 0.355 0.3611 0.3672 0.3674 0.3675 0.3677 0.3679 0.3422 0.3165 0.2909 0.2652 0.2367 0.2081 0.1796 0.151 0.1221 0.0931 0.0642 0.0353 0.0285 0.0218 0.015 0.0083 0.0062 0.0041 0.0021 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.005 0.0075 0.01 0.0131 0.0161 0.0192 0.0222 0.0565 0.0909 0.1252 0.1596 0.2119 0.2642 0.3165 0.3688 0.4121 0.4554 0.4987 0.5421 0.5781 0.6141 0.6501 0.6862 0.711 0.7358 0.7607 0.7855 0.7974 0.8093 0.8211 0.833 0.8334 0.8338 0.8342 0.8346 0.8195 0.8045 0.7894 0.7744 0.7486 0.7228 0.697 0.6713 0.6364 0.6015 0.5666 0.5317 0.4857 0.4398 0.3938 0.3478 0.2982 0.2486 0.199 0.1493 0.1204 0.0914 0.0625 0.0335 0.0273 0.0211 0.0149 0.0087 0.0065 0.0044 0.0022 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.0051 0.0076 0.0102 0.0149 0.0197 0.0244 0.0291 0.0618 0.0945 0.1271 0.1598 0.2108 0.2618 0.3129 0.3639 0.4069 0.4499 0.4929 0.5359 0.5717 0.6075 0.6433 0.6791 0.7036 0.7281 0.7526 0.7771 0.7876 0.7982 0.8088 0.8194 0.8203 0.8212 0.8221 0.8229 0.809 0.795 0.7811 0.7671 0.7424 0.7177 0.6929 0.6682 0.634 0.5999 0.5657 0.5315 0.4847 0.4379 0.3911 0.3442 0.2962 0.2482 0.2002 0.1522 0.1258 0.0994 0.0729 0.0465 0.0375 0.0285 0.0196 0.0106 0.0079 0.0053 0.0026 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0005 0.0011 0.0016 0.0022 0.0147 0.0273 0.0398 0.0524 0.077 0.1017 0.1263 0.151 0.2002 0.2494 0.2987 0.3479 0.3946 0.4413 0.4881 0.5348 0.5709 0.607 0.6431 0.6793 0.7042 0.7292 0.7541 0.7791 0.7908 0.8025 0.8142 0.8259 0.8264 0.827 0.8275 0.828 0.8151 0.8021 0.7891 0.7761 0.7511 0.726 0.701 0.6759 0.6402 0.6044 0.5686 0.5328 0.4866 0.4405 0.3943 0.3481 0.2994 0.2506 0.2019 0.1531 0.1261 0.0992 0.0722 0.0452 0.0366 0.0279 0.0193 0.0106 0.008 0.0053 0.0027 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.003 0.006 0.009 0.012 0.0213 0.0305 0.0398 0.049 0.0767 0.1043 0.132 0.1596 0.1197 0.0798 0.0399 0.0 0.1329 0.2658 0.3987 0.5316 0.5685 0.6054 0.6423 0.6792 0.7037 0.7282 0.7526 0.7771 0.7892 0.8012 0.8133 0.8254 0.8258 0.8261 0.8265 0.8269 0.8137 0.8005 0.7873 0.7741 0.7488 0.7235 0.6983 0.673 0.6387 0.6044 0.5701 0.5358 0.4898 0.4438 0.3978 0.3518 0.3021 0.2524 0.2027 0.1529 0.1279 0.1029 0.0778 0.0528 0.0421 0.0314 0.0207 0.01 0.0075 0.005 0.0025 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0007 0.0013 0.002 0.0026 0.0129 0.0232 0.0335 0.0438 0.0719 0.1 0.1282 0.1563 0.2059 0.2556 0.3052 0.3549 0.3912 0.4276 0.464 0.5004 0.5423 0.5842 0.6261 0.668 0.6919 0.7158 0.7397 0.7635 0.7745 0.7855 0.7964 0.8074 0.807 0.8066 0.8062 0.8059 0.792 0.7782 0.7644 0.7505 0.7272 0.7038 0.6805 0.6571 0.624 0.591 0.5579 0.5248 0.479 0.4333 0.3875 0.3417 0.2942 0.2467 0.1992 0.1517 0.1243 0.0969 0.0695 0.042 0.0345 0.0269 0.0193 0.0117 0.0088 0.0058 0.0029 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Groenoord x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 1492 woningen" id="vorm-warmtepomp" startDateTime="2026-06-01T00:00:00.000000" timestep="900" values="12.7255 12.7255 12.7255 12.7255 10.6046 10.6046 10.6046 10.6046 8.4836 8.4836 8.4836 8.4836 10.6046 10.6046 10.6046 10.6046 10.6046 10.6046 10.6046 10.6046 16.9673 16.9673 16.9673 16.9673 38.1764 38.1764 38.1764 38.1764 53.0228 53.0228 53.0228 53.0228 44.5391 44.5391 44.5391 44.5391 40.2973 40.2973 40.2973 40.2973 33.9346 33.9346 33.9346 33.9346 31.8137 31.8137 31.8137 31.8137 33.9346 33.9346 33.9346 33.9346 29.6928 29.6928 29.6928 29.6928 27.5718 27.5718 27.5718 27.5718 27.5718 27.5718 27.5718 27.5718 31.8137 31.8137 31.8137 31.8137 48.781 48.781 48.781 48.781 59.3855 59.3855 59.3855 59.3855 53.0228 53.0228 53.0228 53.0228 46.6601 46.6601 46.6601 46.6601 42.4182 42.4182 42.4182 42.4182 40.2973 40.2973 40.2973 40.2973 25.4509 25.4509 25.4509 25.4509 16.9673 16.9673 16.9673 16.9673 10.6046 10.6046 10.6046 10.6046 10.6046 10.6046 10.6046 10.6046 10.6046 10.6046 10.6046 10.6046 10.6046 10.6046 10.6046 10.6046 16.9673 16.9673 16.9673 16.9673 38.1764 38.1764 38.1764 38.1764 53.0228 53.0228 53.0228 53.0228 42.4182 42.4182 42.4182 42.4182 38.1764 38.1764 38.1764 38.1764 36.0555 36.0555 36.0555 36.0555 33.9346 33.9346 33.9346 33.9346 33.9346 33.9346 33.9346 33.9346 29.6928 29.6928 29.6928 29.6928 31.8137 31.8137 31.8137 31.8137 33.9346 33.9346 33.9346 33.9346 38.1764 38.1764 38.1764 38.1764 57.2646 57.2646 57.2646 57.2646 63.6273 63.6273 63.6273 63.6273 55.1437 55.1437 55.1437 55.1437 46.6601 46.6601 46.6601 46.6601 44.5391 44.5391 44.5391 44.5391 40.2973 40.2973 40.2973 40.2973 27.5718 27.5718 27.5718 27.5718 16.9673 16.9673 16.9673 16.9673 12.7255 12.7255 12.7255 12.7255 12.7255 12.7255 12.7255 12.7255 12.7255 12.7255 12.7255 12.7255 14.8464 14.8464 14.8464 14.8464 21.2091 21.2091 21.2091 21.2091 40.2973 40.2973 40.2973 40.2973 59.3855 59.3855 59.3855 59.3855 50.9019 50.9019 50.9019 50.9019 44.5391 44.5391 44.5391 44.5391 40.2973 40.2973 40.2973 40.2973 38.1764 38.1764 38.1764 38.1764 38.1764 38.1764 38.1764 38.1764 36.0555 36.0555 36.0555 36.0555 31.8137 31.8137 31.8137 31.8137 33.9346 33.9346 33.9346 33.9346 40.2973 40.2973 40.2973 40.2973 59.3855 59.3855 59.3855 59.3855 67.8692 67.8692 67.8692 67.8692 61.5064 61.5064 61.5064 61.5064 55.1437 55.1437 55.1437 55.1437 44.5391 44.5391 44.5391 44.5391 40.2973 40.2973 40.2973 40.2973 29.6928 29.6928 29.6928 29.6928 19.0882 19.0882 19.0882 19.0882 14.8464 14.8464 14.8464 14.8464 12.7255 12.7255 12.7255 12.7255 14.8464 14.8464 14.8464 14.8464 14.8464 14.8464 14.8464 14.8464 23.33 23.33 23.33 23.33 44.5391 44.5391 44.5391 44.5391 65.7483 65.7483 65.7483 65.7483 53.0228 53.0228 53.0228 53.0228 50.9019 50.9019 50.9019 50.9019 44.5391 44.5391 44.5391 44.5391 40.2973 40.2973 40.2973 40.2973 38.1764 38.1764 38.1764 38.1764 40.2973 40.2973 40.2973 40.2973 36.0555 36.0555 36.0555 36.0555 36.0555 36.0555 36.0555 36.0555 40.2973 40.2973 40.2973 40.2973 55.1437 55.1437 55.1437 55.1437 63.6273 63.6273 63.6273 63.6273 59.3855 59.3855 59.3855 59.3855 53.0228 53.0228 53.0228 53.0228 48.781 48.781 48.781 48.781 44.5391 44.5391 44.5391 44.5391 31.8137 31.8137 31.8137 31.8137 21.2091 21.2091 21.2091 21.2091 14.8464 14.8464 14.8464 14.8464 12.7255 12.7255 12.7255 12.7255 14.8464 14.8464 14.8464 14.8464 16.9673 16.9673 16.9673 16.9673 21.2091 21.2091 21.2091 21.2091 40.2973 40.2973 40.2973 40.2973 63.6273 63.6273 63.6273 63.6273 57.2646 57.2646 57.2646 57.2646 50.9019 50.9019 50.9019 50.9019 44.5391 44.5391 44.5391 44.5391 40.2973 40.2973 40.2973 40.2973 40.2973 40.2973 40.2973 40.2973 38.1764 38.1764 38.1764 38.1764 36.0555 36.0555 36.0555 36.0555 36.0555 36.0555 36.0555 36.0555 38.1764 38.1764 38.1764 38.1764 50.9019 50.9019 50.9019 50.9019 55.1437 55.1437 55.1437 55.1437 50.9019 50.9019 50.9019 50.9019 42.4182 42.4182 42.4182 42.4182 38.1764 38.1764 38.1764 38.1764 36.0555 36.0555 36.0555 36.0555 29.6928 29.6928 29.6928 29.6928 21.2091 21.2091 21.2091 21.2091 16.9673 16.9673 16.9673 16.9673 16.9673 16.9673 16.9673 16.9673 14.8464 14.8464 14.8464 14.8464 14.8464 14.8464 14.8464 14.8464 16.9673 16.9673 16.9673 16.9673 23.33 23.33 23.33 23.33 38.1764 38.1764 38.1764 38.1764 53.0228 53.0228 53.0228 53.0228 61.5064 61.5064 61.5064 61.5064 55.1437 55.1437 55.1437 55.1437 50.9019 50.9019 50.9019 50.9019 48.781 48.781 48.781 48.781 42.4182 42.4182 42.4182 42.4182 40.2973 40.2973 40.2973 40.2973 40.2973 40.2973 40.2973 40.2973 42.4182 42.4182 42.4182 42.4182 50.9019 50.9019 50.9019 50.9019 55.1437 55.1437 55.1437 55.1437 50.9019 50.9019 50.9019 50.9019 44.5391 44.5391 44.5391 44.5391 40.2973 40.2973 40.2973 40.2973 38.1764 38.1764 38.1764 38.1764 31.8137 31.8137 31.8137 31.8137 27.5718 27.5718 27.5718 27.5718 21.2091 21.2091 21.2091 21.2091 19.0882 19.0882 19.0882 19.0882 19.0882 19.0882 19.0882 19.0882 19.0882 19.0882 19.0882 19.0882 21.2091 21.2091 21.2091 21.2091 27.5718 27.5718 27.5718 27.5718 38.1764 38.1764 38.1764 38.1764 55.1437 55.1437 55.1437 55.1437 69.9901 69.9901 69.9901 69.9901 72.111 72.111 72.111 72.111 65.7483 65.7483 65.7483 65.7483 59.3855 59.3855 59.3855 59.3855 50.9019 50.9019 50.9019 50.9019 42.4182 42.4182 42.4182 42.4182 38.1764 38.1764 38.1764 38.1764 40.2973 40.2973 40.2973 40.2973 48.781 48.781 48.781 48.781 59.3855 59.3855 59.3855 59.3855 57.2646 57.2646 57.2646 57.2646 48.781 48.781 48.781 48.781 42.4182 42.4182 42.4182 42.4182 38.1764 38.1764 38.1764 38.1764 29.6928 29.6928 29.6928 29.6928">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-warmtepomp-qau"/>
      </profile>
    </profiles>
  </energySystemInformation>
</esdl:EnergySystem>

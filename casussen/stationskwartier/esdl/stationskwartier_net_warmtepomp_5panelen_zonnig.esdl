<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="Stationskwartier Leiden (net, zonnigste week 20-26 april 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (straling KNMI, zelfde jaar). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="9eb65145-4f48-4a67-9912-ab84c1e44326">
  <instance xsi:type="esdl:Instance" id="38b040d6-89a8-4b4c-9f16-b852694d6304" name="Instance">
    <area xsi:type="esdl:Area" id="778ea461-9de8-4872-93bd-f90bdd08fde4" name="Leiden">
      <area xsi:type="esdl:Area" id="BU05460200" name="Stationskwartier" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16745157" lon="4.491190635"/>
          <port xsi:type="esdl:InPort" id="S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-in K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S01" name="Stationskwartier S01" description="Liander: capaciteit 250, gemeten piek 122 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9006866-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16745157" lon="4.491190635"/>
          <port xsi:type="esdl:InPort" id="S01-in" name="InPort" connectedTo="S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16745157" lon="4.491190635"/>
          <port xsi:type="esdl:InPort" id="S01-LS-in" name="InPort" connectedTo="S01-uit NIEUW-001-S01-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-VRAAG-in NIEUW-002-S01-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S01-VRAAG" name="Bestaande vraag S01 (0 woningen)" power="122000.0">
          <geometry xsi:type="esdl:Point" lat="52.167331569999995" lon="4.491190635"/>
          <port xsi:type="esdl:InPort" id="S01-VRAAG-in" name="InPort" connectedTo="S01-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S01-VRAAG-p" multiplier="122000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-MS" name="S02 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16401357" lon="4.482276328"/>
          <port xsi:type="esdl:InPort" id="S02-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K02-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-in K03-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S02" name="Stationskwartier S02" description="Liander: capaciteit 400, gemeten piek 291 kW; 86 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002917-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16401357" lon="4.482276328"/>
          <port xsi:type="esdl:InPort" id="S02-in" name="InPort" connectedTo="S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16401357" lon="4.482276328"/>
          <port xsi:type="esdl:InPort" id="S02-LS-in" name="InPort" connectedTo="S02-uit NIEUW-003-S02-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-VRAAG-in NIEUW-004-S02-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S02-VRAAG" name="Bestaande vraag S02 (86 woningen)" power="291000.0">
          <geometry xsi:type="esdl:Point" lat="52.16389357" lon="4.482276328"/>
          <port xsi:type="esdl:InPort" id="S02-VRAAG-in" name="InPort" connectedTo="S02-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S02-VRAAG-p" multiplier="291000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-MS" name="S03 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16562417" lon="4.482049771"/>
          <port xsi:type="esdl:InPort" id="S03-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K03-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-in K04-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S03" name="Stationskwartier S03" description="Liander: capaciteit 400, gemeten piek 170 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002785-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16562417" lon="4.482049771"/>
          <port xsi:type="esdl:InPort" id="S03-in" name="InPort" connectedTo="S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16562417" lon="4.482049771"/>
          <port xsi:type="esdl:InPort" id="S03-LS-in" name="InPort" connectedTo="S03-uit NIEUW-005-S03-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-VRAAG-in NIEUW-006-S03-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S03-VRAAG" name="Bestaande vraag S03 (0 woningen)" power="170000.0">
          <geometry xsi:type="esdl:Point" lat="52.16550417" lon="4.482049771"/>
          <port xsi:type="esdl:InPort" id="S03-VRAAG-in" name="InPort" connectedTo="S03-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S03-VRAAG-p" multiplier="170000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-MS" name="S04 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16397847" lon="4.483458866"/>
          <port xsi:type="esdl:InPort" id="S04-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K04-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-in K05-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S04" name="Stationskwartier S04" description="Liander: capaciteit 250, gemeten piek 286 kW; 33 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002916-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16397847" lon="4.483458866"/>
          <port xsi:type="esdl:InPort" id="S04-in" name="InPort" connectedTo="S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16397847" lon="4.483458866"/>
          <port xsi:type="esdl:InPort" id="S04-LS-in" name="InPort" connectedTo="S04-uit NIEUW-007-S04-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-VRAAG-in NIEUW-008-S04-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S04-VRAAG" name="Bestaande vraag S04 (33 woningen)" power="286000.0">
          <geometry xsi:type="esdl:Point" lat="52.16385847" lon="4.483458866"/>
          <port xsi:type="esdl:InPort" id="S04-VRAAG-in" name="InPort" connectedTo="S04-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S04-VRAAG-p" multiplier="286000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-MS" name="S05 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16464128" lon="4.48472507"/>
          <port xsi:type="esdl:InPort" id="S05-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K05-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-in K06-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S05" name="Stationskwartier S05" description="Liander: capaciteit 250, gemeten piek 152 kW; 113 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002912-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16464128" lon="4.48472507"/>
          <port xsi:type="esdl:InPort" id="S05-in" name="InPort" connectedTo="S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16464128" lon="4.48472507"/>
          <port xsi:type="esdl:InPort" id="S05-LS-in" name="InPort" connectedTo="S05-uit NIEUW-009-S05-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-VRAAG-in NIEUW-010-S05-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S05-VRAAG" name="Bestaande vraag S05 (113 woningen)" power="152000.0">
          <geometry xsi:type="esdl:Point" lat="52.164521279999995" lon="4.48472507"/>
          <port xsi:type="esdl:InPort" id="S05-VRAAG-in" name="InPort" connectedTo="S05-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S05-VRAAG-p" multiplier="152000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-MS" name="S06 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16489644" lon="4.482705982"/>
          <port xsi:type="esdl:InPort" id="S06-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K06-uit"/>
          <port xsi:type="esdl:OutPort" id="S06-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-in K07-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S06" name="Stationskwartier S06" description="Liander: capaciteit 400, gemeten piek 225 kW; 91 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002913-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16489644" lon="4.482705982"/>
          <port xsi:type="esdl:InPort" id="S06-in" name="InPort" connectedTo="S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S06-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-LS" name="S06 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16489644" lon="4.482705982"/>
          <port xsi:type="esdl:InPort" id="S06-LS-in" name="InPort" connectedTo="S06-uit NIEUW-011-S06-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S06-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-VRAAG-in NIEUW-012-S06-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S06-VRAAG" name="Bestaande vraag S06 (91 woningen)" power="225000.0">
          <geometry xsi:type="esdl:Point" lat="52.16477644" lon="4.482705982"/>
          <port xsi:type="esdl:InPort" id="S06-VRAAG-in" name="InPort" connectedTo="S06-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S06-VRAAG-p" multiplier="225000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-MS" name="S07 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16547387" lon="4.485532025"/>
          <port xsi:type="esdl:InPort" id="S07-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K07-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-in K08-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S07" name="Stationskwartier S07" description="Liander: capaciteit 630, gemeten piek 147 kW; 48 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="0106573-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16547387" lon="4.485532025"/>
          <port xsi:type="esdl:InPort" id="S07-in" name="InPort" connectedTo="S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S07-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-LS" name="S07 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16547387" lon="4.485532025"/>
          <port xsi:type="esdl:InPort" id="S07-LS-in" name="InPort" connectedTo="S07-uit NIEUW-013-S07-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S07-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-VRAAG-in NIEUW-014-S07-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S07-VRAAG" name="Bestaande vraag S07 (48 woningen)" power="147000.0">
          <geometry xsi:type="esdl:Point" lat="52.16535387" lon="4.485532025"/>
          <port xsi:type="esdl:InPort" id="S07-VRAAG-in" name="InPort" connectedTo="S07-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S07-VRAAG-p" multiplier="147000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-MS" name="S08 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.1659672" lon="4.484485868"/>
          <port xsi:type="esdl:InPort" id="S08-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K08-uit"/>
          <port xsi:type="esdl:OutPort" id="S08-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-in K09-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S08" name="Stationskwartier S08" description="Liander: capaciteit 630, gemeten piek 233 kW; 243 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9020906-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.1659672" lon="4.484485868"/>
          <port xsi:type="esdl:InPort" id="S08-in" name="InPort" connectedTo="S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S08-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-LS" name="S08 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1659672" lon="4.484485868"/>
          <port xsi:type="esdl:InPort" id="S08-LS-in" name="InPort" connectedTo="S08-uit NIEUW-015-S08-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S08-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-VRAAG-in NIEUW-016-S08-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S08-VRAAG" name="Bestaande vraag S08 (243 woningen)" power="233000.0">
          <geometry xsi:type="esdl:Point" lat="52.165847199999995" lon="4.484485868"/>
          <port xsi:type="esdl:InPort" id="S08-VRAAG-in" name="InPort" connectedTo="S08-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S08-VRAAG-p" multiplier="233000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S09-MS" name="S09 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16546302" lon="4.487211493"/>
          <port xsi:type="esdl:InPort" id="S09-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K09-uit"/>
          <port xsi:type="esdl:OutPort" id="S09-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-in K10-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S09" name="Stationskwartier S09" description="Liander: capaciteit 630, gemeten piek 228 kW; 119 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002774-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16546302" lon="4.487211493"/>
          <port xsi:type="esdl:InPort" id="S09-in" name="InPort" connectedTo="S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S09-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S09-LS" name="S09 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16546302" lon="4.487211493"/>
          <port xsi:type="esdl:InPort" id="S09-LS-in" name="InPort" connectedTo="S09-uit NIEUW-017-S09-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S09-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-VRAAG-in NIEUW-018-S09-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S09-VRAAG" name="Bestaande vraag S09 (119 woningen)" power="228000.0">
          <geometry xsi:type="esdl:Point" lat="52.165343019999995" lon="4.487211493"/>
          <port xsi:type="esdl:InPort" id="S09-VRAAG-in" name="InPort" connectedTo="S09-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S09-VRAAG-p" multiplier="228000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S10-MS" name="S10 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16465307" lon="4.490639795"/>
          <port xsi:type="esdl:InPort" id="S10-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K10-uit"/>
          <port xsi:type="esdl:OutPort" id="S10-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-in K11-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S10" name="Stationskwartier S10" description="Liander: capaciteit 250, gemeten piek 76 kW; 24 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002886-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16465307" lon="4.490639795"/>
          <port xsi:type="esdl:InPort" id="S10-in" name="InPort" connectedTo="S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S10-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S10-LS" name="S10 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16465307" lon="4.490639795"/>
          <port xsi:type="esdl:InPort" id="S10-LS-in" name="InPort" connectedTo="S10-uit NIEUW-019-S10-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S10-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-VRAAG-in NIEUW-020-S10-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S10-VRAAG" name="Bestaande vraag S10 (24 woningen)" power="76000.0">
          <geometry xsi:type="esdl:Point" lat="52.16453307" lon="4.490639795"/>
          <port xsi:type="esdl:InPort" id="S10-VRAAG-in" name="InPort" connectedTo="S10-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S10-VRAAG-p" multiplier="76000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-MS" name="S11 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16769765" lon="4.487396876"/>
          <port xsi:type="esdl:InPort" id="S11-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K11-uit"/>
          <port xsi:type="esdl:OutPort" id="S11-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-in K12-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S11" name="Stationskwartier S11" description="Liander: capaciteit 630, gemeten piek 286 kW; 191 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2003441-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16769765" lon="4.487396876"/>
          <port xsi:type="esdl:InPort" id="S11-in" name="InPort" connectedTo="S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S11-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-LS" name="S11 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16769765" lon="4.487396876"/>
          <port xsi:type="esdl:InPort" id="S11-LS-in" name="InPort" connectedTo="S11-uit NIEUW-021-S11-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S11-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-VRAAG-in NIEUW-022-S11-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S11-VRAAG" name="Bestaande vraag S11 (191 woningen)" power="286000.0">
          <geometry xsi:type="esdl:Point" lat="52.16757765" lon="4.487396876"/>
          <port xsi:type="esdl:InPort" id="S11-VRAAG-in" name="InPort" connectedTo="S11-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S11-VRAAG-p" multiplier="286000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-MS" name="S12 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16847423" lon="4.489763902"/>
          <port xsi:type="esdl:InPort" id="S12-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K12-uit"/>
          <port xsi:type="esdl:OutPort" id="S12-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-in K13-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S12" name="Stationskwartier S12" description="Liander: capaciteit 250, gemeten piek 118 kW; 219 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002809-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16847423" lon="4.489763902"/>
          <port xsi:type="esdl:InPort" id="S12-in" name="InPort" connectedTo="S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S12-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-LS" name="S12 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16847423" lon="4.489763902"/>
          <port xsi:type="esdl:InPort" id="S12-LS-in" name="InPort" connectedTo="S12-uit NIEUW-023-S12-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S12-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-VRAAG-in NIEUW-024-S12-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S12-VRAAG" name="Bestaande vraag S12 (219 woningen)" power="118000.0">
          <geometry xsi:type="esdl:Point" lat="52.16835423" lon="4.489763902"/>
          <port xsi:type="esdl:InPort" id="S12-VRAAG-in" name="InPort" connectedTo="S12-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S12-VRAAG-p" multiplier="118000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S13-MS" name="S13 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16687388" lon="4.49024386"/>
          <port xsi:type="esdl:InPort" id="S13-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K13-uit"/>
          <port xsi:type="esdl:OutPort" id="S13-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-in K14-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S13" name="Stationskwartier S13" description="Liander: capaciteit 200, gemeten piek 82 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002806-EL-T01" capacity="200000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16687388" lon="4.49024386"/>
          <port xsi:type="esdl:InPort" id="S13-in" name="InPort" connectedTo="S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S13-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S13-LS" name="S13 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16687388" lon="4.49024386"/>
          <port xsi:type="esdl:InPort" id="S13-LS-in" name="InPort" connectedTo="S13-uit NIEUW-025-S13-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S13-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-VRAAG-in NIEUW-026-S13-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S13-VRAAG" name="Bestaande vraag S13 (0 woningen)" power="82000.0">
          <geometry xsi:type="esdl:Point" lat="52.166753879999995" lon="4.49024386"/>
          <port xsi:type="esdl:InPort" id="S13-VRAAG-in" name="InPort" connectedTo="S13-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S13-VRAAG-p" multiplier="82000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S14-MS" name="S14 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.17074905" lon="4.488152504"/>
          <port xsi:type="esdl:InPort" id="S14-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K14-uit"/>
          <port xsi:type="esdl:OutPort" id="S14-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-in K15-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S14" name="Stationskwartier S14" description="Liander: capaciteit 630, gemeten piek 95 kW; 170 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9022887-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.17074905" lon="4.488152504"/>
          <port xsi:type="esdl:InPort" id="S14-in" name="InPort" connectedTo="S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S14-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S14-LS" name="S14 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.17074905" lon="4.488152504"/>
          <port xsi:type="esdl:InPort" id="S14-LS-in" name="InPort" connectedTo="S14-uit NIEUW-027-S14-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S14-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-VRAAG-in NIEUW-028-S14-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S14-VRAAG" name="Bestaande vraag S14 (170 woningen)" power="95000.0">
          <geometry xsi:type="esdl:Point" lat="52.170629049999995" lon="4.488152504"/>
          <port xsi:type="esdl:InPort" id="S14-VRAAG-in" name="InPort" connectedTo="S14-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S14-VRAAG-p" multiplier="95000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S15-MS" name="S15 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16879666" lon="4.486158493"/>
          <port xsi:type="esdl:InPort" id="S15-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K15-uit"/>
          <port xsi:type="esdl:OutPort" id="S15-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S15-in K16-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S15" name="Stationskwartier S15" description="Liander: capaciteit 400, gemeten piek 71 kW; 3 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002790-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16879666" lon="4.486158493"/>
          <port xsi:type="esdl:InPort" id="S15-in" name="InPort" connectedTo="S15-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S15-uit" name="OutPort" carrier="elektriciteit" connectedTo="S15-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S15-LS" name="S15 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16879666" lon="4.486158493"/>
          <port xsi:type="esdl:InPort" id="S15-LS-in" name="InPort" connectedTo="S15-uit NIEUW-029-S15-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S15-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S15-VRAAG-in NIEUW-030-S15-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S15-VRAAG" name="Bestaande vraag S15 (3 woningen)" power="71000.0">
          <geometry xsi:type="esdl:Point" lat="52.168676659999996" lon="4.486158493"/>
          <port xsi:type="esdl:InPort" id="S15-VRAAG-in" name="InPort" connectedTo="S15-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S15-VRAAG-p" multiplier="71000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S16-MS" name="S16 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16689551" lon="4.483518488"/>
          <port xsi:type="esdl:InPort" id="S16-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K16-uit"/>
          <port xsi:type="esdl:OutPort" id="S16-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S16-in K17-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S16" name="Stationskwartier S16" description="Liander: capaciteit 400, gemeten piek 88 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002780-EL-T02" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16689551" lon="4.483518488"/>
          <port xsi:type="esdl:InPort" id="S16-in" name="InPort" connectedTo="S16-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S16-uit" name="OutPort" carrier="elektriciteit" connectedTo="S16-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S16-LS" name="S16 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16689551" lon="4.483518488"/>
          <port xsi:type="esdl:InPort" id="S16-LS-in" name="InPort" connectedTo="S16-uit NIEUW-031-S16-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S16-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S16-VRAAG-in NIEUW-032-S16-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S16-VRAAG" name="Bestaande vraag S16 (0 woningen)" power="88000.0">
          <geometry xsi:type="esdl:Point" lat="52.16677551" lon="4.483518488"/>
          <port xsi:type="esdl:InPort" id="S16-VRAAG-in" name="InPort" connectedTo="S16-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S16-VRAAG-p" multiplier="88000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S17-MS" name="S17 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16689545" lon="4.483509719"/>
          <port xsi:type="esdl:InPort" id="S17-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K17-uit"/>
          <port xsi:type="esdl:OutPort" id="S17-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S17-in K18-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S17" name="Stationskwartier S17" description="Liander: capaciteit 400, gemeten piek 88 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002780-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16689545" lon="4.483509719"/>
          <port xsi:type="esdl:InPort" id="S17-in" name="InPort" connectedTo="S17-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S17-uit" name="OutPort" carrier="elektriciteit" connectedTo="S17-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S17-LS" name="S17 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16689545" lon="4.483509719"/>
          <port xsi:type="esdl:InPort" id="S17-LS-in" name="InPort" connectedTo="S17-uit NIEUW-033-S17-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S17-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S17-VRAAG-in NIEUW-034-S17-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S17-VRAAG" name="Bestaande vraag S17 (0 woningen)" power="88000.0">
          <geometry xsi:type="esdl:Point" lat="52.166775449999996" lon="4.483509719"/>
          <port xsi:type="esdl:InPort" id="S17-VRAAG-in" name="InPort" connectedTo="S17-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S17-VRAAG-p" multiplier="88000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S18-MS" name="S18 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16951386" lon="4.488658344"/>
          <port xsi:type="esdl:InPort" id="S18-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K18-uit"/>
          <port xsi:type="esdl:OutPort" id="S18-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S18-in K19-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S18" name="Stationskwartier S18" description="Liander: capaciteit 630, gemeten piek 228 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002810-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16951386" lon="4.488658344"/>
          <port xsi:type="esdl:InPort" id="S18-in" name="InPort" connectedTo="S18-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S18-uit" name="OutPort" carrier="elektriciteit" connectedTo="S18-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S18-LS" name="S18 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16951386" lon="4.488658344"/>
          <port xsi:type="esdl:InPort" id="S18-LS-in" name="InPort" connectedTo="S18-uit NIEUW-035-S18-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S18-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S18-VRAAG-in NIEUW-036-S18-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S18-VRAAG" name="Bestaande vraag S18 (0 woningen)" power="228000.0">
          <geometry xsi:type="esdl:Point" lat="52.16939386" lon="4.488658344"/>
          <port xsi:type="esdl:InPort" id="S18-VRAAG-in" name="InPort" connectedTo="S18-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S18-VRAAG-p" multiplier="228000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S19-MS" name="S19 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16951393" lon="4.488667113"/>
          <port xsi:type="esdl:InPort" id="S19-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K19-uit"/>
          <port xsi:type="esdl:OutPort" id="S19-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S19-in K20-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S19" name="Stationskwartier S19" description="Liander: capaciteit 630, gemeten piek 228 kW; 127 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002810-EL-T02" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16951393" lon="4.488667113"/>
          <port xsi:type="esdl:InPort" id="S19-in" name="InPort" connectedTo="S19-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S19-uit" name="OutPort" carrier="elektriciteit" connectedTo="S19-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S19-LS" name="S19 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16951393" lon="4.488667113"/>
          <port xsi:type="esdl:InPort" id="S19-LS-in" name="InPort" connectedTo="S19-uit NIEUW-037-S19-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S19-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S19-VRAAG-in NIEUW-038-S19-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S19-VRAAG" name="Bestaande vraag S19 (127 woningen)" power="228000.0">
          <geometry xsi:type="esdl:Point" lat="52.16939393" lon="4.488667113"/>
          <port xsi:type="esdl:InPort" id="S19-VRAAG-in" name="InPort" connectedTo="S19-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S19-VRAAG-p" multiplier="228000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S20-MS" name="S20 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.1681526" lon="4.487392875"/>
          <port xsi:type="esdl:InPort" id="S20-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K20-uit"/>
          <port xsi:type="esdl:OutPort" id="S20-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S20-in K21-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S20" name="Stationskwartier S20" description="Liander: capaciteit 630, gemeten piek 200 kW; 65 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002787-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.1681526" lon="4.487392875"/>
          <port xsi:type="esdl:InPort" id="S20-in" name="InPort" connectedTo="S20-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S20-uit" name="OutPort" carrier="elektriciteit" connectedTo="S20-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S20-LS" name="S20 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1681526" lon="4.487392875"/>
          <port xsi:type="esdl:InPort" id="S20-LS-in" name="InPort" connectedTo="S20-uit NIEUW-039-S20-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S20-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S20-VRAAG-in NIEUW-040-S20-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S20-VRAAG" name="Bestaande vraag S20 (65 woningen)" power="200000.0">
          <geometry xsi:type="esdl:Point" lat="52.1680326" lon="4.487392875"/>
          <port xsi:type="esdl:InPort" id="S20-VRAAG-in" name="InPort" connectedTo="S20-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S20-VRAAG-p" multiplier="200000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S21-MS" name="S21 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16723799" lon="4.485744303"/>
          <port xsi:type="esdl:InPort" id="S21-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K21-uit"/>
          <port xsi:type="esdl:OutPort" id="S21-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S21-in K22-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S21" name="Stationskwartier S21" description="Liander: capaciteit 400, gemeten piek 147 kW; 6 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002778-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16723799" lon="4.485744303"/>
          <port xsi:type="esdl:InPort" id="S21-in" name="InPort" connectedTo="S21-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S21-uit" name="OutPort" carrier="elektriciteit" connectedTo="S21-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S21-LS" name="S21 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16723799" lon="4.485744303"/>
          <port xsi:type="esdl:InPort" id="S21-LS-in" name="InPort" connectedTo="S21-uit NIEUW-041-S21-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S21-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S21-VRAAG-in NIEUW-042-S21-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S21-VRAAG" name="Bestaande vraag S21 (6 woningen)" power="147000.0">
          <geometry xsi:type="esdl:Point" lat="52.167117989999994" lon="4.485744303"/>
          <port xsi:type="esdl:InPort" id="S21-VRAAG-in" name="InPort" connectedTo="S21-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S21-VRAAG-p" multiplier="147000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S22-MS" name="S22 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16723806" lon="4.485753072"/>
          <port xsi:type="esdl:InPort" id="S22-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K22-uit"/>
          <port xsi:type="esdl:OutPort" id="S22-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S22-in K23-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S22" name="Stationskwartier S22" description="Liander: capaciteit 400, gemeten piek 147 kW; 35 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002778-EL-T02" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16723806" lon="4.485753072"/>
          <port xsi:type="esdl:InPort" id="S22-in" name="InPort" connectedTo="S22-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S22-uit" name="OutPort" carrier="elektriciteit" connectedTo="S22-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S22-LS" name="S22 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16723806" lon="4.485753072"/>
          <port xsi:type="esdl:InPort" id="S22-LS-in" name="InPort" connectedTo="S22-uit NIEUW-043-S22-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S22-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S22-VRAAG-in NIEUW-044-S22-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S22-VRAAG" name="Bestaande vraag S22 (35 woningen)" power="147000.0">
          <geometry xsi:type="esdl:Point" lat="52.16711806" lon="4.485753072"/>
          <port xsi:type="esdl:InPort" id="S22-VRAAG-in" name="InPort" connectedTo="S22-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S22-VRAAG-p" multiplier="147000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S23-MS" name="S23 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16737287" lon="4.486244737"/>
          <port xsi:type="esdl:InPort" id="S23-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K23-uit"/>
          <port xsi:type="esdl:OutPort" id="S23-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S23-in K24-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S23" name="Stationskwartier S23" description="Liander: capaciteit 400, gemeten piek 168 kW; 22 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002776-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16737287" lon="4.486244737"/>
          <port xsi:type="esdl:InPort" id="S23-in" name="InPort" connectedTo="S23-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S23-uit" name="OutPort" carrier="elektriciteit" connectedTo="S23-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S23-LS" name="S23 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16737287" lon="4.486244737"/>
          <port xsi:type="esdl:InPort" id="S23-LS-in" name="InPort" connectedTo="S23-uit NIEUW-045-S23-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S23-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S23-VRAAG-in NIEUW-046-S23-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S23-VRAAG" name="Bestaande vraag S23 (22 woningen)" power="168000.0">
          <geometry xsi:type="esdl:Point" lat="52.16725287" lon="4.486244737"/>
          <port xsi:type="esdl:InPort" id="S23-VRAAG-in" name="InPort" connectedTo="S23-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S23-VRAAG-p" multiplier="168000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S24-MS" name="S24 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.168937" lon="4.487643831"/>
          <port xsi:type="esdl:InPort" id="S24-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K24-uit"/>
          <port xsi:type="esdl:OutPort" id="S24-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S24-in K25-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S24" name="Stationskwartier S24" description="Liander: capaciteit 400, gemeten piek 115 kW; 9 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002788-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.168937" lon="4.487643831"/>
          <port xsi:type="esdl:InPort" id="S24-in" name="InPort" connectedTo="S24-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S24-uit" name="OutPort" carrier="elektriciteit" connectedTo="S24-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S24-LS" name="S24 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.168937" lon="4.487643831"/>
          <port xsi:type="esdl:InPort" id="S24-LS-in" name="InPort" connectedTo="S24-uit NIEUW-047-S24-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="S24-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S24-VRAAG-in NIEUW-048-S24-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S24-VRAAG" name="Bestaande vraag S24 (9 woningen)" power="115000.0">
          <geometry xsi:type="esdl:Point" lat="52.168817" lon="4.487643831"/>
          <port xsi:type="esdl:InPort" id="S24-VRAAG-in" name="InPort" connectedTo="S24-LS-uit" carrier="elektriciteit">
            <profile xsi:type="esdl:ProfileReference" id="S24-VRAAG-p" multiplier="115000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K01" name="Ringkabel 1" capacity="6928203.230275509" length="233.0">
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
          <port xsi:type="esdl:InPort" id="K01-in" name="InPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-uit"/>
          <port xsi:type="esdl:OutPort" id="K01-uit" name="OutPort" connectedTo="S01-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K02" name="Ringkabel 2" capacity="6928203.230275509" length="1297.0">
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
          <port xsi:type="esdl:InPort" id="K02-in" name="InPort" connectedTo="S01-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K02-uit" name="OutPort" connectedTo="S02-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K03" name="Ringkabel 3" capacity="6928203.230275509" length="1080.0">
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
          <port xsi:type="esdl:InPort" id="K03-in" name="InPort" connectedTo="S02-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K03-uit" name="OutPort" connectedTo="S03-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K04" name="Ringkabel 4" capacity="6928203.230275509" length="1088.0">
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
          <port xsi:type="esdl:InPort" id="K04-in" name="InPort" connectedTo="S03-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K04-uit" name="OutPort" connectedTo="S04-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K05" name="Ringkabel 5" capacity="6928203.230275509" length="77.0">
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
          <port xsi:type="esdl:InPort" id="K05-in" name="InPort" connectedTo="S04-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K05-uit" name="OutPort" connectedTo="S05-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K06" name="Ringkabel 6" capacity="6928203.230275509" length="257.0">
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
          <port xsi:type="esdl:InPort" id="K06-in" name="InPort" connectedTo="S05-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K06-uit" name="OutPort" connectedTo="S06-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K07" name="Ringkabel 7" capacity="6928203.230275509" length="673.0">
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
          <port xsi:type="esdl:InPort" id="K07-in" name="InPort" connectedTo="S06-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K07-uit" name="OutPort" connectedTo="S07-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K08" name="Ringkabel 8" capacity="6928203.230275509" length="371.0">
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
          <port xsi:type="esdl:InPort" id="K08-in" name="InPort" connectedTo="S07-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K08-uit" name="OutPort" connectedTo="S08-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K09" name="Ringkabel 9" capacity="6928203.230275509" length="275.0">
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
          <port xsi:type="esdl:InPort" id="K09-in" name="InPort" connectedTo="S08-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K09-uit" name="OutPort" connectedTo="S09-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K10" name="Ringkabel 10" capacity="6928203.230275509" length="304.0">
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
          <port xsi:type="esdl:InPort" id="K10-in" name="InPort" connectedTo="S09-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K10-uit" name="OutPort" connectedTo="S10-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K11" name="Ringkabel 11 (netopening)" capacity="6928203.230275509" length="640.0" state="DISABLED">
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
          <port xsi:type="esdl:InPort" id="K11-in" name="InPort" connectedTo="S10-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K11-uit" name="OutPort" connectedTo="S11-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K12" name="Ringkabel 12" capacity="6928203.230275509" length="395.0">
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
          <port xsi:type="esdl:InPort" id="K12-in" name="InPort" connectedTo="S11-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K12-uit" name="OutPort" connectedTo="S12-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K13" name="Ringkabel 13" capacity="6928203.230275509" length="320.0">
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
          <port xsi:type="esdl:InPort" id="K13-in" name="InPort" connectedTo="S12-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K13-uit" name="OutPort" connectedTo="S13-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K14" name="Ringkabel 14" capacity="6928203.230275509" length="554.0">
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
          <port xsi:type="esdl:InPort" id="K14-in" name="InPort" connectedTo="S13-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K14-uit" name="OutPort" connectedTo="S14-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K15" name="Ringkabel 15" capacity="6928203.230275509" length="325.0">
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
          <port xsi:type="esdl:InPort" id="K15-in" name="InPort" connectedTo="S14-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K15-uit" name="OutPort" connectedTo="S15-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K16" name="Ringkabel 16" capacity="6928203.230275509" length="953.0">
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
          <port xsi:type="esdl:InPort" id="K16-in" name="InPort" connectedTo="S15-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K16-uit" name="OutPort" connectedTo="S16-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K17" name="Ringkabel 17" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.166896" lon="4.483518"/>
            <point xsi:type="esdl:Point" lat="52.166906" lon="4.483489"/>
            <point xsi:type="esdl:Point" lat="52.166895" lon="4.48351"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K17-in" name="InPort" connectedTo="S16-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K17-uit" name="OutPort" connectedTo="S17-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K18" name="Ringkabel 18" capacity="6928203.230275509" length="1239.0">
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
          <port xsi:type="esdl:InPort" id="K18-in" name="InPort" connectedTo="S17-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K18-uit" name="OutPort" connectedTo="S18-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K19" name="Ringkabel 19" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.169514" lon="4.488658"/>
            <point xsi:type="esdl:Point" lat="52.169505" lon="4.488669"/>
            <point xsi:type="esdl:Point" lat="52.169514" lon="4.488667"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K19-in" name="InPort" connectedTo="S18-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K19-uit" name="OutPort" connectedTo="S19-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K20" name="Ringkabel 20" capacity="6928203.230275509" length="528.0">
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
          <port xsi:type="esdl:InPort" id="K20-in" name="InPort" connectedTo="S19-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K20-uit" name="OutPort" connectedTo="S20-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K21" name="Ringkabel 21" capacity="6928203.230275509" length="278.0">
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
          <port xsi:type="esdl:InPort" id="K21-in" name="InPort" connectedTo="S20-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K21-uit" name="OutPort" connectedTo="S21-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K22" name="Ringkabel 22" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.167238" lon="4.485744"/>
            <point xsi:type="esdl:Point" lat="52.167226" lon="4.48575"/>
            <point xsi:type="esdl:Point" lat="52.167238" lon="4.485753"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K22-in" name="InPort" connectedTo="S21-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K22-uit" name="OutPort" connectedTo="S22-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K23" name="Ringkabel 23" capacity="6928203.230275509" length="69.0">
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
          <port xsi:type="esdl:InPort" id="K23-in" name="InPort" connectedTo="S22-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K23-uit" name="OutPort" connectedTo="S23-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K24" name="Ringkabel 24" capacity="6928203.230275509" length="280.0">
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
          <port xsi:type="esdl:InPort" id="K24-in" name="InPort" connectedTo="S23-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K24-uit" name="OutPort" connectedTo="S24-MS-in" carrier="elektriciteit"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K25" name="Ringkabel 25" capacity="6928203.230275509" length="755.0">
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
          <port xsi:type="esdl:InPort" id="K25-in" name="InPort" connectedTo="S24-MS-uit" carrier="elektriciteit"/>
          <port xsi:type="esdl:OutPort" id="K25-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S01" id="NIEUW-001-S01">
          <geometry xsi:type="esdl:Point" lat="52.167331569999995" lon="4.491390635"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-001-S01-uit" carrier="elektriciteit" connectedTo="S01-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-001-S01-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S01" COP="2.5" id="NIEUW-002-S01">
          <geometry xsi:type="esdl:Point" lat="52.16745157" lon="4.491390635"/>
          <port xsi:type="esdl:InPort" id="NIEUW-002-S01-in" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-002-S01-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 191 kWp bij S02" power="191350.0" id="NIEUW-003-S02">
          <geometry xsi:type="esdl:Point" lat="52.164133570000004" lon="4.482476328000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-003-S02-uit" carrier="elektriciteit" connectedTo="S02-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-003-S02-uit-p" multiplier="191350.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="86 warmtepompen bij S02" power="53374.4165" COP="2.5" id="NIEUW-004-S02">
          <geometry xsi:type="esdl:Point" lat="52.16425357" lon="4.482476328000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-004-S02-in" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-004-S02-in-p" multiplier="86.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S03" id="NIEUW-005-S03">
          <geometry xsi:type="esdl:Point" lat="52.16538417" lon="4.482249771"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-005-S03-uit" carrier="elektriciteit" connectedTo="S03-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-005-S03-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S03" COP="2.5" id="NIEUW-006-S03">
          <geometry xsi:type="esdl:Point" lat="52.16550417" lon="4.482249771"/>
          <port xsi:type="esdl:InPort" id="NIEUW-006-S03-in" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-006-S03-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 73 kWp bij S04" power="73425.0" id="NIEUW-007-S04">
          <geometry xsi:type="esdl:Point" lat="52.16397847" lon="4.483658866000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-007-S04-uit" carrier="elektriciteit" connectedTo="S04-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-007-S04-uit-p" multiplier="73425.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="33 warmtepompen bij S04" power="20480.88075" COP="2.5" id="NIEUW-008-S04">
          <geometry xsi:type="esdl:Point" lat="52.164098470000006" lon="4.483658866000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-008-S04-in" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-008-S04-in-p" multiplier="33.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 251 kWp bij S05" power="251425.0" id="NIEUW-009-S05">
          <geometry xsi:type="esdl:Point" lat="52.164881279999996" lon="4.48492507"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-009-S05-uit" carrier="elektriciteit" connectedTo="S05-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-009-S05-uit-p" multiplier="251425.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="113 warmtepompen bij S05" power="70131.50074999999" COP="2.5" id="NIEUW-010-S05">
          <geometry xsi:type="esdl:Point" lat="52.16440128" lon="4.48492507"/>
          <port xsi:type="esdl:InPort" id="NIEUW-010-S05-in" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-010-S05-in-p" multiplier="113.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 202 kWp bij S06" power="202475.0" id="NIEUW-011-S06">
          <geometry xsi:type="esdl:Point" lat="52.16477644" lon="4.482905982"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-011-S06-uit" carrier="elektriciteit" connectedTo="S06-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-011-S06-uit-p" multiplier="202475.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="91 warmtepompen bij S06" power="56477.58025" COP="2.5" id="NIEUW-012-S06">
          <geometry xsi:type="esdl:Point" lat="52.16489644" lon="4.482905982"/>
          <port xsi:type="esdl:InPort" id="NIEUW-012-S06-in" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-012-S06-in-p" multiplier="91.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 107 kWp bij S07" power="106800.0" id="NIEUW-013-S07">
          <geometry xsi:type="esdl:Point" lat="52.16559387" lon="4.485732025000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-013-S07-uit" carrier="elektriciteit" connectedTo="S07-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-013-S07-uit-p" multiplier="106800.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="48 warmtepompen bij S07" power="29790.371999999996" COP="2.5" id="NIEUW-014-S07">
          <geometry xsi:type="esdl:Point" lat="52.16571387" lon="4.485732025000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-014-S07-in" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-014-S07-in-p" multiplier="48.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 541 kWp bij S08" power="540675.0000000001" id="NIEUW-015-S08">
          <geometry xsi:type="esdl:Point" lat="52.1657272" lon="4.484685868000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-015-S08-uit" carrier="elektriciteit" connectedTo="S08-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-015-S08-uit-p" multiplier="540675.0000000001" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="243 warmtepompen bij S08" power="150813.75824999998" COP="2.5" id="NIEUW-016-S08">
          <geometry xsi:type="esdl:Point" lat="52.165847199999995" lon="4.484685868000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-016-S08-in" carrier="elektriciteit" connectedTo="S08-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-016-S08-in-p" multiplier="243.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 265 kWp bij S09" power="264775.00000000006" id="NIEUW-017-S09">
          <geometry xsi:type="esdl:Point" lat="52.16546302" lon="4.487411493000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-017-S09-uit" carrier="elektriciteit" connectedTo="S09-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-017-S09-uit-p" multiplier="264775.00000000006" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="119 warmtepompen bij S09" power="73855.29724999999" COP="2.5" id="NIEUW-018-S09">
          <geometry xsi:type="esdl:Point" lat="52.16558302" lon="4.487411493000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-018-S09-in" carrier="elektriciteit" connectedTo="S09-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-018-S09-in-p" multiplier="119.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 53 kWp bij S10" power="53400.0" id="NIEUW-019-S10">
          <geometry xsi:type="esdl:Point" lat="52.16489307" lon="4.490839795"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-019-S10-uit" carrier="elektriciteit" connectedTo="S10-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-019-S10-uit-p" multiplier="53400.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="24 warmtepompen bij S10" power="14895.185999999998" COP="2.5" id="NIEUW-020-S10">
          <geometry xsi:type="esdl:Point" lat="52.16441307" lon="4.490839795"/>
          <port xsi:type="esdl:InPort" id="NIEUW-020-S10-in" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-020-S10-in-p" multiplier="24.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 425 kWp bij S11" power="424974.99999999994" id="NIEUW-021-S11">
          <geometry xsi:type="esdl:Point" lat="52.16757765" lon="4.4875968760000005"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-021-S11-uit" carrier="elektriciteit" connectedTo="S11-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-021-S11-uit-p" multiplier="424974.99999999994" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="191 warmtepompen bij S11" power="118540.85525" COP="2.5" id="NIEUW-022-S11">
          <geometry xsi:type="esdl:Point" lat="52.16769765" lon="4.4875968760000005"/>
          <port xsi:type="esdl:InPort" id="NIEUW-022-S11-in" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-022-S11-in-p" multiplier="191.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 487 kWp bij S12" power="487275.0" id="NIEUW-023-S12">
          <geometry xsi:type="esdl:Point" lat="52.168594230000004" lon="4.489963902"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-023-S12-uit" carrier="elektriciteit" connectedTo="S12-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-023-S12-uit-p" multiplier="487275.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="219 warmtepompen bij S12" power="135918.57224999997" COP="2.5" id="NIEUW-024-S12">
          <geometry xsi:type="esdl:Point" lat="52.16871423" lon="4.489963902"/>
          <port xsi:type="esdl:InPort" id="NIEUW-024-S12-in" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-024-S12-in-p" multiplier="218.99999999999997" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S13" id="NIEUW-025-S13">
          <geometry xsi:type="esdl:Point" lat="52.16663388" lon="4.49044386"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-025-S13-uit" carrier="elektriciteit" connectedTo="S13-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-025-S13-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S13" COP="2.5" id="NIEUW-026-S13">
          <geometry xsi:type="esdl:Point" lat="52.166753879999995" lon="4.49044386"/>
          <port xsi:type="esdl:InPort" id="NIEUW-026-S13-in" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-026-S13-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 378 kWp bij S14" power="378250.0" id="NIEUW-027-S14">
          <geometry xsi:type="esdl:Point" lat="52.17074905" lon="4.488352504000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-027-S14-uit" carrier="elektriciteit" connectedTo="S14-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-027-S14-uit-p" multiplier="378250.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="170 warmtepompen bij S14" power="105507.56749999999" COP="2.5" id="NIEUW-028-S14">
          <geometry xsi:type="esdl:Point" lat="52.17086905" lon="4.488352504000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-028-S14-in" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-028-S14-in-p" multiplier="170.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 7 kWp bij S15" power="6675.0" id="NIEUW-029-S15">
          <geometry xsi:type="esdl:Point" lat="52.169036659999996" lon="4.486358493"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-029-S15-uit" carrier="elektriciteit" connectedTo="S15-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-029-S15-uit-p" multiplier="6675.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="3 warmtepompen bij S15" power="1861.8982499999997" COP="2.5" id="NIEUW-030-S15">
          <geometry xsi:type="esdl:Point" lat="52.16855666" lon="4.486358493"/>
          <port xsi:type="esdl:InPort" id="NIEUW-030-S15-in" carrier="elektriciteit" connectedTo="S15-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-030-S15-in-p" multiplier="3.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S16" id="NIEUW-031-S16">
          <geometry xsi:type="esdl:Point" lat="52.16677551" lon="4.483718488"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-031-S16-uit" carrier="elektriciteit" connectedTo="S16-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-031-S16-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S16" COP="2.5" id="NIEUW-032-S16">
          <geometry xsi:type="esdl:Point" lat="52.16689551" lon="4.483718488"/>
          <port xsi:type="esdl:InPort" id="NIEUW-032-S16-in" carrier="elektriciteit" connectedTo="S16-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-032-S16-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S17" id="NIEUW-033-S17">
          <geometry xsi:type="esdl:Point" lat="52.16701545" lon="4.483709719"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-033-S17-uit" carrier="elektriciteit" connectedTo="S17-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-033-S17-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S17" COP="2.5" id="NIEUW-034-S17">
          <geometry xsi:type="esdl:Point" lat="52.167135449999996" lon="4.483709719"/>
          <port xsi:type="esdl:InPort" id="NIEUW-034-S17-in" carrier="elektriciteit" connectedTo="S17-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-034-S17-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 0 kWp bij S18" id="NIEUW-035-S18">
          <geometry xsi:type="esdl:Point" lat="52.169273860000004" lon="4.4888583440000005"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-035-S18-uit" carrier="elektriciteit" connectedTo="S18-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-035-S18-uit-p" multiplier="0.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="0 warmtepompen bij S18" COP="2.5" id="NIEUW-036-S18">
          <geometry xsi:type="esdl:Point" lat="52.16939386" lon="4.4888583440000005"/>
          <port xsi:type="esdl:InPort" id="NIEUW-036-S18-in" carrier="elektriciteit" connectedTo="S18-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-036-S18-in-p" multiplier="0.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 283 kWp bij S19" power="282575.0" id="NIEUW-037-S19">
          <geometry xsi:type="esdl:Point" lat="52.16951393" lon="4.488867113"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-037-S19-uit" carrier="elektriciteit" connectedTo="S19-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-037-S19-uit-p" multiplier="282575.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="127 warmtepompen bij S19" power="78820.35925" COP="2.5" id="NIEUW-038-S19">
          <geometry xsi:type="esdl:Point" lat="52.16963393" lon="4.488867113"/>
          <port xsi:type="esdl:InPort" id="NIEUW-038-S19-in" carrier="elektriciteit" connectedTo="S19-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-038-S19-in-p" multiplier="126.99999999999999" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 145 kWp bij S20" power="144625.0" id="NIEUW-039-S20">
          <geometry xsi:type="esdl:Point" lat="52.1683926" lon="4.487592875000001"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-039-S20-uit" carrier="elektriciteit" connectedTo="S20-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-039-S20-uit-p" multiplier="144625.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="65 warmtepompen bij S20" power="40341.128749999996" COP="2.5" id="NIEUW-040-S20">
          <geometry xsi:type="esdl:Point" lat="52.1679126" lon="4.487592875000001"/>
          <port xsi:type="esdl:InPort" id="NIEUW-040-S20-in" carrier="elektriciteit" connectedTo="S20-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-040-S20-in-p" multiplier="65.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 13 kWp bij S21" power="13350.0" id="NIEUW-041-S21">
          <geometry xsi:type="esdl:Point" lat="52.167117989999994" lon="4.485944303"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-041-S21-uit" carrier="elektriciteit" connectedTo="S21-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-041-S21-uit-p" multiplier="13350.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="6 warmtepompen bij S21" power="3723.7964999999995" COP="2.5" id="NIEUW-042-S21">
          <geometry xsi:type="esdl:Point" lat="52.16723799" lon="4.485944303"/>
          <port xsi:type="esdl:InPort" id="NIEUW-042-S21-in" carrier="elektriciteit" connectedTo="S21-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-042-S21-in-p" multiplier="6.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 78 kWp bij S22" power="77875.0" id="NIEUW-043-S22">
          <geometry xsi:type="esdl:Point" lat="52.167358060000005" lon="4.485953072"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-043-S22-uit" carrier="elektriciteit" connectedTo="S22-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-043-S22-uit-p" multiplier="77875.0" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="35 warmtepompen bij S22" power="21722.14625" COP="2.5" id="NIEUW-044-S22">
          <geometry xsi:type="esdl:Point" lat="52.16747806" lon="4.485953072"/>
          <port xsi:type="esdl:InPort" id="NIEUW-044-S22-in" carrier="elektriciteit" connectedTo="S22-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-044-S22-in-p" multiplier="35.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 49 kWp bij S23" power="48949.99999999999" id="NIEUW-045-S23">
          <geometry xsi:type="esdl:Point" lat="52.16713287" lon="4.486444737"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-045-S23-uit" carrier="elektriciteit" connectedTo="S23-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-045-S23-uit-p" multiplier="48949.99999999999" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="22 warmtepompen bij S23" power="13653.9205" COP="2.5" id="NIEUW-046-S23">
          <geometry xsi:type="esdl:Point" lat="52.16725287" lon="4.486444737"/>
          <port xsi:type="esdl:InPort" id="NIEUW-046-S23-in" carrier="elektriciteit" connectedTo="S23-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-046-S23-in-p" multiplier="22.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
        <asset xsi:type="esdl:PVInstallation" name="Zon 20 kWp bij S24" power="20025.000000000004" id="NIEUW-047-S24">
          <geometry xsi:type="esdl:Point" lat="52.168937" lon="4.487843831"/>
          <port xsi:type="esdl:OutPort" id="NIEUW-047-S24-uit" carrier="elektriciteit" connectedTo="S24-LS-in">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-047-S24-uit-p" multiplier="20025.000000000004" reference="vorm-zon"/>
          </port>
        </asset>
        <asset xsi:type="esdl:HeatPump" name="9 warmtepompen bij S24" power="5585.694750000001" COP="2.5" id="NIEUW-048-S24">
          <geometry xsi:type="esdl:Point" lat="52.169057" lon="4.487843831"/>
          <port xsi:type="esdl:InPort" id="NIEUW-048-S24-in" carrier="elektriciteit" connectedTo="S24-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="NIEUW-048-S24-in-p" multiplier="9.0" reference="vorm-warmtepomp"/>
          </port>
        </asset>
      </area>
      <asset xsi:type="esdl:Import" id="NET-HS" name="Net 50 kV" power="40000000.0">
        <geometry xsi:type="esdl:Point" lat="52.1679465" lon="4.4931732"/>
        <port xsi:type="esdl:OutPort" id="NET-HS-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-T1-in OS-T2-in"/>
      </asset>
      <asset xsi:type="esdl:Bus" id="OS-MS-RAIL" name="OS Leiden Noord 10 kV-rail" voltage="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1675465" lon="4.4931732"/>
        <port xsi:type="esdl:InPort" id="OS-MS-RAIL-in" name="InPort" connectedTo="K25-uit OS-T1-uit OS-T2-uit" carrier="elektriciteit"/>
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
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Stationskwartier, kwartier, 1 = jaarpiek" id="vorm-afname" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.412 0.4059 0.3947 0.3906 0.3723 0.3896 0.3998 0.3754 0.3632 0.3672 0.3713 0.3672 0.3642 0.3642 0.3937 0.3988 0.3978 0.3967 0.3978 0.409 0.4069 0.4273 0.4527 0.4669 0.473 0.4893 0.5137 0.5392 0.5646 0.5534 0.586 0.6317 0.6409 0.6877 0.7009 0.7457 0.7111 0.7274 0.7294 0.7152 0.6958 0.7182 0.7284 0.7447 0.7263 0.7528 0.7589 0.7579 0.7467 0.7182 0.7284 0.7477 0.7182 0.7141 0.7121 0.6521 0.6612 0.6592 0.6867 0.6775 0.6602 0.6643 0.6551 0.6256 0.6226 0.6226 0.6338 0.6236 0.6287 0.645 0.647 0.6175 0.59 0.5809 0.586 0.5768 0.5646 0.5738 0.5768 0.5605 0.5219 0.5432 0.5483 0.5412 0.5137 0.5127 0.4964 0.4954 0.4863 0.4863 0.4903 0.4517 0.4242 0.4181 0.4222 0.414 0.4242 0.4151 0.4151 0.3917 0.3795 0.3703 0.3723 0.3805 0.3764 0.3622 0.3744 0.3561 0.352 0.3581 0.3601 0.3469 0.3591 0.3591 0.3591 0.3947 0.409 0.3978 0.4181 0.4273 0.4578 0.4761 0.5036 0.5646 0.5982 0.6053 0.6389 0.6592 0.6714 0.706 0.7172 0.6948 0.705 0.7467 0.7233 0.7172 0.7121 0.706 0.6968 0.7162 0.7009 0.7223 0.6816 0.6745 0.6531 0.6562 0.6582 0.6429 0.6663 0.6643 0.6592 0.6541 0.6419 0.6358 0.6267 0.6399 0.6144 0.5992 0.6165 0.6012 0.6033 0.6073 0.6063 0.59 0.6053 0.6012 0.588 0.5799 0.5788 0.5687 0.5453 0.5636 0.5717 0.5585 0.5381 0.5158 0.5137 0.5086 0.5107 0.5025 0.4903 0.471 0.473 0.4639 0.4619 0.4568 0.4537 0.4496 0.4252 0.4222 0.4435 0.4273 0.4018 0.3988 0.3815 0.4008 0.3886 0.3795 0.3886 0.3815 0.3622 0.3591 0.3672 0.3683 0.3703 0.353 0.351 0.3672 0.3723 0.3571 0.3723 0.3845 0.4028 0.4212 0.4303 0.4435 0.4466 0.4761 0.5076 0.5453 0.5849 0.6144 0.5951 0.587 0.5951 0.6277 0.6429 0.6653 0.6775 0.6775 0.6623 0.6663 0.6602 0.6307 0.6409 0.6348 0.6256 0.6205 0.6338 0.6378 0.6205 0.6094 0.6033 0.6287 0.6439 0.6043 0.6104 0.6134 0.586 0.5829 0.5921 0.587 0.589 0.5738 0.5758 0.5778 0.591 0.5707 0.591 0.6063 0.5788 0.5839 0.6033 0.6114 0.5575 0.5544 0.5219 0.5198 0.5178 0.53 0.5524 0.5402 0.531 0.5066 0.4822 0.5005 0.4883 0.4751 0.4649 0.4344 0.4303 0.4273 0.4212 0.409 0.3927 0.4079 0.4374 0.4313 0.4222 0.4222 0.4059 0.3795 0.354 0.3662 0.3906 0.3672 0.3693 0.3784 0.3571 0.3408 0.3601 0.353 0.3591 0.3642 0.3398 0.3428 0.3713 0.3703 0.3723 0.3988 0.4018 0.3947 0.4069 0.4425 0.4791 0.531 0.5666 0.5961 0.6185 0.6612 0.703 0.6918 0.7009 0.7131 0.7416 0.7172 0.7121 0.7111 0.6989 0.7182 0.7152 0.6867 0.6694 0.6633 0.6541 0.6612 0.6592 0.6429 0.648 0.6348 0.6439 0.6205 0.6236 0.6297 0.6144 0.6124 0.6236 0.6165 0.6368 0.6175 0.6236 0.6083 0.6195 0.5829 0.6073 0.6165 0.6083 0.6216 0.6043 0.5677 0.5666 0.5687 0.5432 0.5534 0.5504 0.5443 0.5198 0.5402 0.5036 0.5219 0.5453 0.5209 0.5015 0.4964 0.5097 0.4934 0.468 0.4496 0.4364 0.4466 0.4557 0.4456 0.4334 0.409 0.412 0.3957 0.409 0.4242 0.3988 0.3917 0.3866 0.3906 0.4039 0.3917 0.3754 0.3703 0.3713 0.3774 0.3998 0.3906 0.3611 0.3632 0.3815 0.3978 0.4018 0.412 0.4201 0.4212 0.4303 0.4527 0.4964 0.5137 0.528 0.5483 0.5748 0.5514 0.5921 0.6175 0.648 0.6328 0.6704 0.6704 0.645 0.6389 0.6521 0.7416 0.7467 0.6673 0.6562 0.6633 0.6775 0.6816 0.6165 0.6317 0.6022 0.6165 0.6022 0.6124 0.6216 0.6033 0.6012 0.588 0.6063 0.6256 0.5931 0.6012 0.5799 0.5605 0.5748 0.5778 0.5758 0.5809 0.5605 0.6083 0.6053 0.6226 0.59 0.5565 0.5554 0.5392 0.5392 0.528 0.5524 0.5493 0.5107 0.5076 0.4954 0.5015 0.4802 0.473 0.4822 0.5036 0.5015 0.4802 0.4527 0.4547 0.4639 0.4527 0.4395 0.4283 0.4262 0.4354 0.4364 0.4201 0.4242 0.4181 0.3754 0.3886 0.4212 0.4171 0.4059 0.4323 0.3703 0.3469 0.3683 0.3815 0.4059 0.4008 0.4201 0.3795 0.3408 0.3815 0.3906 0.3957 0.4191 0.4283 0.4242 0.3723 0.41 0.413 0.4344 0.471 0.4873 0.4863 0.4323 0.4201 0.4405 0.4588 0.4791 0.473 0.473 0.4293 0.4273 0.4425 0.4313 0.4425 0.4374 0.4385 0.4385 0.4415 0.4334 0.4212 0.4252 0.4425 0.4364 0.4354 0.4242 0.4293 0.4303 0.4191 0.4323 0.4466 0.4557 0.4293 0.412 0.4151 0.4283 0.4079 0.413 0.409 0.4354 0.4639 0.4435 0.4435 0.4527 0.4608 0.4568 0.4568 0.4598 0.4456 0.4425 0.4486 0.4517 0.4425 0.4557 0.4649 0.4446 0.4476 0.469 0.4649 0.4791 0.4303 0.4232 0.414 0.3917 0.4049 0.412 0.4212 0.4018 0.3754 0.3642 0.3622 0.354 0.3672 0.3672 0.3622 0.3784 0.3978 0.3825 0.3652 0.3723 0.3795 0.355 0.3428 0.351 0.3693 0.3876 0.3927 0.3784 0.3856 0.3662 0.3398 0.352 0.3774 0.4008 0.4161 0.4161 0.4201 0.3856 0.3683 0.3978 0.4151 0.4232 0.4374 0.4385 0.4415 0.4578 0.4517 0.4547 0.4557 0.4446 0.4334 0.4435 0.4385 0.4262 0.4252 0.4252 0.4334 0.4191 0.411 0.4151 0.4151 0.4222 0.4334 0.4252 0.4242 0.414 0.4171 0.4262 0.4181 0.414 0.4435 0.4344 0.4191 0.4191 0.4344 0.4385 0.4578 0.4527 0.4507 0.4598 0.4741 0.4334 0.4466 0.4425 0.4446 0.4385 0.4232 0.4273 0.4323 0.4364 0.4252 0.4435 0.4405 0.4395 0.4201 0.41 0.4151 0.412 0.4293 0.4629 0.4547">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid" id="vorm-zon" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.0051 0.0146 0.0241 0.0336 0.0431 0.0623 0.0814 0.1005 0.1197 0.1402 0.1607 0.1812 0.2018 0.2364 0.2711 0.3058 0.3405 0.3391 0.3377 0.3363 0.3349 0.361 0.387 0.4131 0.4392 0.4194 0.3996 0.3799 0.3601 0.3834 0.4068 0.4301 0.4534 0.4343 0.4152 0.3961 0.3771 0.3761 0.3751 0.3742 0.3732 0.3605 0.3478 0.3351 0.3224 0.299 0.2756 0.2522 0.2288 0.1919 0.1551 0.1182 0.0813 0.0666 0.0518 0.037 0.0222 0.0167 0.0111 0.0056 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0025 0.0111 0.0197 0.0284 0.037 0.0768 0.1166 0.1564 0.1962 0.241 0.2858 0.3306 0.3755 0.4164 0.4572 0.4981 0.539 0.5723 0.6056 0.6389 0.6722 0.6936 0.7149 0.7363 0.7577 0.7653 0.7729 0.7805 0.7881 0.7844 0.7807 0.7771 0.7734 0.7582 0.743 0.7278 0.7126 0.6843 0.656 0.6277 0.5994 0.5621 0.5248 0.4875 0.4502 0.4058 0.3613 0.3169 0.2724 0.2279 0.1833 0.1388 0.0942 0.0737 0.0532 0.0327 0.0123 0.0092 0.0061 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0056 0.0075 0.0171 0.0267 0.0362 0.0458 0.0864 0.1269 0.1675 0.2081 0.2539 0.2998 0.3457 0.3916 0.4323 0.4731 0.5139 0.5547 0.5855 0.6163 0.6471 0.6779 0.6987 0.7195 0.7403 0.7611 0.7682 0.7752 0.7823 0.7894 0.783 0.7767 0.7704 0.7641 0.7492 0.7342 0.7193 0.7044 0.6772 0.65 0.6228 0.5956 0.558 0.5205 0.4829 0.4453 0.4022 0.359 0.3158 0.2727 0.2285 0.1843 0.1401 0.0958 0.075 0.0542 0.0333 0.0125 0.0094 0.0063 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0128 0.0207 0.0285 0.0363 0.0742 0.112 0.1498 0.1876 0.2415 0.2955 0.3494 0.4034 0.4429 0.4824 0.5219 0.5614 0.5925 0.6236 0.6547 0.6858 0.7055 0.7251 0.7448 0.7645 0.7745 0.7846 0.7947 0.8047 0.8002 0.7957 0.7912 0.7867 0.7695 0.7522 0.735 0.7178 0.6919 0.6661 0.6403 0.6144 0.5769 0.5393 0.5017 0.4641 0.4197 0.3752 0.3308 0.2864 0.2405 0.1946 0.1487 0.1028 0.081 0.0592 0.0373 0.0155 0.0116 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0057 0.0076 0.0163 0.025 0.0336 0.0423 0.0705 0.0987 0.1269 0.1551 0.1944 0.2337 0.2729 0.3122 0.374 0.4358 0.4976 0.5595 0.5877 0.6159 0.6441 0.6723 0.6937 0.7151 0.7365 0.7579 0.7704 0.783 0.7955 0.808 0.8014 0.7948 0.7881 0.7815 0.7676 0.7536 0.7396 0.7256 0.7 0.6743 0.6486 0.6229 0.5835 0.5441 0.5047 0.4654 0.4205 0.3756 0.3307 0.2858 0.2404 0.195 0.1496 0.1042 0.082 0.0599 0.0377 0.0155 0.0117 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0101 0.0152 0.0203 0.0254 0.0505 0.0756 0.1007 0.1257 0.1964 0.267 0.3377 0.4083 0.4471 0.486 0.5248 0.5637 0.5966 0.6295 0.6624 0.6954 0.7159 0.7364 0.7569 0.7774 0.7853 0.7931 0.801 0.8089 0.8052 0.8015 0.7978 0.7941 0.7784 0.7627 0.747 0.7313 0.704 0.6767 0.6494 0.6222 0.5834 0.5446 0.5058 0.467 0.4198 0.3726 0.3253 0.2781 0.2326 0.1871 0.1417 0.0962 0.0753 0.0543 0.0334 0.0125 0.0094 0.0062 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.005 0.0075 0.01 0.0168 0.0236 0.0304 0.0372 0.0663 0.0954 0.1245 0.1536 0.206 0.2585 0.3109 0.3634 0.3958 0.4282 0.4606 0.4931 0.5274 0.5617 0.596 0.6304 0.658 0.6857 0.7134 0.7411 0.7499 0.7587 0.7675 0.7763 0.7726 0.769 0.7654 0.7617 0.7413 0.7208 0.7003 0.6798 0.6473 0.6147 0.5822 0.5496 0.5227 0.4958 0.4689 0.442 0.3986 0.3551 0.3117 0.2683 0.2212 0.174 0.1268 0.0796 0.064 0.0484 0.0328 0.0172 0.0129 0.0086 0.0043 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Stationskwartier x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 1912 woningen" id="vorm-warmtepomp" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="47.9956 47.9956 47.9956 47.9956 43.0305 43.0305 43.0305 43.0305 44.6856 44.6856 44.6856 44.6856 52.9607 52.9607 52.9607 52.9607 66.2008 66.2008 66.2008 66.2008 97.6462 97.6462 97.6462 97.6462 168.8121 168.8121 168.8121 168.8121 223.4278 223.4278 223.4278 223.4278 188.6724 188.6724 188.6724 188.6724 152.2619 152.2619 152.2619 152.2619 134.0567 134.0567 134.0567 134.0567 129.0916 129.0916 129.0916 129.0916 119.1615 119.1615 119.1615 119.1615 104.2663 104.2663 104.2663 104.2663 104.2663 104.2663 104.2663 104.2663 100.9563 100.9563 100.9563 100.9563 95.9912 95.9912 95.9912 95.9912 122.4715 122.4715 122.4715 122.4715 127.4366 127.4366 127.4366 127.4366 127.4366 127.4366 127.4366 127.4366 140.6768 140.6768 140.6768 140.6768 130.7467 130.7467 130.7467 130.7467 105.9213 105.9213 105.9213 105.9213 72.8209 72.8209 72.8209 72.8209 57.9257 57.9257 57.9257 57.9257 56.2707 56.2707 56.2707 56.2707 57.9257 57.9257 57.9257 57.9257 62.8908 62.8908 62.8908 62.8908 79.441 79.441 79.441 79.441 117.5065 117.5065 117.5065 117.5065 196.9475 196.9475 196.9475 196.9475 248.2531 248.2531 248.2531 248.2531 200.2575 200.2575 200.2575 200.2575 150.6069 150.6069 150.6069 150.6069 120.8165 120.8165 120.8165 120.8165 109.2314 109.2314 109.2314 109.2314 97.6462 97.6462 97.6462 97.6462 84.4061 84.4061 84.4061 84.4061 72.8209 72.8209 72.8209 72.8209 67.8559 67.8559 67.8559 67.8559 72.8209 72.8209 72.8209 72.8209 89.3711 89.3711 89.3711 89.3711 102.6113 102.6113 102.6113 102.6113 104.2663 104.2663 104.2663 104.2663 109.2314 109.2314 109.2314 109.2314 110.8864 110.8864 110.8864 110.8864 91.0262 91.0262 91.0262 91.0262 62.8908 62.8908 62.8908 62.8908 49.6506 49.6506 49.6506 49.6506 47.9956 47.9956 47.9956 47.9956 51.3056 51.3056 51.3056 51.3056 59.5808 59.5808 59.5808 59.5808 74.4759 74.4759 74.4759 74.4759 107.5764 107.5764 107.5764 107.5764 183.7073 183.7073 183.7073 183.7073 226.7379 226.7379 226.7379 226.7379 182.0523 182.0523 182.0523 182.0523 134.0567 134.0567 134.0567 134.0567 105.9213 105.9213 105.9213 105.9213 86.0611 86.0611 86.0611 86.0611 74.4759 74.4759 74.4759 74.4759 62.8908 62.8908 62.8908 62.8908 56.2707 56.2707 56.2707 56.2707 51.3056 51.3056 51.3056 51.3056 57.9257 57.9257 57.9257 57.9257 76.131 76.131 76.131 76.131 87.7161 87.7161 87.7161 87.7161 89.3711 89.3711 89.3711 89.3711 91.0262 91.0262 91.0262 91.0262 91.0262 91.0262 91.0262 91.0262 77.786 77.786 77.786 77.786 52.9607 52.9607 52.9607 52.9607 39.7205 39.7205 39.7205 39.7205 38.0655 38.0655 38.0655 38.0655 39.7205 39.7205 39.7205 39.7205 44.6856 44.6856 44.6856 44.6856 56.2707 56.2707 56.2707 56.2707 82.751 82.751 82.751 82.751 145.6418 145.6418 145.6418 145.6418 195.2925 195.2925 195.2925 195.2925 170.4672 170.4672 170.4672 170.4672 129.0916 129.0916 129.0916 129.0916 105.9213 105.9213 105.9213 105.9213 89.3711 89.3711 89.3711 89.3711 79.441 79.441 79.441 79.441 67.8559 67.8559 67.8559 67.8559 61.2358 61.2358 61.2358 61.2358 59.5808 59.5808 59.5808 59.5808 67.8559 67.8559 67.8559 67.8559 84.4061 84.4061 84.4061 84.4061 94.3362 94.3362 94.3362 94.3362 95.9912 95.9912 95.9912 95.9912 100.9563 100.9563 100.9563 100.9563 102.6113 102.6113 102.6113 102.6113 86.0611 86.0611 86.0611 86.0611 61.2358 61.2358 61.2358 61.2358 47.9956 47.9956 47.9956 47.9956 46.3406 46.3406 46.3406 46.3406 49.6506 49.6506 49.6506 49.6506 57.9257 57.9257 57.9257 57.9257 71.1659 71.1659 71.1659 71.1659 102.6113 102.6113 102.6113 102.6113 167.1571 167.1571 167.1571 167.1571 210.1877 210.1877 210.1877 210.1877 190.3274 190.3274 190.3274 190.3274 155.572 155.572 155.572 155.572 117.5065 117.5065 117.5065 117.5065 97.6462 97.6462 97.6462 97.6462 87.7161 87.7161 87.7161 87.7161 79.441 79.441 79.441 79.441 71.1659 71.1659 71.1659 71.1659 69.5109 69.5109 69.5109 69.5109 74.4759 74.4759 74.4759 74.4759 87.7161 87.7161 87.7161 87.7161 99.3013 99.3013 99.3013 99.3013 104.2663 104.2663 104.2663 104.2663 109.2314 109.2314 109.2314 109.2314 110.8864 110.8864 110.8864 110.8864 94.3362 94.3362 94.3362 94.3362 72.8209 72.8209 72.8209 72.8209 61.2358 61.2358 61.2358 61.2358 59.5808 59.5808 59.5808 59.5808 62.8908 62.8908 62.8908 62.8908 66.2008 66.2008 66.2008 66.2008 71.1659 71.1659 71.1659 71.1659 87.7161 87.7161 87.7161 87.7161 125.7816 125.7816 125.7816 125.7816 177.0872 177.0872 177.0872 177.0872 198.6025 198.6025 198.6025 198.6025 172.1222 172.1222 172.1222 172.1222 130.7467 130.7467 130.7467 130.7467 110.8864 110.8864 110.8864 110.8864 92.6812 92.6812 92.6812 92.6812 81.096 81.096 81.096 81.096 71.1659 71.1659 71.1659 71.1659 64.5458 64.5458 64.5458 64.5458 64.5458 64.5458 64.5458 64.5458 74.4759 74.4759 74.4759 74.4759 82.751 82.751 82.751 82.751 89.3711 89.3711 89.3711 89.3711 94.3362 94.3362 94.3362 94.3362 92.6812 92.6812 92.6812 92.6812 77.786 77.786 77.786 77.786 61.2358 61.2358 61.2358 61.2358 49.6506 49.6506 49.6506 49.6506 46.3406 46.3406 46.3406 46.3406 49.6506 49.6506 49.6506 49.6506 52.9607 52.9607 52.9607 52.9607 59.5808 59.5808 59.5808 59.5808 74.4759 74.4759 74.4759 74.4759 102.6113 102.6113 102.6113 102.6113 139.0218 139.0218 139.0218 139.0218 148.9519 148.9519 148.9519 148.9519 137.3667 137.3667 137.3667 137.3667 120.8165 120.8165 120.8165 120.8165 107.5764 107.5764 107.5764 107.5764 92.6812 92.6812 92.6812 92.6812 76.131 76.131 76.131 76.131 66.2008 66.2008 66.2008 66.2008 59.5808 59.5808 59.5808 59.5808 62.8908 62.8908 62.8908 62.8908 76.131 76.131 76.131 76.131 81.096 81.096 81.096 81.096 84.4061 84.4061 84.4061 84.4061 86.0611 86.0611 86.0611 86.0611 86.0611 86.0611 86.0611 86.0611 74.4759 74.4759 74.4759 74.4759 57.9257 57.9257 57.9257 57.9257">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-warmtepomp-qau"/>
      </profile>
    </profiles>
  </energySystemInformation>
</esdl:EnergySystem>

<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="Stationskwartier Leiden (net, winterweek 5-11 januari 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (straling KNMI, zelfde jaar). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="36dd7a3f-c2e4-4b2d-8166-531242c9a1e5">
  <instance xsi:type="esdl:Instance" id="8461f77a-d026-4428-b7f9-c9dbf33f7ebe" name="Instance">
    <area xsi:type="esdl:Area" id="c670fd6f-e865-4e72-965f-2a9df10a4ea5" name="Leiden">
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
        <asset xsi:type="esdl:HeatPump" name="86 warmtepompen bij S02" power="168307.3535" COP="2.5" id="NIEUW-004-S02">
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
        <asset xsi:type="esdl:HeatPump" name="33 warmtepompen bij S04" power="64583.054249999994" COP="2.5" id="NIEUW-008-S04">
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
        <asset xsi:type="esdl:HeatPump" name="113 warmtepompen bij S05" power="221148.03424999997" COP="2.5" id="NIEUW-010-S05">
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
        <asset xsi:type="esdl:HeatPump" name="91 warmtepompen bij S06" power="178092.66475" COP="2.5" id="NIEUW-012-S06">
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
        <asset xsi:type="esdl:HeatPump" name="48 warmtepompen bij S07" power="93938.98799999998" COP="2.5" id="NIEUW-014-S07">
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
        <asset xsi:type="esdl:HeatPump" name="243 warmtepompen bij S08" power="475566.12674999994" COP="2.5" id="NIEUW-016-S08">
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
        <asset xsi:type="esdl:HeatPump" name="119 warmtepompen bij S09" power="232890.40774999998" COP="2.5" id="NIEUW-018-S09">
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
        <asset xsi:type="esdl:HeatPump" name="24 warmtepompen bij S10" power="46969.49399999999" COP="2.5" id="NIEUW-020-S10">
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
        <asset xsi:type="esdl:HeatPump" name="191 warmtepompen bij S11" power="373798.88975" COP="2.5" id="NIEUW-022-S11">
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
        <asset xsi:type="esdl:HeatPump" name="219 warmtepompen bij S12" power="428596.63274999993" COP="2.5" id="NIEUW-024-S12">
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
        <asset xsi:type="esdl:HeatPump" name="170 warmtepompen bij S14" power="332700.58249999996" COP="2.5" id="NIEUW-028-S14">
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
        <asset xsi:type="esdl:HeatPump" name="3 warmtepompen bij S15" power="5871.186749999999" COP="2.5" id="NIEUW-030-S15">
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
        <asset xsi:type="esdl:HeatPump" name="127 warmtepompen bij S19" power="248546.90574999998" COP="2.5" id="NIEUW-038-S19">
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
        <asset xsi:type="esdl:HeatPump" name="65 warmtepompen bij S20" power="127209.04624999998" COP="2.5" id="NIEUW-040-S20">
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
        <asset xsi:type="esdl:HeatPump" name="6 warmtepompen bij S21" power="11742.373499999998" COP="2.5" id="NIEUW-042-S21">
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
        <asset xsi:type="esdl:HeatPump" name="35 warmtepompen bij S22" power="68497.17874999999" COP="2.5" id="NIEUW-044-S22">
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
        <asset xsi:type="esdl:HeatPump" name="22 warmtepompen bij S23" power="43055.3695" COP="2.5" id="NIEUW-046-S23">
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
        <asset xsi:type="esdl:HeatPump" name="9 warmtepompen bij S24" power="17613.56025" COP="2.5" id="NIEUW-048-S24">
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
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Stationskwartier, kwartier, 1 = jaarpiek" id="vorm-afname" startDateTime="2026-01-05T00:00:00.000000" timestep="900" values="0.5086 0.4995 0.472 0.4873 0.4608 0.4954 0.5534 0.5209 0.5198 0.5127 0.4456 0.4283 0.4873 0.5626 0.5036 0.5015 0.5117 0.4934 0.4639 0.4842 0.6165 0.649 0.6409 0.6429 0.6704 0.6297 0.6348 0.6694 0.7091 0.7609 0.8067 0.8149 0.8281 0.8484 0.9013 0.8973 0.9135 0.9359 0.9736 0.9644 0.9705 0.9522 0.9573 0.9583 0.9827 0.9715 0.9695 0.9644 0.8993 0.883 0.9084 0.8678 0.882 0.9034 0.881 0.8627 0.8728 0.8637 0.88 0.8403 0.823 0.8494 0.8505 0.8393 0.823 0.8352 0.8413 0.8403 0.8678 0.883 0.9369 0.9196 0.88 0.8301 0.8566 0.825 0.7894 0.8311 0.825 0.7925 0.7711 0.7365 0.7345 0.7121 0.6938 0.7091 0.6968 0.6887 0.6501 0.6267 0.6236 0.6205 0.646 0.6389 0.6267 0.6246 0.6185 0.5992 0.588 0.5778 0.5697 0.5758 0.5738 0.586 0.5575 0.5575 0.5758 0.5788 0.5524 0.5351 0.53 0.5351 0.5799 0.5839 0.5961 0.5849 0.586 0.6094 0.6205 0.6277 0.6785 0.6857 0.6887 0.6928 0.7609 0.7864 0.762 0.8149 0.8566 0.881 0.8962 0.9227 0.9491 0.9349 0.9359 0.9298 0.9715 0.9471 0.8932 0.8962 0.9115 0.8993 0.9084 0.9064 0.8586 0.8352 0.8464 0.8423 0.8372 0.8555 0.8342 0.7996 0.8138 0.8342 0.8199 0.7935 0.7935 0.8077 0.8149 0.8067 0.7986 0.8016 0.8047 0.8118 0.822 0.8566 0.8871 0.883 0.8383 0.8352 0.8393 0.8596 0.8372 0.8159 0.8108 0.7833 0.762 0.7548 0.763 0.7579 0.7538 0.7192 0.704 0.7202 0.7274 0.7274 0.703 0.6958 0.6694 0.6358 0.6338 0.6358 0.6205 0.6155 0.5951 0.5849 0.6256 0.5941 0.5819 0.5839 0.5809 0.5677 0.5504 0.5514 0.5524 0.5524 0.5595 0.5829 0.5687 0.5534 0.5575 0.5504 0.5697 0.589 0.5982 0.6144 0.6328 0.6429 0.6623 0.6572 0.7365 0.7579 0.7386 0.765 0.7996 0.8281 0.8464 0.8342 0.8383 0.8708 0.884 0.8769 0.8881 0.8749 0.8678 0.8901 0.9339 0.9013 0.9095 0.9227 0.9329 0.8789 0.9105 0.8993 0.8698 0.8688 0.88 0.8678 0.8728 0.8698 0.8555 0.8494 0.8535 0.8718 0.8657 0.8505 0.8606 0.8576 0.8596 0.8464 0.8891 0.939 0.9023 0.9003 0.8779 0.8647 0.8515 0.824 0.7945 0.7965 0.7731 0.7721 0.7742 0.7457 0.6999 0.6745 0.6378 0.6755 0.6968 0.6806 0.6724 0.6673 0.6562 0.649 0.5941 0.5992 0.6002 0.586 0.5371 0.5229 0.5351 0.529 0.5015 0.5127 0.5402 0.5422 0.5168 0.4944 0.4944 0.4975 0.5127 0.5239 0.5168 0.4914 0.5005 0.5381 0.5086 0.4944 0.5188 0.5443 0.5534 0.5392 0.5504 0.5778 0.6144 0.6551 0.6958 0.7162 0.7467 0.7742 0.7945 0.8047 0.8505 0.8759 0.8718 0.8647 0.8647 0.8749 0.9176 0.9237 0.8759 0.8891 0.9023 0.9044 0.88 0.8698 0.8678 0.8769 0.9013 0.8911 0.8515 0.8342 0.8403 0.8179 0.8037 0.8342 0.8494 0.8433 0.8138 0.8087 0.8321 0.8423 0.8891 0.8515 0.8535 0.8789 0.9013 0.9176 0.9186 0.9156 0.9044 0.8789 0.8627 0.8372 0.8271 0.8047 0.7935 0.7782 0.7691 0.7416 0.7426 0.7579 0.7325 0.6999 0.7091 0.6775 0.6734 0.646 0.6317 0.6104 0.6104 0.6236 0.6307 0.6236 0.6175 0.6033 0.5788 0.5554 0.5727 0.5524 0.5615 0.5412 0.5331 0.5483 0.5351 0.5148 0.5249 0.5615 0.5392 0.527 0.527 0.5229 0.5229 0.5453 0.5656 0.5656 0.5677 0.5636 0.5839 0.5849 0.6277 0.6551 0.6989 0.6907 0.6887 0.7304 0.7915 0.7792 0.7986 0.8301 0.8393 0.8362 0.8138 0.8352 0.8321 0.8321 0.8606 0.8484 0.8647 0.8566 0.823 0.825 0.8454 0.8535 0.8362 0.8098 0.821 0.8474 0.8464 0.8098 0.8118 0.8464 0.8555 0.8423 0.8535 0.8484 0.8749 0.8647 0.8545 0.8464 0.8525 0.8708 0.8789 0.8962 0.9105 0.9125 0.88 0.8372 0.8505 0.821 0.8291 0.8321 0.823 0.8281 0.7864 0.7854 0.7589 0.7375 0.7263 0.7019 0.7304 0.7416 0.7345 0.7284 0.7304 0.7101 0.705 0.6887 0.6511 0.6562 0.6511 0.6572 0.6226 0.6216 0.5799 0.5809 0.6104 0.6043 0.6002 0.5829 0.5809 0.5727 0.5758 0.5768 0.591 0.59 0.6104 0.5829 0.5717 0.5951 0.6002 0.5717 0.5565 0.5707 0.6043 0.6246 0.6114 0.6246 0.6226 0.6287 0.6328 0.6602 0.6938 0.7162 0.7192 0.7314 0.7192 0.7365 0.7752 0.7396 0.7569 0.7752 0.7752 0.7986 0.7935 0.7731 0.7681 0.8108 0.7904 0.8067 0.8128 0.8199 0.7884 0.7803 0.8026 0.8087 0.7925 0.8047 0.8047 0.7762 0.7711 0.7731 0.7833 0.7823 0.7945 0.7965 0.7731 0.7884 0.7965 0.8087 0.8393 0.821 0.824 0.8505 0.8566 0.8413 0.8525 0.8423 0.8301 0.8179 0.7894 0.7731 0.7701 0.7762 0.7721 0.7497 0.7182 0.7162 0.6999 0.7152 0.7091 0.7091 0.7111 0.6846 0.6399 0.6511 0.6501 0.646 0.6511 0.6307 0.5992 0.5951 0.6317 0.6307 0.6195 0.5982 0.5941 0.591 0.5788 0.5809 0.5687 0.5677 0.5809 0.5992 0.646 0.6653 0.6429 0.6501 0.6144 0.6439 0.6612 0.6368 0.645 0.6562 0.6501 0.6572 0.6755 0.6816 0.6999 0.7335 0.7294 0.7192 0.7172 0.7365 0.7558 0.7701 0.8149 0.8087 0.7894 0.7935 0.8016 0.823 0.8016 0.7528 0.7497 0.7497 0.7518 0.7436 0.767 0.8016 0.7955 0.7854 0.7854 0.7477 0.7579 0.767 0.7823 0.7589 0.7681 0.7803 0.8016 0.8098 0.7813 0.8077 0.8098 0.8372 0.8464 0.8352 0.8555 0.8515 0.821 0.8057 0.8108 0.8067 0.8108 0.7915 0.7762 0.7752 0.8087 0.8047 0.7874 0.7884 0.7762 0.7335 0.6897 0.6938 0.708 0.6673 0.6582 0.6785 0.6501 0.6043">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid" id="vorm-zon" startDateTime="2026-01-05T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0021 0.0042 0.0063 0.0085 0.012 0.0155 0.0189 0.0224 0.0373 0.0521 0.067 0.0818 0.1626 0.2435 0.3243 0.4051 0.4243 0.4436 0.4629 0.4821 0.4566 0.431 0.4055 0.3799 0.3096 0.2393 0.169 0.0987 0.0766 0.0544 0.0323 0.0101 0.0076 0.0051 0.0025 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0026 0.0127 0.0228 0.0329 0.043 0.0512 0.0595 0.0678 0.0761 0.1521 0.2282 0.3042 0.3803 0.3729 0.3656 0.3582 0.3509 0.3768 0.4028 0.4287 0.4547 0.4306 0.4065 0.3825 0.3584 0.3195 0.2806 0.2418 0.2029 0.1553 0.1078 0.0602 0.0127 0.0095 0.0063 0.0032 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0058 0.0077 0.0111 0.0145 0.0179 0.0213 0.0313 0.0413 0.0512 0.0612 0.0618 0.0624 0.0629 0.0635 0.0629 0.0624 0.0618 0.0613 0.0592 0.0572 0.0551 0.0531 0.0472 0.0412 0.0353 0.0294 0.0233 0.0173 0.0112 0.0051 0.0038 0.0025 0.0013 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0051 0.0101 0.0152 0.0202 0.034 0.0477 0.0614 0.0752 0.0748 0.0745 0.0741 0.0738 0.1087 0.1435 0.1784 0.2132 0.2158 0.2184 0.221 0.2236 0.1945 0.1653 0.1362 0.107 0.0915 0.0759 0.0604 0.0448 0.0355 0.0262 0.0169 0.0076 0.0057 0.0038 0.0019 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0032 0.0063 0.0095 0.0126 0.017 0.0214 0.0258 0.0303 0.041 0.0517 0.0624 0.0732 0.0735 0.0739 0.0743 0.0746 0.0709 0.0671 0.0634 0.0596 0.0588 0.058 0.0571 0.0563 0.046 0.0358 0.0255 0.0153 0.0121 0.0089 0.0057 0.0026 0.0019 0.0013 0.0006 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0029 0.0058 0.0087 0.0116 0.0171 0.0225 0.0279 0.0333 0.0357 0.0381 0.0405 0.0429 0.0455 0.0482 0.0509 0.0535 0.0554 0.0572 0.0591 0.0609 0.057 0.0531 0.0491 0.0452 0.0538 0.0623 0.0709 0.0795 0.0628 0.0462 0.0295 0.0128 0.0096 0.0064 0.0032 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0007 0.0013 0.002 0.0026 0.0166 0.0306 0.0445 0.0585 0.0594 0.0602 0.0611 0.062 0.0589 0.0558 0.0527 0.0496 0.0574 0.0652 0.073 0.0808 0.0789 0.0769 0.075 0.0731 0.0726 0.0721 0.0717 0.0712 0.0721 0.073 0.0739 0.0748 0.0587 0.0425 0.0264 0.0102 0.0077 0.0051 0.0026 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Stationskwartier x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 1912 woningen" id="vorm-warmtepomp" startDateTime="2026-01-05T00:00:00.000000" timestep="900" values="243.2881 243.2881 243.2881 243.2881 243.2881 243.2881 243.2881 243.2881 253.2182 253.2182 253.2182 253.2182 268.1134 268.1134 268.1134 268.1134 297.9038 297.9038 297.9038 297.9038 367.4146 367.4146 367.4146 367.4146 491.5412 491.5412 491.5412 491.5412 604.0826 604.0826 604.0826 604.0826 637.1831 637.1831 637.1831 637.1831 653.7333 653.7333 653.7333 653.7333 638.8381 638.8381 638.8381 638.8381 587.5324 587.5324 587.5324 587.5324 493.1962 493.1962 493.1962 493.1962 410.4452 410.4452 410.4452 410.4452 420.3753 420.3753 420.3753 420.3753 498.1613 498.1613 498.1613 498.1613 584.2224 584.2224 584.2224 584.2224 620.6328 620.6328 620.6328 620.6328 590.8425 590.8425 590.8425 590.8425 559.3971 559.3971 559.3971 559.3971 513.0565 513.0565 513.0565 513.0565 446.8556 446.8556 446.8556 446.8556 347.5544 347.5544 347.5544 347.5544 261.4933 261.4933 261.4933 261.4933 236.668 236.668 236.668 236.668 235.013 235.013 235.013 235.013 251.5632 251.5632 251.5632 251.5632 274.7335 274.7335 274.7335 274.7335 302.8688 302.8688 302.8688 302.8688 359.1395 359.1395 359.1395 359.1395 483.2661 483.2661 483.2661 483.2661 604.0826 604.0826 604.0826 604.0826 645.4582 645.4582 645.4582 645.4582 645.4582 645.4582 645.4582 645.4582 604.0826 604.0826 604.0826 604.0826 524.6416 524.6416 524.6416 524.6416 470.0259 470.0259 470.0259 470.0259 407.1351 407.1351 407.1351 407.1351 385.6199 385.6199 385.6199 385.6199 440.2356 440.2356 440.2356 440.2356 549.4669 549.4669 549.4669 549.4669 605.7377 605.7377 605.7377 605.7377 579.2573 579.2573 579.2573 579.2573 566.0172 566.0172 566.0172 566.0172 524.6416 524.6416 524.6416 524.6416 468.3709 468.3709 468.3709 468.3709 375.6897 375.6897 375.6897 375.6897 283.0086 283.0086 283.0086 283.0086 254.8732 254.8732 254.8732 254.8732 254.8732 254.8732 254.8732 254.8732 264.8033 264.8033 264.8033 264.8033 281.3536 281.3536 281.3536 281.3536 317.764 317.764 317.764 317.764 387.2749 387.2749 387.2749 387.2749 518.0215 518.0215 518.0215 518.0215 647.1132 647.1132 647.1132 647.1132 714.969 714.969 714.969 714.969 746.4144 746.4144 746.4144 746.4144 729.8642 729.8642 729.8642 729.8642 688.4887 688.4887 688.4887 688.4887 657.0433 657.0433 657.0433 657.0433 630.563 630.563 630.563 630.563 617.3228 617.3228 617.3228 617.3228 623.9429 623.9429 623.9429 623.9429 632.218 632.218 632.218 632.218 618.9778 618.9778 618.9778 618.9778 567.6722 567.6722 567.6722 567.6722 524.6416 524.6416 524.6416 524.6416 473.336 473.336 473.336 473.336 403.8251 403.8251 403.8251 403.8251 312.799 312.799 312.799 312.799 226.7379 226.7379 226.7379 226.7379 195.2925 195.2925 195.2925 195.2925 190.3274 190.3274 190.3274 190.3274 195.2925 195.2925 195.2925 195.2925 210.1877 210.1877 210.1877 210.1877 236.668 236.668 236.668 236.668 299.5588 299.5588 299.5588 299.5588 418.7203 418.7203 418.7203 418.7203 534.5718 534.5718 534.5718 534.5718 559.3971 559.3971 559.3971 559.3971 564.3621 564.3621 564.3621 564.3621 539.5368 539.5368 539.5368 539.5368 509.7464 509.7464 509.7464 509.7464 479.9561 479.9561 479.9561 479.9561 436.9255 436.9255 436.9255 436.9255 425.3404 425.3404 425.3404 425.3404 483.2661 483.2661 483.2661 483.2661 551.122 551.122 551.122 551.122 580.9123 580.9123 580.9123 580.9123 554.432 554.432 554.432 554.432 529.6067 529.6067 529.6067 529.6067 491.5412 491.5412 491.5412 491.5412 430.3054 430.3054 430.3054 430.3054 337.6243 337.6243 337.6243 337.6243 258.1833 258.1833 258.1833 258.1833 230.0479 230.0479 230.0479 230.0479 226.7379 226.7379 226.7379 226.7379 230.0479 230.0479 230.0479 230.0479 239.978 239.978 239.978 239.978 266.4584 266.4584 266.4584 266.4584 324.3841 324.3841 324.3841 324.3841 438.5805 438.5805 438.5805 438.5805 546.1569 546.1569 546.1569 546.1569 577.6023 577.6023 577.6023 577.6023 584.2224 584.2224 584.2224 584.2224 559.3971 559.3971 559.3971 559.3971 519.6766 519.6766 519.6766 519.6766 499.8163 499.8163 499.8163 499.8163 498.1613 498.1613 498.1613 498.1613 516.3665 516.3665 516.3665 516.3665 554.432 554.432 554.432 554.432 587.5324 587.5324 587.5324 587.5324 592.4975 592.4975 592.4975 592.4975 564.3621 564.3621 564.3621 564.3621 542.8469 542.8469 542.8469 542.8469 509.7464 509.7464 509.7464 509.7464 465.0609 465.0609 465.0609 465.0609 385.6199 385.6199 385.6199 385.6199 304.5238 304.5238 304.5238 304.5238 269.7684 269.7684 269.7684 269.7684 264.8033 264.8033 264.8033 264.8033 278.0435 278.0435 278.0435 278.0435 296.2487 296.2487 296.2487 296.2487 324.3841 324.3841 324.3841 324.3841 369.0697 369.0697 369.0697 369.0697 453.4757 453.4757 453.4757 453.4757 562.7071 562.7071 562.7071 562.7071 668.6285 668.6285 668.6285 668.6285 734.8293 734.8293 734.8293 734.8293 733.1743 733.1743 733.1743 733.1743 713.314 713.314 713.314 713.314 680.2136 680.2136 680.2136 680.2136 653.7333 653.7333 653.7333 653.7333 635.528 635.528 635.528 635.528 627.2529 627.2529 627.2529 627.2529 635.528 635.528 635.528 635.528 648.7682 648.7682 648.7682 648.7682 620.6328 620.6328 620.6328 620.6328 599.1176 599.1176 599.1176 599.1176 564.3621 564.3621 564.3621 564.3621 511.4015 511.4015 511.4015 511.4015 435.2705 435.2705 435.2705 435.2705 352.5195 352.5195 352.5195 352.5195 321.0741 321.0741 321.0741 321.0741 311.1439 311.1439 311.1439 311.1439 319.419 319.419 319.419 319.419 344.2444 344.2444 344.2444 344.2444 378.9998 378.9998 378.9998 378.9998 438.5805 438.5805 438.5805 438.5805 521.3316 521.3316 521.3316 521.3316 620.6328 620.6328 620.6328 620.6328 723.2441 723.2441 723.2441 723.2441 782.8249 782.8249 782.8249 782.8249 771.2397 771.2397 771.2397 771.2397 756.3446 756.3446 756.3446 756.3446 713.314 713.314 713.314 713.314 670.2835 670.2835 670.2835 670.2835 645.4582 645.4582 645.4582 645.4582 637.1831 637.1831 637.1831 637.1831 653.7333 653.7333 653.7333 653.7333 655.3883 655.3883 655.3883 655.3883 630.563 630.563 630.563 630.563 609.0477 609.0477 609.0477 609.0477 567.6722 567.6722 567.6722 567.6722 499.8163 499.8163 499.8163 499.8163 393.895 393.895 393.895 393.895 304.5238 304.5238 304.5238 304.5238">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-warmtepomp-qau"/>
      </profile>
    </profiles>
  </energySystemInformation>
</esdl:EnergySystem>

<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="De Camp Leiden (huishoudens_kaal, winterweek 5-11 januari 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (straling KNMI, zelfde jaar). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="e12fb8e4-4e1f-47c8-8f35-269bba337c49">
  <instance xsi:type="esdl:Instance" id="1efab111-e342-46cb-9939-fbda2a51ad48" name="Instance">
    <area xsi:type="esdl:Area" id="f0e92b7e-b369-4cef-84c0-d0b76cdccb26" name="Leiden">
      <area xsi:type="esdl:Area" id="BU05460100" name="De Camp" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16107225" lon="4.485633581"/>
          <port xsi:type="esdl:InPort" id="S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-in K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S01" name="De Camp S01" description="Liander: capaciteit 250, gemeten piek 122 kW; 73 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002904-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16107225" lon="4.485633581"/>
          <port xsi:type="esdl:InPort" id="S01-in" name="InPort" carrier="elektriciteit" connectedTo="S01-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16107225" lon="4.485633581"/>
          <port xsi:type="esdl:InPort" id="S01-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000012546-in W-0546010000012547-in W-0546010000012549-in W-0546010000012552-in W-0546010000012553-in W-0546010000012554-in W-0546010000012555-in W-0546010000012556-in W-0546010000012557-in W-0546010000012559-in W-0546010000012561-in W-0546010000012565-in W-0546010000012566-in W-0546010000012567-in W-0546010000012569-in W-0546010000012571-in W-0546010000012573-in W-0546010000012576-in W-0546010000012577-in W-0546010000012578-in W-0546010000012579-in W-0546010000012580-in W-0546010000012581-in W-0546010000012582-in W-0546010000012644-in W-0546010000012645-in W-0546010000012647-in W-0546010000012650-in W-0546010000056988-in W-0546010000058413-in W-0546010000058414-in W-0546010000058415-in W-0546010000059345-in W-0546010000059569-in W-0546010000060199-in W-0546010000060200-in W-0546010000060201-in W-0546010000060202-in W-0546010000060737-in W-0546010000060738-in W-0546010000060875-in W-0546010000062217-in W-0546010000062218-in W-0546010000062219-in W-0546010000062220-in W-0546010000062221-in W-0546010000062222-in W-0546010000062223-in W-0546010000064816-in W-0546010000076124-in W-0546010000076125-in W-0546010000076126-in W-0546010000076127-in W-0546010000078216-in W-0546010000078217-in W-0546010000078218-in W-0546010000078219-in W-0546010000079106-in W-0546010000079107-in W-0546010000079108-in W-0546010000079109-in W-0546010000079110-in W-0546010000079111-in W-0546010000079112-in W-0546010000081673-in W-0546010000084313-in W-0546010000084314-in W-0546010000084315-in W-0546010000085089-in W-0546010000085090-in W-0546010000085091-in W-0546010000085360-in W-0546010000085361-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012546" name="Kennewegsteeg 1" originalIdInSource="BAG:0546010000012546" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161171" lon="4.486916"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012546-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012546-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012547" name="Kennewegsteeg 4" originalIdInSource="BAG:0546010000012547" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161182" lon="4.486973"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012547-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012547-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012549" name="Prinsessekade 2" originalIdInSource="BAG:0546010000012549" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161527" lon="4.485649"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012549-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012549-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012552" name="Prinsessekade 5A" originalIdInSource="BAG:0546010000012552" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161348" lon="4.485608"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012552-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012552-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012553" name="Schapensteeg 2A" originalIdInSource="BAG:0546010000012553" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161444" lon="4.485864"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012553-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012553-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012554" name="Schapensteeg 3" originalIdInSource="BAG:0546010000012554" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161442" lon="4.485778"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012554-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012554-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012555" name="Schapensteeg 5" originalIdInSource="BAG:0546010000012555" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161401" lon="4.485768"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012555-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012555-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012556" name="Schapensteeg 5A" originalIdInSource="BAG:0546010000012556" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161403" lon="4.485744"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012556-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012556-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012557" name="Schapensteeg 7A" originalIdInSource="BAG:0546010000012557" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161369" lon="4.485758"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012557-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012557-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012559" name="Apothekersdijk 10" originalIdInSource="BAG:0546010000012559" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.16111" lon="4.4862"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012559-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012559-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012561" name="Apothekersdijk 11A" originalIdInSource="BAG:0546010000012561" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161105" lon="4.486273"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012561-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012561-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012565" name="Apothekersdijk 15" originalIdInSource="BAG:0546010000012565" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161016" lon="4.486597"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012565-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012565-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012566" name="Apothekersdijk 16" originalIdInSource="BAG:0546010000012566" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.160998" lon="4.486673"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012566-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012566-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012567" name="Apothekersdijk 17" originalIdInSource="BAG:0546010000012567" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.160986" lon="4.486731"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012567-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012567-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012569" name="Apothekersdijk 19" originalIdInSource="BAG:0546010000012569" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.160954" lon="4.486874"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012569-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012569-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012571" name="Apothekersdijk 20" originalIdInSource="BAG:0546010000012571" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.160944" lon="4.486929"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012571-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012571-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012573" name="Apothekersdijk 4" originalIdInSource="BAG:0546010000012573" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161197" lon="4.485798"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012573-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012573-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012576" name="Apothekersdijk 7" originalIdInSource="BAG:0546010000012576" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161149" lon="4.48603"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012576-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012576-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012577" name="Apothekersdijk 8" originalIdInSource="BAG:0546010000012577" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161136" lon="4.486093"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012577-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012577-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012578" name="Apothekersdijk 9" originalIdInSource="BAG:0546010000012578" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.16112" lon="4.486153"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012578-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012578-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012579" name="Apothekersdijk 21" originalIdInSource="BAG:0546010000012579" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.160925" lon="4.487"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012579-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012579-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012580" name="Apothekersdijk 22" originalIdInSource="BAG:0546010000012580" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.160895" lon="4.487112"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012580-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012580-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012581" name="Apothekersdijk 23" originalIdInSource="BAG:0546010000012581" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.160872" lon="4.487194"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012581-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012581-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012582" name="Apothekersdijk 24" originalIdInSource="BAG:0546010000012582" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.160857" lon="4.487254"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012582-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012582-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012644" name="Haarlemmerstraat 13A" originalIdInSource="BAG:0546010000012644" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161438" lon="4.486282"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012644-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012644-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012645" name="Haarlemmerstraat 13B" originalIdInSource="BAG:0546010000012645" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161422" lon="4.486276"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012645-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012645-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012647" name="Haarlemmerstraat 17A" originalIdInSource="BAG:0546010000012647" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161427" lon="4.486423"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012647-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012647-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012650" name="Haarlemmerstraat 23A" originalIdInSource="BAG:0546010000012650" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161364" lon="4.486632"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012650-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012650-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056988" name="Apothekersdijk 11B" originalIdInSource="BAG:0546010000056988" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161119" lon="4.486282"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056988-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056988-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000058413" name="Haarlemmerstraat 31A" originalIdInSource="BAG:0546010000058413" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161298" lon="4.486907"/>
          <port xsi:type="esdl:InPort" id="W-0546010000058413-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000058413-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000058414" name="Haarlemmerstraat 31B" originalIdInSource="BAG:0546010000058414" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161286" lon="4.4869"/>
          <port xsi:type="esdl:InPort" id="W-0546010000058414-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000058414-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000058415" name="Haarlemmerstraat 31C" originalIdInSource="BAG:0546010000058415" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161276" lon="4.486893"/>
          <port xsi:type="esdl:InPort" id="W-0546010000058415-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000058415-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059345" name="Kennewegsteeg 4E" originalIdInSource="BAG:0546010000059345" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161108" lon="4.486934"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059345-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059345-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059569" name="Apothekersdijk 22A" originalIdInSource="BAG:0546010000059569" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.160908" lon="4.487118"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059569-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059569-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060199" name="Kennewegsteeg 4A" originalIdInSource="BAG:0546010000060199" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161171" lon="4.486967"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060199-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060199-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060200" name="Kennewegsteeg 4B" originalIdInSource="BAG:0546010000060200" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161155" lon="4.48696"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060200-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060200-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060201" name="Kennewegsteeg 4C" originalIdInSource="BAG:0546010000060201" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.16114" lon="4.486951"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060201-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060201-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060202" name="Kennewegsteeg 4D" originalIdInSource="BAG:0546010000060202" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161124" lon="4.486943"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060202-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060202-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060737" name="Apothekersdijk 10A" originalIdInSource="BAG:0546010000060737" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161124" lon="4.4862"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060737-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060737-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060738" name="Apothekersdijk 10B" originalIdInSource="BAG:0546010000060738" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161135" lon="4.486208"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060738-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060738-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060875" name="Apothekersdijk 6A" originalIdInSource="BAG:0546010000060875" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161174" lon="4.485951"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060875-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060875-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062217" name="Schapensteeg 8" originalIdInSource="BAG:0546010000062217" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161384" lon="4.486111"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062217-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062217-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062218" name="Schapensteeg 16" originalIdInSource="BAG:0546010000062218" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161418" lon="4.486119"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062218-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062218-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062219" name="Schapensteeg 14" originalIdInSource="BAG:0546010000062219" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161432" lon="4.486038"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062219-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062219-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062220" name="Schapensteeg 4" originalIdInSource="BAG:0546010000062220" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161402" lon="4.485848"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062220-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062220-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062221" name="Schapensteeg 12" originalIdInSource="BAG:0546010000062221" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161447" lon="4.485966"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062221-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062221-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062222" name="Schapensteeg 6" originalIdInSource="BAG:0546010000062222" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161404" lon="4.485958"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062222-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062222-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062223" name="Schapensteeg 10" originalIdInSource="BAG:0546010000062223" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161425" lon="4.485963"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062223-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062223-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064816" name="Apothekersdijk 26" originalIdInSource="BAG:0546010000064816" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.160812" lon="4.487401"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064816-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064816-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076124" name="Apothekersdijk 25A" originalIdInSource="BAG:0546010000076124" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.160878" lon="4.487349"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076124-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076124-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076125" name="Apothekersdijk 25B" originalIdInSource="BAG:0546010000076125" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.16091" lon="4.48736"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076125-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076125-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076126" name="Apothekersdijk 25C" originalIdInSource="BAG:0546010000076126" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.160947" lon="4.487373"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076126-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076126-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076127" name="Apothekersdijk 25D" originalIdInSource="BAG:0546010000076127" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.160987" lon="4.487383"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076127-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076127-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078216" name="Apothekersdijk 14" originalIdInSource="BAG:0546010000078216" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161058" lon="4.486515"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078216-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078216-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078217" name="Apothekersdijk 14A" originalIdInSource="BAG:0546010000078217" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161081" lon="4.486525"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078217-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078217-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078218" name="Apothekersdijk 14B" originalIdInSource="BAG:0546010000078218" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161106" lon="4.486539"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078218-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078218-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078219" name="Apothekersdijk 14C" originalIdInSource="BAG:0546010000078219" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.16113" lon="4.486555"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078219-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078219-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079106" name="Apothekersdijk 12A" originalIdInSource="BAG:0546010000079106" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161219" lon="4.486475"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079106-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079106-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079107" name="Apothekersdijk 12B" originalIdInSource="BAG:0546010000079107" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161141" lon="4.486407"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079107-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079107-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079108" name="Apothekersdijk 12C" originalIdInSource="BAG:0546010000079108" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161118" lon="4.486392"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079108-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079108-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079109" name="Apothekersdijk 12D" originalIdInSource="BAG:0546010000079109" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.16119" lon="4.486433"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079109-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079109-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079110" name="Apothekersdijk 12E" originalIdInSource="BAG:0546010000079110" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161167" lon="4.486419"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079110-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079110-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079111" name="Apothekersdijk 12" originalIdInSource="BAG:0546010000079111" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161223" lon="4.486415"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079111-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079111-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079112" name="Apothekersdijk 12F" originalIdInSource="BAG:0546010000079112" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161062" lon="4.486389"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079112-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079112-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081673" name="Apothekersdijk 5B" originalIdInSource="BAG:0546010000081673" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161228" lon="4.485902"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081673-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081673-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084313" name="Apothekersdijk 3" originalIdInSource="BAG:0546010000084313" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161257" lon="4.485644"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084313-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084313-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084314" name="Apothekersdijk 3A" originalIdInSource="BAG:0546010000084314" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161265" lon="4.485707"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084314-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084314-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084315" name="Apothekersdijk 3B" originalIdInSource="BAG:0546010000084315" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161295" lon="4.485715"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084315-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084315-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000085089" name="Apothekersdijk 18" originalIdInSource="BAG:0546010000085089" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.160988" lon="4.486813"/>
          <port xsi:type="esdl:InPort" id="W-0546010000085089-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000085089-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000085090" name="Apothekersdijk 18A" originalIdInSource="BAG:0546010000085090" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161011" lon="4.486822"/>
          <port xsi:type="esdl:InPort" id="W-0546010000085090-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000085090-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000085091" name="Kennewegsteeg 1A" originalIdInSource="BAG:0546010000085091" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.16103" lon="4.486855"/>
          <port xsi:type="esdl:InPort" id="W-0546010000085091-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000085091-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000085360" name="Apothekersdijk 13" originalIdInSource="BAG:0546010000085360" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161046" lon="4.486461"/>
          <port xsi:type="esdl:InPort" id="W-0546010000085360-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000085360-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000085361" name="Apothekersdijk 13A" originalIdInSource="BAG:0546010000085361" power="1671.23">
          <geometry xsi:type="esdl:Point" lat="52.161112" lon="4.486481"/>
          <port xsi:type="esdl:InPort" id="W-0546010000085361-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000085361-p" multiplier="1671.23" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-MS" name="S02 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16203846" lon="4.485647164"/>
          <port xsi:type="esdl:InPort" id="S02-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K02-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-in K03-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S02" name="De Camp S02" description="Liander: capaciteit 400, gemeten piek 240 kW; 123 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002906-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16203846" lon="4.485647164"/>
          <port xsi:type="esdl:InPort" id="S02-in" name="InPort" carrier="elektriciteit" connectedTo="S02-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16203846" lon="4.485647164"/>
          <port xsi:type="esdl:InPort" id="S02-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S02-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000005029-in W-0546010000006533-in W-0546010000012282-in W-0546010000012287-in W-0546010000012294-in W-0546010000012295-in W-0546010000012296-in W-0546010000012297-in W-0546010000012299-in W-0546010000012548-in W-0546010000012824-in W-0546010000012831-in W-0546010000012832-in W-0546010000012833-in W-0546010000012834-in W-0546010000012835-in W-0546010000012836-in W-0546010000012837-in W-0546010000012839-in W-0546010000012840-in W-0546010000012841-in W-0546010000012843-in W-0546010000012844-in W-0546010000012845-in W-0546010000017113-in W-0546010000017114-in W-0546010000017115-in W-0546010000017116-in W-0546010000017117-in W-0546010000017118-in W-0546010000017119-in W-0546010000017120-in W-0546010000017121-in W-0546010000017122-in W-0546010000017123-in W-0546010000017124-in W-0546010000017125-in W-0546010000017127-in W-0546010000017130-in W-0546010000029384-in W-0546010000056692-in W-0546010000057051-in W-0546010000057052-in W-0546010000057054-in W-0546010000057055-in W-0546010000057056-in W-0546010000057088-in W-0546010000057089-in W-0546010000057090-in W-0546010000058407-in W-0546010000058408-in W-0546010000058409-in W-0546010000058410-in W-0546010000059731-in W-0546010000059732-in W-0546010000059733-in W-0546010000059734-in W-0546010000059735-in W-0546010000059736-in W-0546010000059737-in W-0546010000059738-in W-0546010000059739-in W-0546010000059740-in W-0546010000059741-in W-0546010000059742-in W-0546010000059746-in W-0546010000059754-in W-0546010000059757-in W-0546010000059758-in W-0546010000059763-in W-0546010000059764-in W-0546010000059765-in W-0546010000059766-in W-0546010000059767-in W-0546010000059768-in W-0546010000059769-in W-0546010000059775-in W-0546010000059931-in W-0546010000060196-in W-0546010000060663-in W-0546010000061498-in W-0546010000061499-in W-0546010000063983-in W-0546010000063984-in W-0546010000067266-in W-0546010000067267-in W-0546010000067268-in W-0546010000067269-in W-0546010000067270-in W-0546010000067271-in W-0546010000073641-in W-0546010000073642-in W-0546010000073643-in W-0546010000073720-in W-0546010000073721-in W-0546010000073722-in W-0546010000073723-in W-0546010000073724-in W-0546010000073725-in W-0546010000074313-in W-0546010000076285-in W-0546010000076286-in W-0546010000076287-in W-0546010000076288-in W-0546010000076289-in W-0546010000076290-in W-0546010000076365-in W-0546010000076366-in W-0546010000079019-in W-0546010000079020-in W-0546010000079021-in W-0546010000079028-in W-0546010000079029-in W-0546010000079030-in W-0546010000080267-in W-0546010000080271-in W-0546010000080941-in W-0546010000080942-in W-0546010000084093-in W-0546010000084094-in W-0546010000084794-in W-0546010000087014-in W-0546010000087015-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005029" name="Caeciliastraat 5" originalIdInSource="BAG:0546010000005029" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162066" lon="4.486248"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005029-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005029-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000006533" name="Turfmarkt 10A" originalIdInSource="BAG:0546010000006533" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.16193" lon="4.485826"/>
          <port xsi:type="esdl:InPort" id="W-0546010000006533-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000006533-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012282" name="Turfmarkt 2" originalIdInSource="BAG:0546010000012282" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162384" lon="4.485981"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012282-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012282-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012287" name="Turfmarkt 5A" originalIdInSource="BAG:0546010000012287" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162223" lon="4.485947"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012287-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012287-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012294" name="Turfmarkt 8A" originalIdInSource="BAG:0546010000012294" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162041" lon="4.485874"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012294-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012294-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012295" name="Turfmarkt 8B" originalIdInSource="BAG:0546010000012295" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162007" lon="4.485862"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012295-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012295-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012296" name="Turfmarkt 8C" originalIdInSource="BAG:0546010000012296" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162037" lon="4.485901"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012296-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012296-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012297" name="Turfmarkt 8D" originalIdInSource="BAG:0546010000012297" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162002" lon="4.485889"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012297-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012297-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012299" name="Turfmarkt 9A" originalIdInSource="BAG:0546010000012299" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161967" lon="4.485852"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012299-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012299-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012548" name="Prinsessekade 1" originalIdInSource="BAG:0546010000012548" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161591" lon="4.48567"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012548-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012548-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012824" name="Haarlemmerstraat 14" originalIdInSource="BAG:0546010000012824" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161773" lon="4.486108"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012824-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012824-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012831" name="Haarlemmerstraat 26A" originalIdInSource="BAG:0546010000012831" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161544" lon="4.486495"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012831-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012831-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012832" name="Haarlemmerstraat 26B" originalIdInSource="BAG:0546010000012832" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161577" lon="4.48644"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012832-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012832-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012833" name="Haarlemmerstraat 26C" originalIdInSource="BAG:0546010000012833" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161561" lon="4.486506"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012833-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012833-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012834" name="Haarlemmerstraat 26D" originalIdInSource="BAG:0546010000012834" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161554" lon="4.486521"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012834-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012834-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012835" name="Haarlemmerstraat 28" originalIdInSource="BAG:0546010000012835" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161537" lon="4.486682"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012835-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012835-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012836" name="Haarlemmerstraat 28A" originalIdInSource="BAG:0546010000012836" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161525" lon="4.486735"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012836-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012836-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012837" name="Haarlemmerstraat 28B" originalIdInSource="BAG:0546010000012837" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161511" lon="4.486799"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012837-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012837-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012839" name="Haarlemmerstraat 30" originalIdInSource="BAG:0546010000012839" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.16152" lon="4.486672"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012839-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012839-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012840" name="Haarlemmerstraat 30A" originalIdInSource="BAG:0546010000012840" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161508" lon="4.486725"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012840-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012840-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012841" name="Haarlemmerstraat 30B" originalIdInSource="BAG:0546010000012841" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161494" lon="4.486789"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012841-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012841-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012843" name="Haarlemmerstraat 32" originalIdInSource="BAG:0546010000012843" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161504" lon="4.486658"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012843-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012843-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012844" name="Haarlemmerstraat 32A" originalIdInSource="BAG:0546010000012844" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161492" lon="4.486711"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012844-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012844-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012845" name="Haarlemmerstraat 32B" originalIdInSource="BAG:0546010000012845" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161478" lon="4.486775"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012845-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012845-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017113" name="Coninckshof 1" originalIdInSource="BAG:0546010000017113" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162307" lon="4.486858"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017113-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017113-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017114" name="Coninckshof 10" originalIdInSource="BAG:0546010000017114" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162195" lon="4.486761"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017114-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017114-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017115" name="Coninckshof 11" originalIdInSource="BAG:0546010000017115" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162196" lon="4.486824"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017115-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017115-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017116" name="Coninckshof 12" originalIdInSource="BAG:0546010000017116" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162436" lon="4.486914"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017116-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017116-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017117" name="Coninckshof 13" originalIdInSource="BAG:0546010000017117" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162239" lon="4.486374"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017117-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017117-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017118" name="Coninckshof 2" originalIdInSource="BAG:0546010000017118" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162303" lon="4.486804"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017118-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017118-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017119" name="Coninckshof 3" originalIdInSource="BAG:0546010000017119" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162302" lon="4.486733"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017119-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017119-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017120" name="Coninckshof 4" originalIdInSource="BAG:0546010000017120" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162302" lon="4.486668"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017120-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017120-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017121" name="Coninckshof 5" originalIdInSource="BAG:0546010000017121" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162301" lon="4.486605"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017121-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017121-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017122" name="Coninckshof 6" originalIdInSource="BAG:0546010000017122" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162299" lon="4.486542"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017122-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017122-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017123" name="Coninckshof 7" originalIdInSource="BAG:0546010000017123" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162297" lon="4.486474"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017123-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017123-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017124" name="Coninckshof 8" originalIdInSource="BAG:0546010000017124" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162192" lon="4.486608"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017124-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017124-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017125" name="Coninckshof 9" originalIdInSource="BAG:0546010000017125" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162194" lon="4.486689"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017125-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017125-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017127" name="Oude Vest 11A" originalIdInSource="BAG:0546010000017127" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162482" lon="4.486697"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017127-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017127-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017130" name="Oude Vest 3" originalIdInSource="BAG:0546010000017130" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162477" lon="4.486177"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017130-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017130-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029384" name="Turfmarkt 7A" originalIdInSource="BAG:0546010000029384" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162084" lon="4.485877"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029384-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029384-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056692" name="Turfmarkt 12A" originalIdInSource="BAG:0546010000056692" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161793" lon="4.485747"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056692-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056692-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057051" name="Oude Vest 11E" originalIdInSource="BAG:0546010000057051" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162459" lon="4.486792"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057051-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057051-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057052" name="Oude Vest 11F" originalIdInSource="BAG:0546010000057052" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162446" lon="4.486792"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057052-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057052-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057054" name="Caeciliastraat 7" originalIdInSource="BAG:0546010000057054" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162056" lon="4.486314"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057054-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057054-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057055" name="Caeciliastraat 9" originalIdInSource="BAG:0546010000057055" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162054" lon="4.486242"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057055-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057055-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057056" name="Caeciliastraat 11" originalIdInSource="BAG:0546010000057056" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162043" lon="4.486307"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057056-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057056-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057088" name="Oude Vest 11B" originalIdInSource="BAG:0546010000057088" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162483" lon="4.486788"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057088-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057088-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057089" name="Oude Vest 11C" originalIdInSource="BAG:0546010000057089" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162463" lon="4.4867"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057089-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057089-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057090" name="Oude Vest 11D" originalIdInSource="BAG:0546010000057090" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162447" lon="4.486701"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057090-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057090-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000058407" name="Turfmarkt 7B" originalIdInSource="BAG:0546010000058407" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162117" lon="4.485892"/>
          <port xsi:type="esdl:InPort" id="W-0546010000058407-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000058407-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000058408" name="Turfmarkt 7C" originalIdInSource="BAG:0546010000058408" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162078" lon="4.485902"/>
          <port xsi:type="esdl:InPort" id="W-0546010000058408-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000058408-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000058409" name="Turfmarkt 7D" originalIdInSource="BAG:0546010000058409" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162112" lon="4.485916"/>
          <port xsi:type="esdl:InPort" id="W-0546010000058409-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000058409-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000058410" name="Turfmarkt 7E" originalIdInSource="BAG:0546010000058410" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162074" lon="4.485924"/>
          <port xsi:type="esdl:InPort" id="W-0546010000058410-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000058410-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059731" name="Oude Vest 19A" originalIdInSource="BAG:0546010000059731" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162429" lon="4.48719"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059731-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059731-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059732" name="Oude Vest 19B" originalIdInSource="BAG:0546010000059732" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162468" lon="4.487205"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059732-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059732-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059733" name="Oude Vest 19C" originalIdInSource="BAG:0546010000059733" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162453" lon="4.487018"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059733-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059733-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059734" name="Oude Vest 19D" originalIdInSource="BAG:0546010000059734" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162452" lon="4.487064"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059734-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059734-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059735" name="Oude Vest 19E" originalIdInSource="BAG:0546010000059735" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162404" lon="4.487156"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059735-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059735-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059736" name="Oude Vest 19F" originalIdInSource="BAG:0546010000059736" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.16245" lon="4.487159"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059736-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059736-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059737" name="Oude Vest 19G" originalIdInSource="BAG:0546010000059737" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162407" lon="4.487296"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059737-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059737-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059738" name="Oude Vest 19H" originalIdInSource="BAG:0546010000059738" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162447" lon="4.48725"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059738-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059738-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059739" name="Oude Vest 19K" originalIdInSource="BAG:0546010000059739" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162465" lon="4.48738"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059739-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059739-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059740" name="Oude Vest 19M" originalIdInSource="BAG:0546010000059740" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162443" lon="4.487359"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059740-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059740-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059741" name="Oude Vest 19N" originalIdInSource="BAG:0546010000059741" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162441" lon="4.487407"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059741-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059741-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059742" name="Oude Vest 19P" originalIdInSource="BAG:0546010000059742" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162437" lon="4.487457"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059742-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059742-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059746" name="Elisabeth Gasthuishof 2" originalIdInSource="BAG:0546010000059746" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162192" lon="4.487029"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059746-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059746-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059754" name="Elisabeth Gasthuishof 10" originalIdInSource="BAG:0546010000059754" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162365" lon="4.487193"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059754-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059754-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059757" name="Elisabeth Gasthuishof 13" originalIdInSource="BAG:0546010000059757" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162382" lon="4.487386"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059757-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059757-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059758" name="Elisabeth Gasthuishof 14" originalIdInSource="BAG:0546010000059758" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162377" lon="4.487448"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059758-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059758-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059763" name="Elisabeth Gasthuishof 19" originalIdInSource="BAG:0546010000059763" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162157" lon="4.487086"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059763-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059763-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059764" name="Elisabeth Gasthuishof 20" originalIdInSource="BAG:0546010000059764" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162187" lon="4.487059"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059764-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059764-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059765" name="Elisabeth Gasthuishof 21" originalIdInSource="BAG:0546010000059765" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162277" lon="4.487018"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059765-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059765-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059766" name="Elisabeth Gasthuishof 22" originalIdInSource="BAG:0546010000059766" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162375" lon="4.487021"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059766-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059766-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059767" name="Elisabeth Gasthuishof 23" originalIdInSource="BAG:0546010000059767" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162387" lon="4.487197"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059767-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059767-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059768" name="Elisabeth Gasthuishof 24" originalIdInSource="BAG:0546010000059768" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162408" lon="4.487388"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059768-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059768-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059769" name="Elisabeth Gasthuishof 25" originalIdInSource="BAG:0546010000059769" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162406" lon="4.487447"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059769-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059769-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059775" name="Elisabeth Gasthuishof 31" originalIdInSource="BAG:0546010000059775" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162311" lon="4.487426"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059775-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059775-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059931" name="Oude Vest 19" originalIdInSource="BAG:0546010000059931" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.16248" lon="4.487169"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059931-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059931-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060196" name="Haarlemmerstraat 18A" originalIdInSource="BAG:0546010000060196" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161617" lon="4.486196"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060196-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060196-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060663" name="Caeciliastraat 1" originalIdInSource="BAG:0546010000060663" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162096" lon="4.486136"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060663-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060663-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000061498" name="Haarlemmerstraat 12A" originalIdInSource="BAG:0546010000061498" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161673" lon="4.48606"/>
          <port xsi:type="esdl:InPort" id="W-0546010000061498-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000061498-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000061499" name="Haarlemmerstraat 12B" originalIdInSource="BAG:0546010000061499" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161702" lon="4.486053"/>
          <port xsi:type="esdl:InPort" id="W-0546010000061499-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000061499-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063983" name="Turfmarkt 11" originalIdInSource="BAG:0546010000063983" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161861" lon="4.485779"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063983-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063983-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063984" name="Turfmarkt 11A" originalIdInSource="BAG:0546010000063984" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161869" lon="4.485808"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063984-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063984-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067266" name="Caeciliastraat 4" originalIdInSource="BAG:0546010000067266" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162156" lon="4.486285"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067266-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067266-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067267" name="Caeciliastraat 4A" originalIdInSource="BAG:0546010000067267" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162174" lon="4.486279"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067267-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067267-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067268" name="Caeciliastraat 4B" originalIdInSource="BAG:0546010000067268" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162202" lon="4.486267"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067268-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067268-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067269" name="Caeciliastraat 4C" originalIdInSource="BAG:0546010000067269" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162227" lon="4.486261"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067269-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067269-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067270" name="Caeciliastraat 4D" originalIdInSource="BAG:0546010000067270" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162252" lon="4.486253"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067270-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067270-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067271" name="Caeciliastraat 4E" originalIdInSource="BAG:0546010000067271" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162273" lon="4.486238"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067271-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067271-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073641" name="Oude Vest 1" originalIdInSource="BAG:0546010000073641" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162444" lon="4.486111"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073641-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073641-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073642" name="Oude Vest 1A" originalIdInSource="BAG:0546010000073642" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.16243" lon="4.486121"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073642-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073642-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073643" name="Oude Vest 1B" originalIdInSource="BAG:0546010000073643" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162415" lon="4.486118"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073643-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073643-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073720" name="Turfmarkt 4" originalIdInSource="BAG:0546010000073720" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162277" lon="4.485982"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073720-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073720-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073721" name="Turfmarkt 4A" originalIdInSource="BAG:0546010000073721" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162273" lon="4.486024"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073721-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073721-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073722" name="Turfmarkt 4B" originalIdInSource="BAG:0546010000073722" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.16227" lon="4.486064"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073722-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073722-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073723" name="Turfmarkt 4C" originalIdInSource="BAG:0546010000073723" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162267" lon="4.486101"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073723-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073723-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073724" name="Turfmarkt 4D" originalIdInSource="BAG:0546010000073724" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162264" lon="4.486145"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073724-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073724-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073725" name="Turfmarkt 4E" originalIdInSource="BAG:0546010000073725" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.16226" lon="4.486181"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073725-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073725-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074313" name="Haarlemmerstraat 12F" originalIdInSource="BAG:0546010000074313" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161813" lon="4.486043"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074313-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074313-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076285" name="Haarlemmerstraat 24A" originalIdInSource="BAG:0546010000076285" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.16156" lon="4.486413"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076285-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076285-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076286" name="Haarlemmerstraat 24B" originalIdInSource="BAG:0546010000076286" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161583" lon="4.486352"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076286-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076286-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076287" name="Haarlemmerstraat 24C" originalIdInSource="BAG:0546010000076287" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161583" lon="4.486382"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076287-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076287-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076288" name="Haarlemmerstraat 24D" originalIdInSource="BAG:0546010000076288" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161582" lon="4.486419"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076288-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076288-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076289" name="Haarlemmerstraat 24E" originalIdInSource="BAG:0546010000076289" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161609" lon="4.486339"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076289-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076289-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076290" name="Haarlemmerstraat 24F" originalIdInSource="BAG:0546010000076290" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161609" lon="4.486376"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076290-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076290-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076365" name="Turfmarkt 1" originalIdInSource="BAG:0546010000076365" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162423" lon="4.486026"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076365-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076365-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076366" name="Turfmarkt 1A" originalIdInSource="BAG:0546010000076366" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162416" lon="4.486057"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076366-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076366-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079019" name="Turfmarkt 3A" originalIdInSource="BAG:0546010000079019" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162377" lon="4.486046"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079019-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079019-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079020" name="Turfmarkt 3C" originalIdInSource="BAG:0546010000079020" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162373" lon="4.486083"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079020-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079020-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079021" name="Turfmarkt 3E" originalIdInSource="BAG:0546010000079021" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162373" lon="4.486124"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079021-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079021-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079028" name="Turfmarkt 3B" originalIdInSource="BAG:0546010000079028" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162325" lon="4.486029"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079028-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079028-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079029" name="Turfmarkt 3D" originalIdInSource="BAG:0546010000079029" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.16232" lon="4.486071"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079029-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079029-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079030" name="Turfmarkt 3F" originalIdInSource="BAG:0546010000079030" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162315" lon="4.486115"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079030-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079030-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080267" name="Elisabeth Gasthuishof 27" originalIdInSource="BAG:0546010000080267" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162339" lon="4.487397"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080267-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080267-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080271" name="Haarlemmerstraat 16A" originalIdInSource="BAG:0546010000080271" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.161655" lon="4.48613"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080271-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080271-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080941" name="Caeciliastraat 3" originalIdInSource="BAG:0546010000080941" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162092" lon="4.486174"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080941-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080941-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080942" name="Caeciliastraat 3A" originalIdInSource="BAG:0546010000080942" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162068" lon="4.486165"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080942-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080942-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084093" name="Turfmarkt 3G" originalIdInSource="BAG:0546010000084093" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.16234" lon="4.486053"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084093-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084093-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084094" name="Turfmarkt 3H" originalIdInSource="BAG:0546010000084094" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162319" lon="4.486176"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084094-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084094-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084794" name="Oude Vest 21" originalIdInSource="BAG:0546010000084794" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162274" lon="4.487277"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084794-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084794-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000087014" name="Caeciliastraat 2" originalIdInSource="BAG:0546010000087014" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162198" lon="4.486101"/>
          <port xsi:type="esdl:InPort" id="W-0546010000087014-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000087014-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000087015" name="Caeciliastraat 2A" originalIdInSource="BAG:0546010000087015" power="1951.22">
          <geometry xsi:type="esdl:Point" lat="52.162211" lon="4.486015"/>
          <port xsi:type="esdl:InPort" id="W-0546010000087015-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000087015-p" multiplier="1951.22" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-MS" name="S03 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16201483" lon="4.487392936"/>
          <port xsi:type="esdl:InPort" id="S03-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K03-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-in K04-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S03" name="De Camp S03" description="Liander: capaciteit 630, gemeten piek 182 kW; 38 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002905-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16201483" lon="4.487392936"/>
          <port xsi:type="esdl:InPort" id="S03-in" name="InPort" carrier="elektriciteit" connectedTo="S03-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16201483" lon="4.487392936"/>
          <port xsi:type="esdl:InPort" id="S03-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S03-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000005695-in W-0546010000012838-in W-0546010000012842-in W-0546010000012846-in W-0546010000016912-in W-0546010000016913-in W-0546010000016914-in W-0546010000016915-in W-0546010000016916-in W-0546010000016917-in W-0546010000016918-in W-0546010000016919-in W-0546010000016920-in W-0546010000016922-in W-0546010000016923-in W-0546010000016931-in W-0546010000016933-in W-0546010000016935-in W-0546010000056991-in W-0546010000059745-in W-0546010000059761-in W-0546010000059762-in W-0546010000059772-in W-0546010000059773-in W-0546010000068932-in W-0546010000068933-in W-0546010000071012-in W-0546010000071013-in W-0546010000071014-in W-0546010000071015-in W-0546010000071016-in W-0546010000071017-in W-0546010000071018-in W-0546010000071019-in W-0546010000071020-in W-0546010000071021-in W-0546010000071029-in W-0546010000084793-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005695" name="Haarlemmerstraat 40A" originalIdInSource="BAG:0546010000005695" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161385" lon="4.487133"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005695-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005695-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012838" name="Haarlemmerstraat 28C" originalIdInSource="BAG:0546010000012838" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161499" lon="4.486846"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012838-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012838-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012842" name="Haarlemmerstraat 30C" originalIdInSource="BAG:0546010000012842" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161482" lon="4.486836"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012842-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012842-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012846" name="Haarlemmerstraat 32C" originalIdInSource="BAG:0546010000012846" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161466" lon="4.486822"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012846-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012846-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016912" name="Sint Ursulasteeg 11" originalIdInSource="BAG:0546010000016912" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161668" lon="4.487161"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016912-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016912-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016913" name="Sint Ursulasteeg 13" originalIdInSource="BAG:0546010000016913" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161597" lon="4.487159"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016913-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016913-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016914" name="Sint Ursulasteeg 15" originalIdInSource="BAG:0546010000016914" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161668" lon="4.48719"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016914-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016914-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016915" name="Sint Ursulasteeg 17" originalIdInSource="BAG:0546010000016915" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161597" lon="4.487188"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016915-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016915-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016916" name="Sint Ursulasteeg 19" originalIdInSource="BAG:0546010000016916" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161777" lon="4.487135"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016916-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016916-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016917" name="Sint Ursulasteeg 21" originalIdInSource="BAG:0546010000016917" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161773" lon="4.487164"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016917-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016917-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016918" name="Sint Ursulasteeg 23" originalIdInSource="BAG:0546010000016918" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161724" lon="4.487163"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016918-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016918-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016919" name="Sint Ursulasteeg 25" originalIdInSource="BAG:0546010000016919" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161772" lon="4.487194"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016919-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016919-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016920" name="Sint Ursulasteeg 27" originalIdInSource="BAG:0546010000016920" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161722" lon="4.487192"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016920-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016920-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016922" name="Sint Ursulasteeg 7" originalIdInSource="BAG:0546010000016922" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161667" lon="4.487132"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016922-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016922-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016923" name="Sint Ursulasteeg 9" originalIdInSource="BAG:0546010000016923" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161596" lon="4.48713"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016923-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016923-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016931" name="Caeciliastraat 31" originalIdInSource="BAG:0546010000016931" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.16186" lon="4.487163"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016931-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016931-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016933" name="Caeciliastraat 33" originalIdInSource="BAG:0546010000016933" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161841" lon="4.48716"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016933-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016933-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016935" name="Caeciliastraat 35" originalIdInSource="BAG:0546010000016935" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161824" lon="4.487151"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016935-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016935-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056991" name="Sint Ursulasteeg 4" originalIdInSource="BAG:0546010000056991" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.16157" lon="4.487044"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056991-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056991-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059745" name="Elisabeth Gasthuishof 1" originalIdInSource="BAG:0546010000059745" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.162126" lon="4.487086"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059745-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059745-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059761" name="Elisabeth Gasthuishof 17" originalIdInSource="BAG:0546010000059761" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.162159" lon="4.48721"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059761-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059761-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059762" name="Elisabeth Gasthuishof 18" originalIdInSource="BAG:0546010000059762" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.162159" lon="4.487154"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059762-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059762-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059772" name="Elisabeth Gasthuishof 28" originalIdInSource="BAG:0546010000059772" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.162241" lon="4.487327"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059772-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059772-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059773" name="Elisabeth Gasthuishof 29" originalIdInSource="BAG:0546010000059773" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.162207" lon="4.487329"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059773-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059773-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068932" name="Sint Ursulasteeg 2" originalIdInSource="BAG:0546010000068932" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161466" lon="4.487042"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068932-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068932-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068933" name="Sint Ursulasteeg 2A" originalIdInSource="BAG:0546010000068933" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.16151" lon="4.487036"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068933-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068933-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071012" name="Elisabeth Gasthuishof 4A" originalIdInSource="BAG:0546010000071012" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.162061" lon="4.487249"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071012-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071012-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071013" name="Elisabeth Gasthuishof 4B" originalIdInSource="BAG:0546010000071013" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.162092" lon="4.487252"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071013-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071013-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071014" name="Elisabeth Gasthuishof 4C" originalIdInSource="BAG:0546010000071014" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.162081" lon="4.487299"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071014-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071014-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071015" name="Elisabeth Gasthuishof 4D" originalIdInSource="BAG:0546010000071015" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.162057" lon="4.48739"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071015-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071015-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071016" name="Elisabeth Gasthuishof 4E" originalIdInSource="BAG:0546010000071016" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.162056" lon="4.487442"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071016-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071016-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071017" name="Elisabeth Gasthuishof 4F" originalIdInSource="BAG:0546010000071017" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.162052" lon="4.487501"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071017-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071017-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071018" name="Elisabeth Gasthuishof 4G" originalIdInSource="BAG:0546010000071018" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.16205" lon="4.487554"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071018-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071018-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071019" name="Elisabeth Gasthuishof 4H" originalIdInSource="BAG:0546010000071019" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.162045" lon="4.487604"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071019-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071019-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071020" name="Elisabeth Gasthuishof 4K" originalIdInSource="BAG:0546010000071020" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.162041" lon="4.487665"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071020-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071020-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071021" name="Elisabeth Gasthuishof 4L" originalIdInSource="BAG:0546010000071021" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.162038" lon="4.487727"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071021-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071021-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071029" name="Caeciliastraat 16W" originalIdInSource="BAG:0546010000071029" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.161987" lon="4.487839"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071029-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071029-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084793" name="Elisabeth Gasthuishof 5" originalIdInSource="BAG:0546010000084793" power="4789.47">
          <geometry xsi:type="esdl:Point" lat="52.162181" lon="4.48727"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084793-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084793-p" multiplier="4789.47" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-MS" name="S04 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16160384" lon="4.487634456"/>
          <port xsi:type="esdl:InPort" id="S04-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K04-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-in K05-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S04" name="De Camp S04" description="Liander: capaciteit 400, gemeten piek 223 kW; 106 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002903-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16160384" lon="4.487634456"/>
          <port xsi:type="esdl:InPort" id="S04-in" name="InPort" carrier="elektriciteit" connectedTo="S04-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16160384" lon="4.487634456"/>
          <port xsi:type="esdl:InPort" id="S04-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S04-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000012925-in W-0546010000012926-in W-0546010000012927-in W-0546010000012928-in W-0546010000012929-in W-0546010000012930-in W-0546010000012931-in W-0546010000012933-in W-0546010000012934-in W-0546010000012935-in W-0546010000012936-in W-0546010000012937-in W-0546010000012938-in W-0546010000016716-in W-0546010000016717-in W-0546010000016718-in W-0546010000016723-in W-0546010000016724-in W-0546010000016885-in W-0546010000016886-in W-0546010000016887-in W-0546010000016888-in W-0546010000016894-in W-0546010000016895-in W-0546010000016896-in W-0546010000016897-in W-0546010000016898-in W-0546010000016899-in W-0546010000016900-in W-0546010000016901-in W-0546010000016904-in W-0546010000016905-in W-0546010000016906-in W-0546010000016907-in W-0546010000016911-in W-0546010000016924-in W-0546010000016925-in W-0546010000016926-in W-0546010000016927-in W-0546010000016928-in W-0546010000016932-in W-0546010000016934-in W-0546010000016936-in W-0546010000016937-in W-0546010000016938-in W-0546010000016939-in W-0546010000016940-in W-0546010000016941-in W-0546010000016942-in W-0546010000016943-in W-0546010000016944-in W-0546010000016945-in W-0546010000016946-in W-0546010000016947-in W-0546010000016948-in W-0546010000016949-in W-0546010000016950-in W-0546010000016951-in W-0546010000016952-in W-0546010000016953-in W-0546010000016954-in W-0546010000016955-in W-0546010000016956-in W-0546010000016957-in W-0546010000016958-in W-0546010000016959-in W-0546010000016960-in W-0546010000017133-in W-0546010000017134-in W-0546010000017135-in W-0546010000017136-in W-0546010000057189-in W-0546010000057190-in W-0546010000057191-in W-0546010000057192-in W-0546010000057193-in W-0546010000059743-in W-0546010000059744-in W-0546010000059750-in W-0546010000059751-in W-0546010000059752-in W-0546010000059753-in W-0546010000059759-in W-0546010000059770-in W-0546010000071022-in W-0546010000071023-in W-0546010000071024-in W-0546010000071025-in W-0546010000071026-in W-0546010000071027-in W-0546010000071028-in W-0546010000071307-in W-0546010000073479-in W-0546010000073480-in W-0546010000073775-in W-0546010000073776-in W-0546010000076281-in W-0546010000076282-in W-0546010000076283-in W-0546010000077633-in W-0546010000077634-in W-0546010000077635-in W-0546010000078927-in W-0546010000078928-in W-0546010000078929-in W-0546010000080268-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012925" name="Stevenshof 1" originalIdInSource="BAG:0546010000012925" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161208" lon="4.487785"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012925-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012925-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012926" name="Stevenshof 10" originalIdInSource="BAG:0546010000012926" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161544" lon="4.487723"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012926-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012926-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012927" name="Stevenshof 11" originalIdInSource="BAG:0546010000012927" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161584" lon="4.487724"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012927-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012927-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012928" name="Stevenshof 12" originalIdInSource="BAG:0546010000012928" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.16162" lon="4.48772"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012928-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012928-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012929" name="Stevenshof 13" originalIdInSource="BAG:0546010000012929" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161198" lon="4.487879"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012929-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012929-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012930" name="Stevenshof 14" originalIdInSource="BAG:0546010000012930" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.16125" lon="4.487869"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012930-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012930-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012931" name="Stevenshof 15" originalIdInSource="BAG:0546010000012931" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161279" lon="4.487865"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012931-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012931-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012933" name="Stevenshof 17" originalIdInSource="BAG:0546010000012933" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161304" lon="4.487939"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012933-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012933-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012934" name="Stevenshof 3" originalIdInSource="BAG:0546010000012934" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161256" lon="4.487775"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012934-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012934-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012935" name="Stevenshof 4" originalIdInSource="BAG:0546010000012935" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161323" lon="4.487762"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012935-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012935-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012936" name="Stevenshof 5" originalIdInSource="BAG:0546010000012936" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161358" lon="4.487755"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012936-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012936-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012937" name="Stevenshof 6" originalIdInSource="BAG:0546010000012937" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161413" lon="4.48775"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012937-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012937-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012938" name="Stevenshof 9" originalIdInSource="BAG:0546010000012938" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161514" lon="4.487726"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012938-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012938-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016716" name="Klooster 2" originalIdInSource="BAG:0546010000016716" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161653" lon="4.488037"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016716-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016716-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016717" name="Klooster 3" originalIdInSource="BAG:0546010000016717" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161548" lon="4.487912"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016717-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016717-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016718" name="Klooster 5" originalIdInSource="BAG:0546010000016718" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161503" lon="4.487915"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016718-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016718-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016723" name="Klooster 7" originalIdInSource="BAG:0546010000016723" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161457" lon="4.48793"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016723-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016723-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016724" name="Klooster 9" originalIdInSource="BAG:0546010000016724" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161408" lon="4.487944"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016724-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016724-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016885" name="Sionshof 10" originalIdInSource="BAG:0546010000016885" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161473" lon="4.488195"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016885-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016885-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016886" name="Sionshof 11" originalIdInSource="BAG:0546010000016886" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161466" lon="4.488263"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016886-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016886-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016887" name="Sionshof 12" originalIdInSource="BAG:0546010000016887" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161459" lon="4.488325"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016887-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016887-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016888" name="Sionshof 13" originalIdInSource="BAG:0546010000016888" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161453" lon="4.488362"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016888-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016888-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016894" name="Sionshof 5" originalIdInSource="BAG:0546010000016894" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161369" lon="4.488179"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016894-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016894-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016895" name="Sionshof 6" originalIdInSource="BAG:0546010000016895" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161394" lon="4.488072"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016895-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016895-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016896" name="Sionshof 8" originalIdInSource="BAG:0546010000016896" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161486" lon="4.48807"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016896-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016896-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016897" name="Sionshof 9" originalIdInSource="BAG:0546010000016897" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.16148" lon="4.488139"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016897-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016897-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016898" name="Sionsteeg 22" originalIdInSource="BAG:0546010000016898" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161572" lon="4.488498"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016898-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016898-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016899" name="Sionsteeg 24" originalIdInSource="BAG:0546010000016899" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161623" lon="4.488505"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016899-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016899-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016900" name="Sionsteeg 26" originalIdInSource="BAG:0546010000016900" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.16167" lon="4.488513"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016900-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016900-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016901" name="Sionsteeg 28" originalIdInSource="BAG:0546010000016901" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161722" lon="4.488521"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016901-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016901-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016904" name="Lange Lijsbethsteeg 10" originalIdInSource="BAG:0546010000016904" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162037" lon="4.488038"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016904-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016904-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016905" name="Lange Lijsbethsteeg 12" originalIdInSource="BAG:0546010000016905" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161991" lon="4.488043"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016905-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016905-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016906" name="Lange Lijsbethsteeg 14" originalIdInSource="BAG:0546010000016906" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161755" lon="4.48799"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016906-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016906-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016907" name="Lange Lijsbethsteeg 16" originalIdInSource="BAG:0546010000016907" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161713" lon="4.487985"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016907-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016907-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016911" name="Lange Lijsbethsteeg 8" originalIdInSource="BAG:0546010000016911" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162079" lon="4.488033"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016911-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016911-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016924" name="Caeciliastraat 18A" originalIdInSource="BAG:0546010000016924" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161962" lon="4.488265"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016924-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016924-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016925" name="Caeciliastraat 18B" originalIdInSource="BAG:0546010000016925" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.16196" lon="4.488311"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016925-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016925-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016926" name="Caeciliastraat 18C" originalIdInSource="BAG:0546010000016926" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161957" lon="4.488355"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016926-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016926-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016927" name="Caeciliastraat 18D" originalIdInSource="BAG:0546010000016927" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161978" lon="4.488288"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016927-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016927-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016928" name="Caeciliastraat 18E" originalIdInSource="BAG:0546010000016928" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161974" lon="4.488338"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016928-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016928-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016932" name="Caeciliastraat 31A" originalIdInSource="BAG:0546010000016932" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161846" lon="4.487275"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016932-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016932-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016934" name="Caeciliastraat 33A" originalIdInSource="BAG:0546010000016934" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161828" lon="4.487273"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016934-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016934-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016936" name="Caeciliastraat 35A" originalIdInSource="BAG:0546010000016936" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.16181" lon="4.487263"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016936-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016936-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016937" name="Caeciliastraat 37" originalIdInSource="BAG:0546010000016937" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.16183" lon="4.487384"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016937-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016937-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016938" name="Caeciliastraat 37A" originalIdInSource="BAG:0546010000016938" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161814" lon="4.487505"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016938-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016938-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016939" name="Caeciliastraat 39" originalIdInSource="BAG:0546010000016939" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161812" lon="4.48738"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016939-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016939-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016940" name="Caeciliastraat 39A" originalIdInSource="BAG:0546010000016940" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161796" lon="4.487501"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016940-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016940-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016941" name="Caeciliastraat 41" originalIdInSource="BAG:0546010000016941" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161795" lon="4.487368"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016941-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016941-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016942" name="Caeciliastraat 41A" originalIdInSource="BAG:0546010000016942" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161779" lon="4.487489"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016942-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016942-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016943" name="Caeciliastraat 43" originalIdInSource="BAG:0546010000016943" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161801" lon="4.487596"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016943-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016943-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016944" name="Caeciliastraat 43A" originalIdInSource="BAG:0546010000016944" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161786" lon="4.487717"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016944-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016944-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016945" name="Caeciliastraat 45" originalIdInSource="BAG:0546010000016945" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161784" lon="4.487586"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016945-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016945-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016946" name="Caeciliastraat 45A" originalIdInSource="BAG:0546010000016946" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161768" lon="4.487707"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016946-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016946-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016947" name="Caeciliastraat 47" originalIdInSource="BAG:0546010000016947" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161767" lon="4.48758"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016947-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016947-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016948" name="Caeciliastraat 47A" originalIdInSource="BAG:0546010000016948" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161751" lon="4.487701"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016948-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016948-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016949" name="Caeciliastraat 49" originalIdInSource="BAG:0546010000016949" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161895" lon="4.488092"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016949-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016949-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016950" name="Caeciliastraat 51" originalIdInSource="BAG:0546010000016950" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161876" lon="4.488095"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016950-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016950-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016951" name="Caeciliastraat 51A" originalIdInSource="BAG:0546010000016951" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161879" lon="4.48806"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016951-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016951-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016952" name="Caeciliastraat 53" originalIdInSource="BAG:0546010000016952" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.16186" lon="4.488094"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016952-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016952-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016953" name="Caeciliastraat 53A" originalIdInSource="BAG:0546010000016953" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161862" lon="4.48806"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016953-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016953-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016954" name="Caeciliastraat 55" originalIdInSource="BAG:0546010000016954" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161884" lon="4.488267"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016954-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016954-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016955" name="Caeciliastraat 57" originalIdInSource="BAG:0546010000016955" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161882" lon="4.488297"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016955-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016955-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016956" name="Caeciliastraat 59" originalIdInSource="BAG:0546010000016956" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.16187" lon="4.488476"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016956-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016956-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016957" name="Caeciliastraat 61" originalIdInSource="BAG:0546010000016957" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161857" lon="4.488434"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016957-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016957-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016958" name="Caeciliastraat 61A" originalIdInSource="BAG:0546010000016958" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161852" lon="4.48852"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016958-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016958-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016959" name="Caeciliastraat 63" originalIdInSource="BAG:0546010000016959" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161842" lon="4.488433"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016959-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016959-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016960" name="Caeciliastraat 63A" originalIdInSource="BAG:0546010000016960" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161837" lon="4.488518"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016960-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016960-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017133" name="Oude Vest 27A" originalIdInSource="BAG:0546010000017133" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162464" lon="4.48765"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017133-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017133-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017134" name="Oude Vest 29" originalIdInSource="BAG:0546010000017134" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162461" lon="4.487696"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017134-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017134-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017135" name="Oude Vest 31" originalIdInSource="BAG:0546010000017135" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162458" lon="4.487773"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017135-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017135-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017136" name="Oude Vest 33A" originalIdInSource="BAG:0546010000017136" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162449" lon="4.488039"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017136-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017136-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057189" name="Oude Vest 31E" originalIdInSource="BAG:0546010000057189" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162454" lon="4.48786"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057189-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057189-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057190" name="Oude Vest 31F" originalIdInSource="BAG:0546010000057190" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162438" lon="4.487859"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057190-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057190-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057191" name="Oude Vest 31G" originalIdInSource="BAG:0546010000057191" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162421" lon="4.487856"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057191-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057191-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057192" name="Oude Vest 31H" originalIdInSource="BAG:0546010000057192" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162403" lon="4.487852"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057192-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057192-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057193" name="Oude Vest 31K" originalIdInSource="BAG:0546010000057193" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162386" lon="4.48785"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057193-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057193-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059743" name="Oude Vest 19R" originalIdInSource="BAG:0546010000059743" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162435" lon="4.487506"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059743-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059743-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059744" name="Oude Vest 19S" originalIdInSource="BAG:0546010000059744" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162434" lon="4.487556"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059744-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059744-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059750" name="Elisabeth Gasthuishof 6" originalIdInSource="BAG:0546010000059750" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162316" lon="4.487618"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059750-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059750-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059751" name="Elisabeth Gasthuishof 7" originalIdInSource="BAG:0546010000059751" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162307" lon="4.487685"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059751-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059751-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059752" name="Elisabeth Gasthuishof 8" originalIdInSource="BAG:0546010000059752" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162311" lon="4.487738"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059752-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059752-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059753" name="Elisabeth Gasthuishof 9" originalIdInSource="BAG:0546010000059753" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162319" lon="4.487471"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059753-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059753-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059759" name="Elisabeth Gasthuishof 15" originalIdInSource="BAG:0546010000059759" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162372" lon="4.487548"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059759-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059759-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059770" name="Elisabeth Gasthuishof 26" originalIdInSource="BAG:0546010000059770" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162393" lon="4.487544"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059770-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059770-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071022" name="Elisabeth Gasthuishof 4M" originalIdInSource="BAG:0546010000071022" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.16209" lon="4.487802"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071022-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071022-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071023" name="Elisabeth Gasthuishof 4N" originalIdInSource="BAG:0546010000071023" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162128" lon="4.487845"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071023-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071023-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071024" name="Elisabeth Gasthuishof 4P" originalIdInSource="BAG:0546010000071024" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162155" lon="4.487839"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071024-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071024-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071025" name="Elisabeth Gasthuishof 4R" originalIdInSource="BAG:0546010000071025" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162191" lon="4.487831"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071025-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071025-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071026" name="Elisabeth Gasthuishof 4S" originalIdInSource="BAG:0546010000071026" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162216" lon="4.487823"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071026-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071026-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071027" name="Elisabeth Gasthuishof 4T" originalIdInSource="BAG:0546010000071027" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162246" lon="4.487821"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071027-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071027-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071028" name="Elisabeth Gasthuishof 4V" originalIdInSource="BAG:0546010000071028" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162276" lon="4.487833"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071028-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071028-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071307" name="Klooster 11" originalIdInSource="BAG:0546010000071307" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161564" lon="4.48798"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071307-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071307-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073479" name="Klooster 1" originalIdInSource="BAG:0546010000073479" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161622" lon="4.48788"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073479-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073479-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073480" name="Klooster 1A" originalIdInSource="BAG:0546010000073480" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161604" lon="4.487932"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073480-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073480-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073775" name="Stevenshof 16" originalIdInSource="BAG:0546010000073775" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161269" lon="4.487952"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073775-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073775-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073776" name="Stevenshof 16A" originalIdInSource="BAG:0546010000073776" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.161246" lon="4.487955"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073776-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073776-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076281" name="Lange Lijsbethsteeg 4" originalIdInSource="BAG:0546010000076281" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162151" lon="4.488022"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076281-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076281-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076282" name="Lange Lijsbethsteeg 4A" originalIdInSource="BAG:0546010000076282" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162171" lon="4.488056"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076282-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076282-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076283" name="Lange Lijsbethsteeg 4B" originalIdInSource="BAG:0546010000076283" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162172" lon="4.488086"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076283-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076283-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077633" name="Lange Lijsbethsteeg 6" originalIdInSource="BAG:0546010000077633" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162126" lon="4.488063"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077633-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077633-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077634" name="Lange Lijsbethsteeg 6A" originalIdInSource="BAG:0546010000077634" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162126" lon="4.488094"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077634-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077634-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077635" name="Lange Lijsbethsteeg 6B" originalIdInSource="BAG:0546010000077635" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.16213" lon="4.488122"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077635-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077635-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078927" name="Lange Lijsbethsteeg 2" originalIdInSource="BAG:0546010000078927" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162216" lon="4.48804"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078927-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078927-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078928" name="Lange Lijsbethsteeg 2A" originalIdInSource="BAG:0546010000078928" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162216" lon="4.488068"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078928-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078928-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078929" name="Lange Lijsbethsteeg 2B" originalIdInSource="BAG:0546010000078929" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162218" lon="4.488111"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078929-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078929-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080268" name="Elisabeth Gasthuishof 28A" originalIdInSource="BAG:0546010000080268" power="2103.77">
          <geometry xsi:type="esdl:Point" lat="52.162337" lon="4.487504"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080268-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080268-p" multiplier="2103.77" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-MS" name="S05 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16217192" lon="4.489515658"/>
          <port xsi:type="esdl:InPort" id="S05-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K05-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-in K06-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S05" name="De Camp S05" description="Liander: capaciteit 400, gemeten piek 75 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002885-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16217192" lon="4.489515658"/>
          <port xsi:type="esdl:InPort" id="S05-in" name="InPort" carrier="elektriciteit" connectedTo="S05-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16217192" lon="4.489515658"/>
          <port xsi:type="esdl:InPort" id="S05-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S05-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S05-VRAAG" name="Bestaande vraag S05 (0 woningen)" power="75000.0">
          <geometry xsi:type="esdl:Point" lat="52.162051919999996" lon="4.489515658"/>
          <port xsi:type="esdl:InPort" id="S05-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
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
          <port xsi:type="esdl:InPort" id="S06-in" name="InPort" carrier="elektriciteit" connectedTo="S06-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S06-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-LS" name="S06 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16217199" lon="4.489524426"/>
          <port xsi:type="esdl:InPort" id="S06-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S06-uit"/>
          <port xsi:type="esdl:OutPort" id="S06-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000005829-in W-0546010000012940-in W-0546010000012941-in W-0546010000012942-in W-0546010000012943-in W-0546010000012944-in W-0546010000012945-in W-0546010000012946-in W-0546010000012947-in W-0546010000012948-in W-0546010000012952-in W-0546010000012953-in W-0546010000016878-in W-0546010000016879-in W-0546010000016880-in W-0546010000016881-in W-0546010000016882-in W-0546010000016961-in W-0546010000016962-in W-0546010000016963-in W-0546010000016964-in W-0546010000016965-in W-0546010000017105-in W-0546010000017106-in W-0546010000017107-in W-0546010000017108-in W-0546010000017109-in W-0546010000017110-in W-0546010000017111-in W-0546010000017112-in W-0546010000017137-in W-0546010000017138-in W-0546010000017140-in W-0546010000017141-in W-0546010000017142-in W-0546010000017143-in W-0546010000017145-in W-0546010000017146-in W-0546010000017147-in W-0546010000017149-in W-0546010000017150-in W-0546010000057814-in W-0546010000060055-in W-0546010000060056-in W-0546010000060057-in W-0546010000065732-in W-0546010000066091-in W-0546010000067012-in W-0546010000067013-in W-0546010000067014-in W-0546010000067015-in W-0546010000078891-in W-0546010000078892-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005829" name="Groeneveldstichting 9" originalIdInSource="BAG:0546010000005829" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161945" lon="4.488768"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005829-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005829-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012940" name="Lange Mare 27" originalIdInSource="BAG:0546010000012940" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162314" lon="4.490027"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012940-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012940-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012941" name="Lange Mare 29" originalIdInSource="BAG:0546010000012941" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162315" lon="4.489982"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012941-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012941-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012942" name="Lange Mare 29A" originalIdInSource="BAG:0546010000012942" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.16226" lon="4.490015"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012942-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012942-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012943" name="Lange Mare 31" originalIdInSource="BAG:0546010000012943" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162205" lon="4.490049"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012943-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012943-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012944" name="Lange Mare 31A" originalIdInSource="BAG:0546010000012944" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162204" lon="4.490028"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012944-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012944-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012945" name="Lange Mare 33" originalIdInSource="BAG:0546010000012945" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.16216" lon="4.490064"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012945-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012945-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012946" name="Lange Mare 35" originalIdInSource="BAG:0546010000012946" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162115" lon="4.490072"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012946-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012946-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012947" name="Lange Mare 37" originalIdInSource="BAG:0546010000012947" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.16208" lon="4.490073"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012947-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012947-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012948" name="Lange Mare 39" originalIdInSource="BAG:0546010000012948" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162032" lon="4.490075"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012948-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012948-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012952" name="Lange Mare 53" originalIdInSource="BAG:0546010000012952" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161721" lon="4.490119"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012952-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012952-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012953" name="Lange Mare 55" originalIdInSource="BAG:0546010000012953" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161654" lon="4.490129"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012953-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012953-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016878" name="Vrouwenkerksteeg 51" originalIdInSource="BAG:0546010000016878" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161462" lon="4.489574"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016878-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016878-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016879" name="Vrouwenkerksteeg 53" originalIdInSource="BAG:0546010000016879" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161515" lon="4.489582"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016879-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016879-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016880" name="Vrouwenkerksteeg 55" originalIdInSource="BAG:0546010000016880" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161568" lon="4.48959"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016880-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016880-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016881" name="Vrouwenkerksteeg 57" originalIdInSource="BAG:0546010000016881" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161616" lon="4.489598"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016881-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016881-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016882" name="Vrouwenkerksteeg 59" originalIdInSource="BAG:0546010000016882" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161665" lon="4.489606"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016882-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016882-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016961" name="Caeciliastraat 73" originalIdInSource="BAG:0546010000016961" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161795" lon="4.489643"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016961-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016961-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016962" name="Caeciliastraat 75" originalIdInSource="BAG:0546010000016962" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161791" lon="4.489722"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016962-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016962-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016963" name="Caeciliastraat 75A" originalIdInSource="BAG:0546010000016963" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161773" lon="4.489722"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016963-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016963-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016964" name="Caeciliastraat 77" originalIdInSource="BAG:0546010000016964" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161786" lon="4.489783"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016964-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016964-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016965" name="Caeciliastraat 77A" originalIdInSource="BAG:0546010000016965" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161769" lon="4.489785"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016965-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016965-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017105" name="Groeneveldstichting 1" originalIdInSource="BAG:0546010000017105" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162306" lon="4.488742"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017105-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017105-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017106" name="Groeneveldstichting 2" originalIdInSource="BAG:0546010000017106" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162265" lon="4.488745"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017106-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017106-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017107" name="Groeneveldstichting 3" originalIdInSource="BAG:0546010000017107" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162206" lon="4.488749"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017107-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017107-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017108" name="Groeneveldstichting 4" originalIdInSource="BAG:0546010000017108" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162161" lon="4.488752"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017108-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017108-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017109" name="Groeneveldstichting 5" originalIdInSource="BAG:0546010000017109" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162107" lon="4.488756"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017109-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017109-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017110" name="Groeneveldstichting 6" originalIdInSource="BAG:0546010000017110" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162063" lon="4.488759"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017110-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017110-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017111" name="Groeneveldstichting 7" originalIdInSource="BAG:0546010000017111" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162012" lon="4.488763"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017111-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017111-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017112" name="Groeneveldstichting 8" originalIdInSource="BAG:0546010000017112" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161963" lon="4.488766"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017112-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017112-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017137" name="Oude Vest 33B" originalIdInSource="BAG:0546010000017137" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162446" lon="4.488107"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017137-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017137-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017138" name="Oude Vest 33D" originalIdInSource="BAG:0546010000017138" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.16244" lon="4.48827"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017138-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017138-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017140" name="Oude Vest 35" originalIdInSource="BAG:0546010000017140" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162436" lon="4.488419"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017140-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017140-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017141" name="Oude Vest 37" originalIdInSource="BAG:0546010000017141" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162425" lon="4.48866"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017141-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017141-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017142" name="Oude Vest 39" originalIdInSource="BAG:0546010000017142" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.16242" lon="4.488767"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017142-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017142-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017143" name="Oude Vest 41" originalIdInSource="BAG:0546010000017143" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162415" lon="4.488893"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017143-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017143-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017145" name="Oude Vest 47" originalIdInSource="BAG:0546010000017145" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.16238" lon="4.489628"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017145-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017145-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017146" name="Oude Vest 49" originalIdInSource="BAG:0546010000017146" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162374" lon="4.489757"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017146-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017146-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017147" name="Oude Vest 51" originalIdInSource="BAG:0546010000017147" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162369" lon="4.489846"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017147-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017147-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017149" name="Oude Vest 53" originalIdInSource="BAG:0546010000017149" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162365" lon="4.489927"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017149-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017149-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017150" name="Oude Vest 55" originalIdInSource="BAG:0546010000017150" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162362" lon="4.489997"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017150-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017150-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057814" name="Caeciliastraat 79" originalIdInSource="BAG:0546010000057814" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161756" lon="4.490073"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057814-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057814-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060055" name="Dolhuissteeg 7" originalIdInSource="BAG:0546010000060055" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161403" lon="4.489873"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060055-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060055-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060056" name="Dolhuissteeg 9" originalIdInSource="BAG:0546010000060056" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161409" lon="4.48979"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060056-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060056-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060057" name="Dolhuissteeg 11" originalIdInSource="BAG:0546010000060057" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161414" lon="4.489726"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060057-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060057-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065732" name="Vrouwenkerksteeg 47" originalIdInSource="BAG:0546010000065732" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161324" lon="4.489429"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065732-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065732-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066091" name="Dolhuissteeg 12" originalIdInSource="BAG:0546010000066091" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161355" lon="4.48976"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066091-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066091-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067012" name="Dolhuissteeg 14" originalIdInSource="BAG:0546010000067012" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161369" lon="4.48966"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067012-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067012-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067013" name="Vrouwenkerksteeg 49" originalIdInSource="BAG:0546010000067013" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161361" lon="4.489477"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067013-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067013-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067014" name="Vrouwenkerksteeg 49A" originalIdInSource="BAG:0546010000067014" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.161355" lon="4.489493"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067014-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067014-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067015" name="Vrouwenkerksteeg 49B" originalIdInSource="BAG:0546010000067015" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.16135" lon="4.489508"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067015-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067015-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078891" name="Lange Mare 39A" originalIdInSource="BAG:0546010000078891" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162033" lon="4.49002"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078891-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078891-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078892" name="Lange Mare 39B" originalIdInSource="BAG:0546010000078892" power="1773.58">
          <geometry xsi:type="esdl:Point" lat="52.162036" lon="4.489981"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078892-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078892-p" multiplier="1773.58" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-MS" name="S07 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16107088" lon="4.488750807"/>
          <port xsi:type="esdl:InPort" id="S07-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K07-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-in K08-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S07" name="De Camp S07" description="Liander: capaciteit 400, gemeten piek 175 kW; 94 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="9016277-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16107088" lon="4.488750807"/>
          <port xsi:type="esdl:InPort" id="S07-in" name="InPort" carrier="elektriciteit" connectedTo="S07-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-LS" name="S07 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16107088" lon="4.488750807"/>
          <port xsi:type="esdl:InPort" id="S07-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S07-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000012605-in W-0546010000012655-in W-0546010000012656-in W-0546010000012657-in W-0546010000012663-in W-0546010000012667-in W-0546010000012669-in W-0546010000012671-in W-0546010000012673-in W-0546010000012675-in W-0546010000012677-in W-0546010000012678-in W-0546010000012679-in W-0546010000012680-in W-0546010000012853-in W-0546010000012854-in W-0546010000012856-in W-0546010000012858-in W-0546010000012865-in W-0546010000012867-in W-0546010000016694-in W-0546010000016695-in W-0546010000016704-in W-0546010000016713-in W-0546010000016714-in W-0546010000016857-in W-0546010000016862-in W-0546010000016864-in W-0546010000016865-in W-0546010000016867-in W-0546010000016869-in W-0546010000016870-in W-0546010000016871-in W-0546010000016872-in W-0546010000016873-in W-0546010000016874-in W-0546010000016875-in W-0546010000016876-in W-0546010000016877-in W-0546010000016883-in W-0546010000016884-in W-0546010000016889-in W-0546010000016890-in W-0546010000016891-in W-0546010000016892-in W-0546010000016893-in W-0546010000016902-in W-0546010000016903-in W-0546010000055446-in W-0546010000055447-in W-0546010000055448-in W-0546010000055450-in W-0546010000059333-in W-0546010000060029-in W-0546010000064877-in W-0546010000064878-in W-0546010000064879-in W-0546010000064880-in W-0546010000065720-in W-0546010000065721-in W-0546010000065731-in W-0546010000066087-in W-0546010000066088-in W-0546010000066089-in W-0546010000066090-in W-0546010000066092-in W-0546010000067597-in W-0546010000067598-in W-0546010000070979-in W-0546010000070980-in W-0546010000071180-in W-0546010000071181-in W-0546010000071182-in W-0546010000071183-in W-0546010000073785-in W-0546010000074832-in W-0546010000074833-in W-0546010000076002-in W-0546010000076003-in W-0546010000076004-in W-0546010000076129-in W-0546010000077839-in W-0546010000077840-in W-0546010000084054-in W-0546010000084055-in W-0546010000084056-in W-0546010000084057-in W-0546010000084058-in W-0546010000084059-in W-0546010000084060-in W-0546010000084303-in W-0546010000084834-in W-0546010000084835-in W-0546010000085900-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012605" name="Haarlemmerstraat 47B" originalIdInSource="BAG:0546010000012605" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.16116" lon="4.487392"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012605-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012605-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012655" name="Haarlemmerstraat 43A" originalIdInSource="BAG:0546010000012655" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161198" lon="4.487296"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012655-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012655-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012656" name="Haarlemmerstraat 43B" originalIdInSource="BAG:0546010000012656" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161213" lon="4.487254"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012656-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012656-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012657" name="Haarlemmerstraat 43C" originalIdInSource="BAG:0546010000012657" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161182" lon="4.487344"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012657-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012657-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012663" name="Haarlemmerstraat 67A" originalIdInSource="BAG:0546010000012663" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160926" lon="4.488262"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012663-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012663-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012667" name="Haarlemmerstraat 73C" originalIdInSource="BAG:0546010000012667" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160837" lon="4.488585"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012667-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012667-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012669" name="Haarlemmerstraat 73E" originalIdInSource="BAG:0546010000012669" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160823" lon="4.488574"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012669-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012669-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012671" name="Haarlemmerstraat 73G" originalIdInSource="BAG:0546010000012671" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160836" lon="4.488635"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012671-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012671-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012673" name="Haarlemmerstraat 73J" originalIdInSource="BAG:0546010000012673" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160825" lon="4.488624"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012673-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012673-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012675" name="Haarlemmerstraat 73L" originalIdInSource="BAG:0546010000012675" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160811" lon="4.488614"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012675-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012675-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012677" name="Haarlemmerstraat 73N" originalIdInSource="BAG:0546010000012677" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.1608" lon="4.488577"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012677-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012677-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012678" name="Haarlemmerstraat 73P" originalIdInSource="BAG:0546010000012678" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160788" lon="4.488566"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012678-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012678-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012679" name="Haarlemmerstraat 73R" originalIdInSource="BAG:0546010000012679" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160777" lon="4.488556"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012679-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012679-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012680" name="Haarlemmerstraat 73S" originalIdInSource="BAG:0546010000012680" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160765" lon="4.488548"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012680-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012680-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012853" name="Haarlemmerstraat 44A" originalIdInSource="BAG:0546010000012853" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161275" lon="4.487489"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012853-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012853-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012854" name="Haarlemmerstraat 46A" originalIdInSource="BAG:0546010000012854" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161249" lon="4.487593"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012854-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012854-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012856" name="Haarlemmerstraat 48A" originalIdInSource="BAG:0546010000012856" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161225" lon="4.487686"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012856-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012856-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012858" name="Haarlemmerstraat 54A" originalIdInSource="BAG:0546010000012858" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161121" lon="4.488099"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012858-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012858-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012865" name="Vrouwenkerksteeg 1" originalIdInSource="BAG:0546010000012865" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160994" lon="4.488738"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012865-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012865-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012867" name="Haarlemmerstraat 68" originalIdInSource="BAG:0546010000012867" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160869" lon="4.488913"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012867-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012867-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016694" name="Lange Sint Agnietenstraat 1" originalIdInSource="BAG:0546010000016694" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161353" lon="4.488557"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016694-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016694-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016695" name="Lange Sint Agnietenstraat 3" originalIdInSource="BAG:0546010000016695" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.16134" lon="4.488633"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016695-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016695-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016704" name="Lange Sint Agnietenstraat 5" originalIdInSource="BAG:0546010000016704" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161328" lon="4.488711"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016704-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016704-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016713" name="Lange Sint Agnietenstraat 7" originalIdInSource="BAG:0546010000016713" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161319" lon="4.488781"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016713-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016713-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016714" name="Lange Sint Agnietenstraat 9" originalIdInSource="BAG:0546010000016714" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161308" lon="4.488867"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016714-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016714-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016857" name="Vrouwenkerkhof 11" originalIdInSource="BAG:0546010000016857" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161088" lon="4.489233"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016857-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016857-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016862" name="Vrouwenkerkhof 3" originalIdInSource="BAG:0546010000016862" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160936" lon="4.48934"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016862-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016862-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016864" name="Vrouwenkerkhof 5" originalIdInSource="BAG:0546010000016864" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.16097" lon="4.489316"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016864-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016864-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016865" name="Vrouwenkerkhof 7" originalIdInSource="BAG:0546010000016865" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161009" lon="4.489288"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016865-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016865-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016867" name="Vrouwenkerkhof 9" originalIdInSource="BAG:0546010000016867" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161052" lon="4.489259"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016867-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016867-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016869" name="Vrouwenkerksteeg 11" originalIdInSource="BAG:0546010000016869" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161112" lon="4.489015"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016869-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016869-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016870" name="Vrouwenkerksteeg 13" originalIdInSource="BAG:0546010000016870" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161131" lon="4.489062"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016870-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016870-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016871" name="Vrouwenkerksteeg 15" originalIdInSource="BAG:0546010000016871" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161146" lon="4.489101"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016871-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016871-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016872" name="Vrouwenkerksteeg 17" originalIdInSource="BAG:0546010000016872" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160898" lon="4.48906"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016872-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016872-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016873" name="Vrouwenkerksteeg 19" originalIdInSource="BAG:0546010000016873" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160879" lon="4.489138"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016873-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016873-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016874" name="Vrouwenkerksteeg 2" originalIdInSource="BAG:0546010000016874" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160989" lon="4.48861"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016874-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016874-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016875" name="Vrouwenkerksteeg 21" originalIdInSource="BAG:0546010000016875" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160871" lon="4.489045"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016875-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016875-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016876" name="Vrouwenkerksteeg 23" originalIdInSource="BAG:0546010000016876" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160851" lon="4.489121"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016876-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016876-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016877" name="Vrouwenkerksteeg 2A" originalIdInSource="BAG:0546010000016877" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160999" lon="4.488595"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016877-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016877-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016883" name="Vrouwenkerksteeg 9" originalIdInSource="BAG:0546010000016883" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161095" lon="4.48897"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016883-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016883-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016884" name="Sionshof 1" originalIdInSource="BAG:0546010000016884" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161401" lon="4.488397"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016884-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016884-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016889" name="Sionshof 14" originalIdInSource="BAG:0546010000016889" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161451" lon="4.488487"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016889-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016889-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016890" name="Sionshof 15" originalIdInSource="BAG:0546010000016890" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161414" lon="4.488467"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016890-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016890-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016891" name="Sionshof 2" originalIdInSource="BAG:0546010000016891" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161363" lon="4.488379"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016891-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016891-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016892" name="Sionshof 4" originalIdInSource="BAG:0546010000016892" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161366" lon="4.488268"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016892-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016892-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016893" name="Vrouwenkerksteeg 7A" originalIdInSource="BAG:0546010000016893" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161058" lon="4.488937"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016893-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016893-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016902" name="Sionsteeg 3" originalIdInSource="BAG:0546010000016902" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161152" lon="4.488428"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016902-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016902-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016903" name="Sionsteeg 5" originalIdInSource="BAG:0546010000016903" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161195" lon="4.488451"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016903-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016903-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055446" name="Apothekersdijk 26E" originalIdInSource="BAG:0546010000055446" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.16105" lon="4.487512"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055446-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055446-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055447" name="Apothekersdijk 26D" originalIdInSource="BAG:0546010000055447" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161078" lon="4.487529"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055447-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055447-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055448" name="Apothekersdijk 26C" originalIdInSource="BAG:0546010000055448" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.16111" lon="4.48754"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055448-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055448-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055450" name="Haarlemmerstraat 47A" originalIdInSource="BAG:0546010000055450" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161173" lon="4.4874"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055450-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055450-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059333" name="Jacob van Rijndorpplaats 2" originalIdInSource="BAG:0546010000059333" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161395" lon="4.487344"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059333-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059333-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060029" name="Haarlemmerstraat 67B" originalIdInSource="BAG:0546010000060029" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160911" lon="4.488253"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060029-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060029-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064877" name="Vrouwenkerkhof 12" originalIdInSource="BAG:0546010000064877" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161225" lon="4.489717"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064877-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064877-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064878" name="Vrouwenkerkhof 12A" originalIdInSource="BAG:0546010000064878" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161214" lon="4.48975"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064878-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064878-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064879" name="Dolhuissteeg 10" originalIdInSource="BAG:0546010000064879" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161337" lon="4.48983"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064879-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064879-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064880" name="Dolhuissteeg 10A" originalIdInSource="BAG:0546010000064880" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161323" lon="4.489811"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064880-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064880-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065720" name="Vrouwenkerkhof 6" originalIdInSource="BAG:0546010000065720" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161282" lon="4.489521"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065720-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065720-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065721" name="Vrouwenkerkhof 6A" originalIdInSource="BAG:0546010000065721" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161299" lon="4.489537"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065721-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065721-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065731" name="Vrouwenkerkhof 2" originalIdInSource="BAG:0546010000065731" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161305" lon="4.489426"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065731-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065731-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066087" name="Vrouwenkerkhof 8" originalIdInSource="BAG:0546010000066087" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161261" lon="4.489601"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066087-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066087-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066088" name="Vrouwenkerkhof 10" originalIdInSource="BAG:0546010000066088" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161239" lon="4.489659"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066088-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066088-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066089" name="Vrouwenkerkhof 10A" originalIdInSource="BAG:0546010000066089" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161272" lon="4.489613"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066089-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066089-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066090" name="Vrouwenkerkhof 10B" originalIdInSource="BAG:0546010000066090" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161253" lon="4.489674"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066090-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066090-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066092" name="Dolhuissteeg 12A" originalIdInSource="BAG:0546010000066092" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161338" lon="4.489752"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066092-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066092-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067597" name="Haarlemmerstraat 54C" originalIdInSource="BAG:0546010000067597" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.16114" lon="4.488212"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067597-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067597-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067598" name="Haarlemmerstraat 54D" originalIdInSource="BAG:0546010000067598" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.16117" lon="4.48822"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067598-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067598-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000070979" name="Haarlemmerstraat 49A" originalIdInSource="BAG:0546010000070979" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161135" lon="4.487468"/>
          <port xsi:type="esdl:InPort" id="W-0546010000070979-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000070979-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000070980" name="Haarlemmerstraat 49B" originalIdInSource="BAG:0546010000070980" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161112" lon="4.487457"/>
          <port xsi:type="esdl:InPort" id="W-0546010000070980-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000070980-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071180" name="Sionsteeg 1" originalIdInSource="BAG:0546010000071180" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161098" lon="4.488439"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071180-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071180-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071181" name="Sionsteeg 1A" originalIdInSource="BAG:0546010000071181" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.16108" lon="4.488429"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071181-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071181-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071182" name="Sionsteeg 1B" originalIdInSource="BAG:0546010000071182" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161093" lon="4.488403"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071182-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071182-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071183" name="Sionsteeg 1C" originalIdInSource="BAG:0546010000071183" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161071" lon="4.488398"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071183-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071183-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073785" name="Vrouwenkerkkoorstraat 2A" originalIdInSource="BAG:0546010000073785" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161148" lon="4.48992"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073785-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073785-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074832" name="Haarlemmerstraat 53B" originalIdInSource="BAG:0546010000074832" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161025" lon="4.487781"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074832-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074832-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074833" name="Haarlemmerstraat 53C" originalIdInSource="BAG:0546010000074833" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161061" lon="4.487713"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074833-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074833-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076002" name="Vrouwenkerkhof 14" originalIdInSource="BAG:0546010000076002" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161185" lon="4.489812"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076002-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076002-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076003" name="Vrouwenkerkhof 14A" originalIdInSource="BAG:0546010000076003" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161205" lon="4.489819"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076003-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076003-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076004" name="Vrouwenkerkhof 14B" originalIdInSource="BAG:0546010000076004" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161227" lon="4.489825"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076004-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076004-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076129" name="Apothekersdijk 25E" originalIdInSource="BAG:0546010000076129" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161062" lon="4.487407"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076129-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076129-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077839" name="Haarlemmerstraat 63A" originalIdInSource="BAG:0546010000077839" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160954" lon="4.488078"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077839-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077839-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077840" name="Haarlemmerstraat 63B" originalIdInSource="BAG:0546010000077840" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.16093" lon="4.488067"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077840-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077840-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084054" name="Apothekersdijk 26F" originalIdInSource="BAG:0546010000084054" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161048" lon="4.487592"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084054-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084054-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084055" name="Apothekersdijk 26G" originalIdInSource="BAG:0546010000084055" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.16107" lon="4.4876"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084055-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084055-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084056" name="Apothekersdijk 26H" originalIdInSource="BAG:0546010000084056" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161097" lon="4.487607"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084056-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084056-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084057" name="Apothekersdijk 26K" originalIdInSource="BAG:0546010000084057" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160958" lon="4.487644"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084057-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084057-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084058" name="Apothekersdijk 26L" originalIdInSource="BAG:0546010000084058" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160973" lon="4.487572"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084058-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084058-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084059" name="Apothekersdijk 26M" originalIdInSource="BAG:0546010000084059" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.16098" lon="4.487653"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084059-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084059-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084060" name="Apothekersdijk 26N" originalIdInSource="BAG:0546010000084060" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161006" lon="4.487582"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084060-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084060-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084303" name="Dolhuissteeg 2A" originalIdInSource="BAG:0546010000084303" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.16129" lon="4.489965"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084303-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084303-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084834" name="Haarlemmerstraat 66" originalIdInSource="BAG:0546010000084834" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.16094" lon="4.488789"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084834-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084834-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084835" name="Haarlemmerstraat 66B" originalIdInSource="BAG:0546010000084835" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.160935" lon="4.488816"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084835-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084835-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000085900" name="Korte Sint Agnietenstraat 3" originalIdInSource="BAG:0546010000085900" power="1861.7">
          <geometry xsi:type="esdl:Point" lat="52.161172" lon="4.488583"/>
          <port xsi:type="esdl:InPort" id="W-0546010000085900-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000085900-p" multiplier="1861.7" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-MS" name="S08 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16261485" lon="4.490957643"/>
          <port xsi:type="esdl:InPort" id="S08-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K08-uit"/>
          <port xsi:type="esdl:OutPort" id="S08-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-in K09-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S08" name="De Camp S08" description="Liander: capaciteit 400, gemeten piek 243 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002884-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16261485" lon="4.490957643"/>
          <port xsi:type="esdl:InPort" id="S08-in" name="InPort" carrier="elektriciteit" connectedTo="S08-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S08-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-LS" name="S08 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16261485" lon="4.490957643"/>
          <port xsi:type="esdl:InPort" id="S08-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S08-uit"/>
          <port xsi:type="esdl:OutPort" id="S08-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S08-VRAAG" name="Bestaande vraag S08 (0 woningen)" power="243000.0">
          <geometry xsi:type="esdl:Point" lat="52.162494849999995" lon="4.490957643"/>
          <port xsi:type="esdl:InPort" id="S08-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S08-LS-uit">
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
          <port xsi:type="esdl:InPort" id="S09-in" name="InPort" carrier="elektriciteit" connectedTo="S09-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S09-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S09-LS" name="S09 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.1594376" lon="4.485418329"/>
          <port xsi:type="esdl:InPort" id="S09-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S09-uit"/>
          <port xsi:type="esdl:OutPort" id="S09-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S09-VRAAG" name="Bestaande vraag S09 (0 woningen)" power="193000.0">
          <geometry xsi:type="esdl:Point" lat="52.159317599999994" lon="4.485418329"/>
          <port xsi:type="esdl:InPort" id="S09-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S09-LS-uit">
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
          <port xsi:type="esdl:InPort" id="S10-in" name="InPort" carrier="elektriciteit" connectedTo="S10-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S10-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S10-LS" name="S10 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15837361" lon="4.483928902"/>
          <port xsi:type="esdl:InPort" id="S10-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S10-uit"/>
          <port xsi:type="esdl:OutPort" id="S10-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S10-VRAAG" name="Bestaande vraag S10 (0 woningen)" power="108000.0">
          <geometry xsi:type="esdl:Point" lat="52.158253609999996" lon="4.483928902"/>
          <port xsi:type="esdl:InPort" id="S10-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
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
          <port xsi:type="esdl:InPort" id="S11-in" name="InPort" carrier="elektriciteit" connectedTo="S11-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S11-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-LS" name="S11 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16052726" lon="4.485864592"/>
          <port xsi:type="esdl:InPort" id="S11-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S11-uit"/>
          <port xsi:type="esdl:OutPort" id="S11-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S11-VRAAG" name="Bestaande vraag S11 (0 woningen)" power="112000.0">
          <geometry xsi:type="esdl:Point" lat="52.16040726" lon="4.485864592"/>
          <port xsi:type="esdl:InPort" id="S11-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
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
          <port xsi:type="esdl:InPort" id="S12-in" name="InPort" carrier="elektriciteit" connectedTo="S12-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S12-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-LS" name="S12 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16013172" lon="4.488114389"/>
          <port xsi:type="esdl:InPort" id="S12-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S12-uit"/>
          <port xsi:type="esdl:OutPort" id="S12-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S12-VRAAG" name="Bestaande vraag S12 (0 woningen)" power="122000.0">
          <geometry xsi:type="esdl:Point" lat="52.16001172" lon="4.488114389"/>
          <port xsi:type="esdl:InPort" id="S12-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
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
          <port xsi:type="esdl:OutPort" id="K01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K02-in" name="InPort" carrier="elektriciteit" connectedTo="S01-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K03-in" name="InPort" carrier="elektriciteit" connectedTo="S02-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K04-in" name="InPort" carrier="elektriciteit" connectedTo="S03-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K05-in" name="InPort" carrier="elektriciteit" connectedTo="S04-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K06" name="Ringkabel 6" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.162172" lon="4.489516"/>
            <point xsi:type="esdl:Point" lat="52.162154" lon="4.489539"/>
            <point xsi:type="esdl:Point" lat="52.162172" lon="4.489524"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K06-in" name="InPort" carrier="elektriciteit" connectedTo="S05-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K06-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K07-in" name="InPort" carrier="elektriciteit" connectedTo="S06-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K07-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K08-in" name="InPort" carrier="elektriciteit" connectedTo="S07-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K08-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K09-in" name="InPort" carrier="elektriciteit" connectedTo="S08-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K09-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K10-in" name="InPort" carrier="elektriciteit" connectedTo="S09-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K10-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K11-in" name="InPort" carrier="elektriciteit" connectedTo="S10-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K11-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K12-in" name="InPort" carrier="elektriciteit" connectedTo="S11-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K12-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-MS-in"/>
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
          <port xsi:type="esdl:InPort" id="K13-in" name="InPort" carrier="elektriciteit" connectedTo="S12-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K13-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
      </area>
      <asset xsi:type="esdl:Import" id="NET-HS" name="Net 50 kV" power="40000000.0">
        <geometry xsi:type="esdl:Point" lat="52.1679465" lon="4.4931732"/>
        <port xsi:type="esdl:OutPort" id="NET-HS-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-T1-in OS-T2-in"/>
      </asset>
      <asset xsi:type="esdl:Bus" id="OS-MS-RAIL" name="OS Leiden Noord 10 kV-rail" voltage="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1675465" lon="4.4931732"/>
        <port xsi:type="esdl:InPort" id="OS-MS-RAIL-in" name="InPort" carrier="elektriciteit" connectedTo="OS-T1-uit OS-T2-uit K13-uit"/>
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

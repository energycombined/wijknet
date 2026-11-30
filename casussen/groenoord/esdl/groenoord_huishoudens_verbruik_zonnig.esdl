<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="Groenoord Leiden (huishoudens_kaal, zonnigste week 20-26 april 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (straling KNMI, zelfde jaar). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="ae09a23a-56c9-4f69-8e4a-468c8d3ba9db">
  <instance xsi:type="esdl:Instance" id="29f80c38-3a8d-40bc-aa2c-5a3ea4bf69ef" name="Instance">
    <area xsi:type="esdl:Area" id="a71d79f5-41bb-41c1-ae03-5538ed4d959b" name="Leiden">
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
          <port xsi:type="esdl:OutPort" id="S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000063328-in W-0546010000063329-in W-0546010000063331-in W-0546010000063332-in W-0546010000063333-in W-0546010000063334-in W-0546010000063335-in W-0546010000063336-in W-0546010000063337-in W-0546010000063338-in W-0546010000063339-in W-0546010000063340-in W-0546010000063341-in W-0546010000063342-in W-0546010000063343-in W-0546010000063344-in W-0546010000063345-in W-0546010000063346-in W-0546010000063347-in W-0546010000063348-in W-0546010000063349-in W-0546010000063350-in W-0546010000063351-in W-0546010000063352-in W-0546010000063353-in W-0546010000063354-in W-0546010000063356-in W-0546010000063360-in W-0546010000063361-in W-0546010000063362-in W-0546010000063363-in W-0546010000063364-in W-0546010000063365-in W-0546010000063366-in W-0546010000063367-in W-0546010000063368-in W-0546010000063369-in W-0546010000063370-in W-0546010000063371-in W-0546010000063372-in W-0546010000063373-in W-0546010000063374-in W-0546010000063375-in W-0546010000063376-in W-0546010000063377-in W-0546010000063378-in W-0546010000063379-in W-0546010000063380-in W-0546010000063381-in W-0546010000063382-in W-0546010000063394-in W-0546010000063395-in W-0546010000063396-in W-0546010000063397-in W-0546010000063398-in W-0546010000063399-in W-0546010000063400-in W-0546010000063401-in W-0546010000063402-in W-0546010000063403-in W-0546010000063404-in W-0546010000063405-in W-0546010000063406-in W-0546010000063407-in W-0546010000063408-in W-0546010000063409-in W-0546010000063410-in W-0546010000063411-in W-0546010000063412-in W-0546010000063413-in W-0546010000063414-in W-0546010000063415-in W-0546010000063418-in W-0546010000063419-in W-0546010000063420-in W-0546010000063421-in W-0546010000063422-in W-0546010000063423-in W-0546010000063424-in W-0546010000063425-in W-0546010000064555-in W-0546010000064556-in W-0546010000064557-in W-0546010000064558-in W-0546010000064559-in W-0546010000064560-in W-0546010000064561-in W-0546010000064562-in W-0546010000064563-in W-0546010000064564-in W-0546010000064565-in W-0546010000073750-in W-0546010000073751-in W-0546010000073752-in W-0546010000073753-in W-0546010000073754-in W-0546010000073755-in W-0546010000075188-in W-0546010000075189-in W-0546010000075190-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063328" name="Leidatoweg 2" originalIdInSource="BAG:0546010000063328" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.169911" lon="4.495628"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063328-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063328-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063329" name="Leidatoweg 4" originalIdInSource="BAG:0546010000063329" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.169961" lon="4.495747"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063329-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063329-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063331" name="Leidatoweg 8" originalIdInSource="BAG:0546010000063331" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170092" lon="4.495919"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063331-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063331-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063332" name="Leidatoweg 10" originalIdInSource="BAG:0546010000063332" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170168" lon="4.495918"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063332-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063332-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063333" name="Leidatoweg 12" originalIdInSource="BAG:0546010000063333" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170234" lon="4.495916"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063333-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063333-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063334" name="Leidatoweg 14" originalIdInSource="BAG:0546010000063334" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170299" lon="4.495907"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063334-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063334-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063335" name="Leidatoweg 16" originalIdInSource="BAG:0546010000063335" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170369" lon="4.495909"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063335-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063335-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063336" name="Leidatoweg 18" originalIdInSource="BAG:0546010000063336" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170439" lon="4.495903"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063336-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063336-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063337" name="Leidatoweg 20" originalIdInSource="BAG:0546010000063337" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170506" lon="4.495898"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063337-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063337-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063338" name="Stedenspelstraat 13" originalIdInSource="BAG:0546010000063338" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.1705" lon="4.495535"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063338-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063338-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063339" name="Stedenspelstraat 11" originalIdInSource="BAG:0546010000063339" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170432" lon="4.495538"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063339-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063339-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063340" name="Stedenspelstraat 7" originalIdInSource="BAG:0546010000063340" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170295" lon="4.495543"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063340-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063340-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063341" name="Stedenspelstraat 5" originalIdInSource="BAG:0546010000063341" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170228" lon="4.495548"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063341-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063341-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063342" name="Stedenspelstraat 3" originalIdInSource="BAG:0546010000063342" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.17016" lon="4.495554"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063342-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063342-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063343" name="Stedenspelstraat 1" originalIdInSource="BAG:0546010000063343" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170092" lon="4.495558"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063343-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063343-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063344" name="Stedenspelstraat 9" originalIdInSource="BAG:0546010000063344" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170366" lon="4.495541"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063344-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063344-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063345" name="Veehalstraat 15" originalIdInSource="BAG:0546010000063345" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.1707" lon="4.495545"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063345-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063345-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063346" name="Veehalstraat 17" originalIdInSource="BAG:0546010000063346" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170702" lon="4.495627"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063346-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063346-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063347" name="Veehalstraat 19" originalIdInSource="BAG:0546010000063347" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170708" lon="4.495708"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063347-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063347-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063348" name="Veehalstraat 21" originalIdInSource="BAG:0546010000063348" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170711" lon="4.495783"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063348-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063348-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063349" name="Veehalstraat 23" originalIdInSource="BAG:0546010000063349" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170709" lon="4.495872"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063349-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063349-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063350" name="Zaalsportstraat 13" originalIdInSource="BAG:0546010000063350" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171564" lon="4.495249"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063350-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063350-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063351" name="Zaalsportstraat 15" originalIdInSource="BAG:0546010000063351" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171549" lon="4.495346"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063351-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063351-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063352" name="Zaalsportstraat 17" originalIdInSource="BAG:0546010000063352" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171539" lon="4.495433"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063352-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063352-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063353" name="Zaalsportstraat 19" originalIdInSource="BAG:0546010000063353" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171533" lon="4.495506"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063353-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063353-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063354" name="Zaalsportstraat 21" originalIdInSource="BAG:0546010000063354" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171513" lon="4.495593"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063354-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063354-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063356" name="Taptadestraat 7" originalIdInSource="BAG:0546010000063356" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171288" lon="4.49524"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063356-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063356-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063360" name="Leidatoweg 32" originalIdInSource="BAG:0546010000063360" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.17131" lon="4.495624"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063360-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063360-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063361" name="Leidatoweg 30" originalIdInSource="BAG:0546010000063361" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171248" lon="4.495627"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063361-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063361-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063362" name="Leidatoweg 28" originalIdInSource="BAG:0546010000063362" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171182" lon="4.495633"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063362-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063362-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063363" name="Leidatoweg 26" originalIdInSource="BAG:0546010000063363" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171119" lon="4.495636"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063363-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063363-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063364" name="Leidatoweg 24" originalIdInSource="BAG:0546010000063364" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171037" lon="4.495628"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063364-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063364-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063365" name="Leidatoweg 22" originalIdInSource="BAG:0546010000063365" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170966" lon="4.495535"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063365-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063365-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063366" name="Veehalstraat 16" originalIdInSource="BAG:0546010000063366" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170891" lon="4.495393"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063366-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063366-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063367" name="Veehalstraat 14" originalIdInSource="BAG:0546010000063367" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170887" lon="4.495291"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063367-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063367-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063368" name="Veehalstraat 1" originalIdInSource="BAG:0546010000063368" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170681" lon="4.49469"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063368-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063368-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063369" name="Veehalstraat 3" originalIdInSource="BAG:0546010000063369" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170681" lon="4.494788"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063369-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063369-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063370" name="Veehalstraat 5" originalIdInSource="BAG:0546010000063370" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170686" lon="4.494873"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063370-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063370-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063371" name="Veehalstraat 7" originalIdInSource="BAG:0546010000063371" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170688" lon="4.494954"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063371-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063371-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063372" name="Veehalstraat 9" originalIdInSource="BAG:0546010000063372" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170689" lon="4.495037"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063372-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063372-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063373" name="Veehalstraat 11" originalIdInSource="BAG:0546010000063373" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170689" lon="4.495119"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063373-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063373-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063374" name="Veehalstraat 13" originalIdInSource="BAG:0546010000063374" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170692" lon="4.495206"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063374-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063374-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063375" name="Evenementenlaan 37" originalIdInSource="BAG:0546010000063375" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170496" lon="4.494716"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063375-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063375-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063376" name="Evenementenlaan 35" originalIdInSource="BAG:0546010000063376" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170445" lon="4.494729"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063376-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063376-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063377" name="Evenementenlaan 33" originalIdInSource="BAG:0546010000063377" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170391" lon="4.494741"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063377-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063377-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063378" name="Evenementenlaan 31" originalIdInSource="BAG:0546010000063378" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170343" lon="4.494754"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063378-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063378-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063379" name="Evenementenlaan 29" originalIdInSource="BAG:0546010000063379" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170291" lon="4.494763"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063379-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063379-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063380" name="Evenementenlaan 27" originalIdInSource="BAG:0546010000063380" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170241" lon="4.494774"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063380-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063380-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063381" name="Evenementenlaan 25" originalIdInSource="BAG:0546010000063381" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170189" lon="4.494783"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063381-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063381-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063382" name="Evenementenlaan 23" originalIdInSource="BAG:0546010000063382" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170139" lon="4.494803"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063382-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063382-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063394" name="Stedenspelstraat 2" originalIdInSource="BAG:0546010000063394" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170152" lon="4.495246"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063394-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063394-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063395" name="Stedenspelstraat 4" originalIdInSource="BAG:0546010000063395" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170217" lon="4.495246"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063395-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063395-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063396" name="Stedenspelstraat 6" originalIdInSource="BAG:0546010000063396" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170281" lon="4.495234"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063396-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063396-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063397" name="Stedenspelstraat 8" originalIdInSource="BAG:0546010000063397" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170346" lon="4.495229"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063397-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063397-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063398" name="Stedenspelstraat 10" originalIdInSource="BAG:0546010000063398" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170404" lon="4.495235"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063398-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063398-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063399" name="Stedenspelstraat 12" originalIdInSource="BAG:0546010000063399" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170457" lon="4.495232"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063399-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063399-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063400" name="Stedenspelstraat 14" originalIdInSource="BAG:0546010000063400" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170509" lon="4.495226"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063400-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063400-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063401" name="Zaalsportstraat 1" originalIdInSource="BAG:0546010000063401" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171651" lon="4.494609"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063401-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063401-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063402" name="Zaalsportstraat 3" originalIdInSource="BAG:0546010000063402" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171646" lon="4.494695"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063402-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063402-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063403" name="Zaalsportstraat 5" originalIdInSource="BAG:0546010000063403" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171634" lon="4.494779"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063403-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063403-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063404" name="Zaalsportstraat 7" originalIdInSource="BAG:0546010000063404" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171621" lon="4.494848"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063404-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063404-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063405" name="Zaalsportstraat 9" originalIdInSource="BAG:0546010000063405" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171614" lon="4.494932"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063405-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063405-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063406" name="Zaalsportstraat 11" originalIdInSource="BAG:0546010000063406" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171601" lon="4.495003"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063406-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063406-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063407" name="Evenementenlaan 55" originalIdInSource="BAG:0546010000063407" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171452" lon="4.49458"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063407-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063407-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063408" name="Evenementenlaan 53" originalIdInSource="BAG:0546010000063408" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171382" lon="4.49457"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063408-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063408-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063409" name="Evenementenlaan 51" originalIdInSource="BAG:0546010000063409" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171318" lon="4.494563"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063409-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063409-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063410" name="Evenementenlaan 49" originalIdInSource="BAG:0546010000063410" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171257" lon="4.494564"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063410-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063410-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063411" name="Evenementenlaan 47" originalIdInSource="BAG:0546010000063411" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.17119" lon="4.494557"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063411-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063411-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063412" name="Evenementenlaan 45" originalIdInSource="BAG:0546010000063412" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171122" lon="4.494566"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063412-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063412-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063413" name="Evenementenlaan 43" originalIdInSource="BAG:0546010000063413" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171054" lon="4.494581"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063413-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063413-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063414" name="Taptadestraat 12" originalIdInSource="BAG:0546010000063414" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.17141" lon="4.495014"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063414-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063414-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063415" name="Taptadestraat 10" originalIdInSource="BAG:0546010000063415" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171342" lon="4.495021"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063415-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063415-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063418" name="Taptadestraat 4" originalIdInSource="BAG:0546010000063418" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.17115" lon="4.49504"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063418-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063418-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063419" name="Taptadestraat 2" originalIdInSource="BAG:0546010000063419" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.171081" lon="4.495037"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063419-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063419-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063420" name="Veehalstraat 12" originalIdInSource="BAG:0546010000063420" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170882" lon="4.495032"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063420-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063420-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063421" name="Veehalstraat 10" originalIdInSource="BAG:0546010000063421" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170877" lon="4.494948"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063421-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063421-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063422" name="Veehalstraat 8" originalIdInSource="BAG:0546010000063422" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170877" lon="4.494871"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063422-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063422-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063423" name="Veehalstraat 6" originalIdInSource="BAG:0546010000063423" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170873" lon="4.494794"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063423-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063423-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063424" name="Veehalstraat 4" originalIdInSource="BAG:0546010000063424" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170874" lon="4.49472"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063424-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063424-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063425" name="Veehalstraat 2" originalIdInSource="BAG:0546010000063425" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170873" lon="4.494637"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063425-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063425-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064555" name="Evenementenlaan 1" originalIdInSource="BAG:0546010000064555" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.169945" lon="4.495207"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064555-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064555-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064556" name="Evenementenlaan 3" originalIdInSource="BAG:0546010000064556" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.169972" lon="4.495085"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064556-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064556-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064557" name="Evenementenlaan 7" originalIdInSource="BAG:0546010000064557" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.169966" lon="4.495263"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064557-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064557-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064558" name="Evenementenlaan 9" originalIdInSource="BAG:0546010000064558" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.169998" lon="4.495108"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064558-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064558-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064559" name="Evenementenlaan 11" originalIdInSource="BAG:0546010000064559" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170016" lon="4.495023"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064559-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064559-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064560" name="Evenementenlaan 13" originalIdInSource="BAG:0546010000064560" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170057" lon="4.494892"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064560-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064560-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064561" name="Evenementenlaan 15" originalIdInSource="BAG:0546010000064561" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.169998" lon="4.495259"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064561-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064561-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064562" name="Evenementenlaan 17" originalIdInSource="BAG:0546010000064562" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170005" lon="4.495158"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064562-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064562-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064563" name="Evenementenlaan 19" originalIdInSource="BAG:0546010000064563" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170038" lon="4.495041"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064563-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064563-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064564" name="Evenementenlaan 21" originalIdInSource="BAG:0546010000064564" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170088" lon="4.494905"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064564-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064564-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064565" name="Evenementenlaan 5" originalIdInSource="BAG:0546010000064565" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170031" lon="4.494857"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064565-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064565-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073750" name="Leidatoweg 17" originalIdInSource="BAG:0546010000073750" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170332" lon="4.49627"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073750-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073750-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073751" name="Leidatoweg 19" originalIdInSource="BAG:0546010000073751" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170406" lon="4.496261"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073751-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073751-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073752" name="Leidatoweg 21" originalIdInSource="BAG:0546010000073752" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170477" lon="4.496268"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073752-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073752-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073753" name="Leidatoweg 23" originalIdInSource="BAG:0546010000073753" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170544" lon="4.496268"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073753-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073753-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073754" name="Leidatoweg 25" originalIdInSource="BAG:0546010000073754" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.17061" lon="4.496261"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073754-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073754-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073755" name="Leidatoweg 27" originalIdInSource="BAG:0546010000073755" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170682" lon="4.496255"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073755-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073755-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000075188" name="Leidatoweg 6" originalIdInSource="BAG:0546010000075188" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170017" lon="4.495785"/>
          <port xsi:type="esdl:InPort" id="W-0546010000075188-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000075188-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000075189" name="Leidatoweg 6A" originalIdInSource="BAG:0546010000075189" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.17004" lon="4.495811"/>
          <port xsi:type="esdl:InPort" id="W-0546010000075189-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000075189-p" multiplier="1620.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000075190" name="Leidatoweg 6B" originalIdInSource="BAG:0546010000075190" power="1620.0">
          <geometry xsi:type="esdl:Point" lat="52.170047" lon="4.49585"/>
          <port xsi:type="esdl:InPort" id="W-0546010000075190-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000075190-p" multiplier="1620.0" reference="vorm-afname"/>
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
          <port xsi:type="esdl:OutPort" id="S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000060077-in W-0546010000060078-in W-0546010000060079-in W-0546010000060080-in W-0546010000060081-in W-0546010000060082-in W-0546010000060083-in W-0546010000060084-in W-0546010000060085-in W-0546010000060086-in W-0546010000060087-in W-0546010000060088-in W-0546010000060089-in W-0546010000060090-in W-0546010000060091-in W-0546010000060092-in W-0546010000060093-in W-0546010000060094-in W-0546010000060095-in W-0546010000060096-in W-0546010000060097-in W-0546010000060098-in W-0546010000060099-in W-0546010000060100-in W-0546010000060101-in W-0546010000060102-in W-0546010000060103-in W-0546010000060104-in W-0546010000060105-in W-0546010000060106-in W-0546010000060107-in W-0546010000060108-in W-0546010000060109-in W-0546010000060110-in W-0546010000060111-in W-0546010000060112-in W-0546010000060113-in W-0546010000060114-in W-0546010000060115-in W-0546010000060116-in W-0546010000060117-in W-0546010000060118-in W-0546010000060119-in W-0546010000060120-in W-0546010000060121-in W-0546010000060122-in W-0546010000060123-in W-0546010000060124-in W-0546010000060125-in W-0546010000060126-in W-0546010000060127-in W-0546010000069660-in W-0546010000069661-in W-0546010000069662-in W-0546010000069663-in W-0546010000069664-in W-0546010000069665-in W-0546010000069666-in W-0546010000069667-in W-0546010000069668-in W-0546010000069669-in W-0546010000069670-in W-0546010000069671-in W-0546010000069672-in W-0546010000069673-in W-0546010000069674-in W-0546010000069675-in W-0546010000069676-in W-0546010000069677-in W-0546010000069678-in W-0546010000069679-in W-0546010000069682-in W-0546010000069683-in W-0546010000069684-in W-0546010000069685-in W-0546010000069686-in W-0546010000069687-in W-0546010000069688-in W-0546010000069693-in W-0546010000069694-in W-0546010000069695-in W-0546010000069696-in W-0546010000069697-in W-0546010000069698-in W-0546010000069699-in W-0546010000069706-in W-0546010000069707-in W-0546010000069708-in W-0546010000069709-in W-0546010000069710-in W-0546010000069711-in W-0546010000071640-in W-0546010000071641-in W-0546010000071642-in W-0546010000071643-in W-0546010000071644-in W-0546010000071645-in W-0546010000071646-in W-0546010000071647-in W-0546010000071648-in W-0546010000071649-in W-0546010000071652-in W-0546010000071653-in W-0546010000071654-in W-0546010000071658-in W-0546010000071659-in W-0546010000071660-in W-0546010000071661-in W-0546010000071662-in W-0546010000071666-in W-0546010000071667-in W-0546010000071668-in W-0546010000071669-in W-0546010000071670-in W-0546010000071671-in W-0546010000071676-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060077" name="Nieuwe Koningstraat 241" originalIdInSource="BAG:0546010000060077" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.166957" lon="4.494983"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060077-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060077-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060078" name="Nieuwe Koningstraat 243" originalIdInSource="BAG:0546010000060078" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.166995" lon="4.49493"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060078-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060078-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060079" name="Nieuwe Koningstraat 245" originalIdInSource="BAG:0546010000060079" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167042" lon="4.494877"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060079-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060079-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060080" name="Nieuwe Koningstraat 247" originalIdInSource="BAG:0546010000060080" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167096" lon="4.49483"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060080-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060080-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060081" name="Nieuwe Koningstraat 249" originalIdInSource="BAG:0546010000060081" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167156" lon="4.494792"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060081-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060081-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060082" name="Nieuwe Koningstraat 251" originalIdInSource="BAG:0546010000060082" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167219" lon="4.494767"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060082-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060082-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060083" name="Nieuwe Koningstraat 253" originalIdInSource="BAG:0546010000060083" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167278" lon="4.494756"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060083-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060083-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060084" name="Nieuwe Koningstraat 255" originalIdInSource="BAG:0546010000060084" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.16733" lon="4.494757"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060084-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060084-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060085" name="Nieuwe Koningstraat 257" originalIdInSource="BAG:0546010000060085" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.166948" lon="4.494967"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060085-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060085-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060086" name="Nieuwe Koningstraat 259" originalIdInSource="BAG:0546010000060086" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.166986" lon="4.494914"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060086-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060086-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060087" name="Nieuwe Koningstraat 261" originalIdInSource="BAG:0546010000060087" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167036" lon="4.494857"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060087-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060087-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060088" name="Nieuwe Koningstraat 263" originalIdInSource="BAG:0546010000060088" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167093" lon="4.494808"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060088-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060088-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060089" name="Nieuwe Koningstraat 265" originalIdInSource="BAG:0546010000060089" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167152" lon="4.494771"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060089-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060089-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060090" name="Nieuwe Koningstraat 267" originalIdInSource="BAG:0546010000060090" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167215" lon="4.494746"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060090-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060090-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060091" name="Nieuwe Koningstraat 269" originalIdInSource="BAG:0546010000060091" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167277" lon="4.494735"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060091-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060091-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060092" name="Nieuwe Koningstraat 271" originalIdInSource="BAG:0546010000060092" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167331" lon="4.494735"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060092-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060092-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060093" name="Nieuwe Koningstraat 273" originalIdInSource="BAG:0546010000060093" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167392" lon="4.494742"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060093-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060093-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060094" name="Nieuwe Koningstraat 275" originalIdInSource="BAG:0546010000060094" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.166939" lon="4.494951"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060094-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060094-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060095" name="Nieuwe Koningstraat 277" originalIdInSource="BAG:0546010000060095" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.16698" lon="4.494894"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060095-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060095-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060096" name="Nieuwe Koningstraat 279" originalIdInSource="BAG:0546010000060096" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167029" lon="4.494838"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060096-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060096-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060097" name="Nieuwe Koningstraat 281" originalIdInSource="BAG:0546010000060097" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167088" lon="4.494787"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060097-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060097-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060098" name="Nieuwe Koningstraat 283" originalIdInSource="BAG:0546010000060098" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167148" lon="4.49475"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060098-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060098-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060099" name="Nieuwe Koningstraat 285" originalIdInSource="BAG:0546010000060099" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167212" lon="4.494725"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060099-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060099-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060100" name="Nieuwe Koningstraat 287" originalIdInSource="BAG:0546010000060100" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167275" lon="4.494713"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060100-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060100-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060101" name="Nieuwe Koningstraat 289" originalIdInSource="BAG:0546010000060101" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167331" lon="4.494713"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060101-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060101-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060102" name="Nieuwe Koningstraat 291" originalIdInSource="BAG:0546010000060102" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167396" lon="4.494721"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060102-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060102-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060103" name="Nieuwe Koningstraat 293" originalIdInSource="BAG:0546010000060103" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.166929" lon="4.494936"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060103-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060103-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060104" name="Nieuwe Koningstraat 295" originalIdInSource="BAG:0546010000060104" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.166972" lon="4.494876"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060104-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060104-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060105" name="Nieuwe Koningstraat 297" originalIdInSource="BAG:0546010000060105" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167022" lon="4.494819"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060105-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060105-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060106" name="Nieuwe Koningstraat 299" originalIdInSource="BAG:0546010000060106" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167082" lon="4.494768"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060106-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060106-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060107" name="Nieuwe Koningstraat 301" originalIdInSource="BAG:0546010000060107" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167146" lon="4.494728"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060107-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060107-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060108" name="Nieuwe Koningstraat 303" originalIdInSource="BAG:0546010000060108" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167207" lon="4.494704"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060108-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060108-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060109" name="Nieuwe Koningstraat 305" originalIdInSource="BAG:0546010000060109" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167274" lon="4.494691"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060109-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060109-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060110" name="Nieuwe Koningstraat 307" originalIdInSource="BAG:0546010000060110" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167331" lon="4.494691"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060110-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060110-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060111" name="Nieuwe Koningstraat 309" originalIdInSource="BAG:0546010000060111" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167399" lon="4.494701"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060111-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060111-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060112" name="Nieuwe Koningstraat 311" originalIdInSource="BAG:0546010000060112" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.166922" lon="4.494917"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060112-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060112-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060113" name="Nieuwe Koningstraat 313" originalIdInSource="BAG:0546010000060113" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.166964" lon="4.494858"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060113-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060113-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060114" name="Nieuwe Koningstraat 315" originalIdInSource="BAG:0546010000060114" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167016" lon="4.4948"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060114-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060114-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060115" name="Nieuwe Koningstraat 317" originalIdInSource="BAG:0546010000060115" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167079" lon="4.494746"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060115-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060115-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060116" name="Nieuwe Koningstraat 319" originalIdInSource="BAG:0546010000060116" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167141" lon="4.494708"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060116-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060116-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060117" name="Nieuwe Koningstraat 321" originalIdInSource="BAG:0546010000060117" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167204" lon="4.494682"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060117-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060117-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060118" name="Nieuwe Koningstraat 323" originalIdInSource="BAG:0546010000060118" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167271" lon="4.494669"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060118-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060118-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060119" name="Nieuwe Koningstraat 325" originalIdInSource="BAG:0546010000060119" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167329" lon="4.494669"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060119-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060119-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060120" name="Nieuwe Koningstraat 327" originalIdInSource="BAG:0546010000060120" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167402" lon="4.494681"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060120-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060120-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060121" name="Nieuwe Koningstraat 329" originalIdInSource="BAG:0546010000060121" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.16691" lon="4.494905"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060121-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060121-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060122" name="Nieuwe Koningstraat 331" originalIdInSource="BAG:0546010000060122" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.166956" lon="4.494841"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060122-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060122-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060123" name="Nieuwe Koningstraat 333" originalIdInSource="BAG:0546010000060123" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167009" lon="4.494781"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060123-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060123-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060124" name="Nieuwe Koningstraat 335" originalIdInSource="BAG:0546010000060124" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167071" lon="4.494727"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060124-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060124-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060125" name="Nieuwe Koningstraat 337" originalIdInSource="BAG:0546010000060125" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167138" lon="4.494686"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060125-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060125-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060126" name="Nieuwe Koningstraat 339" originalIdInSource="BAG:0546010000060126" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167203" lon="4.49466"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060126-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060126-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060127" name="Nieuwe Koningstraat 341" originalIdInSource="BAG:0546010000060127" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.167272" lon="4.494647"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060127-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060127-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069660" name="Eschertoren 1D" originalIdInSource="BAG:0546010000069660" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.16888" lon="4.494151"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069660-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069660-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069661" name="Eschertoren 1E" originalIdInSource="BAG:0546010000069661" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168871" lon="4.494185"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069661-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069661-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069662" name="Eschertoren 1F" originalIdInSource="BAG:0546010000069662" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168861" lon="4.494216"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069662-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069662-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069663" name="Eschertoren 1G" originalIdInSource="BAG:0546010000069663" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168853" lon="4.494252"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069663-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069663-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069664" name="Eschertoren 2A" originalIdInSource="BAG:0546010000069664" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168846" lon="4.494286"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069664-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069664-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069665" name="Eschertoren 2B" originalIdInSource="BAG:0546010000069665" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168839" lon="4.494318"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069665-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069665-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069666" name="Eschertoren 2C" originalIdInSource="BAG:0546010000069666" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168832" lon="4.494349"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069666-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069666-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069667" name="Eschertoren 2D" originalIdInSource="BAG:0546010000069667" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168822" lon="4.494382"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069667-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069667-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069668" name="Eschertoren 2E" originalIdInSource="BAG:0546010000069668" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.16892" lon="4.494144"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069668-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069668-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069669" name="Eschertoren 2F" originalIdInSource="BAG:0546010000069669" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168914" lon="4.494167"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069669-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069669-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069670" name="Eschertoren 3A" originalIdInSource="BAG:0546010000069670" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168905" lon="4.494201"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069670-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069670-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069671" name="Eschertoren 3B" originalIdInSource="BAG:0546010000069671" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168897" lon="4.494233"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069671-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069671-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069672" name="Eschertoren 3C" originalIdInSource="BAG:0546010000069672" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168889" lon="4.494266"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069672-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069672-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069673" name="Eschertoren 3D" originalIdInSource="BAG:0546010000069673" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.16888" lon="4.494299"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069673-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069673-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069674" name="Eschertoren 3E" originalIdInSource="BAG:0546010000069674" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168872" lon="4.49433"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069674-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069674-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069675" name="Eschertoren 3F" originalIdInSource="BAG:0546010000069675" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168864" lon="4.494358"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069675-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069675-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069676" name="Eschertoren 4A" originalIdInSource="BAG:0546010000069676" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168856" lon="4.494385"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069676-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069676-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069677" name="Eschertoren 4B" originalIdInSource="BAG:0546010000069677" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.16885" lon="4.494414"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069677-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069677-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069678" name="Eschertoren 4C" originalIdInSource="BAG:0546010000069678" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168948" lon="4.494164"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069678-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069678-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069679" name="Eschertoren 4D" originalIdInSource="BAG:0546010000069679" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168942" lon="4.494187"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069679-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069679-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069682" name="Eschertoren 5A" originalIdInSource="BAG:0546010000069682" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168923" lon="4.494266"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069682-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069682-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069683" name="Eschertoren 5B" originalIdInSource="BAG:0546010000069683" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168917" lon="4.494293"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069683-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069683-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069684" name="Eschertoren 5C" originalIdInSource="BAG:0546010000069684" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168912" lon="4.494315"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069684-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069684-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069685" name="Eschertoren 5D" originalIdInSource="BAG:0546010000069685" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168904" lon="4.494339"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069685-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069685-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069686" name="Eschertoren 5E" originalIdInSource="BAG:0546010000069686" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168897" lon="4.494363"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069686-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069686-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069687" name="Eschertoren 5F" originalIdInSource="BAG:0546010000069687" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168891" lon="4.49439"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069687-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069687-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069688" name="Eschertoren 6A" originalIdInSource="BAG:0546010000069688" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168883" lon="4.494416"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069688-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069688-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069693" name="Eschertoren 6F" originalIdInSource="BAG:0546010000069693" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.16895" lon="4.494288"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069693-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069693-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069694" name="Eschertoren 7A" originalIdInSource="BAG:0546010000069694" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168944" lon="4.494314"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069694-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069694-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069695" name="Eschertoren 7B" originalIdInSource="BAG:0546010000069695" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168938" lon="4.494339"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069695-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069695-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069696" name="Eschertoren 7C" originalIdInSource="BAG:0546010000069696" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168933" lon="4.49436"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069696-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069696-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069697" name="Eschertoren 7D" originalIdInSource="BAG:0546010000069697" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168926" lon="4.494388"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069697-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069697-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069698" name="Eschertoren 7E" originalIdInSource="BAG:0546010000069698" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168919" lon="4.494414"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069698-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069698-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069699" name="Eschertoren 7F" originalIdInSource="BAG:0546010000069699" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168914" lon="4.494439"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069699-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069699-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069706" name="Eschertoren 9A" originalIdInSource="BAG:0546010000069706" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168975" lon="4.494347"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069706-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069706-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069707" name="Eschertoren 9B" originalIdInSource="BAG:0546010000069707" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168969" lon="4.494373"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069707-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069707-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069708" name="Eschertoren 9C" originalIdInSource="BAG:0546010000069708" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168964" lon="4.494399"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069708-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069708-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069709" name="Eschertoren 9D" originalIdInSource="BAG:0546010000069709" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168958" lon="4.494427"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069709-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069709-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069710" name="Eschertoren 9E" originalIdInSource="BAG:0546010000069710" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.16895" lon="4.494454"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069710-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069710-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069711" name="Eschertoren 9F" originalIdInSource="BAG:0546010000069711" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168944" lon="4.494481"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069711-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069711-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071640" name="Eschertoren 1A" originalIdInSource="BAG:0546010000071640" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168902" lon="4.494167"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071640-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071640-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071641" name="Eschertoren 1B" originalIdInSource="BAG:0546010000071641" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168896" lon="4.494192"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071641-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071641-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071642" name="Eschertoren 1C" originalIdInSource="BAG:0546010000071642" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.16889" lon="4.494212"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071642-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071642-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071643" name="Eschertoren 10A" originalIdInSource="BAG:0546010000071643" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168873" lon="4.494266"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071643-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071643-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071644" name="Eschertoren 10B" originalIdInSource="BAG:0546010000071644" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168868" lon="4.494294"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071644-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071644-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071645" name="Eschertoren 10C" originalIdInSource="BAG:0546010000071645" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168862" lon="4.494318"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071645-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071645-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071646" name="Eschertoren 10D" originalIdInSource="BAG:0546010000071646" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168856" lon="4.494345"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071646-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071646-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071647" name="Eschertoren 10E" originalIdInSource="BAG:0546010000071647" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168849" lon="4.494375"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071647-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071647-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071648" name="Eschertoren 10F" originalIdInSource="BAG:0546010000071648" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168841" lon="4.494404"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071648-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071648-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071649" name="Eschertoren 11A" originalIdInSource="BAG:0546010000071649" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168933" lon="4.49418"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071649-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071649-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071652" name="Eschertoren 11D" originalIdInSource="BAG:0546010000071652" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.16891" lon="4.494275"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071652-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071652-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071653" name="Eschertoren 11E" originalIdInSource="BAG:0546010000071653" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168903" lon="4.494302"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071653-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071653-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071654" name="Eschertoren 11F" originalIdInSource="BAG:0546010000071654" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168884" lon="4.494375"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071654-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071654-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071658" name="Eschertoren 12D" originalIdInSource="BAG:0546010000071658" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168937" lon="4.494298"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071658-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071658-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071659" name="Eschertoren 12E" originalIdInSource="BAG:0546010000071659" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.16893" lon="4.494327"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071659-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071659-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071660" name="Eschertoren 12F" originalIdInSource="BAG:0546010000071660" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168919" lon="4.494374"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071660-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071660-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071661" name="Eschertoren 13A" originalIdInSource="BAG:0546010000071661" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168913" lon="4.494397"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071661-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071661-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071662" name="Eschertoren 13B" originalIdInSource="BAG:0546010000071662" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168906" lon="4.494419"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071662-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071662-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071666" name="Eschertoren 13F" originalIdInSource="BAG:0546010000071666" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168968" lon="4.494317"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071666-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071666-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071667" name="Eschertoren 14A" originalIdInSource="BAG:0546010000071667" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168963" lon="4.494333"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071667-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071667-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071668" name="Eschertoren 14B" originalIdInSource="BAG:0546010000071668" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.16896" lon="4.494354"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071668-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071668-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071669" name="Eschertoren 14C" originalIdInSource="BAG:0546010000071669" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168949" lon="4.494397"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071669-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071669-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071670" name="Eschertoren 14D" originalIdInSource="BAG:0546010000071670" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168943" lon="4.494422"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071670-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071670-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071671" name="Eschertoren 14E" originalIdInSource="BAG:0546010000071671" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168939" lon="4.494441"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071671-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071671-p" multiplier="1034.48" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071676" name="Eschertoren 16B" originalIdInSource="BAG:0546010000071676" power="1034.48">
          <geometry xsi:type="esdl:Point" lat="52.168977" lon="4.494428"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071676-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071676-p" multiplier="1034.48" reference="vorm-afname"/>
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
          <port xsi:type="esdl:OutPort" id="S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000060879-in W-0546010000060880-in W-0546010000060885-in W-0546010000060886-in W-0546010000060888-in W-0546010000060890-in W-0546010000060961-in W-0546010000060968-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060879" name="Ampèrestraat 46" originalIdInSource="BAG:0546010000060879" power="30125.0">
          <geometry xsi:type="esdl:Point" lat="52.167201" lon="4.492864"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060879-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060879-p" multiplier="30125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060880" name="Ampèrestraat 44" originalIdInSource="BAG:0546010000060880" power="30125.0">
          <geometry xsi:type="esdl:Point" lat="52.167148" lon="4.492874"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060880-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060880-p" multiplier="30125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060885" name="Joulestraat 6" originalIdInSource="BAG:0546010000060885" power="30125.0">
          <geometry xsi:type="esdl:Point" lat="52.167043" lon="4.492948"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060885-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060885-p" multiplier="30125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060886" name="Pasteurstraat 39" originalIdInSource="BAG:0546010000060886" power="30125.0">
          <geometry xsi:type="esdl:Point" lat="52.167327" lon="4.492507"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060886-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060886-p" multiplier="30125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060888" name="Pasteurstraat 35" originalIdInSource="BAG:0546010000060888" power="30125.0">
          <geometry xsi:type="esdl:Point" lat="52.167144" lon="4.492365"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060888-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060888-p" multiplier="30125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060890" name="Ampèrestraat 39" originalIdInSource="BAG:0546010000060890" power="30125.0">
          <geometry xsi:type="esdl:Point" lat="52.16711" lon="4.492683"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060890-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060890-p" multiplier="30125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060961" name="Pasteurstraat 33" originalIdInSource="BAG:0546010000060961" power="30125.0">
          <geometry xsi:type="esdl:Point" lat="52.16709" lon="4.49236"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060961-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060961-p" multiplier="30125.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060968" name="Schapenwei 3" originalIdInSource="BAG:0546010000060968" power="30125.0">
          <geometry xsi:type="esdl:Point" lat="52.167289" lon="4.4929"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060968-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060968-p" multiplier="30125.0" reference="vorm-afname"/>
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
          <port xsi:type="esdl:OutPort" id="S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000028927-in W-0546010000028928-in W-0546010000028929-in W-0546010000028930-in W-0546010000028931-in W-0546010000028932-in W-0546010000028933-in W-0546010000028934-in W-0546010000028935-in W-0546010000028936-in W-0546010000028937-in W-0546010000028938-in W-0546010000028939-in W-0546010000028940-in W-0546010000028941-in W-0546010000028942-in W-0546010000028943-in W-0546010000028944-in W-0546010000028945-in W-0546010000028946-in W-0546010000029022-in W-0546010000029023-in W-0546010000029024-in W-0546010000029025-in W-0546010000029026-in W-0546010000029027-in W-0546010000029028-in W-0546010000029029-in W-0546010000029030-in W-0546010000029031-in W-0546010000029032-in W-0546010000029033-in W-0546010000029034-in W-0546010000029035-in W-0546010000029036-in W-0546010000029037-in W-0546010000029038-in W-0546010000029039-in W-0546010000029041-in W-0546010000029042-in W-0546010000029043-in W-0546010000029044-in W-0546010000029045-in W-0546010000029046-in W-0546010000029047-in W-0546010000029048-in W-0546010000029049-in W-0546010000029050-in W-0546010000029051-in W-0546010000029052-in W-0546010000029053-in W-0546010000029054-in W-0546010000029055-in W-0546010000029056-in W-0546010000029057-in W-0546010000029058-in W-0546010000029059-in W-0546010000029060-in W-0546010000029061-in W-0546010000029062-in W-0546010000029063-in W-0546010000029064-in W-0546010000029066-in W-0546010000029067-in W-0546010000029068-in W-0546010000029069-in W-0546010000029070-in W-0546010000056731-in W-0546010000056732-in W-0546010000056733-in W-0546010000056734-in W-0546010000056735-in W-0546010000056736-in W-0546010000056737-in W-0546010000056738-in W-0546010000057514-in W-0546010000058437-in W-0546010000058438-in W-0546010000058439-in W-0546010000066724-in W-0546010000066725-in W-0546010000066726-in W-0546010000066727-in W-0546010000066728-in W-0546010000066729-in W-0546010000066730-in W-0546010000066731-in W-0546010000066732-in W-0546010000066734-in W-0546010000066736-in W-0546010000066737-in W-0546010000066738-in W-0546010000066739-in W-0546010000066740-in W-0546010000066741-in W-0546010000066742-in W-0546010000066743-in W-0546010000066744-in W-0546010000066745-in W-0546010000066746-in W-0546010000066747-in W-0546010000066748-in W-0546010000066749-in W-0546010000066750-in W-0546010000066751-in W-0546010000066752-in W-0546010000066753-in W-0546010000066754-in W-0546010000066755-in W-0546010000067372-in W-0546010000080948-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028927" name="Haarlemmerweg 49B" originalIdInSource="BAG:0546010000028927" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.169845" lon="4.490943"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028927-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028927-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028928" name="Haarlemmerweg 49C" originalIdInSource="BAG:0546010000028928" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.169902" lon="4.490909"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028928-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028928-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028929" name="Haarlemmerweg 50" originalIdInSource="BAG:0546010000028929" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.16998" lon="4.490865"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028929-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028929-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028930" name="Haarlemmerweg 51" originalIdInSource="BAG:0546010000028930" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170037" lon="4.490831"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028930-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028930-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028931" name="Haarlemmerweg 51A" originalIdInSource="BAG:0546010000028931" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170085" lon="4.490799"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028931-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028931-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028932" name="Haarlemmerweg 51B" originalIdInSource="BAG:0546010000028932" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170131" lon="4.49077"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028932-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028932-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028933" name="Haarlemmerweg 52" originalIdInSource="BAG:0546010000028933" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170258" lon="4.490688"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028933-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028933-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028934" name="Haarlemmerweg 53" originalIdInSource="BAG:0546010000028934" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170299" lon="4.490664"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028934-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028934-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028935" name="Haarlemmerweg 54" originalIdInSource="BAG:0546010000028935" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170344" lon="4.490636"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028935-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028935-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028936" name="Haarlemmerweg 54A" originalIdInSource="BAG:0546010000028936" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170353" lon="4.490659"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028936-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028936-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028937" name="Haarlemmerweg 55" originalIdInSource="BAG:0546010000028937" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170387" lon="4.490608"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028937-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028937-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028938" name="Haarlemmerweg 55A" originalIdInSource="BAG:0546010000028938" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170399" lon="4.490631"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028938-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028938-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028939" name="Haarlemmerweg 55B" originalIdInSource="BAG:0546010000028939" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170406" lon="4.490656"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028939-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028939-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028940" name="Haarlemmerweg 56" originalIdInSource="BAG:0546010000028940" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170433" lon="4.49058"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028940-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028940-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028941" name="Haarlemmerweg 56A" originalIdInSource="BAG:0546010000028941" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170445" lon="4.490602"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028941-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028941-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028942" name="Haarlemmerweg 56B" originalIdInSource="BAG:0546010000028942" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.17045" lon="4.490625"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028942-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028942-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028943" name="Haarlemmerweg 56C" originalIdInSource="BAG:0546010000028943" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170456" lon="4.490646"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028943-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028943-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028944" name="Haarlemmerweg 57A" originalIdInSource="BAG:0546010000028944" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170555" lon="4.490507"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028944-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028944-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028945" name="Haarlemmerweg 57B" originalIdInSource="BAG:0546010000028945" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170592" lon="4.490482"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028945-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028945-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028946" name="Haarlemmerweg 57C" originalIdInSource="BAG:0546010000028946" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170637" lon="4.490455"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028946-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028946-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029022" name="Jan Lievensstraat 1" originalIdInSource="BAG:0546010000029022" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170215" lon="4.491055"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029022-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029022-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029023" name="Jan Lievensstraat 11" originalIdInSource="BAG:0546010000029023" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170344" lon="4.491435"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029023-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029023-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029024" name="Jan Lievensstraat 13" originalIdInSource="BAG:0546010000029024" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170366" lon="4.491507"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029024-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029024-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029025" name="Jan Lievensstraat 15" originalIdInSource="BAG:0546010000029025" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170389" lon="4.491578"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029025-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029025-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029026" name="Jan Lievensstraat 17" originalIdInSource="BAG:0546010000029026" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.17041" lon="4.491647"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029026-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029026-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029027" name="Jan Lievensstraat 19" originalIdInSource="BAG:0546010000029027" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170435" lon="4.491722"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029027-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029027-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029028" name="Jan Lievensstraat 1A" originalIdInSource="BAG:0546010000029028" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170238" lon="4.491097"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029028-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029028-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029029" name="Jan Lievensstraat 21" originalIdInSource="BAG:0546010000029029" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170456" lon="4.491791"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029029-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029029-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029030" name="Jan Lievensstraat 23" originalIdInSource="BAG:0546010000029030" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170478" lon="4.491858"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029030-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029030-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029031" name="Jan Lievensstraat 25" originalIdInSource="BAG:0546010000029031" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170501" lon="4.491932"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029031-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029031-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029032" name="Jan Lievensstraat 27" originalIdInSource="BAG:0546010000029032" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170524" lon="4.492004"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029032-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029032-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029033" name="Jan Lievensstraat 29" originalIdInSource="BAG:0546010000029033" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170546" lon="4.492074"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029033-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029033-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029034" name="Jan Lievensstraat 3" originalIdInSource="BAG:0546010000029034" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170248" lon="4.49116"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029034-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029034-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029035" name="Jan Lievensstraat 31" originalIdInSource="BAG:0546010000029035" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170568" lon="4.492144"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029035-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029035-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029036" name="Jan Lievensstraat 33" originalIdInSource="BAG:0546010000029036" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170589" lon="4.492211"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029036-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029036-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029037" name="Jan Lievensstraat 35" originalIdInSource="BAG:0546010000029037" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170611" lon="4.492283"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029037-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029037-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029038" name="Jan Lievensstraat 5" originalIdInSource="BAG:0546010000029038" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170275" lon="4.491233"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029038-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029038-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029039" name="Jan Lievensstraat 7" originalIdInSource="BAG:0546010000029039" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170298" lon="4.491299"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029039-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029039-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029041" name="Jan Lievensstraat 10" originalIdInSource="BAG:0546010000029041" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170437" lon="4.491236"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029041-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029041-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029042" name="Jan Lievensstraat 12" originalIdInSource="BAG:0546010000029042" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.17046" lon="4.491306"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029042-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029042-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029043" name="Jan Lievensstraat 14" originalIdInSource="BAG:0546010000029043" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170483" lon="4.491378"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029043-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029043-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029044" name="Jan Lievensstraat 16" originalIdInSource="BAG:0546010000029044" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170504" lon="4.49145"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029044-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029044-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029045" name="Jan Lievensstraat 18" originalIdInSource="BAG:0546010000029045" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170527" lon="4.491512"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029045-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029045-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029046" name="Jan Lievensstraat 2" originalIdInSource="BAG:0546010000029046" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170348" lon="4.490952"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029046-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029046-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029047" name="Jan Lievensstraat 20" originalIdInSource="BAG:0546010000029047" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.17055" lon="4.491584"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029047-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029047-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029048" name="Jan Lievensstraat 22" originalIdInSource="BAG:0546010000029048" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170572" lon="4.491656"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029048-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029048-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029049" name="Jan Lievensstraat 24" originalIdInSource="BAG:0546010000029049" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170595" lon="4.491727"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029049-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029049-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029050" name="Jan Lievensstraat 26" originalIdInSource="BAG:0546010000029050" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170616" lon="4.491793"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029050-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029050-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029051" name="Jan Lievensstraat 28" originalIdInSource="BAG:0546010000029051" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170638" lon="4.491864"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029051-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029051-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029052" name="Jan Lievensstraat 30" originalIdInSource="BAG:0546010000029052" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170659" lon="4.491933"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029052-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029052-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029053" name="Jan Lievensstraat 32" originalIdInSource="BAG:0546010000029053" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.17068" lon="4.492002"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029053-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029053-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029054" name="Jan Lievensstraat 34" originalIdInSource="BAG:0546010000029054" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170701" lon="4.492072"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029054-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029054-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029055" name="Jan Lievensstraat 36" originalIdInSource="BAG:0546010000029055" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170728" lon="4.492153"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029055-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029055-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029056" name="Jan Lievensstraat 4" originalIdInSource="BAG:0546010000029056" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170374" lon="4.491032"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029056-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029056-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029057" name="Jan Lievensstraat 6" originalIdInSource="BAG:0546010000029057" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170397" lon="4.491103"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029057-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029057-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029058" name="Jan Lievensstraat 8" originalIdInSource="BAG:0546010000029058" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170419" lon="4.491173"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029058-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029058-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029059" name="Bakker Korffstraat 1" originalIdInSource="BAG:0546010000029059" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.16993" lon="4.491637"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029059-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029059-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029060" name="Bakker Korffstraat 11" originalIdInSource="BAG:0546010000029060" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170029" lon="4.491929"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029060-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029060-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029061" name="Bakker Korffstraat 3" originalIdInSource="BAG:0546010000029061" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.16995" lon="4.491694"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029061-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029061-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029062" name="Bakker Korffstraat 5" originalIdInSource="BAG:0546010000029062" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.169968" lon="4.49175"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029062-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029062-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029063" name="Bakker Korffstraat 7" originalIdInSource="BAG:0546010000029063" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.169989" lon="4.49181"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029063-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029063-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029064" name="Bakker Korffstraat 9" originalIdInSource="BAG:0546010000029064" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170009" lon="4.491871"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029064-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029064-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029066" name="Lucas van Leijdenstraat 2" originalIdInSource="BAG:0546010000029066" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.169503" lon="4.491535"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029066-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029066-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029067" name="Lucas van Leijdenstraat 2A" originalIdInSource="BAG:0546010000029067" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.169461" lon="4.491312"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029067-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029067-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029068" name="Lucas van Leijdenstraat 4" originalIdInSource="BAG:0546010000029068" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.169521" lon="4.491586"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029068-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029068-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029069" name="Lucas van Leijdenstraat 6" originalIdInSource="BAG:0546010000029069" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.169545" lon="4.491651"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029069-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029069-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029070" name="Lucas van Leijdenstraat 8" originalIdInSource="BAG:0546010000029070" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.169566" lon="4.491704"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029070-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029070-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056731" name="Bakker Korffstraat 2" originalIdInSource="BAG:0546010000056731" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.16991" lon="4.491221"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056731-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056731-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056732" name="Bakker Korffstraat 4" originalIdInSource="BAG:0546010000056732" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.169946" lon="4.491318"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056732-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056732-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056733" name="Bakker Korffstraat 6" originalIdInSource="BAG:0546010000056733" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.169973" lon="4.491401"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056733-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056733-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056734" name="Bakker Korffstraat 8" originalIdInSource="BAG:0546010000056734" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170001" lon="4.491477"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056734-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056734-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056735" name="Bakker Korffstraat 10" originalIdInSource="BAG:0546010000056735" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170026" lon="4.49156"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056735-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056735-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056736" name="Bakker Korffstraat 12" originalIdInSource="BAG:0546010000056736" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170055" lon="4.491641"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056736-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056736-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056737" name="Bakker Korffstraat 14" originalIdInSource="BAG:0546010000056737" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170081" lon="4.491721"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056737-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056737-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056738" name="Bakker Korffstraat 16" originalIdInSource="BAG:0546010000056738" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170107" lon="4.491798"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056738-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056738-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057514" name="Haarlemmerweg 58" originalIdInSource="BAG:0546010000057514" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170842" lon="4.490334"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057514-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057514-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000058437" name="Haarlemmerweg 56D" originalIdInSource="BAG:0546010000058437" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170484" lon="4.490548"/>
          <port xsi:type="esdl:InPort" id="W-0546010000058437-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000058437-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000058438" name="Haarlemmerweg 56E" originalIdInSource="BAG:0546010000058438" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170489" lon="4.490566"/>
          <port xsi:type="esdl:InPort" id="W-0546010000058438-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000058438-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000058439" name="Haarlemmerweg 56F" originalIdInSource="BAG:0546010000058439" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170494" lon="4.490584"/>
          <port xsi:type="esdl:InPort" id="W-0546010000058439-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000058439-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066724" name="Cornetkade 2" originalIdInSource="BAG:0546010000066724" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170281" lon="4.493459"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066724-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066724-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066725" name="Cornetkade 4" originalIdInSource="BAG:0546010000066725" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170334" lon="4.493461"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066725-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066725-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066726" name="Cornetkade 6" originalIdInSource="BAG:0546010000066726" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170381" lon="4.493465"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066726-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066726-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066727" name="Cornetkade 8" originalIdInSource="BAG:0546010000066727" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170429" lon="4.493469"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066727-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066727-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066728" name="Cornetkade 10" originalIdInSource="BAG:0546010000066728" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170474" lon="4.493469"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066728-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066728-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066729" name="Lucas van Leijdenstraat 36" originalIdInSource="BAG:0546010000066729" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170079" lon="4.492999"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066729-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066729-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066730" name="Lucas van Leijdenstraat 38" originalIdInSource="BAG:0546010000066730" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170105" lon="4.49306"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066730-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066730-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066731" name="Lucas van Leijdenstraat 40" originalIdInSource="BAG:0546010000066731" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170128" lon="4.493128"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066731-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066731-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066732" name="Lucas van Leijdenstraat 42" originalIdInSource="BAG:0546010000066732" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170153" lon="4.493189"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066732-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066732-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066734" name="Lucas van Leijdenstraat 46" originalIdInSource="BAG:0546010000066734" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170204" lon="4.493323"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066734-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066734-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066736" name="Floris Versterlaan 5" originalIdInSource="BAG:0546010000066736" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170039" lon="4.492719"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066736-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066736-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066737" name="Floris Versterlaan 7" originalIdInSource="BAG:0546010000066737" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170076" lon="4.492677"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066737-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066737-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066738" name="Floris Versterlaan 9" originalIdInSource="BAG:0546010000066738" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.17011" lon="4.492637"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066738-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066738-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066739" name="Floris Versterlaan 11" originalIdInSource="BAG:0546010000066739" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170163" lon="4.49258"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066739-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066739-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066740" name="Floris Versterlaan 13" originalIdInSource="BAG:0546010000066740" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170274" lon="4.492582"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066740-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066740-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066741" name="Floris Versterlaan 15" originalIdInSource="BAG:0546010000066741" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170323" lon="4.492608"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066741-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066741-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066742" name="Floris Versterlaan 17" originalIdInSource="BAG:0546010000066742" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.17037" lon="4.492633"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066742-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066742-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066743" name="Floris Versterlaan 19" originalIdInSource="BAG:0546010000066743" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170411" lon="4.492648"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066743-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066743-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066744" name="Floris Versterlaan 21" originalIdInSource="BAG:0546010000066744" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170457" lon="4.492676"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066744-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066744-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066745" name="Floris Versterlaan 23" originalIdInSource="BAG:0546010000066745" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170502" lon="4.4927"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066745-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066745-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066746" name="Jan Lievensstraat 39" originalIdInSource="BAG:0546010000066746" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170652" lon="4.492803"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066746-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066746-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066747" name="Jan Lievensstraat 41" originalIdInSource="BAG:0546010000066747" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.17065" lon="4.492877"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066747-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066747-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066748" name="Jan Lievensstraat 43" originalIdInSource="BAG:0546010000066748" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170651" lon="4.492951"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066748-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066748-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066749" name="Jan Lievensstraat 45" originalIdInSource="BAG:0546010000066749" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170655" lon="4.493031"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066749-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066749-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066750" name="Jan Lievensstraat 47" originalIdInSource="BAG:0546010000066750" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170654" lon="4.493105"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066750-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066750-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066751" name="Jan Lievensstraat 49" originalIdInSource="BAG:0546010000066751" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170658" lon="4.493178"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066751-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066751-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066752" name="Jan Lievensstraat 51" originalIdInSource="BAG:0546010000066752" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170663" lon="4.493249"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066752-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066752-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066753" name="Jan Lievensstraat 53" originalIdInSource="BAG:0546010000066753" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.170661" lon="4.493329"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066753-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066753-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066754" name="Jan Lievensstraat 55" originalIdInSource="BAG:0546010000066754" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.17066" lon="4.493406"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066754-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066754-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066755" name="Jan Lievensstraat 57" originalIdInSource="BAG:0546010000066755" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.17066" lon="4.493477"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066755-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066755-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067372" name="Haarlemmerweg 49D" originalIdInSource="BAG:0546010000067372" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.169929" lon="4.490897"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067372-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067372-p" multiplier="864.86" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080948" name="Haarlemmerweg 49" originalIdInSource="BAG:0546010000080948" power="864.86">
          <geometry xsi:type="esdl:Point" lat="52.169641" lon="4.491222"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080948-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080948-p" multiplier="864.86" reference="vorm-afname"/>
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
          <port xsi:type="esdl:OutPort" id="S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000000171-in W-0546010000006746-in W-0546010000028948-in W-0546010000028949-in W-0546010000028950-in W-0546010000028951-in W-0546010000028952-in W-0546010000028953-in W-0546010000028954-in W-0546010000028956-in W-0546010000028957-in W-0546010000028958-in W-0546010000028959-in W-0546010000028960-in W-0546010000028966-in W-0546010000028967-in W-0546010000028971-in W-0546010000028972-in W-0546010000028973-in W-0546010000028974-in W-0546010000028975-in W-0546010000028976-in W-0546010000028977-in W-0546010000028978-in W-0546010000028979-in W-0546010000028980-in W-0546010000028981-in W-0546010000028982-in W-0546010000028983-in W-0546010000028984-in W-0546010000028985-in W-0546010000028986-in W-0546010000028987-in W-0546010000028988-in W-0546010000028989-in W-0546010000028990-in W-0546010000028991-in W-0546010000028992-in W-0546010000028996-in W-0546010000028997-in W-0546010000028998-in W-0546010000028999-in W-0546010000029000-in W-0546010000029001-in W-0546010000029002-in W-0546010000029003-in W-0546010000029004-in W-0546010000029005-in W-0546010000029006-in W-0546010000029007-in W-0546010000029008-in W-0546010000029009-in W-0546010000029010-in W-0546010000029011-in W-0546010000029012-in W-0546010000029013-in W-0546010000029014-in W-0546010000029016-in W-0546010000029017-in W-0546010000029018-in W-0546010000029019-in W-0546010000029021-in W-0546010000056094-in W-0546010000056775-in W-0546010000057251-in W-0546010000057434-in W-0546010000067029-in W-0546010000067373-in W-0546010000067374-in W-0546010000067375-in W-0546010000067376-in W-0546010000067377-in W-0546010000067378-in W-0546010000067379-in W-0546010000067380-in W-0546010000067381-in W-0546010000067382-in W-0546010000067383-in W-0546010000067384-in W-0546010000067385-in W-0546010000067386-in W-0546010000067387-in W-0546010000067388-in W-0546010000067389-in W-0546010000067390-in W-0546010000067391-in W-0546010000067392-in W-0546010000067393-in W-0546010000067395-in W-0546010000067396-in W-0546010000067397-in W-0546010000067398-in W-0546010000067399-in W-0546010000067400-in W-0546010000067401-in W-0546010000067402-in W-0546010000067403-in W-0546010000067404-in W-0546010000067405-in W-0546010000067406-in W-0546010000067407-in W-0546010000067408-in W-0546010000067409-in W-0546010000067410-in W-0546010000067411-in W-0546010000067412-in W-0546010000067413-in W-0546010000067415-in W-0546010000068612-in W-0546010000068613-in W-0546010000068614-in W-0546010000068615-in W-0546010000068616-in W-0546010000068617-in W-0546010000068618-in W-0546010000068619-in W-0546010000068620-in W-0546010000068621-in W-0546010000068622-in W-0546010000068623-in W-0546010000068624-in W-0546010000068625-in W-0546010000070547-in W-0546010000070548-in W-0546010000080256-in W-0546010000080257-in W-0546010000084724-in W-0546010000084725-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000000171" name="Frans van Mierisstraat 10B" originalIdInSource="BAG:0546010000000171" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171018" lon="4.490917"/>
          <port xsi:type="esdl:InPort" id="W-0546010000000171-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000000171-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000006746" name="Frans van Mierisstraat 22A" originalIdInSource="BAG:0546010000006746" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171125" lon="4.491364"/>
          <port xsi:type="esdl:InPort" id="W-0546010000006746-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000006746-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028948" name="Haarlemmerweg 59" originalIdInSource="BAG:0546010000028948" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17088" lon="4.490302"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028948-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028948-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028949" name="Haarlemmerweg 60" originalIdInSource="BAG:0546010000028949" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170925" lon="4.490277"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028949-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028949-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028950" name="Haarlemmerweg 60A" originalIdInSource="BAG:0546010000028950" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170936" lon="4.490296"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028950-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028950-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028951" name="Haarlemmerweg 61" originalIdInSource="BAG:0546010000028951" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170971" lon="4.49025"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028951-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028951-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028952" name="Haarlemmerweg 61A" originalIdInSource="BAG:0546010000028952" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17098" lon="4.490271"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028952-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028952-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028953" name="Haarlemmerweg 62" originalIdInSource="BAG:0546010000028953" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171018" lon="4.490218"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028953-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028953-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028954" name="Haarlemmerweg 63" originalIdInSource="BAG:0546010000028954" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171065" lon="4.490191"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028954-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028954-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028956" name="Haarlemmerweg 63B" originalIdInSource="BAG:0546010000028956" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171108" lon="4.490165"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028956-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028956-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028957" name="Haarlemmerweg 63C" originalIdInSource="BAG:0546010000028957" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171147" lon="4.490141"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028957-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028957-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028958" name="Haarlemmerweg 63D" originalIdInSource="BAG:0546010000028958" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171186" lon="4.490117"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028958-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028958-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028959" name="Haarlemmerweg 63E" originalIdInSource="BAG:0546010000028959" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17122" lon="4.490095"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028959-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028959-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028960" name="Haarlemmerweg 63F" originalIdInSource="BAG:0546010000028960" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17126" lon="4.490069"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028960-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028960-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028966" name="Gabriël Metzustraat 1" originalIdInSource="BAG:0546010000028966" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171312" lon="4.490404"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028966-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028966-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028967" name="Gabriël Metzustraat 3" originalIdInSource="BAG:0546010000028967" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171326" lon="4.4905"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028967-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028967-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028971" name="Gabriël Metzustraat 5" originalIdInSource="BAG:0546010000028971" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171342" lon="4.490573"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028971-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028971-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028972" name="Gabriël Metzustraat 7" originalIdInSource="BAG:0546010000028972" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17137" lon="4.490658"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028972-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028972-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028973" name="Frans van Mierisstraat 1" originalIdInSource="BAG:0546010000028973" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170767" lon="4.490667"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028973-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028973-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028974" name="Frans van Mierisstraat 11" originalIdInSource="BAG:0546010000028974" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170872" lon="4.491031"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028974-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028974-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028975" name="Frans van Mierisstraat 13" originalIdInSource="BAG:0546010000028975" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170895" lon="4.49111"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028975-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028975-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028976" name="Frans van Mierisstraat 15" originalIdInSource="BAG:0546010000028976" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170916" lon="4.491185"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028976-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028976-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028977" name="Frans van Mierisstraat 17" originalIdInSource="BAG:0546010000028977" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170935" lon="4.491256"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028977-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028977-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028978" name="Frans van Mierisstraat 17A" originalIdInSource="BAG:0546010000028978" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170917" lon="4.491274"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028978-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028978-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028979" name="Frans van Mierisstraat 19" originalIdInSource="BAG:0546010000028979" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170953" lon="4.49132"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028979-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028979-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028980" name="Frans van Mierisstraat 19A" originalIdInSource="BAG:0546010000028980" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170935" lon="4.491339"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028980-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028980-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028981" name="Frans van Mierisstraat 21" originalIdInSource="BAG:0546010000028981" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170975" lon="4.4914"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028981-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028981-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028982" name="Frans van Mierisstraat 21A" originalIdInSource="BAG:0546010000028982" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170957" lon="4.49142"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028982-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028982-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028983" name="Frans van Mierisstraat 23" originalIdInSource="BAG:0546010000028983" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170996" lon="4.491473"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028983-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028983-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028984" name="Frans van Mierisstraat 3" originalIdInSource="BAG:0546010000028984" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170787" lon="4.490737"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028984-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028984-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028985" name="Frans van Mierisstraat 5" originalIdInSource="BAG:0546010000028985" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170808" lon="4.490814"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028985-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028985-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028986" name="Frans van Mierisstraat 7" originalIdInSource="BAG:0546010000028986" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170835" lon="4.490902"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028986-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028986-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028987" name="Frans van Mierisstraat 9" originalIdInSource="BAG:0546010000028987" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170855" lon="4.490968"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028987-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028987-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028988" name="Frans van Mierisstraat 25" originalIdInSource="BAG:0546010000028988" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171014" lon="4.491541"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028988-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028988-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028989" name="Frans van Mierisstraat 25A" originalIdInSource="BAG:0546010000028989" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170996" lon="4.491562"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028989-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028989-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028990" name="Frans van Mierisstraat 27" originalIdInSource="BAG:0546010000028990" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171031" lon="4.491601"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028990-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028990-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028991" name="Frans van Mierisstraat 29" originalIdInSource="BAG:0546010000028991" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171056" lon="4.491689"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028991-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028991-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028992" name="Frans van Mierisstraat 31" originalIdInSource="BAG:0546010000028992" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171076" lon="4.49176"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028992-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028992-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028996" name="Frans van Mierisstraat 35" originalIdInSource="BAG:0546010000028996" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171117" lon="4.491904"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028996-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028996-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028997" name="Frans van Mierisstraat 35A" originalIdInSource="BAG:0546010000028997" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171097" lon="4.491924"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028997-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028997-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028998" name="Frans van Mierisstraat 37" originalIdInSource="BAG:0546010000028998" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171137" lon="4.491984"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028998-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028998-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000028999" name="Frans van Mierisstraat 37A" originalIdInSource="BAG:0546010000028999" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17112" lon="4.492007"/>
          <port xsi:type="esdl:InPort" id="W-0546010000028999-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000028999-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029000" name="Frans van Mierisstraat 12" originalIdInSource="BAG:0546010000029000" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171012" lon="4.491011"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029000-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029000-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029001" name="Frans van Mierisstraat 12A" originalIdInSource="BAG:0546010000029001" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171025" lon="4.490997"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029001-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029001-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029002" name="Frans van Mierisstraat 14" originalIdInSource="BAG:0546010000029002" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171033" lon="4.491086"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029002-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029002-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029003" name="Frans van Mierisstraat 14A" originalIdInSource="BAG:0546010000029003" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171047" lon="4.49107"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029003-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029003-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029004" name="Frans van Mierisstraat 16" originalIdInSource="BAG:0546010000029004" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171051" lon="4.491157"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029004-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029004-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029005" name="Frans van Mierisstraat 18" originalIdInSource="BAG:0546010000029005" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171071" lon="4.491238"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029005-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029005-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029006" name="Frans van Mierisstraat 18A" originalIdInSource="BAG:0546010000029006" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171087" lon="4.491222"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029006-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029006-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029007" name="Frans van Mierisstraat 2" originalIdInSource="BAG:0546010000029007" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170908" lon="4.49063"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029007-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029007-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029008" name="Frans van Mierisstraat 20" originalIdInSource="BAG:0546010000029008" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171091" lon="4.491306"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029008-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029008-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029009" name="Frans van Mierisstraat 20A" originalIdInSource="BAG:0546010000029009" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171107" lon="4.49129"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029009-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029009-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029010" name="Frans van Mierisstraat 22" originalIdInSource="BAG:0546010000029010" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17111" lon="4.491379"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029010-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029010-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029011" name="Frans van Mierisstraat 4" originalIdInSource="BAG:0546010000029011" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170931" lon="4.490712"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029011-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029011-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029012" name="Frans van Mierisstraat 6" originalIdInSource="BAG:0546010000029012" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17095" lon="4.49078"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029012-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029012-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029013" name="Frans van Mierisstraat 8" originalIdInSource="BAG:0546010000029013" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17097" lon="4.490861"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029013-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029013-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029014" name="Frans van Mierisstraat 24" originalIdInSource="BAG:0546010000029014" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17113" lon="4.491448"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029014-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029014-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029016" name="Frans van Mierisstraat 26" originalIdInSource="BAG:0546010000029016" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171149" lon="4.491518"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029016-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029016-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029017" name="Frans van Mierisstraat 28" originalIdInSource="BAG:0546010000029017" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171169" lon="4.491589"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029017-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029017-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029018" name="Frans van Mierisstraat 28A" originalIdInSource="BAG:0546010000029018" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171183" lon="4.491572"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029018-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029018-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029019" name="Frans van Mierisstraat 30" originalIdInSource="BAG:0546010000029019" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17119" lon="4.491666"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029019-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029019-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029021" name="Frans van Mierisstraat 36" originalIdInSource="BAG:0546010000029021" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171248" lon="4.491879"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029021-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029021-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056094" name="Frans van Mierisstraat 10A" originalIdInSource="BAG:0546010000056094" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171004" lon="4.490924"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056094-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056094-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056775" name="Frans van Mierisstraat 10" originalIdInSource="BAG:0546010000056775" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170992" lon="4.490936"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056775-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056775-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057251" name="Frans van Mierisstraat 34" originalIdInSource="BAG:0546010000057251" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171229" lon="4.491812"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057251-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057251-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057434" name="Frans van Mierisstraat 12B" originalIdInSource="BAG:0546010000057434" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171037" lon="4.490986"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057434-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057434-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067029" name="Frans van Mierisstraat 33" originalIdInSource="BAG:0546010000067029" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171095" lon="4.491832"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067029-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067029-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067373" name="Floris Versterlaan 29" originalIdInSource="BAG:0546010000067373" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170969" lon="4.49265"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067373-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067373-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067374" name="Floris Versterlaan 31" originalIdInSource="BAG:0546010000067374" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171013" lon="4.49262"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067374-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067374-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067375" name="Floris Versterlaan 33" originalIdInSource="BAG:0546010000067375" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171054" lon="4.492584"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067375-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067375-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067376" name="Floris Versterlaan 35" originalIdInSource="BAG:0546010000067376" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171096" lon="4.492553"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067376-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067376-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067377" name="Floris Versterlaan 37" originalIdInSource="BAG:0546010000067377" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171138" lon="4.492523"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067377-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067377-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067378" name="Floris Versterlaan 39" originalIdInSource="BAG:0546010000067378" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17118" lon="4.49249"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067378-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067378-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067379" name="Floris Versterlaan 41" originalIdInSource="BAG:0546010000067379" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171221" lon="4.492459"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067379-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067379-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067380" name="Floris Versterlaan 43" originalIdInSource="BAG:0546010000067380" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171264" lon="4.492426"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067380-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067380-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067381" name="Floris Versterlaan 45" originalIdInSource="BAG:0546010000067381" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171306" lon="4.492401"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067381-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067381-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067382" name="Floris Versterlaan 47" originalIdInSource="BAG:0546010000067382" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17135" lon="4.49237"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067382-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067382-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067383" name="Floris Versterlaan 49" originalIdInSource="BAG:0546010000067383" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17139" lon="4.49234"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067383-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067383-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067384" name="Floris Versterlaan 51" originalIdInSource="BAG:0546010000067384" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171447" lon="4.492296"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067384-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067384-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067385" name="Gabriël Metzustraat 29" originalIdInSource="BAG:0546010000067385" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17169" lon="4.492165"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067385-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067385-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067386" name="Gabriël Metzustraat 31" originalIdInSource="BAG:0546010000067386" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171699" lon="4.492239"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067386-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067386-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067387" name="Gabriël Metzustraat 33" originalIdInSource="BAG:0546010000067387" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171707" lon="4.492312"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067387-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067387-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067388" name="Gabriël Metzustraat 35" originalIdInSource="BAG:0546010000067388" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171717" lon="4.492385"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067388-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067388-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067389" name="Gabriël Metzustraat 37" originalIdInSource="BAG:0546010000067389" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171728" lon="4.49246"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067389-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067389-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067390" name="Gabriël Metzustraat 39" originalIdInSource="BAG:0546010000067390" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171735" lon="4.492533"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067390-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067390-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067391" name="Gabriël Metzustraat 41" originalIdInSource="BAG:0546010000067391" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171743" lon="4.492605"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067391-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067391-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067392" name="Gabriël Metzustraat 43" originalIdInSource="BAG:0546010000067392" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171751" lon="4.492677"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067392-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067392-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067393" name="Gabriël Metzustraat 45" originalIdInSource="BAG:0546010000067393" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171761" lon="4.492757"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067393-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067393-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067395" name="Cornetkade 18" originalIdInSource="BAG:0546010000067395" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171119" lon="4.493267"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067395-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067395-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067396" name="Cornetkade 20" originalIdInSource="BAG:0546010000067396" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171157" lon="4.493235"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067396-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067396-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067397" name="Cornetkade 22" originalIdInSource="BAG:0546010000067397" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171201" lon="4.493207"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067397-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067397-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067398" name="Cornetkade 24" originalIdInSource="BAG:0546010000067398" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171244" lon="4.49317"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067398-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067398-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067399" name="Cornetkade 26" originalIdInSource="BAG:0546010000067399" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171284" lon="4.49314"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067399-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067399-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067400" name="Cornetkade 28" originalIdInSource="BAG:0546010000067400" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171326" lon="4.49311"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067400-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067400-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067401" name="Cornetkade 30" originalIdInSource="BAG:0546010000067401" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171368" lon="4.493079"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067401-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067401-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067402" name="Cornetkade 32" originalIdInSource="BAG:0546010000067402" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171412" lon="4.493048"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067402-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067402-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067403" name="Cornetkade 34" originalIdInSource="BAG:0546010000067403" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171452" lon="4.493015"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067403-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067403-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067404" name="Cornetkade 36" originalIdInSource="BAG:0546010000067404" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171495" lon="4.492986"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067404-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067404-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067405" name="Cornetkade 38" originalIdInSource="BAG:0546010000067405" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171535" lon="4.492954"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067405-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067405-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067406" name="Cornetkade 40" originalIdInSource="BAG:0546010000067406" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171582" lon="4.492911"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067406-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067406-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067407" name="Jan Lievensstraat 40" originalIdInSource="BAG:0546010000067407" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170822" lon="4.492786"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067407-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067407-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067408" name="Jan Lievensstraat 42" originalIdInSource="BAG:0546010000067408" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170822" lon="4.492864"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067408-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067408-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067409" name="Jan Lievensstraat 44" originalIdInSource="BAG:0546010000067409" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170825" lon="4.492945"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067409-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067409-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067410" name="Jan Lievensstraat 46" originalIdInSource="BAG:0546010000067410" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170828" lon="4.493016"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067410-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067410-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067411" name="Jan Lievensstraat 48" originalIdInSource="BAG:0546010000067411" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170826" lon="4.49309"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067411-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067411-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067412" name="Jan Lievensstraat 50" originalIdInSource="BAG:0546010000067412" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17083" lon="4.493165"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067412-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067412-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067413" name="Jan Lievensstraat 52" originalIdInSource="BAG:0546010000067413" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170831" lon="4.493238"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067413-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067413-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067415" name="Jan Lievensstraat 56" originalIdInSource="BAG:0546010000067415" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170833" lon="4.493404"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067415-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067415-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068612" name="Gabriël Metzustraat 9" originalIdInSource="BAG:0546010000068612" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171386" lon="4.49076"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068612-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068612-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068613" name="Gabriël Metzustraat 9A" originalIdInSource="BAG:0546010000068613" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171402" lon="4.490843"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068613-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068613-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068614" name="Gabriël Metzustraat 11" originalIdInSource="BAG:0546010000068614" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171422" lon="4.490917"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068614-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068614-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068615" name="Gabriël Metzustraat 11A" originalIdInSource="BAG:0546010000068615" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171442" lon="4.490993"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068615-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068615-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068616" name="Gabriël Metzustraat 13" originalIdInSource="BAG:0546010000068616" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171461" lon="4.491071"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068616-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068616-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068617" name="Gabriël Metzustraat 13A" originalIdInSource="BAG:0546010000068617" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171477" lon="4.491137"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068617-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068617-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068618" name="Gabriël Metzustraat 15" originalIdInSource="BAG:0546010000068618" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17149" lon="4.491194"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068618-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068618-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068619" name="Gabriël Metzustraat 15A" originalIdInSource="BAG:0546010000068619" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171511" lon="4.491274"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068619-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068619-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068620" name="Gabriël Metzustraat 17" originalIdInSource="BAG:0546010000068620" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171528" lon="4.49134"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068620-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068620-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068621" name="Gabriël Metzustraat 17A" originalIdInSource="BAG:0546010000068621" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171545" lon="4.491411"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068621-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068621-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068622" name="Gabriël Metzustraat 19" originalIdInSource="BAG:0546010000068622" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171564" lon="4.491479"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068622-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068622-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068623" name="Gabriël Metzustraat 19A" originalIdInSource="BAG:0546010000068623" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171582" lon="4.491555"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068623-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068623-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068624" name="Gabriël Metzustraat 21" originalIdInSource="BAG:0546010000068624" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171595" lon="4.491618"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068624-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068624-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068625" name="Gabriël Metzustraat 21A" originalIdInSource="BAG:0546010000068625" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171615" lon="4.491698"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068625-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068625-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000070547" name="Frans van Mierisstraat 31A" originalIdInSource="BAG:0546010000070547" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171037" lon="4.49179"/>
          <port xsi:type="esdl:InPort" id="W-0546010000070547-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000070547-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000070548" name="Frans van Mierisstraat 31B" originalIdInSource="BAG:0546010000070548" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.171019" lon="4.491802"/>
          <port xsi:type="esdl:InPort" id="W-0546010000070548-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000070548-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080256" name="Frans van Mierisstraat 1A" originalIdInSource="BAG:0546010000080256" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170735" lon="4.490568"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080256-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080256-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080257" name="Frans van Mierisstraat 1B" originalIdInSource="BAG:0546010000080257" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170719" lon="4.490507"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080257-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080257-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084724" name="Haarlemmerweg 58A" originalIdInSource="BAG:0546010000084724" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.170851" lon="4.490391"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084724-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084724-p" multiplier="2039.06" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084725" name="Haarlemmerweg 58B" originalIdInSource="BAG:0546010000084725" power="2039.06">
          <geometry xsi:type="esdl:Point" lat="52.17086" lon="4.490434"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084725-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084725-p" multiplier="2039.06" reference="vorm-afname"/>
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

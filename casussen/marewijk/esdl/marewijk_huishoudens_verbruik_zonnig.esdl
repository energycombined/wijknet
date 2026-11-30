<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="Marewijk Leiden (huishoudens_kaal, zonnigste week 20-26 april 2026)" description="Echt: trafo's (Liander), woningen (BAG), profielen (gebiedsprofielen netbeheerders), zon (straling KNMI, zelfde jaar). Geconstrueerd: ring, kabels, impedanties, OS-trafo's." id="2d2fb447-eaa2-4329-a15e-af296b84c48f">
  <instance xsi:type="esdl:Instance" id="d98b3a07-ce8d-4058-9b4b-4e6d18625188" name="Instance">
    <area xsi:type="esdl:Area" id="a2ac2e08-bbb8-4bf8-9547-ff0f0090d459" name="Leiden">
      <area xsi:type="esdl:Area" id="BU05460101" name="Marewijk" scope="NEIGHBOURHOOD">
        <asset xsi:type="esdl:Joint" id="S01-MS" name="S01 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16088342" lon="4.493707063"/>
          <port xsi:type="esdl:InPort" id="S01-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-in K02-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S01" name="Marewijk S01" description="Liander: capaciteit 400, gemeten piek 147 kW; 268 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002881-EL-T02" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16088342" lon="4.493707063"/>
          <port xsi:type="esdl:InPort" id="S01-in" name="InPort" carrier="elektriciteit" connectedTo="S01-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S01-LS" name="S01 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16088342" lon="4.493707063"/>
          <port xsi:type="esdl:InPort" id="S01-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S01-uit"/>
          <port xsi:type="esdl:OutPort" id="S01-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000005022-in W-0546010000005815-in W-0546010000005819-in W-0546010000005820-in W-0546010000005822-in W-0546010000005824-in W-0546010000006551-in W-0546010000006554-in W-0546010000007132-in W-0546010000016387-in W-0546010000016388-in W-0546010000016389-in W-0546010000016390-in W-0546010000016391-in W-0546010000016392-in W-0546010000016393-in W-0546010000016394-in W-0546010000016395-in W-0546010000016396-in W-0546010000016397-in W-0546010000016398-in W-0546010000016399-in W-0546010000016400-in W-0546010000016401-in W-0546010000016402-in W-0546010000016403-in W-0546010000016404-in W-0546010000016405-in W-0546010000016407-in W-0546010000016408-in W-0546010000016409-in W-0546010000016410-in W-0546010000016411-in W-0546010000016412-in W-0546010000016413-in W-0546010000016414-in W-0546010000016415-in W-0546010000016416-in W-0546010000016417-in W-0546010000016418-in W-0546010000016419-in W-0546010000016420-in W-0546010000016421-in W-0546010000016422-in W-0546010000016423-in W-0546010000016424-in W-0546010000016425-in W-0546010000016426-in W-0546010000016427-in W-0546010000016428-in W-0546010000016429-in W-0546010000016430-in W-0546010000016431-in W-0546010000016432-in W-0546010000016433-in W-0546010000016434-in W-0546010000016435-in W-0546010000016436-in W-0546010000016437-in W-0546010000016438-in W-0546010000016439-in W-0546010000016440-in W-0546010000016441-in W-0546010000016442-in W-0546010000016443-in W-0546010000016444-in W-0546010000016445-in W-0546010000016446-in W-0546010000016447-in W-0546010000016448-in W-0546010000016449-in W-0546010000016450-in W-0546010000016451-in W-0546010000016452-in W-0546010000016453-in W-0546010000016454-in W-0546010000016455-in W-0546010000016456-in W-0546010000016457-in W-0546010000016458-in W-0546010000016459-in W-0546010000016460-in W-0546010000016461-in W-0546010000016462-in W-0546010000016463-in W-0546010000016464-in W-0546010000016465-in W-0546010000016466-in W-0546010000016467-in W-0546010000016468-in W-0546010000016469-in W-0546010000016470-in W-0546010000016471-in W-0546010000016472-in W-0546010000016473-in W-0546010000016474-in W-0546010000016475-in W-0546010000016476-in W-0546010000016477-in W-0546010000016478-in W-0546010000016479-in W-0546010000016480-in W-0546010000016481-in W-0546010000016482-in W-0546010000016483-in W-0546010000016484-in W-0546010000016485-in W-0546010000016486-in W-0546010000016487-in W-0546010000016488-in W-0546010000016489-in W-0546010000016490-in W-0546010000016491-in W-0546010000016492-in W-0546010000016493-in W-0546010000016494-in W-0546010000016495-in W-0546010000016496-in W-0546010000016497-in W-0546010000016498-in W-0546010000016499-in W-0546010000016500-in W-0546010000016501-in W-0546010000016504-in W-0546010000016505-in W-0546010000016506-in W-0546010000016507-in W-0546010000016508-in W-0546010000016519-in W-0546010000016520-in W-0546010000016521-in W-0546010000016522-in W-0546010000016523-in W-0546010000016525-in W-0546010000016527-in W-0546010000016528-in W-0546010000016530-in W-0546010000016531-in W-0546010000016532-in W-0546010000016533-in W-0546010000016534-in W-0546010000016535-in W-0546010000016536-in W-0546010000016537-in W-0546010000016540-in W-0546010000016541-in W-0546010000016542-in W-0546010000016543-in W-0546010000016544-in W-0546010000016547-in W-0546010000016548-in W-0546010000016549-in W-0546010000016551-in W-0546010000016552-in W-0546010000016554-in W-0546010000016555-in W-0546010000016556-in W-0546010000016557-in W-0546010000016558-in W-0546010000016559-in W-0546010000016562-in W-0546010000016563-in W-0546010000016565-in W-0546010000016596-in W-0546010000016597-in W-0546010000016598-in W-0546010000016599-in W-0546010000016600-in W-0546010000016604-in W-0546010000016605-in W-0546010000016606-in W-0546010000016607-in W-0546010000016608-in W-0546010000016610-in W-0546010000016652-in W-0546010000016655-in W-0546010000016656-in W-0546010000016657-in W-0546010000016659-in W-0546010000016662-in W-0546010000016663-in W-0546010000016664-in W-0546010000016665-in W-0546010000017091-in W-0546010000017092-in W-0546010000017093-in W-0546010000017094-in W-0546010000017095-in W-0546010000017096-in W-0546010000017097-in W-0546010000017098-in W-0546010000017099-in W-0546010000017100-in W-0546010000017101-in W-0546010000017102-in W-0546010000017103-in W-0546010000017184-in W-0546010000017185-in W-0546010000017186-in W-0546010000017187-in W-0546010000017189-in W-0546010000017191-in W-0546010000017192-in W-0546010000017193-in W-0546010000055496-in W-0546010000056805-in W-0546010000056806-in W-0546010000056807-in W-0546010000056808-in W-0546010000056809-in W-0546010000057085-in W-0546010000057086-in W-0546010000057087-in W-0546010000058403-in W-0546010000060194-in W-0546010000060384-in W-0546010000060520-in W-0546010000065736-in W-0546010000065737-in W-0546010000065738-in W-0546010000065739-in W-0546010000065740-in W-0546010000071293-in W-0546010000071294-in W-0546010000071295-in W-0546010000071296-in W-0546010000071297-in W-0546010000071298-in W-0546010000071299-in W-0546010000071300-in W-0546010000073632-in W-0546010000073633-in W-0546010000073634-in W-0546010000073652-in W-0546010000073773-in W-0546010000074061-in W-0546010000074062-in W-0546010000074567-in W-0546010000074568-in W-0546010000074569-in W-0546010000074570-in W-0546010000074571-in W-0546010000074572-in W-0546010000074842-in W-0546010000074843-in W-0546010000076349-in W-0546010000076350-in W-0546010000076351-in W-0546010000076352-in W-0546010000076707-in W-0546010000076708-in W-0546010000076709-in W-0546010000077798-in W-0546010000077799-in W-0546010000077800-in W-0546010000079117-in W-0546010000079118-in W-0546010000079119-in W-0546010000080241-in W-0546010000080242-in W-0546010000080243-in W-0546010000080244-in W-0546010000080867-in W-0546010000080868-in W-0546010000083824-in W-0546010000083825-in W-0546010000083826-in W-0546010000084975-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005022" name="Bouwelouwensteeg 49" originalIdInSource="BAG:0546010000005022" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160717" lon="4.494668"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005022-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005022-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005815" name="Vollersgracht 20A" originalIdInSource="BAG:0546010000005815" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161399" lon="4.493426"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005815-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005815-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005819" name="Van der Werfstraat 23E" originalIdInSource="BAG:0546010000005819" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160651" lon="4.493726"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005819-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005819-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005820" name="Van der Werfstraat 23H" originalIdInSource="BAG:0546010000005820" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160634" lon="4.493586"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005820-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005820-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005822" name="Van der Werfstraat 29" originalIdInSource="BAG:0546010000005822" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160836" lon="4.494761"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005822-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005822-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005824" name="Van der Werfstraat 35" originalIdInSource="BAG:0546010000005824" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160866" lon="4.494949"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005824-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005824-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000006551" name="Van der Werfstraat 23B" originalIdInSource="BAG:0546010000006551" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160663" lon="4.493674"/>
          <port xsi:type="esdl:InPort" id="W-0546010000006551-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000006551-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000006554" name="Van der Werfstraat 60" originalIdInSource="BAG:0546010000006554" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160868" lon="4.494362"/>
          <port xsi:type="esdl:InPort" id="W-0546010000006554-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000006554-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000007132" name="Grevenstraat 18" originalIdInSource="BAG:0546010000007132" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160902" lon="4.494121"/>
          <port xsi:type="esdl:InPort" id="W-0546010000007132-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000007132-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016387" name="Joost Frans van der Lindenpoort 1" originalIdInSource="BAG:0546010000016387" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161139" lon="4.494047"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016387-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016387-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016388" name="Joost Frans van der Lindenpoort 10" originalIdInSource="BAG:0546010000016388" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161003" lon="4.494106"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016388-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016388-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016389" name="Joost Frans van der Lindenpoort 11" originalIdInSource="BAG:0546010000016389" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160973" lon="4.494111"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016389-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016389-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016390" name="Joost Frans van der Lindenpoort 12" originalIdInSource="BAG:0546010000016390" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160942" lon="4.494115"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016390-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016390-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016391" name="Joost Frans van der Lindenpoort 2" originalIdInSource="BAG:0546010000016391" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16114" lon="4.4941"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016391-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016391-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016392" name="Joost Frans van der Lindenpoort 3" originalIdInSource="BAG:0546010000016392" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161143" lon="4.494172"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016392-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016392-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016393" name="Joost Frans van der Lindenpoort 4" originalIdInSource="BAG:0546010000016393" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161145" lon="4.494225"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016393-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016393-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016394" name="Joost Frans van der Lindenpoort 5" originalIdInSource="BAG:0546010000016394" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161129" lon="4.494332"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016394-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016394-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016395" name="Joost Frans van der Lindenpoort 6" originalIdInSource="BAG:0546010000016395" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161044" lon="4.49432"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016395-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016395-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016396" name="Joost Frans van der Lindenpoort 7" originalIdInSource="BAG:0546010000016396" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161039" lon="4.494256"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016396-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016396-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016397" name="Joost Frans van der Lindenpoort 8" originalIdInSource="BAG:0546010000016397" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161034" lon="4.494193"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016397-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016397-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016398" name="Joost Frans van der Lindenpoort 9" originalIdInSource="BAG:0546010000016398" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161029" lon="4.494127"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016398-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016398-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016399" name="Druckerstraat 1" originalIdInSource="BAG:0546010000016399" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161762" lon="4.494405"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016399-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016399-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016400" name="Druckerstraat 11" originalIdInSource="BAG:0546010000016400" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16122" lon="4.494488"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016400-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016400-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016401" name="Druckerstraat 13" originalIdInSource="BAG:0546010000016401" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161166" lon="4.494497"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016401-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016401-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016402" name="Druckerstraat 15" originalIdInSource="BAG:0546010000016402" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161099" lon="4.494508"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016402-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016402-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016403" name="Druckerstraat 17" originalIdInSource="BAG:0546010000016403" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161031" lon="4.494519"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016403-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016403-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016404" name="Druckerstraat 19" originalIdInSource="BAG:0546010000016404" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160952" lon="4.494531"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016404-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016404-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016405" name="Druckerstraat 1A" originalIdInSource="BAG:0546010000016405" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161939" lon="4.49439"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016405-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016405-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016407" name="Druckerstraat 21" originalIdInSource="BAG:0546010000016407" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160899" lon="4.494538"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016407-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016407-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016408" name="Druckerstraat 21A" originalIdInSource="BAG:0546010000016408" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160914" lon="4.494534"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016408-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016408-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016409" name="Druckerstraat 3" originalIdInSource="BAG:0546010000016409" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161714" lon="4.494413"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016409-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016409-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016410" name="Druckerstraat 5" originalIdInSource="BAG:0546010000016410" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161656" lon="4.494421"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016410-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016410-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016411" name="Druckerstraat 7" originalIdInSource="BAG:0546010000016411" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161611" lon="4.494427"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016411-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016411-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016412" name="Druckerstraat 9" originalIdInSource="BAG:0546010000016412" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161279" lon="4.494479"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016412-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016412-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016413" name="Druckerstraat 10" originalIdInSource="BAG:0546010000016413" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161689" lon="4.494562"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016413-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016413-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016414" name="Druckerstraat 12" originalIdInSource="BAG:0546010000016414" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161629" lon="4.494572"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016414-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016414-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016415" name="Druckerstraat 12A" originalIdInSource="BAG:0546010000016415" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161634" lon="4.494593"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016415-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016415-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016416" name="Druckerstraat 14" originalIdInSource="BAG:0546010000016416" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161587" lon="4.49459"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016416-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016416-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016417" name="Druckerstraat 14A" originalIdInSource="BAG:0546010000016417" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161591" lon="4.494612"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016417-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016417-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016418" name="Druckerstraat 16" originalIdInSource="BAG:0546010000016418" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161539" lon="4.494598"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016418-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016418-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016419" name="Druckerstraat 18" originalIdInSource="BAG:0546010000016419" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161485" lon="4.494606"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016419-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016419-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016420" name="Druckerstraat 18A" originalIdInSource="BAG:0546010000016420" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16149" lon="4.494627"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016420-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016420-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016421" name="Druckerstraat 2" originalIdInSource="BAG:0546010000016421" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161962" lon="4.494536"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016421-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016421-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016422" name="Druckerstraat 2A" originalIdInSource="BAG:0546010000016422" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161967" lon="4.494558"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016422-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016422-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016423" name="Druckerstraat 4" originalIdInSource="BAG:0546010000016423" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161839" lon="4.494555"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016423-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016423-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016424" name="Druckerstraat 4A" originalIdInSource="BAG:0546010000016424" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161844" lon="4.494577"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016424-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016424-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016425" name="Druckerstraat 6" originalIdInSource="BAG:0546010000016425" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161795" lon="4.494546"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016425-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016425-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016426" name="Druckerstraat 6A" originalIdInSource="BAG:0546010000016426" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.1618" lon="4.494567"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016426-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016426-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016427" name="Druckerstraat 8" originalIdInSource="BAG:0546010000016427" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161749" lon="4.494553"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016427-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016427-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016428" name="Druckerstraat 8A" originalIdInSource="BAG:0546010000016428" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161754" lon="4.494575"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016428-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016428-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016429" name="Druckerstraat 20" originalIdInSource="BAG:0546010000016429" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161433" lon="4.494614"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016429-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016429-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016430" name="Druckerstraat 20A" originalIdInSource="BAG:0546010000016430" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161437" lon="4.494635"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016430-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016430-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016431" name="Druckerstraat 22" originalIdInSource="BAG:0546010000016431" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161376" lon="4.494623"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016431-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016431-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016432" name="Druckerstraat 24" originalIdInSource="BAG:0546010000016432" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161319" lon="4.494631"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016432-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016432-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016433" name="Druckerstraat 24A" originalIdInSource="BAG:0546010000016433" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161324" lon="4.494653"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016433-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016433-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016434" name="Druckerstraat 26" originalIdInSource="BAG:0546010000016434" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161274" lon="4.494627"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016434-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016434-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016435" name="Druckerstraat 26A" originalIdInSource="BAG:0546010000016435" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161278" lon="4.494649"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016435-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016435-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016436" name="Druckerstraat 28" originalIdInSource="BAG:0546010000016436" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161218" lon="4.494636"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016436-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016436-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016437" name="Druckerstraat 30" originalIdInSource="BAG:0546010000016437" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161168" lon="4.494644"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016437-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016437-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016438" name="Druckerstraat 30A" originalIdInSource="BAG:0546010000016438" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161173" lon="4.494666"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016438-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016438-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016439" name="Druckerstraat 32" originalIdInSource="BAG:0546010000016439" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161109" lon="4.494655"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016439-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016439-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016440" name="Druckerstraat 32A" originalIdInSource="BAG:0546010000016440" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161113" lon="4.494676"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016440-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016440-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016441" name="Druckerstraat 34" originalIdInSource="BAG:0546010000016441" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161017" lon="4.494669"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016441-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016441-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016442" name="Marendorpse Dwarsstraat 1" originalIdInSource="BAG:0546010000016442" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161359" lon="4.494034"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016442-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016442-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016443" name="Marendorpse Dwarsstraat 10" originalIdInSource="BAG:0546010000016443" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161482" lon="4.494319"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016443-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016443-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016444" name="Marendorpse Dwarsstraat 11" originalIdInSource="BAG:0546010000016444" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161381" lon="4.494415"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016444-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016444-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016445" name="Marendorpse Dwarsstraat 12" originalIdInSource="BAG:0546010000016445" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161488" lon="4.494393"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016445-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016445-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016446" name="Marendorpse Dwarsstraat 2" originalIdInSource="BAG:0546010000016446" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161467" lon="4.494004"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016446-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016446-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016447" name="Marendorpse Dwarsstraat 3" originalIdInSource="BAG:0546010000016447" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161363" lon="4.494111"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016447-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016447-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016448" name="Marendorpse Dwarsstraat 4" originalIdInSource="BAG:0546010000016448" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16147" lon="4.494071"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016448-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016448-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016449" name="Marendorpse Dwarsstraat 5" originalIdInSource="BAG:0546010000016449" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161367" lon="4.49419"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016449-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016449-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016450" name="Marendorpse Dwarsstraat 6" originalIdInSource="BAG:0546010000016450" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161474" lon="4.494156"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016450-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016450-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016451" name="Marendorpse Dwarsstraat 7" originalIdInSource="BAG:0546010000016451" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161371" lon="4.494265"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016451-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016451-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016452" name="Marendorpse Dwarsstraat 8" originalIdInSource="BAG:0546010000016452" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161478" lon="4.494223"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016452-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016452-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016453" name="Marendorpse Dwarsstraat 9" originalIdInSource="BAG:0546010000016453" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161377" lon="4.494341"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016453-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016453-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016454" name="Grevenstraat 1" originalIdInSource="BAG:0546010000016454" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161966" lon="4.493731"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016454-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016454-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016455" name="Grevenstraat 11" originalIdInSource="BAG:0546010000016455" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161668" lon="4.493764"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016455-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016455-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016456" name="Grevenstraat 13" originalIdInSource="BAG:0546010000016456" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161608" lon="4.493776"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016456-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016456-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016457" name="Grevenstraat 13A" originalIdInSource="BAG:0546010000016457" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161603" lon="4.493754"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016457-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016457-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016458" name="Grevenstraat 15" originalIdInSource="BAG:0546010000016458" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161558" lon="4.493775"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016458-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016458-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016459" name="Grevenstraat 15A" originalIdInSource="BAG:0546010000016459" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161554" lon="4.493752"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016459-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016459-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016460" name="Grevenstraat 17" originalIdInSource="BAG:0546010000016460" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161514" lon="4.493783"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016460-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016460-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016461" name="Grevenstraat 19" originalIdInSource="BAG:0546010000016461" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161464" lon="4.493791"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016461-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016461-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016462" name="Grevenstraat 19A" originalIdInSource="BAG:0546010000016462" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161459" lon="4.493769"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016462-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016462-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016463" name="Grevenstraat 1A" originalIdInSource="BAG:0546010000016463" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161999" lon="4.493731"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016463-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016463-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016464" name="Grevenstraat 21" originalIdInSource="BAG:0546010000016464" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161418" lon="4.493799"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016464-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016464-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016465" name="Grevenstraat 21A" originalIdInSource="BAG:0546010000016465" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161413" lon="4.493777"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016465-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016465-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016466" name="Grevenstraat 3" originalIdInSource="BAG:0546010000016466" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161875" lon="4.493734"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016466-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016466-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016467" name="Grevenstraat 3A" originalIdInSource="BAG:0546010000016467" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161871" lon="4.493711"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016467-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016467-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016468" name="Grevenstraat 5" originalIdInSource="BAG:0546010000016468" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161826" lon="4.493735"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016468-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016468-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016469" name="Grevenstraat 5A" originalIdInSource="BAG:0546010000016469" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161822" lon="4.493712"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016469-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016469-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016470" name="Grevenstraat 7" originalIdInSource="BAG:0546010000016470" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161767" lon="4.493742"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016470-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016470-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016471" name="Grevenstraat 7A" originalIdInSource="BAG:0546010000016471" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161762" lon="4.49372"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016471-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016471-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016472" name="Grevenstraat 9" originalIdInSource="BAG:0546010000016472" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16172" lon="4.493752"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016472-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016472-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016473" name="Grevenstraat 9A" originalIdInSource="BAG:0546010000016473" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161715" lon="4.49373"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016473-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016473-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016474" name="Grevenstraat 23" originalIdInSource="BAG:0546010000016474" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16136" lon="4.493811"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016474-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016474-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016475" name="Grevenstraat 23A" originalIdInSource="BAG:0546010000016475" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161356" lon="4.493788"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016475-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016475-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016476" name="Grevenstraat 25" originalIdInSource="BAG:0546010000016476" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161292" lon="4.493812"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016476-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016476-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016477" name="Grevenstraat 27" originalIdInSource="BAG:0546010000016477" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161241" lon="4.493837"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016477-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016477-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016478" name="Grevenstraat 27A" originalIdInSource="BAG:0546010000016478" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16124" lon="4.493803"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016478-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016478-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016479" name="Grevenstraat 29" originalIdInSource="BAG:0546010000016479" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161183" lon="4.49385"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016479-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016479-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016480" name="Grevenstraat 29A" originalIdInSource="BAG:0546010000016480" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16118" lon="4.493816"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016480-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016480-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016481" name="Grevenstraat 31" originalIdInSource="BAG:0546010000016481" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161134" lon="4.493863"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016481-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016481-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016482" name="Grevenstraat 33" originalIdInSource="BAG:0546010000016482" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161086" lon="4.49387"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016482-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016482-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016483" name="Grevenstraat 33A" originalIdInSource="BAG:0546010000016483" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16108" lon="4.49384"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016483-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016483-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016484" name="Grevenstraat 35" originalIdInSource="BAG:0546010000016484" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161035" lon="4.493888"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016484-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016484-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016485" name="Grevenstraat 35A" originalIdInSource="BAG:0546010000016485" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161033" lon="4.493859"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016485-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016485-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016486" name="Grevenstraat 37" originalIdInSource="BAG:0546010000016486" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161002" lon="4.493901"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016486-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016486-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016487" name="Grevenstraat 37A" originalIdInSource="BAG:0546010000016487" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160997" lon="4.493879"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016487-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016487-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016488" name="Grevenstraat 39" originalIdInSource="BAG:0546010000016488" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160934" lon="4.493915"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016488-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016488-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016489" name="Grevenstraat 39A" originalIdInSource="BAG:0546010000016489" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160929" lon="4.493893"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016489-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016489-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016490" name="Grevenstraat 41" originalIdInSource="BAG:0546010000016490" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160879" lon="4.493926"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016490-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016490-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016491" name="Grevenstraat 41A" originalIdInSource="BAG:0546010000016491" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160875" lon="4.493904"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016491-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016491-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016492" name="Grevenstraat 43" originalIdInSource="BAG:0546010000016492" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160825" lon="4.493937"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016492-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016492-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016493" name="Grevenstraat 43A" originalIdInSource="BAG:0546010000016493" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16082" lon="4.493915"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016493-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016493-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016494" name="Grevenstraat 10" originalIdInSource="BAG:0546010000016494" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161574" lon="4.49393"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016494-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016494-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016495" name="Grevenstraat 12" originalIdInSource="BAG:0546010000016495" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161256" lon="4.493994"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016495-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016495-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016496" name="Grevenstraat 14" originalIdInSource="BAG:0546010000016496" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.1612" lon="4.494006"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016496-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016496-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016497" name="Grevenstraat 2" originalIdInSource="BAG:0546010000016497" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161767" lon="4.493892"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016497-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016497-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016498" name="Grevenstraat 2A" originalIdInSource="BAG:0546010000016498" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161959" lon="4.493884"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016498-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016498-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016499" name="Grevenstraat 4" originalIdInSource="BAG:0546010000016499" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161726" lon="4.4939"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016499-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016499-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016500" name="Grevenstraat 6" originalIdInSource="BAG:0546010000016500" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161674" lon="4.49391"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016500-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016500-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016501" name="Grevenstraat 8" originalIdInSource="BAG:0546010000016501" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161632" lon="4.493919"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016501-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016501-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016504" name="Vollersgracht 13" originalIdInSource="BAG:0546010000016504" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161657" lon="4.493107"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016504-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016504-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016505" name="Vollersgracht 17" originalIdInSource="BAG:0546010000016505" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161591" lon="4.493118"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016505-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016505-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016506" name="Vollersgracht 19" originalIdInSource="BAG:0546010000016506" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161557" lon="4.493122"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016506-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016506-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016507" name="Vollersgracht 19A" originalIdInSource="BAG:0546010000016507" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161552" lon="4.493101"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016507-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016507-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016508" name="Vollersgracht 1A" originalIdInSource="BAG:0546010000016508" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161981" lon="4.493034"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016508-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016508-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016519" name="Vollersgracht 23" originalIdInSource="BAG:0546010000016519" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161473" lon="4.49313"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016519-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016519-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016520" name="Vollersgracht 23A" originalIdInSource="BAG:0546010000016520" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161467" lon="4.493108"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016520-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016520-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016521" name="Vollersgracht 27" originalIdInSource="BAG:0546010000016521" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16138" lon="4.493146"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016521-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016521-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016522" name="Vollersgracht 29" originalIdInSource="BAG:0546010000016522" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161338" lon="4.493152"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016522-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016522-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016523" name="Vollersgracht 3" originalIdInSource="BAG:0546010000016523" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161849" lon="4.493088"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016523-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016523-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016525" name="Vollersgracht 33" originalIdInSource="BAG:0546010000016525" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161295" lon="4.493163"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016525-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016525-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016527" name="Vollersgracht 39" originalIdInSource="BAG:0546010000016527" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161135" lon="4.493186"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016527-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016527-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016528" name="Vollersgracht 3A" originalIdInSource="BAG:0546010000016528" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161848" lon="4.493062"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016528-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016528-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016530" name="Vollersgracht 43" originalIdInSource="BAG:0546010000016530" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161054" lon="4.4932"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016530-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016530-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016531" name="Vollersgracht 47" originalIdInSource="BAG:0546010000016531" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160981" lon="4.493207"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016531-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016531-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016532" name="Vollersgracht 49" originalIdInSource="BAG:0546010000016532" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160941" lon="4.49321"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016532-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016532-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016533" name="Vollersgracht 5" originalIdInSource="BAG:0546010000016533" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161791" lon="4.493095"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016533-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016533-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016534" name="Vollersgracht 51" originalIdInSource="BAG:0546010000016534" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160899" lon="4.493216"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016534-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016534-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016535" name="Vollersgracht 53" originalIdInSource="BAG:0546010000016535" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16085" lon="4.493223"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016535-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016535-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016536" name="Vollersgracht 55" originalIdInSource="BAG:0546010000016536" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160814" lon="4.493227"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016536-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016536-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016537" name="Vollersgracht 7" originalIdInSource="BAG:0546010000016537" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161743" lon="4.493095"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016537-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016537-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016540" name="Vollersgracht 10A" originalIdInSource="BAG:0546010000016540" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161747" lon="4.493347"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016540-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016540-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016541" name="Vollersgracht 10B" originalIdInSource="BAG:0546010000016541" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161715" lon="4.493354"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016541-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016541-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016542" name="Vollersgracht 10C" originalIdInSource="BAG:0546010000016542" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161675" lon="4.493357"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016542-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016542-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016543" name="Vollersgracht 10D" originalIdInSource="BAG:0546010000016543" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161627" lon="4.493366"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016543-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016543-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016544" name="Vollersgracht 12" originalIdInSource="BAG:0546010000016544" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161572" lon="4.493372"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016544-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016544-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016547" name="Vollersgracht 22" originalIdInSource="BAG:0546010000016547" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161348" lon="4.493406"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016547-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016547-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016548" name="Vollersgracht 24" originalIdInSource="BAG:0546010000016548" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161299" lon="4.493414"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016548-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016548-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016549" name="Vollersgracht 26" originalIdInSource="BAG:0546010000016549" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161243" lon="4.493454"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016549-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016549-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016551" name="Vollersgracht 28" originalIdInSource="BAG:0546010000016551" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161211" lon="4.493429"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016551-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016551-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016552" name="Vollersgracht 2A" originalIdInSource="BAG:0546010000016552" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16192" lon="4.493226"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016552-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016552-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016554" name="Vollersgracht 32" originalIdInSource="BAG:0546010000016554" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161129" lon="4.493442"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016554-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016554-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016555" name="Vollersgracht 34" originalIdInSource="BAG:0546010000016555" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16109" lon="4.493448"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016555-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016555-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016556" name="Vollersgracht 36" originalIdInSource="BAG:0546010000016556" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161058" lon="4.493453"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016556-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016556-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016557" name="Vollersgracht 38" originalIdInSource="BAG:0546010000016557" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161029" lon="4.493458"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016557-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016557-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016558" name="Vollersgracht 4" originalIdInSource="BAG:0546010000016558" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161879" lon="4.49323"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016558-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016558-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016559" name="Vollersgracht 40" originalIdInSource="BAG:0546010000016559" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160987" lon="4.493465"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016559-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016559-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016562" name="Vollersgracht 46" originalIdInSource="BAG:0546010000016562" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160838" lon="4.493484"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016562-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016562-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016563" name="Vollersgracht 6" originalIdInSource="BAG:0546010000016563" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161843" lon="4.493234"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016563-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016563-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016565" name="Vollersgracht 8" originalIdInSource="BAG:0546010000016565" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161807" lon="4.493238"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016565-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016565-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016596" name="Van der Werfstraat 23A" originalIdInSource="BAG:0546010000016596" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160668" lon="4.493719"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016596-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016596-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016597" name="Van der Werfstraat 23C" originalIdInSource="BAG:0546010000016597" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160657" lon="4.493625"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016597-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016597-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016598" name="Van der Werfstraat 23D" originalIdInSource="BAG:0546010000016598" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160652" lon="4.493579"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016598-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016598-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016599" name="Van der Werfstraat 23F" originalIdInSource="BAG:0546010000016599" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160645" lon="4.493681"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016599-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016599-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016600" name="Van der Werfstraat 23G" originalIdInSource="BAG:0546010000016600" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160639" lon="4.493632"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016600-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016600-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016604" name="Van der Werfstraat 27" originalIdInSource="BAG:0546010000016604" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160808" lon="4.494618"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016604-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016604-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016605" name="Van der Werfstraat 27A" originalIdInSource="BAG:0546010000016605" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160796" lon="4.49463"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016605-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016605-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016606" name="Bouwelouwensteeg 47" originalIdInSource="BAG:0546010000016606" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160771" lon="4.494662"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016606-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016606-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016607" name="Bouwelouwensteeg 50" originalIdInSource="BAG:0546010000016607" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160785" lon="4.49474"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016607-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016607-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016608" name="Bouwelouwensteeg 51" originalIdInSource="BAG:0546010000016608" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160664" lon="4.494677"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016608-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016608-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016610" name="Bouwelouwensteeg 53" originalIdInSource="BAG:0546010000016610" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160662" lon="4.494651"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016610-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016610-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016652" name="Van der Werfstraat 36" originalIdInSource="BAG:0546010000016652" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160764" lon="4.493489"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016652-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016652-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016655" name="Van der Werfstraat 54" originalIdInSource="BAG:0546010000016655" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160836" lon="4.494156"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016655-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016655-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016656" name="Van der Werfstraat 54A" originalIdInSource="BAG:0546010000016656" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160847" lon="4.494149"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016656-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016656-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016657" name="Van der Werfstraat 56A" originalIdInSource="BAG:0546010000016657" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16086" lon="4.494223"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016657-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016657-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016659" name="Van der Werfstraat 58A" originalIdInSource="BAG:0546010000016659" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16087" lon="4.494284"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016659-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016659-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016662" name="Van der Werfstraat 62" originalIdInSource="BAG:0546010000016662" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16091" lon="4.494691"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016662-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016662-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016663" name="Van der Werfstraat 64" originalIdInSource="BAG:0546010000016663" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160925" lon="4.494785"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016663-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016663-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016664" name="Van der Werfstraat 64A" originalIdInSource="BAG:0546010000016664" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160938" lon="4.494772"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016664-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016664-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016665" name="Van der Werfstraat 64B" originalIdInSource="BAG:0546010000016665" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160953" lon="4.494766"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016665-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016665-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017091" name="Meermanshof 17" originalIdInSource="BAG:0546010000017091" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161213" lon="4.494961"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017091-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017091-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017092" name="Meermanshof 18" originalIdInSource="BAG:0546010000017092" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16124" lon="4.494894"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017092-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017092-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017093" name="Meermanshof 19" originalIdInSource="BAG:0546010000017093" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16129" lon="4.494887"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017093-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017093-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017094" name="Meermanshof 20" originalIdInSource="BAG:0546010000017094" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161331" lon="4.494881"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017094-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017094-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017095" name="Meermanshof 21" originalIdInSource="BAG:0546010000017095" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161374" lon="4.494875"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017095-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017095-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017096" name="Meermanshof 22" originalIdInSource="BAG:0546010000017096" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161418" lon="4.49487"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017096-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017096-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017097" name="Meermanshof 23" originalIdInSource="BAG:0546010000017097" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161459" lon="4.494862"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017097-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017097-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017098" name="Meermanshof 24" originalIdInSource="BAG:0546010000017098" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161502" lon="4.494857"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017098-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017098-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017099" name="Meermanshof 25" originalIdInSource="BAG:0546010000017099" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161545" lon="4.494854"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017099-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017099-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017100" name="Meermanshof 26" originalIdInSource="BAG:0546010000017100" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161587" lon="4.494847"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017100-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017100-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017101" name="Meermanshof 27" originalIdInSource="BAG:0546010000017101" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16163" lon="4.49484"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017101-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017101-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017102" name="Meermanshof 28" originalIdInSource="BAG:0546010000017102" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161678" lon="4.494833"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017102-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017102-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017103" name="Meermanshof 29" originalIdInSource="BAG:0546010000017103" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161708" lon="4.494942"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017103-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017103-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017184" name="Oude Vest 111A" originalIdInSource="BAG:0546010000017184" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.162098" lon="4.49326"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017184-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017184-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017185" name="Oude Vest 113" originalIdInSource="BAG:0546010000017185" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.162089" lon="4.493379"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017185-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017185-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017186" name="Oude Vest 115" originalIdInSource="BAG:0546010000017186" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.162083" lon="4.493449"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017186-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017186-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017187" name="Oude Vest 117" originalIdInSource="BAG:0546010000017187" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.162076" lon="4.49353"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017187-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017187-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017189" name="Oude Vest 121" originalIdInSource="BAG:0546010000017189" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.162062" lon="4.493661"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017189-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017189-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017191" name="Oude Vest 129" originalIdInSource="BAG:0546010000017191" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16204" lon="4.493968"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017191-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017191-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017192" name="Oude Vest 131" originalIdInSource="BAG:0546010000017192" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.162035" lon="4.494024"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017192-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017192-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017193" name="Oude Vest 133" originalIdInSource="BAG:0546010000017193" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161958" lon="4.494109"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017193-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017193-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055496" name="Van der Werfstraat 56" originalIdInSource="BAG:0546010000055496" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160848" lon="4.494234"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055496-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055496-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056805" name="Oude Vest 133A" originalIdInSource="BAG:0546010000056805" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161862" lon="4.494185"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056805-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056805-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056806" name="Oude Vest 133B" originalIdInSource="BAG:0546010000056806" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161863" lon="4.494127"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056806-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056806-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056807" name="Oude Vest 133C" originalIdInSource="BAG:0546010000056807" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161864" lon="4.494065"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056807-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056807-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056808" name="Oude Vest 133D" originalIdInSource="BAG:0546010000056808" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161865" lon="4.494005"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056808-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056808-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000056809" name="Oude Vest 133E" originalIdInSource="BAG:0546010000056809" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161866" lon="4.493944"/>
          <port xsi:type="esdl:InPort" id="W-0546010000056809-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000056809-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057085" name="Vollersgracht 18" originalIdInSource="BAG:0546010000057085" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161438" lon="4.493392"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057085-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057085-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057086" name="Vollersgracht 16A" originalIdInSource="BAG:0546010000057086" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161482" lon="4.493412"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057086-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057086-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057087" name="Vollersgracht 18A" originalIdInSource="BAG:0546010000057087" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161441" lon="4.493421"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057087-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057087-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000058403" name="Van der Werfstraat 60A" originalIdInSource="BAG:0546010000058403" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160879" lon="4.494354"/>
          <port xsi:type="esdl:InPort" id="W-0546010000058403-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000058403-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060194" name="Bouwelouwensteeg 56" originalIdInSource="BAG:0546010000060194" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160637" lon="4.494763"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060194-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060194-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060384" name="Van der Werfstraat 54B" originalIdInSource="BAG:0546010000060384" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160859" lon="4.494141"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060384-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060384-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060520" name="Vollersgracht 15" originalIdInSource="BAG:0546010000060520" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161624" lon="4.493112"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060520-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060520-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065736" name="Bouwelouwensteeg 54" originalIdInSource="BAG:0546010000065736" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160681" lon="4.494778"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065736-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065736-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065737" name="Bouwelouwensteeg 54A" originalIdInSource="BAG:0546010000065737" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160674" lon="4.49483"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065737-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065737-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065738" name="Bouwelouwensteeg 54B" originalIdInSource="BAG:0546010000065738" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160676" lon="4.494845"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065738-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065738-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065739" name="Bouwelouwensteeg 54C" originalIdInSource="BAG:0546010000065739" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160678" lon="4.494858"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065739-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065739-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065740" name="Bouwelouwensteeg 54D" originalIdInSource="BAG:0546010000065740" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16068" lon="4.494874"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065740-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065740-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071293" name="Oude Vest 111" originalIdInSource="BAG:0546010000071293" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.162074" lon="4.493259"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071293-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071293-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071294" name="Vollersgracht 2B" originalIdInSource="BAG:0546010000071294" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.162035" lon="4.493225"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071294-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071294-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071295" name="Vollersgracht 2C" originalIdInSource="BAG:0546010000071295" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.162005" lon="4.493227"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071295-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071295-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071296" name="Vollersgracht 2D" originalIdInSource="BAG:0546010000071296" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161972" lon="4.493228"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071296-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071296-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071297" name="Vollersgracht 2E" originalIdInSource="BAG:0546010000071297" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.162038" lon="4.493269"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071297-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071297-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071298" name="Vollersgracht 2F" originalIdInSource="BAG:0546010000071298" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.162005" lon="4.493263"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071298-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071298-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071299" name="Vollersgracht 2G" originalIdInSource="BAG:0546010000071299" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161977" lon="4.493263"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071299-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071299-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071300" name="Vollersgracht 2H" originalIdInSource="BAG:0546010000071300" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.162019" lon="4.493302"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071300-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071300-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073632" name="Bouwelouwensteeg 52A" originalIdInSource="BAG:0546010000073632" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160734" lon="4.494856"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073632-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073632-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073633" name="Bouwelouwensteeg 52B" originalIdInSource="BAG:0546010000073633" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160735" lon="4.494913"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073633-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073633-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073634" name="Bouwelouwensteeg 52C" originalIdInSource="BAG:0546010000073634" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160736" lon="4.49496"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073634-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073634-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073652" name="Van der Werfstraat 31" originalIdInSource="BAG:0546010000073652" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160846" lon="4.494821"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073652-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073652-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073773" name="Van der Werfstraat 25A-1" originalIdInSource="BAG:0546010000073773" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160736" lon="4.494319"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073773-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073773-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074061" name="Vollersgracht 14A" originalIdInSource="BAG:0546010000074061" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161527" lon="4.493466"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074061-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074061-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074062" name="Vollersgracht 14B" originalIdInSource="BAG:0546010000074062" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161531" lon="4.493535"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074062-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074062-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074567" name="Van der Werfstraat 25B" originalIdInSource="BAG:0546010000074567" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160771" lon="4.494421"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074567-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074567-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074568" name="Van der Werfstraat 25C" originalIdInSource="BAG:0546010000074568" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160756" lon="4.49443"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074568-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074568-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074569" name="Van der Werfstraat 25D" originalIdInSource="BAG:0546010000074569" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160736" lon="4.494434"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074569-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074569-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074570" name="Van der Werfstraat 25E" originalIdInSource="BAG:0546010000074570" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16079" lon="4.494521"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074570-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074570-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074571" name="Van der Werfstraat 25F" originalIdInSource="BAG:0546010000074571" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160766" lon="4.494527"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074571-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074571-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074572" name="Van der Werfstraat 25G" originalIdInSource="BAG:0546010000074572" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160743" lon="4.494531"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074572-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074572-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074842" name="Van der Werfstraat 37" originalIdInSource="BAG:0546010000074842" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16084" lon="4.495007"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074842-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074842-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074843" name="Van der Werfstraat 37A" originalIdInSource="BAG:0546010000074843" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160873" lon="4.494995"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074843-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074843-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076349" name="Oude Vest 139" originalIdInSource="BAG:0546010000076349" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.162009" lon="4.494302"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076349-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076349-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076350" name="Oude Vest 139A" originalIdInSource="BAG:0546010000076350" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161987" lon="4.494373"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076350-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076350-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076351" name="Oude Vest 139B" originalIdInSource="BAG:0546010000076351" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161983" lon="4.494319"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076351-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076351-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076352" name="Oude Vest 139C" originalIdInSource="BAG:0546010000076352" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16196" lon="4.494322"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076352-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076352-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076707" name="Oude Vest 119" originalIdInSource="BAG:0546010000076707" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.162041" lon="4.493604"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076707-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076707-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076708" name="Oude Vest 119A" originalIdInSource="BAG:0546010000076708" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.162012" lon="4.493601"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076708-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076708-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076709" name="Oude Vest 119B" originalIdInSource="BAG:0546010000076709" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161984" lon="4.493603"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076709-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076709-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077798" name="Vollersgracht 21" originalIdInSource="BAG:0546010000077798" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161511" lon="4.493065"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077798-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077798-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077799" name="Vollersgracht 21A" originalIdInSource="BAG:0546010000077799" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161512" lon="4.493028"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077799-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077799-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077800" name="Vollersgracht 21A-1" originalIdInSource="BAG:0546010000077800" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.16151" lon="4.492986"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077800-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077800-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079117" name="Oude Vest 137" originalIdInSource="BAG:0546010000079117" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161963" lon="4.494233"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079117-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079117-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079118" name="Druckerstraat 1C" originalIdInSource="BAG:0546010000079118" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161831" lon="4.494237"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079118-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079118-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079119" name="Druckerstraat 1D" originalIdInSource="BAG:0546010000079119" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161796" lon="4.49424"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079119-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079119-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080241" name="Druckerstraat 1B" originalIdInSource="BAG:0546010000080241" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161867" lon="4.494386"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080241-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080241-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080242" name="Druckerstraat 1E" originalIdInSource="BAG:0546010000080242" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161827" lon="4.494386"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080242-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080242-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080243" name="Druckerstraat 1F" originalIdInSource="BAG:0546010000080243" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161864" lon="4.49434"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080243-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080243-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080244" name="Druckerstraat 1G" originalIdInSource="BAG:0546010000080244" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161824" lon="4.494342"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080244-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080244-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080867" name="Oude Vest 137A" originalIdInSource="BAG:0546010000080867" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161942" lon="4.49424"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080867-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080867-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080868" name="Oude Vest 137B" originalIdInSource="BAG:0546010000080868" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.161925" lon="4.494243"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080868-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080868-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000083824" name="Bouwelouwensteeg 52" originalIdInSource="BAG:0546010000083824" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160705" lon="4.49486"/>
          <port xsi:type="esdl:InPort" id="W-0546010000083824-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000083824-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000083825" name="Bouwelouwensteeg 52E" originalIdInSource="BAG:0546010000083825" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160711" lon="4.494944"/>
          <port xsi:type="esdl:InPort" id="W-0546010000083825-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000083825-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000083826" name="Bouwelouwensteeg 52F" originalIdInSource="BAG:0546010000083826" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160715" lon="4.495011"/>
          <port xsi:type="esdl:InPort" id="W-0546010000083826-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000083826-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084975" name="Bouwelouwensteeg 52G" originalIdInSource="BAG:0546010000084975" power="548.51">
          <geometry xsi:type="esdl:Point" lat="52.160697" lon="4.494979"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084975-in" name="InPort" carrier="elektriciteit" connectedTo="S01-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084975-p" multiplier="548.51" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-MS" name="S02 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16088339" lon="4.493704141"/>
          <port xsi:type="esdl:InPort" id="S02-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K02-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-in K03-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S02" name="Marewijk S02" description="Liander: capaciteit 400, gemeten piek 145 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002881-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16088339" lon="4.493704141"/>
          <port xsi:type="esdl:InPort" id="S02-in" name="InPort" carrier="elektriciteit" connectedTo="S02-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S02-LS" name="S02 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16088339" lon="4.493704141"/>
          <port xsi:type="esdl:InPort" id="S02-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S02-uit"/>
          <port xsi:type="esdl:OutPort" id="S02-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S02-VRAAG" name="Bestaande vraag S02 (0 woningen)" power="145000.0">
          <geometry xsi:type="esdl:Point" lat="52.16076339" lon="4.493704141"/>
          <port xsi:type="esdl:InPort" id="S02-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S02-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S02-VRAAG-p" multiplier="145000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-MS" name="S03 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16122252" lon="4.496386996"/>
          <port xsi:type="esdl:InPort" id="S03-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K03-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-in K04-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S03" name="Marewijk S03" description="Liander: capaciteit 400, gemeten piek 146 kW; 208 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002839-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16122252" lon="4.496386996"/>
          <port xsi:type="esdl:InPort" id="S03-in" name="InPort" carrier="elektriciteit" connectedTo="S03-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S03-LS" name="S03 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16122252" lon="4.496386996"/>
          <port xsi:type="esdl:InPort" id="S03-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S03-uit"/>
          <port xsi:type="esdl:OutPort" id="S03-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000005033-in W-0546010000005825-in W-0546010000005826-in W-0546010000008905-in W-0546010000009020-in W-0546010000009039-in W-0546010000009055-in W-0546010000009056-in W-0546010000009057-in W-0546010000009058-in W-0546010000009077-in W-0546010000009092-in W-0546010000009093-in W-0546010000009095-in W-0546010000009096-in W-0546010000009111-in W-0546010000009112-in W-0546010000009113-in W-0546010000009114-in W-0546010000009130-in W-0546010000009131-in W-0546010000009133-in W-0546010000009146-in W-0546010000009147-in W-0546010000009148-in W-0546010000009149-in W-0546010000009150-in W-0546010000009151-in W-0546010000009152-in W-0546010000009164-in W-0546010000009165-in W-0546010000009166-in W-0546010000009167-in W-0546010000009168-in W-0546010000009169-in W-0546010000009170-in W-0546010000009206-in W-0546010000009207-in W-0546010000009222-in W-0546010000009223-in W-0546010000009226-in W-0546010000009227-in W-0546010000009243-in W-0546010000009312-in W-0546010000009313-in W-0546010000009316-in W-0546010000009317-in W-0546010000009318-in W-0546010000009352-in W-0546010000009367-in W-0546010000009368-in W-0546010000012786-in W-0546010000012788-in W-0546010000012789-in W-0546010000012790-in W-0546010000012900-in W-0546010000012908-in W-0546010000013003-in W-0546010000013004-in W-0546010000013005-in W-0546010000013006-in W-0546010000013007-in W-0546010000013008-in W-0546010000013009-in W-0546010000013010-in W-0546010000013011-in W-0546010000013012-in W-0546010000013013-in W-0546010000013014-in W-0546010000013015-in W-0546010000013016-in W-0546010000013017-in W-0546010000013018-in W-0546010000013019-in W-0546010000014354-in W-0546010000014355-in W-0546010000014356-in W-0546010000014357-in W-0546010000014358-in W-0546010000014359-in W-0546010000014360-in W-0546010000014361-in W-0546010000014362-in W-0546010000014363-in W-0546010000014364-in W-0546010000014365-in W-0546010000014366-in W-0546010000014367-in W-0546010000014368-in W-0546010000014369-in W-0546010000014370-in W-0546010000014371-in W-0546010000014372-in W-0546010000014373-in W-0546010000014374-in W-0546010000014375-in W-0546010000014376-in W-0546010000014377-in W-0546010000014378-in W-0546010000014379-in W-0546010000014380-in W-0546010000014381-in W-0546010000014382-in W-0546010000014383-in W-0546010000014384-in W-0546010000014385-in W-0546010000014386-in W-0546010000014387-in W-0546010000014388-in W-0546010000014389-in W-0546010000014390-in W-0546010000014391-in W-0546010000014392-in W-0546010000014393-in W-0546010000014394-in W-0546010000016616-in W-0546010000016621-in W-0546010000016625-in W-0546010000016626-in W-0546010000016629-in W-0546010000016666-in W-0546010000016667-in W-0546010000016668-in W-0546010000016669-in W-0546010000016670-in W-0546010000016671-in W-0546010000016672-in W-0546010000017075-in W-0546010000017076-in W-0546010000017077-in W-0546010000017078-in W-0546010000017079-in W-0546010000017080-in W-0546010000017081-in W-0546010000017082-in W-0546010000017083-in W-0546010000017084-in W-0546010000017085-in W-0546010000017086-in W-0546010000017087-in W-0546010000017088-in W-0546010000017089-in W-0546010000017090-in W-0546010000017104-in W-0546010000017198-in W-0546010000017199-in W-0546010000017200-in W-0546010000017202-in W-0546010000017205-in W-0546010000017207-in W-0546010000017208-in W-0546010000054820-in W-0546010000057621-in W-0546010000058883-in W-0546010000058884-in W-0546010000060786-in W-0546010000062278-in W-0546010000062279-in W-0546010000062280-in W-0546010000064332-in W-0546010000064333-in W-0546010000064334-in W-0546010000064336-in W-0546010000064337-in W-0546010000064338-in W-0546010000064340-in W-0546010000064567-in W-0546010000064569-in W-0546010000064571-in W-0546010000064572-in W-0546010000064573-in W-0546010000064893-in W-0546010000064894-in W-0546010000064895-in W-0546010000064896-in W-0546010000064897-in W-0546010000064898-in W-0546010000069223-in W-0546010000069224-in W-0546010000074439-in W-0546010000074440-in W-0546010000074819-in W-0546010000074820-in W-0546010000077801-in W-0546010000077802-in W-0546010000077803-in W-0546010000077833-in W-0546010000077834-in W-0546010000077835-in W-0546010000078003-in W-0546010000078004-in W-0546010000078006-in W-0546010000078007-in W-0546010000078008-in W-0546010000078009-in W-0546010000078010-in W-0546010000078011-in W-0546010000078012-in W-0546010000078013-in W-0546010000078014-in W-0546010000078015-in W-0546010000078016-in W-0546010000078017-in W-0546010000078018-in W-0546010000080106-in W-0546010000080107-in W-0546010000080398-in W-0546010000081184-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005033" name="Oude Vest 163" originalIdInSource="BAG:0546010000005033" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161908" lon="4.495247"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005033-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005033-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005825" name="Van der Werfstraat 41" originalIdInSource="BAG:0546010000005825" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160951" lon="4.495471"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005825-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005825-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005826" name="Van der Werfstraat 53" originalIdInSource="BAG:0546010000005826" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161079" lon="4.496378"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005826-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005826-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000008905" name="Pelikaanhof 169" originalIdInSource="BAG:0546010000008905" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161275" lon="4.496669"/>
          <port xsi:type="esdl:InPort" id="W-0546010000008905-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000008905-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009020" name="Pelikaanhof 147" originalIdInSource="BAG:0546010000009020" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161324" lon="4.49674"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009020-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009020-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009039" name="Pelikaanhof 146" originalIdInSource="BAG:0546010000009039" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161317" lon="4.496794"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009039-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009039-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009055" name="Pelikaanhof 145" originalIdInSource="BAG:0546010000009055" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161311" lon="4.496842"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009055-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009055-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009056" name="Pelikaanhof 144" originalIdInSource="BAG:0546010000009056" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161305" lon="4.496898"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009056-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009056-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009057" name="Pelikaanhof 143" originalIdInSource="BAG:0546010000009057" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161357" lon="4.496591"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009057-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009057-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009058" name="Pelikaanhof 150" originalIdInSource="BAG:0546010000009058" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161344" lon="4.496585"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009058-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009058-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009077" name="Pelikaanhof 141" originalIdInSource="BAG:0546010000009077" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161344" lon="4.496691"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009077-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009077-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009092" name="Pelikaanhof 151" originalIdInSource="BAG:0546010000009092" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16129" lon="4.49689"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009092-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009092-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009093" name="Pelikaanhof 139" originalIdInSource="BAG:0546010000009093" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16133" lon="4.4968"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009093-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009093-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009095" name="Pelikaanhof 137" originalIdInSource="BAG:0546010000009095" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161318" lon="4.496904"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009095-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009095-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009096" name="Pelikaanhof 136" originalIdInSource="BAG:0546010000009096" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161368" lon="4.496621"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009096-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009096-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009111" name="Pelikaanhof 135" originalIdInSource="BAG:0546010000009111" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161356" lon="4.496713"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009111-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009111-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009112" name="Pelikaanhof 134" originalIdInSource="BAG:0546010000009112" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161344" lon="4.496806"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009112-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009112-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009113" name="Pelikaanhof 133" originalIdInSource="BAG:0546010000009113" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161333" lon="4.496896"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009113-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009113-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009114" name="Pelikaanhof 142" originalIdInSource="BAG:0546010000009114" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16135" lon="4.496643"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009114-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009114-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009130" name="Pelikaanhof 160" originalIdInSource="BAG:0546010000009130" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161289" lon="4.496785"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009130-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009130-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009131" name="Pelikaanhof 168" originalIdInSource="BAG:0546010000009131" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161269" lon="4.496719"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009131-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009131-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009133" name="Pelikaanhof 166" originalIdInSource="BAG:0546010000009133" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16129" lon="4.496674"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009133-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009133-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009146" name="Pelikaanhof 165" originalIdInSource="BAG:0546010000009146" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161282" lon="4.496726"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009146-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009146-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009147" name="Pelikaanhof 164" originalIdInSource="BAG:0546010000009147" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161276" lon="4.49678"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009147-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009147-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009148" name="Pelikaanhof 163" originalIdInSource="BAG:0546010000009148" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161309" lon="4.496627"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009148-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009148-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009149" name="Pelikaanhof 149" originalIdInSource="BAG:0546010000009149" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161337" lon="4.496636"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009149-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009149-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009150" name="Pelikaanhof 161" originalIdInSource="BAG:0546010000009150" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161296" lon="4.496729"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009150-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009150-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009151" name="Pelikaanhof 138" originalIdInSource="BAG:0546010000009151" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161325" lon="4.496851"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009151-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009151-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009152" name="Pelikaanhof 159" originalIdInSource="BAG:0546010000009152" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161283" lon="4.496832"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009152-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009152-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009164" name="Pelikaanhof 158" originalIdInSource="BAG:0546010000009164" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161277" lon="4.496885"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009164-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009164-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009165" name="Pelikaanhof 157" originalIdInSource="BAG:0546010000009165" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161329" lon="4.49658"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009165-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009165-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009166" name="Pelikaanhof 156" originalIdInSource="BAG:0546010000009166" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161323" lon="4.496632"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009166-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009166-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009167" name="Pelikaanhof 154" originalIdInSource="BAG:0546010000009167" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161309" lon="4.496737"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009167-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009167-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009168" name="Pelikaanhof 153" originalIdInSource="BAG:0546010000009168" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161303" lon="4.496791"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009168-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009168-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009169" name="Pelikaanhof 152" originalIdInSource="BAG:0546010000009169" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161297" lon="4.496838"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009169-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009169-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009170" name="Pelikaanhof 162" originalIdInSource="BAG:0546010000009170" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161303" lon="4.496679"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009170-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009170-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009206" name="Pelikaanhof 109" originalIdInSource="BAG:0546010000009206" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161466" lon="4.49653"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009206-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009206-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009207" name="Pelikaanhof 108" originalIdInSource="BAG:0546010000009207" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161439" lon="4.496523"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009207-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009207-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009222" name="Pelikaanhof 140" originalIdInSource="BAG:0546010000009222" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161336" lon="4.496745"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009222-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009222-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009223" name="Pelikaanhof 107" originalIdInSource="BAG:0546010000009223" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161409" lon="4.496515"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009223-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009223-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009226" name="Pelikaanhof 102" originalIdInSource="BAG:0546010000009226" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161463" lon="4.496552"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009226-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009226-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009227" name="Pelikaanhof 101" originalIdInSource="BAG:0546010000009227" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161436" lon="4.496545"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009227-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009227-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009243" name="Pelikaanhof 100" originalIdInSource="BAG:0546010000009243" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161408" lon="4.496537"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009243-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009243-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009312" name="Pelikaanhof 127" originalIdInSource="BAG:0546010000009312" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161475" lon="4.496461"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009312-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009312-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009313" name="Pelikaanhof 93" originalIdInSource="BAG:0546010000009313" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161405" lon="4.496562"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009313-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009313-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009316" name="Pelikaanhof 123" originalIdInSource="BAG:0546010000009316" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161472" lon="4.496485"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009316-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009316-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009317" name="Pelikaanhof 122" originalIdInSource="BAG:0546010000009317" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161445" lon="4.496478"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009317-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009317-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009318" name="Pelikaanhof 121" originalIdInSource="BAG:0546010000009318" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161417" lon="4.49647"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009318-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009318-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009352" name="Pelikaanhof 94" originalIdInSource="BAG:0546010000009352" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161433" lon="4.496569"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009352-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009352-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009367" name="Pelikaanhof 114" originalIdInSource="BAG:0546010000009367" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161413" lon="4.496493"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009367-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009367-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000009368" name="Pelikaanhof 115" originalIdInSource="BAG:0546010000009368" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161443" lon="4.496501"/>
          <port xsi:type="esdl:InPort" id="W-0546010000009368-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000009368-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012786" name="Pelikaanhof 95" originalIdInSource="BAG:0546010000012786" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161462" lon="4.496577"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012786-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012786-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012788" name="Pelikaanhof 116" originalIdInSource="BAG:0546010000012788" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16147" lon="4.496508"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012788-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012788-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012789" name="Pelikaanhof 148" originalIdInSource="BAG:0546010000012789" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161331" lon="4.496686"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012789-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012789-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012790" name="Pelikaanhof 155" originalIdInSource="BAG:0546010000012790" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161316" lon="4.496685"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012790-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012790-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012900" name="Haarlemmerstraat 216A" originalIdInSource="BAG:0546010000012900" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160609" lon="4.495907"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012900-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012900-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012908" name="Haarlemmerstraat 236A" originalIdInSource="BAG:0546010000012908" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160742" lon="4.49682"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012908-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012908-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013003" name="Legewerfsteeg 12" originalIdInSource="BAG:0546010000013003" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160917" lon="4.496486"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013003-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013003-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013004" name="Legewerfsteeg 14" originalIdInSource="BAG:0546010000013004" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160918" lon="4.496515"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013004-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013004-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013005" name="Legewerfsteeg 15" originalIdInSource="BAG:0546010000013005" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16095" lon="4.496669"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013005-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013005-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013006" name="Legewerfsteeg 16" originalIdInSource="BAG:0546010000013006" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160918" lon="4.496545"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013006-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013006-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013007" name="Legewerfsteeg 17" originalIdInSource="BAG:0546010000013007" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160995" lon="4.496666"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013007-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013007-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013008" name="Legewerfsteeg 18" originalIdInSource="BAG:0546010000013008" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160984" lon="4.49654"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013008-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013008-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013009" name="Legewerfsteeg 19" originalIdInSource="BAG:0546010000013009" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160949" lon="4.496695"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013009-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013009-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013010" name="Legewerfsteeg 20" originalIdInSource="BAG:0546010000013010" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161086" lon="4.496496"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013010-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013010-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013011" name="Legewerfsteeg 21" originalIdInSource="BAG:0546010000013011" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160995" lon="4.496692"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013011-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013011-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013012" name="Legewerfsteeg 23" originalIdInSource="BAG:0546010000013012" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16095" lon="4.496721"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013012-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013012-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013013" name="Legewerfsteeg 25" originalIdInSource="BAG:0546010000013013" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160995" lon="4.496718"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013013-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013013-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013014" name="Legewerfsteeg 27" originalIdInSource="BAG:0546010000013014" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16104" lon="4.496664"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013014-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013014-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013015" name="Legewerfsteeg 29" originalIdInSource="BAG:0546010000013015" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161104" lon="4.49666"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013015-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013015-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013016" name="Legewerfsteeg 31" originalIdInSource="BAG:0546010000013016" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161039" lon="4.49669"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013016-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013016-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013017" name="Legewerfsteeg 33" originalIdInSource="BAG:0546010000013017" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161103" lon="4.496686"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013017-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013017-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013018" name="Legewerfsteeg 35" originalIdInSource="BAG:0546010000013018" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161039" lon="4.496715"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013018-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013018-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013019" name="Legewerfsteeg 37" originalIdInSource="BAG:0546010000013019" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161103" lon="4.496712"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013019-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013019-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014354" name="Hekkensteeg 1" originalIdInSource="BAG:0546010000014354" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161873" lon="4.495498"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014354-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014354-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014355" name="Hekkensteeg 10" originalIdInSource="BAG:0546010000014355" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161509" lon="4.495974"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014355-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014355-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014356" name="Hekkensteeg 11" originalIdInSource="BAG:0546010000014356" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16167" lon="4.495497"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014356-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014356-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014357" name="Hekkensteeg 12" originalIdInSource="BAG:0546010000014357" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161454" lon="4.495982"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014357-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014357-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014358" name="Hekkensteeg 13" originalIdInSource="BAG:0546010000014358" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161668" lon="4.495467"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014358-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014358-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014359" name="Hekkensteeg 14" originalIdInSource="BAG:0546010000014359" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16142" lon="4.495985"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014359-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014359-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014360" name="Hekkensteeg 15" originalIdInSource="BAG:0546010000014360" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161503" lon="4.495535"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014360-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014360-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014361" name="Hekkensteeg 16" originalIdInSource="BAG:0546010000014361" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161371" lon="4.495991"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014361-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014361-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014362" name="Hekkensteeg 17" originalIdInSource="BAG:0546010000014362" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161503" lon="4.495508"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014362-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014362-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014363" name="Hekkensteeg 18" originalIdInSource="BAG:0546010000014363" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16132" lon="4.496001"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014363-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014363-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014364" name="Hekkensteeg 19" originalIdInSource="BAG:0546010000014364" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161433" lon="4.49554"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014364-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014364-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014365" name="Hekkensteeg 2" originalIdInSource="BAG:0546010000014365" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16159" lon="4.495654"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014365-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014365-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014366" name="Hekkensteeg 20" originalIdInSource="BAG:0546010000014366" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161271" lon="4.496001"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014366-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014366-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014367" name="Hekkensteeg 21" originalIdInSource="BAG:0546010000014367" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161432" lon="4.495513"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014367-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014367-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014368" name="Hekkensteeg 22" originalIdInSource="BAG:0546010000014368" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161189" lon="4.496186"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014368-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014368-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014369" name="Hekkensteeg 23" originalIdInSource="BAG:0546010000014369" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161286" lon="4.495551"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014369-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014369-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014370" name="Hekkensteeg 24" originalIdInSource="BAG:0546010000014370" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161169" lon="4.496061"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014370-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014370-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014371" name="Hekkensteeg 25" originalIdInSource="BAG:0546010000014371" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161286" lon="4.495525"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014371-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014371-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014372" name="Hekkensteeg 26" originalIdInSource="BAG:0546010000014372" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161219" lon="4.496284"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014372-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014372-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014373" name="Hekkensteeg 27" originalIdInSource="BAG:0546010000014373" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16122" lon="4.495557"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014373-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014373-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014374" name="Hekkensteeg 28" originalIdInSource="BAG:0546010000014374" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161176" lon="4.496193"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014374-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014374-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014375" name="Hekkensteeg 29" originalIdInSource="BAG:0546010000014375" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161219" lon="4.495531"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014375-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014375-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014376" name="Hekkensteeg 3" originalIdInSource="BAG:0546010000014376" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161844" lon="4.4955"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014376-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014376-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014377" name="Hekkensteeg 30" originalIdInSource="BAG:0546010000014377" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161156" lon="4.496067"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014377-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014377-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014378" name="Hekkensteeg 31" originalIdInSource="BAG:0546010000014378" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16107" lon="4.49557"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014378-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014378-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014379" name="Hekkensteeg 32" originalIdInSource="BAG:0546010000014379" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161206" lon="4.496291"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014379-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014379-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014380" name="Hekkensteeg 33" originalIdInSource="BAG:0546010000014380" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161056" lon="4.495547"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014380-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014380-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014381" name="Hekkensteeg 34" originalIdInSource="BAG:0546010000014381" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161162" lon="4.496201"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014381-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014381-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014382" name="Hekkensteeg 35" originalIdInSource="BAG:0546010000014382" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161078" lon="4.495546"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014382-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014382-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014383" name="Hekkensteeg 36" originalIdInSource="BAG:0546010000014383" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161143" lon="4.496076"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014383-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014383-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014384" name="Hekkensteeg 38" originalIdInSource="BAG:0546010000014384" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161181" lon="4.495827"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014384-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014384-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014385" name="Hekkensteeg 4" originalIdInSource="BAG:0546010000014385" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161591" lon="4.495814"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014385-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014385-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014386" name="Hekkensteeg 40" originalIdInSource="BAG:0546010000014386" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16115" lon="4.495828"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014386-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014386-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014387" name="Hekkensteeg 42" originalIdInSource="BAG:0546010000014387" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161181" lon="4.495748"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014387-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014387-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014388" name="Hekkensteeg 44" originalIdInSource="BAG:0546010000014388" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161156" lon="4.495746"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014388-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014388-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014389" name="Hekkensteeg 46" originalIdInSource="BAG:0546010000014389" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161127" lon="4.495748"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014389-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014389-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014390" name="Hekkensteeg 5" originalIdInSource="BAG:0546010000014390" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161807" lon="4.495504"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014390-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014390-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014391" name="Hekkensteeg 6" originalIdInSource="BAG:0546010000014391" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161595" lon="4.495909"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014391-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014391-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014392" name="Hekkensteeg 7" originalIdInSource="BAG:0546010000014392" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161767" lon="4.495507"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014392-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014392-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014393" name="Hekkensteeg 8" originalIdInSource="BAG:0546010000014393" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161564" lon="4.495969"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014393-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014393-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000014394" name="Hekkensteeg 9" originalIdInSource="BAG:0546010000014394" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161672" lon="4.495518"/>
          <port xsi:type="esdl:InPort" id="W-0546010000014394-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000014394-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016616" name="Duizenddraadsteeg 1" originalIdInSource="BAG:0546010000016616" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160667" lon="4.495675"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016616-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016616-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016621" name="Van der Werfstraat 41A" originalIdInSource="BAG:0546010000016621" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160964" lon="4.495553"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016621-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016621-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016625" name="Meisjespoort 1" originalIdInSource="BAG:0546010000016625" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161036" lon="4.496207"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016625-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016625-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016626" name="Meisjespoort 2" originalIdInSource="BAG:0546010000016626" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161007" lon="4.496218"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016626-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016626-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016629" name="Van der Werfstraat 51" originalIdInSource="BAG:0546010000016629" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16106" lon="4.496255"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016629-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016629-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016666" name="Van der Werfstraat 66" originalIdInSource="BAG:0546010000016666" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160969" lon="4.495047"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016666-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016666-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016667" name="Van der Werfstraat 68" originalIdInSource="BAG:0546010000016667" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160982" lon="4.49512"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016667-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016667-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016668" name="Van der Werfstraat 70" originalIdInSource="BAG:0546010000016668" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160994" lon="4.495196"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016668-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016668-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016669" name="Van der Werfstraat 72" originalIdInSource="BAG:0546010000016669" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161006" lon="4.495269"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016669-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016669-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016670" name="Van der Werfstraat 74" originalIdInSource="BAG:0546010000016670" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161019" lon="4.495341"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016670-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016670-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016671" name="Van der Werfstraat 76" originalIdInSource="BAG:0546010000016671" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161032" lon="4.495426"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016671-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016671-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016672" name="Van der Werfstraat 78" originalIdInSource="BAG:0546010000016672" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161191" lon="4.496338"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016672-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016672-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017075" name="Meermanshof 1" originalIdInSource="BAG:0546010000017075" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161694" lon="4.495292"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017075-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017075-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017076" name="Meermanshof 10" originalIdInSource="BAG:0546010000017076" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161322" lon="4.495344"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017076-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017076-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017077" name="Meermanshof 11" originalIdInSource="BAG:0546010000017077" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161272" lon="4.495353"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017077-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017077-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017078" name="Meermanshof 12" originalIdInSource="BAG:0546010000017078" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161234" lon="4.495318"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017078-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017078-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017079" name="Meermanshof 13" originalIdInSource="BAG:0546010000017079" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161229" lon="4.495238"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017079-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017079-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017080" name="Meermanshof 2" originalIdInSource="BAG:0546010000017080" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161646" lon="4.495299"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017080-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017080-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017081" name="Meermanshof 3" originalIdInSource="BAG:0546010000017081" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161605" lon="4.495308"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017081-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017081-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017082" name="Meermanshof 4" originalIdInSource="BAG:0546010000017082" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161565" lon="4.495313"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017082-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017082-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017083" name="Meermanshof 5" originalIdInSource="BAG:0546010000017083" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161525" lon="4.495316"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017083-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017083-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017084" name="Meermanshof 6" originalIdInSource="BAG:0546010000017084" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161484" lon="4.495324"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017084-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017084-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017085" name="Meermanshof 7" originalIdInSource="BAG:0546010000017085" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161442" lon="4.49533"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017085-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017085-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017086" name="Meermanshof 8" originalIdInSource="BAG:0546010000017086" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161405" lon="4.495335"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017086-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017086-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017087" name="Meermanshof 9" originalIdInSource="BAG:0546010000017087" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161363" lon="4.495341"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017087-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017087-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017088" name="Meermanshof 14" originalIdInSource="BAG:0546010000017088" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161225" lon="4.495166"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017088-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017088-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017089" name="Meermanshof 15" originalIdInSource="BAG:0546010000017089" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161221" lon="4.495106"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017089-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017089-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017090" name="Meermanshof 16" originalIdInSource="BAG:0546010000017090" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161217" lon="4.495037"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017090-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017090-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017104" name="Meermanshof 30" originalIdInSource="BAG:0546010000017104" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161715" lon="4.495116"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017104-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017104-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017198" name="Oude Vest 149" originalIdInSource="BAG:0546010000017198" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161959" lon="4.494667"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017198-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017198-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017199" name="Oude Vest 151" originalIdInSource="BAG:0546010000017199" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161951" lon="4.494727"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017199-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017199-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017200" name="Oude Vest 153" originalIdInSource="BAG:0546010000017200" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161958" lon="4.494804"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017200-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017200-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017202" name="Oude Vest 157" originalIdInSource="BAG:0546010000017202" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161944" lon="4.494931"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017202-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017202-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017205" name="Oude Vest 161" originalIdInSource="BAG:0546010000017205" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161915" lon="4.495172"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017205-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017205-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017207" name="Oude Vest 169" originalIdInSource="BAG:0546010000017207" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161886" lon="4.495434"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017207-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017207-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017208" name="Oude Vest 169A" originalIdInSource="BAG:0546010000017208" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161872" lon="4.495443"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017208-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017208-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000054820" name="Oude Vest 165" originalIdInSource="BAG:0546010000054820" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161899" lon="4.495318"/>
          <port xsi:type="esdl:InPort" id="W-0546010000054820-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000054820-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057621" name="Van der Werfstraat 45C" originalIdInSource="BAG:0546010000057621" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160644" lon="4.496081"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057621-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057621-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000058883" name="Duizenddraadsteeg 2A" originalIdInSource="BAG:0546010000058883" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160663" lon="4.495603"/>
          <port xsi:type="esdl:InPort" id="W-0546010000058883-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000058883-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000058884" name="Duizenddraadsteeg 2" originalIdInSource="BAG:0546010000058884" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160616" lon="4.495588"/>
          <port xsi:type="esdl:InPort" id="W-0546010000058884-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000058884-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060786" name="Oude Vest 167A" originalIdInSource="BAG:0546010000060786" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161891" lon="4.495383"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060786-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060786-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062278" name="Duizenddraadsteeg 4D" originalIdInSource="BAG:0546010000062278" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16075" lon="4.495585"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062278-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062278-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062279" name="Duizenddraadsteeg 4E" originalIdInSource="BAG:0546010000062279" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16079" lon="4.495583"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062279-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062279-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062280" name="Duizenddraadsteeg 4F" originalIdInSource="BAG:0546010000062280" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160821" lon="4.495571"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062280-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062280-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064332" name="Van der Werfstraat 47" originalIdInSource="BAG:0546010000064332" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161012" lon="4.496091"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064332-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064332-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064333" name="Van der Werfstraat 47A" originalIdInSource="BAG:0546010000064333" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161023" lon="4.496088"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064333-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064333-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064334" name="Van der Werfstraat 47B" originalIdInSource="BAG:0546010000064334" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160692" lon="4.496306"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064334-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064334-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064336" name="Van der Werfstraat 47D" originalIdInSource="BAG:0546010000064336" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160702" lon="4.496168"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064336-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064336-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064337" name="Van der Werfstraat 47E" originalIdInSource="BAG:0546010000064337" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160684" lon="4.496171"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064337-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064337-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064338" name="Van der Werfstraat 47F" originalIdInSource="BAG:0546010000064338" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160794" lon="4.49616"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064338-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064338-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064340" name="Van der Werfstraat 49B" originalIdInSource="BAG:0546010000064340" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16103" lon="4.496152"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064340-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064340-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064567" name="Legewerfsteeg 1" originalIdInSource="BAG:0546010000064567" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160772" lon="4.496673"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064567-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064567-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064569" name="Legewerfsteeg 1C" originalIdInSource="BAG:0546010000064569" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160775" lon="4.496711"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064569-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064569-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064571" name="Legewerfsteeg 3" originalIdInSource="BAG:0546010000064571" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160836" lon="4.496673"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064571-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064571-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064572" name="Legewerfsteeg 3A" originalIdInSource="BAG:0546010000064572" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160837" lon="4.496693"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064572-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064572-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064573" name="Legewerfsteeg 3B" originalIdInSource="BAG:0546010000064573" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160837" lon="4.496714"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064573-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064573-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064893" name="Legewerfsteeg 1A" originalIdInSource="BAG:0546010000064893" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160794" lon="4.496736"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064893-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064893-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064894" name="Legewerfsteeg 1B" originalIdInSource="BAG:0546010000064894" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160751" lon="4.496739"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064894-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064894-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064895" name="Legewerfsteeg 1D" originalIdInSource="BAG:0546010000064895" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160795" lon="4.496772"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064895-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064895-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064896" name="Legewerfsteeg 1E" originalIdInSource="BAG:0546010000064896" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160762" lon="4.496775"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064896-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064896-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064897" name="Legewerfsteeg 5" originalIdInSource="BAG:0546010000064897" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160892" lon="4.496674"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064897-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064897-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064898" name="Legewerfsteeg 5A" originalIdInSource="BAG:0546010000064898" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160893" lon="4.496697"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064898-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064898-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069223" name="Legewerfsteeg 3C" originalIdInSource="BAG:0546010000069223" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160856" lon="4.496671"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069223-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069223-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000069224" name="Legewerfsteeg 5B" originalIdInSource="BAG:0546010000069224" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160891" lon="4.496736"/>
          <port xsi:type="esdl:InPort" id="W-0546010000069224-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000069224-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074439" name="Oude Vest 167" originalIdInSource="BAG:0546010000074439" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161835" lon="4.495362"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074439-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074439-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074440" name="Oude Vest 167B" originalIdInSource="BAG:0546010000074440" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161861" lon="4.49531"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074440-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074440-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074819" name="Hekkensteeg 2A" originalIdInSource="BAG:0546010000074819" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161789" lon="4.495602"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074819-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074819-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074820" name="Hekkensteeg 2B" originalIdInSource="BAG:0546010000074820" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161765" lon="4.495602"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074820-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074820-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077801" name="Haarlemmerstraat 218A" originalIdInSource="BAG:0546010000077801" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16065" lon="4.495982"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077801-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077801-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077802" name="Haarlemmerstraat 218B" originalIdInSource="BAG:0546010000077802" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160668" lon="4.49598"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077802-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077802-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077803" name="Haarlemmerstraat 218C" originalIdInSource="BAG:0546010000077803" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160688" lon="4.495978"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077803-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077803-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077833" name="Van der Werfstraat 47C" originalIdInSource="BAG:0546010000077833" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160703" lon="4.496225"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077833-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077833-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077834" name="Van der Werfstraat 47C-1" originalIdInSource="BAG:0546010000077834" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160721" lon="4.49622"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077834-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077834-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077835" name="Van der Werfstraat 47C-2" originalIdInSource="BAG:0546010000077835" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160735" lon="4.496218"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077835-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077835-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078003" name="Duizenddraadsteeg 3" originalIdInSource="BAG:0546010000078003" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160817" lon="4.495709"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078003-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078003-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078004" name="Duizenddraadsteeg 3A" originalIdInSource="BAG:0546010000078004" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160818" lon="4.495811"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078004-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078004-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078006" name="Duizenddraadsteeg 3C" originalIdInSource="BAG:0546010000078006" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160652" lon="4.495746"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078006-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078006-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078007" name="Duizenddraadsteeg 3D" originalIdInSource="BAG:0546010000078007" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160611" lon="4.495745"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078007-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078007-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078008" name="Duizenddraadsteeg 3E" originalIdInSource="BAG:0546010000078008" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160768" lon="4.495714"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078008-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078008-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078009" name="Duizenddraadsteeg 5" originalIdInSource="BAG:0546010000078009" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160877" lon="4.495702"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078009-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078009-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078010" name="Duizenddraadsteeg 5A" originalIdInSource="BAG:0546010000078010" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160881" lon="4.495749"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078010-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078010-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078011" name="Duizenddraadsteeg 5B" originalIdInSource="BAG:0546010000078011" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160884" lon="4.495804"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078011-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078011-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078012" name="Duizenddraadsteeg 5C" originalIdInSource="BAG:0546010000078012" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160946" lon="4.4958"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078012-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078012-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078013" name="Duizenddraadsteeg 5D" originalIdInSource="BAG:0546010000078013" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160939" lon="4.495752"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078013-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078013-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078014" name="Duizenddraadsteeg 5E" originalIdInSource="BAG:0546010000078014" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160935" lon="4.495702"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078014-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078014-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078015" name="Duizenddraadsteeg 5F" originalIdInSource="BAG:0546010000078015" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160835" lon="4.495755"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078015-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078015-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078016" name="Duizenddraadsteeg 5G" originalIdInSource="BAG:0546010000078016" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160789" lon="4.495759"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078016-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078016-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078017" name="Duizenddraadsteeg 5H" originalIdInSource="BAG:0546010000078017" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160771" lon="4.495817"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078017-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078017-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078018" name="Duizenddraadsteeg 5J" originalIdInSource="BAG:0546010000078018" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.16085" lon="4.495835"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078018-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078018-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080106" name="Duizenddraadsteeg 3B" originalIdInSource="BAG:0546010000080106" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160634" lon="4.495819"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080106-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080106-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080107" name="Duizenddraadsteeg 3F" originalIdInSource="BAG:0546010000080107" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160655" lon="4.495813"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080107-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080107-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080398" name="Duizenddraadsteeg 4" originalIdInSource="BAG:0546010000080398" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.160651" lon="4.495467"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080398-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080398-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081184" name="Van der Werfstraat 43A" originalIdInSource="BAG:0546010000081184" power="701.92">
          <geometry xsi:type="esdl:Point" lat="52.161003" lon="4.495877"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081184-in" name="InPort" carrier="elektriciteit" connectedTo="S03-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081184-p" multiplier="701.92" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-MS" name="S04 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.15999994" lon="4.494174074"/>
          <port xsi:type="esdl:InPort" id="S04-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K04-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-in K05-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S04" name="Marewijk S04" description="Liander: capaciteit 400, gemeten piek 151 kW; 143 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002872-EL-T02" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.15999994" lon="4.494174074"/>
          <port xsi:type="esdl:InPort" id="S04-in" name="InPort" carrier="elektriciteit" connectedTo="S04-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S04-LS" name="S04 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15999994" lon="4.494174074"/>
          <port xsi:type="esdl:InPort" id="S04-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S04-uit"/>
          <port xsi:type="esdl:OutPort" id="S04-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000000263-in W-0546010000000288-in W-0546010000000289-in W-0546010000005696-in W-0546010000005697-in W-0546010000006033-in W-0546010000007060-in W-0546010000007191-in W-0546010000012696-in W-0546010000012709-in W-0546010000012881-in W-0546010000012888-in W-0546010000012889-in W-0546010000012891-in W-0546010000012895-in W-0546010000012898-in W-0546010000013142-in W-0546010000013143-in W-0546010000013144-in W-0546010000013146-in W-0546010000013148-in W-0546010000013149-in W-0546010000013150-in W-0546010000013151-in W-0546010000013152-in W-0546010000013153-in W-0546010000013154-in W-0546010000013155-in W-0546010000013156-in W-0546010000013157-in W-0546010000013158-in W-0546010000013159-in W-0546010000013160-in W-0546010000013161-in W-0546010000013162-in W-0546010000013163-in W-0546010000013164-in W-0546010000013165-in W-0546010000013166-in W-0546010000013167-in W-0546010000013168-in W-0546010000013169-in W-0546010000013170-in W-0546010000013172-in W-0546010000013173-in W-0546010000013174-in W-0546010000013175-in W-0546010000013177-in W-0546010000013179-in W-0546010000013180-in W-0546010000013181-in W-0546010000013184-in W-0546010000013185-in W-0546010000013186-in W-0546010000013187-in W-0546010000013188-in W-0546010000013189-in W-0546010000013190-in W-0546010000013191-in W-0546010000013194-in W-0546010000013195-in W-0546010000013196-in W-0546010000013241-in W-0546010000013242-in W-0546010000013243-in W-0546010000013244-in W-0546010000013245-in W-0546010000013246-in W-0546010000016611-in W-0546010000016612-in W-0546010000016613-in W-0546010000016614-in W-0546010000055001-in W-0546010000055452-in W-0546010000055458-in W-0546010000055459-in W-0546010000055461-in W-0546010000055479-in W-0546010000055551-in W-0546010000055703-in W-0546010000057537-in W-0546010000057622-in W-0546010000057623-in W-0546010000057646-in W-0546010000057647-in W-0546010000059149-in W-0546010000059150-in W-0546010000059154-in W-0546010000059155-in W-0546010000059156-in W-0546010000059157-in W-0546010000059252-in W-0546010000059253-in W-0546010000059711-in W-0546010000059712-in W-0546010000063803-in W-0546010000063804-in W-0546010000064504-in W-0546010000064545-in W-0546010000066326-in W-0546010000066327-in W-0546010000066328-in W-0546010000066330-in W-0546010000066331-in W-0546010000066332-in W-0546010000066333-in W-0546010000066334-in W-0546010000066335-in W-0546010000066891-in W-0546010000071204-in W-0546010000071205-in W-0546010000071206-in W-0546010000071207-in W-0546010000071208-in W-0546010000071209-in W-0546010000071210-in W-0546010000071211-in W-0546010000071212-in W-0546010000073629-in W-0546010000073630-in W-0546010000073964-in W-0546010000074438-in W-0546010000075193-in W-0546010000075194-in W-0546010000076005-in W-0546010000076006-in W-0546010000076345-in W-0546010000076346-in W-0546010000076347-in W-0546010000076728-in W-0546010000076729-in W-0546010000076730-in W-0546010000080394-in W-0546010000080395-in W-0546010000080396-in W-0546010000081648-in W-0546010000081649-in W-0546010000081650-in W-0546010000083540-in W-0546010000083830-in W-0546010000083831-in W-0546010000083986-in W-0546010000083987-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000000263" name="Haarlemmerstraat 198A" originalIdInSource="BAG:0546010000000263" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160488" lon="4.495093"/>
          <port xsi:type="esdl:InPort" id="W-0546010000000263-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000000263-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000000288" name="Haarlemmerstraat 198B" originalIdInSource="BAG:0546010000000288" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160498" lon="4.495117"/>
          <port xsi:type="esdl:InPort" id="W-0546010000000288-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000000288-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000000289" name="Haarlemmerstraat 198C" originalIdInSource="BAG:0546010000000289" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160512" lon="4.495107"/>
          <port xsi:type="esdl:InPort" id="W-0546010000000289-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000000289-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005696" name="Paradijssteeg 3" originalIdInSource="BAG:0546010000005696" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160399" lon="4.493964"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005696-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005696-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005697" name="Paradijssteeg 9" originalIdInSource="BAG:0546010000005697" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160426" lon="4.493955"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005697-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005697-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000006033" name="Haarlemmerstraat 225" originalIdInSource="BAG:0546010000006033" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160454" lon="4.495659"/>
          <port xsi:type="esdl:InPort" id="W-0546010000006033-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000006033-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000007060" name="Hooglandse Kerksteeg 1B" originalIdInSource="BAG:0546010000007060" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.16014" lon="4.494131"/>
          <port xsi:type="esdl:InPort" id="W-0546010000007060-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000007060-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000007191" name="Haarlemmerstraat 203" originalIdInSource="BAG:0546010000007191" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160341" lon="4.494859"/>
          <port xsi:type="esdl:InPort" id="W-0546010000007191-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000007191-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012696" name="Haarlemmerstraat 187" originalIdInSource="BAG:0546010000012696" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.16029" lon="4.49437"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012696-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012696-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012709" name="Haarlemmerstraat 235A" originalIdInSource="BAG:0546010000012709" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160484" lon="4.495965"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012709-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012709-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012881" name="Paradijssteeg 11" originalIdInSource="BAG:0546010000012881" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160457" lon="4.493943"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012881-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012881-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012888" name="Paradijssteeg 5" originalIdInSource="BAG:0546010000012888" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160397" lon="4.493868"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012888-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012888-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012889" name="Paradijssteeg 7" originalIdInSource="BAG:0546010000012889" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160423" lon="4.493861"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012889-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012889-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012891" name="Haarlemmerstraat 184A" originalIdInSource="BAG:0546010000012891" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160418" lon="4.494462"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012891-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012891-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012895" name="Lombardsteeg 2" originalIdInSource="BAG:0546010000012895" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160481" lon="4.494123"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012895-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012895-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012898" name="Lombardsteeg 4" originalIdInSource="BAG:0546010000012898" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160478" lon="4.494099"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012898-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012898-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013142" name="Oude Rijn 38A" originalIdInSource="BAG:0546010000013142" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159784" lon="4.493027"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013142-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013142-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013143" name="Oude Rijn 40" originalIdInSource="BAG:0546010000013143" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159779" lon="4.493117"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013143-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013143-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013144" name="Oude Rijn 42" originalIdInSource="BAG:0546010000013144" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159789" lon="4.4932"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013144-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013144-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013146" name="Oude Rijn 44A" originalIdInSource="BAG:0546010000013146" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159813" lon="4.493326"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013146-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013146-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013148" name="Oude Rijn 44D" originalIdInSource="BAG:0546010000013148" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159835" lon="4.493583"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013148-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013148-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013149" name="Oude Rijn 44E" originalIdInSource="BAG:0546010000013149" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159867" lon="4.493534"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013149-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013149-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013150" name="Oude Rijn 44G" originalIdInSource="BAG:0546010000013150" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159924" lon="4.493493"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013150-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013150-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013151" name="Oude Rijn 44H" originalIdInSource="BAG:0546010000013151" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159934" lon="4.493564"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013151-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013151-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013152" name="Oude Rijn 44J" originalIdInSource="BAG:0546010000013152" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159942" lon="4.493608"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013152-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013152-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013153" name="Oude Rijn 44K" originalIdInSource="BAG:0546010000013153" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159898" lon="4.493499"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013153-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013153-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013154" name="Oude Rijn 44L" originalIdInSource="BAG:0546010000013154" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159876" lon="4.493685"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013154-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013154-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013155" name="Oude Rijn 44M" originalIdInSource="BAG:0546010000013155" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159947" lon="4.49352"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013155-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013155-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013156" name="Oude Rijn 44N" originalIdInSource="BAG:0546010000013156" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159959" lon="4.493595"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013156-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013156-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013157" name="Oude Rijn 44P" originalIdInSource="BAG:0546010000013157" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159958" lon="4.493494"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013157-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013157-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013158" name="Oude Rijn 44R" originalIdInSource="BAG:0546010000013158" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159969" lon="4.493559"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013158-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013158-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013159" name="Oude Rijn 44S" originalIdInSource="BAG:0546010000013159" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159973" lon="4.493607"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013159-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013159-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013160" name="Oude Rijn 44T" originalIdInSource="BAG:0546010000013160" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159903" lon="4.493676"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013160-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013160-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013161" name="Oude Rijn 44U" originalIdInSource="BAG:0546010000013161" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159928" lon="4.493669"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013161-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013161-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013162" name="Oude Rijn 46" originalIdInSource="BAG:0546010000013162" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159846" lon="4.493691"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013162-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013162-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013163" name="Oude Rijn 48" originalIdInSource="BAG:0546010000013163" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159856" lon="4.493754"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013163-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013163-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013164" name="Oude Rijn 50" originalIdInSource="BAG:0546010000013164" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159865" lon="4.493815"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013164-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013164-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013165" name="Oude Rijn 52" originalIdInSource="BAG:0546010000013165" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.15987" lon="4.493865"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013165-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013165-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013166" name="Oude Rijn 54" originalIdInSource="BAG:0546010000013166" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.15988" lon="4.493923"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013166-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013166-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013167" name="Oude Rijn 54A" originalIdInSource="BAG:0546010000013167" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159894" lon="4.493914"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013167-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013167-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013168" name="Oude Rijn 62" originalIdInSource="BAG:0546010000013168" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159945" lon="4.494308"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013168-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013168-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013169" name="Oude Rijn 64A" originalIdInSource="BAG:0546010000013169" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.15997" lon="4.49439"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013169-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013169-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013170" name="Oude Rijn 66" originalIdInSource="BAG:0546010000013170" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159975" lon="4.494487"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013170-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013170-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013172" name="Oude Rijn 68A" originalIdInSource="BAG:0546010000013172" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160004" lon="4.494572"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013172-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013172-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013173" name="Oude Rijn 70A" originalIdInSource="BAG:0546010000013173" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160024" lon="4.494668"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013173-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013173-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013174" name="Oude Rijn 72" originalIdInSource="BAG:0546010000013174" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160024" lon="4.494739"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013174-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013174-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013175" name="Oude Rijn 74" originalIdInSource="BAG:0546010000013175" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160038" lon="4.494821"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013175-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013175-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013177" name="Oude Rijn 78" originalIdInSource="BAG:0546010000013177" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.16006" lon="4.494937"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013177-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013177-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013179" name="Oude Rijn 82" originalIdInSource="BAG:0546010000013179" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160071" lon="4.495"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013179-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013179-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013180" name="Oude Rijn 86" originalIdInSource="BAG:0546010000013180" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160088" lon="4.4951"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013180-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013180-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013181" name="Oude Rijn 88" originalIdInSource="BAG:0546010000013181" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160101" lon="4.495183"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013181-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013181-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013184" name="Oude Rijn 92A" originalIdInSource="BAG:0546010000013184" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160144" lon="4.495367"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013184-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013184-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013185" name="Oude Rijn 100" originalIdInSource="BAG:0546010000013185" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160192" lon="4.495717"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013185-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013185-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013186" name="Oude Rijn 102" originalIdInSource="BAG:0546010000013186" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160199" lon="4.495768"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013186-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013186-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013187" name="Oude Rijn 104" originalIdInSource="BAG:0546010000013187" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160216" lon="4.495859"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013187-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013187-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013188" name="Oude Rijn 106" originalIdInSource="BAG:0546010000013188" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160231" lon="4.495956"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013188-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013188-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013189" name="Oude Rijn 108" originalIdInSource="BAG:0546010000013189" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160243" lon="4.496031"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013189-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013189-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013190" name="Oude Rijn 110" originalIdInSource="BAG:0546010000013190" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160254" lon="4.4961"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013190-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013190-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013191" name="Oude Rijn 110A" originalIdInSource="BAG:0546010000013191" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160269" lon="4.496093"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013191-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013191-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013194" name="Oude Rijn 94A" originalIdInSource="BAG:0546010000013194" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.16016" lon="4.495445"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013194-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013194-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013195" name="Oude Rijn 96" originalIdInSource="BAG:0546010000013195" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160165" lon="4.495537"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013195-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013195-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013196" name="Oude Rijn 96A" originalIdInSource="BAG:0546010000013196" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160177" lon="4.495526"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013196-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013196-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013241" name="Hooglandse Kerksteeg 10" originalIdInSource="BAG:0546010000013241" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160025" lon="4.494262"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013241-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013241-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013242" name="Hooglandse Kerksteeg 11" originalIdInSource="BAG:0546010000013242" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.159942" lon="4.494162"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013242-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013242-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013243" name="Hooglandse Kerksteeg 1A" originalIdInSource="BAG:0546010000013243" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.16017" lon="4.49412"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013243-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013243-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013244" name="Hooglandse Kerksteeg 4" originalIdInSource="BAG:0546010000013244" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160132" lon="4.494224"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013244-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013244-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013245" name="Hooglandse Kerksteeg 8" originalIdInSource="BAG:0546010000013245" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160091" lon="4.494235"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013245-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013245-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013246" name="Hooglandse Kerksteeg 9" originalIdInSource="BAG:0546010000013246" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.15996" lon="4.494157"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013246-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013246-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016611" name="Bouwelouwensteeg 55" originalIdInSource="BAG:0546010000016611" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160577" lon="4.494691"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016611-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016611-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016612" name="Bouwelouwensteeg 56A" originalIdInSource="BAG:0546010000016612" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160626" lon="4.494851"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016612-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016612-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016613" name="Bouwelouwensteeg 56B" originalIdInSource="BAG:0546010000016613" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160587" lon="4.494861"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016613-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016613-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016614" name="Bouwelouwensteeg 56C" originalIdInSource="BAG:0546010000016614" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160549" lon="4.494871"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016614-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016614-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055001" name="Van der Werfstraat 39A" originalIdInSource="BAG:0546010000055001" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160631" lon="4.495283"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055001-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055001-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055452" name="Haarlemmerstraat 170B" originalIdInSource="BAG:0546010000055452" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160375" lon="4.493776"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055452-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055452-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055458" name="Hooglandse Kerksteeg 2A" originalIdInSource="BAG:0546010000055458" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160243" lon="4.49432"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055458-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055458-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055459" name="Hooglandse Kerksteeg 2B" originalIdInSource="BAG:0546010000055459" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160213" lon="4.494233"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055459-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055459-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055461" name="Hooglandse Kerksteeg 1" originalIdInSource="BAG:0546010000055461" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160218" lon="4.494103"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055461-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055461-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055479" name="Bouwelouwensteeg 58" originalIdInSource="BAG:0546010000055479" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.16059" lon="4.494779"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055479-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055479-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055551" name="Oude Rijn 76A" originalIdInSource="BAG:0546010000055551" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160067" lon="4.494884"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055551-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055551-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055703" name="Oude Rijn 104A" originalIdInSource="BAG:0546010000055703" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160237" lon="4.495879"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055703-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055703-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057537" name="Bouwelouwensteeg 60" originalIdInSource="BAG:0546010000057537" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160508" lon="4.494804"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057537-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057537-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057622" name="Oude Rijn 98" originalIdInSource="BAG:0546010000057622" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160183" lon="4.495641"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057622-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057622-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057623" name="Oude Rijn 98A" originalIdInSource="BAG:0546010000057623" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160195" lon="4.495637"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057623-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057623-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057646" name="Haarlemmerstraat 211A" originalIdInSource="BAG:0546010000057646" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160369" lon="4.49517"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057646-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057646-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057647" name="Haarlemmerstraat 211B" originalIdInSource="BAG:0546010000057647" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160356" lon="4.495174"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057647-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057647-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059149" name="Oude Rijn 96B" originalIdInSource="BAG:0546010000059149" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160382" lon="4.495445"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059149-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059149-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059150" name="Oude Rijn 96C" originalIdInSource="BAG:0546010000059150" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160365" lon="4.495324"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059150-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059150-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059154" name="Oude Rijn 102A" originalIdInSource="BAG:0546010000059154" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160318" lon="4.495697"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059154-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059154-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059155" name="Oude Rijn 102B" originalIdInSource="BAG:0546010000059155" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160328" lon="4.495745"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059155-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059155-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059156" name="Oude Rijn 102C" originalIdInSource="BAG:0546010000059156" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.16033" lon="4.495694"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059156-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059156-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059157" name="Oude Rijn 102D" originalIdInSource="BAG:0546010000059157" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160339" lon="4.495744"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059157-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059157-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059252" name="Oude Rijn 96D" originalIdInSource="BAG:0546010000059252" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160354" lon="4.495329"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059252-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059252-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059253" name="Oude Rijn 96E" originalIdInSource="BAG:0546010000059253" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160369" lon="4.495453"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059253-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059253-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059711" name="Haarlemmerstraat 198E" originalIdInSource="BAG:0546010000059711" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160509" lon="4.495198"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059711-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059711-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059712" name="Haarlemmerstraat 198D" originalIdInSource="BAG:0546010000059712" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160503" lon="4.495157"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059712-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059712-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063803" name="Oude Rijn 102F" originalIdInSource="BAG:0546010000063803" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160425" lon="4.495795"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063803-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063803-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063804" name="Oude Rijn 102E" originalIdInSource="BAG:0546010000063804" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160415" lon="4.495798"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063804-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063804-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064504" name="Haarlemmerstraat 209A" originalIdInSource="BAG:0546010000064504" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160349" lon="4.495067"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064504-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064504-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000064545" name="Kuipersgang 10" originalIdInSource="BAG:0546010000064545" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160395" lon="4.493443"/>
          <port xsi:type="esdl:InPort" id="W-0546010000064545-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000064545-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066326" name="Haarlemmerstraat 166" originalIdInSource="BAG:0546010000066326" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160362" lon="4.493616"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066326-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066326-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066327" name="Haarlemmerstraat 166A" originalIdInSource="BAG:0546010000066327" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160384" lon="4.493608"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066327-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066327-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066328" name="Haarlemmerstraat 166B" originalIdInSource="BAG:0546010000066328" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160411" lon="4.493604"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066328-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066328-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066330" name="Kuipersgang 8" originalIdInSource="BAG:0546010000066330" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160459" lon="4.493504"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066330-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066330-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066331" name="Kuipersgang 8A" originalIdInSource="BAG:0546010000066331" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160422" lon="4.493514"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066331-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066331-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066332" name="Kuipersgang 8B" originalIdInSource="BAG:0546010000066332" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160386" lon="4.493523"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066332-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066332-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066333" name="Kuipersgang 8C" originalIdInSource="BAG:0546010000066333" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160465" lon="4.493548"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066333-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066333-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066334" name="Kuipersgang 8D" originalIdInSource="BAG:0546010000066334" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160429" lon="4.493557"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066334-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066334-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066335" name="Kuipersgang 8E" originalIdInSource="BAG:0546010000066335" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160393" lon="4.49356"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066335-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066335-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066891" name="Haarlemmerstraat 221A" originalIdInSource="BAG:0546010000066891" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160407" lon="4.495557"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066891-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066891-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071204" name="Oude Rijn 90A" originalIdInSource="BAG:0546010000071204" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160152" lon="4.49526"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071204-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071204-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071205" name="Oude Rijn 90B" originalIdInSource="BAG:0546010000071205" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160156" lon="4.495298"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071205-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071205-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071206" name="Oude Rijn 90C" originalIdInSource="BAG:0546010000071206" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160174" lon="4.495256"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071206-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071206-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071207" name="Oude Rijn 90D" originalIdInSource="BAG:0546010000071207" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160178" lon="4.495291"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071207-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071207-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071208" name="Oude Rijn 90E" originalIdInSource="BAG:0546010000071208" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160201" lon="4.495251"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071208-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071208-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071209" name="Oude Rijn 90F" originalIdInSource="BAG:0546010000071209" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160204" lon="4.495279"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071209-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071209-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071210" name="Oude Rijn 90G" originalIdInSource="BAG:0546010000071210" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160229" lon="4.495246"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071210-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071210-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071211" name="Oude Rijn 90H" originalIdInSource="BAG:0546010000071211" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160235" lon="4.495281"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071211-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071211-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071212" name="Oude Rijn 90J" originalIdInSource="BAG:0546010000071212" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160258" lon="4.495254"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071212-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071212-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073629" name="Haarlemmerstraat 196B" originalIdInSource="BAG:0546010000073629" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160539" lon="4.495023"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073629-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073629-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073630" name="Haarlemmerstraat 196C" originalIdInSource="BAG:0546010000073630" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.16057" lon="4.495022"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073630-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073630-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073964" name="Haarlemmerstraat 191A" originalIdInSource="BAG:0546010000073964" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160209" lon="4.494491"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073964-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073964-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074438" name="Haarlemmerstraat 204" originalIdInSource="BAG:0546010000074438" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.16061" lon="4.495382"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074438-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074438-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000075193" name="Haarlemmerstraat 233A" originalIdInSource="BAG:0546010000075193" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160404" lon="4.495878"/>
          <port xsi:type="esdl:InPort" id="W-0546010000075193-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000075193-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000075194" name="Haarlemmerstraat 233B" originalIdInSource="BAG:0546010000075194" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160369" lon="4.495878"/>
          <port xsi:type="esdl:InPort" id="W-0546010000075194-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000075194-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076005" name="Oude Rijn 68" originalIdInSource="BAG:0546010000076005" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160031" lon="4.49456"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076005-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076005-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076006" name="Oude Rijn 68A-1" originalIdInSource="BAG:0546010000076006" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160172" lon="4.494527"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076006-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076006-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076345" name="Haarlemmerstraat 180A" originalIdInSource="BAG:0546010000076345" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160421" lon="4.494328"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076345-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076345-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076346" name="Haarlemmerstraat 180B" originalIdInSource="BAG:0546010000076346" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160449" lon="4.494325"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076346-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076346-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076347" name="Haarlemmerstraat 180C" originalIdInSource="BAG:0546010000076347" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160472" lon="4.494316"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076347-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076347-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076728" name="Haarlemmerstraat 186A" originalIdInSource="BAG:0546010000076728" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160456" lon="4.494546"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076728-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076728-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076729" name="Haarlemmerstraat 186B" originalIdInSource="BAG:0546010000076729" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160489" lon="4.494533"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076729-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076729-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076730" name="Haarlemmerstraat 186C" originalIdInSource="BAG:0546010000076730" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.16053" lon="4.494525"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076730-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076730-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080394" name="Haarlemmerstraat 206" originalIdInSource="BAG:0546010000080394" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160568" lon="4.495479"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080394-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080394-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080395" name="Haarlemmerstraat 206A" originalIdInSource="BAG:0546010000080395" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160572" lon="4.495515"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080395-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080395-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080396" name="Haarlemmerstraat 206B" originalIdInSource="BAG:0546010000080396" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.16059" lon="4.495494"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080396-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080396-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081648" name="Haarlemmerstraat 173A" originalIdInSource="BAG:0546010000081648" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160201" lon="4.493874"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081648-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081648-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081649" name="Haarlemmerstraat 173B" originalIdInSource="BAG:0546010000081649" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160185" lon="4.493882"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081649-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081649-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081650" name="Haarlemmerstraat 173C" originalIdInSource="BAG:0546010000081650" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160171" lon="4.493888"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081650-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081650-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000083540" name="Bouwelouwensteeg 52D" originalIdInSource="BAG:0546010000083540" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160665" lon="4.495034"/>
          <port xsi:type="esdl:InPort" id="W-0546010000083540-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000083540-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000083830" name="Haarlemmerstraat 168A" originalIdInSource="BAG:0546010000083830" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160353" lon="4.493712"/>
          <port xsi:type="esdl:InPort" id="W-0546010000083830-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000083830-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000083831" name="Haarlemmerstraat 168B" originalIdInSource="BAG:0546010000083831" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160372" lon="4.493707"/>
          <port xsi:type="esdl:InPort" id="W-0546010000083831-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000083831-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000083986" name="Oude Rijn 104B" originalIdInSource="BAG:0546010000083986" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160266" lon="4.49587"/>
          <port xsi:type="esdl:InPort" id="W-0546010000083986-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000083986-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000083987" name="Oude Rijn 104C" originalIdInSource="BAG:0546010000083987" power="1055.94">
          <geometry xsi:type="esdl:Point" lat="52.160293" lon="4.495864"/>
          <port xsi:type="esdl:InPort" id="W-0546010000083987-in" name="InPort" carrier="elektriciteit" connectedTo="S04-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000083987-p" multiplier="1055.94" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-MS" name="S05 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.15999988" lon="4.494165306"/>
          <port xsi:type="esdl:InPort" id="S05-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K05-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-in K06-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S05" name="Marewijk S05" description="Liander: capaciteit 250, gemeten piek 91 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002872-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.15999988" lon="4.494165306"/>
          <port xsi:type="esdl:InPort" id="S05-in" name="InPort" carrier="elektriciteit" connectedTo="S05-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S05-LS" name="S05 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15999988" lon="4.494165306"/>
          <port xsi:type="esdl:InPort" id="S05-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S05-uit"/>
          <port xsi:type="esdl:OutPort" id="S05-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S05-VRAAG" name="Bestaande vraag S05 (0 woningen)" power="91000.0">
          <geometry xsi:type="esdl:Point" lat="52.15987988" lon="4.494165306"/>
          <port xsi:type="esdl:InPort" id="S05-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S05-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S05-VRAAG-p" multiplier="91000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-MS" name="S06 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16112317" lon="4.492703234"/>
          <port xsi:type="esdl:InPort" id="S06-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K06-uit"/>
          <port xsi:type="esdl:OutPort" id="S06-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-in K07-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S06" name="Marewijk S06" description="Liander: capaciteit 250, gemeten piek 77 kW; 134 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002882-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16112317" lon="4.492703234"/>
          <port xsi:type="esdl:InPort" id="S06-in" name="InPort" carrier="elektriciteit" connectedTo="S06-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S06-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S06-LS" name="S06 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16112317" lon="4.492703234"/>
          <port xsi:type="esdl:InPort" id="S06-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S06-uit"/>
          <port xsi:type="esdl:OutPort" id="S06-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000005020-in W-0546010000006095-in W-0546010000006096-in W-0546010000006453-in W-0546010000015515-in W-0546010000016513-in W-0546010000016514-in W-0546010000016515-in W-0546010000016516-in W-0546010000016517-in W-0546010000016518-in W-0546010000016568-in W-0546010000016569-in W-0546010000016571-in W-0546010000016572-in W-0546010000016573-in W-0546010000016576-in W-0546010000016577-in W-0546010000016578-in W-0546010000016579-in W-0546010000016580-in W-0546010000016582-in W-0546010000016583-in W-0546010000016584-in W-0546010000016595-in W-0546010000016631-in W-0546010000016632-in W-0546010000016633-in W-0546010000016634-in W-0546010000016635-in W-0546010000016636-in W-0546010000016637-in W-0546010000016650-in W-0546010000016674-in W-0546010000016675-in W-0546010000016676-in W-0546010000016677-in W-0546010000016678-in W-0546010000016679-in W-0546010000016681-in W-0546010000016683-in W-0546010000016685-in W-0546010000016690-in W-0546010000016692-in W-0546010000016693-in W-0546010000016696-in W-0546010000016697-in W-0546010000016699-in W-0546010000016701-in W-0546010000016703-in W-0546010000016705-in W-0546010000016706-in W-0546010000016725-in W-0546010000016726-in W-0546010000016727-in W-0546010000016728-in W-0546010000016729-in W-0546010000016730-in W-0546010000016731-in W-0546010000016732-in W-0546010000016735-in W-0546010000016736-in W-0546010000016737-in W-0546010000016738-in W-0546010000016739-in W-0546010000016741-in W-0546010000016742-in W-0546010000016743-in W-0546010000016744-in W-0546010000016745-in W-0546010000016747-in W-0546010000016748-in W-0546010000016749-in W-0546010000017174-in W-0546010000017175-in W-0546010000017176-in W-0546010000017177-in W-0546010000017178-in W-0546010000017179-in W-0546010000017180-in W-0546010000017181-in W-0546010000017182-in W-0546010000017190-in W-0546010000018000-in W-0546010000055492-in W-0546010000055527-in W-0546010000055530-in W-0546010000055536-in W-0546010000057512-in W-0546010000060054-in W-0546010000060058-in W-0546010000060215-in W-0546010000062019-in W-0546010000062091-in W-0546010000062092-in W-0546010000062093-in W-0546010000062094-in W-0546010000062095-in W-0546010000063835-in W-0546010000068218-in W-0546010000068219-in W-0546010000068582-in W-0546010000068583-in W-0546010000068584-in W-0546010000071302-in W-0546010000072441-in W-0546010000072442-in W-0546010000073698-in W-0546010000073699-in W-0546010000074403-in W-0546010000074404-in W-0546010000074530-in W-0546010000074531-in W-0546010000074532-in W-0546010000074557-in W-0546010000074558-in W-0546010000076721-in W-0546010000076722-in W-0546010000076723-in W-0546010000078963-in W-0546010000078964-in W-0546010000078965-in W-0546010000079036-in W-0546010000079037-in W-0546010000079038-in W-0546010000083998-in W-0546010000083999-in W-0546010000084072-in W-0546010000084073-in W-0546010000084310-in W-0546010000084311-in W-0546010000084312-in W-0546010000085362-in W-0546010000085363-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005020" name="Janvossensteeg 23A" originalIdInSource="BAG:0546010000005020" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161539" lon="4.492361"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005020-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005020-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000006095" name="Janvossensteeg 16A" originalIdInSource="BAG:0546010000006095" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161713" lon="4.492483"/>
          <port xsi:type="esdl:InPort" id="W-0546010000006095-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000006095-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000006096" name="Janvossensteeg 48A" originalIdInSource="BAG:0546010000006096" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160888" lon="4.492601"/>
          <port xsi:type="esdl:InPort" id="W-0546010000006096-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000006096-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000006453" name="Schagensteeg 9" originalIdInSource="BAG:0546010000006453" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160855" lon="4.493097"/>
          <port xsi:type="esdl:InPort" id="W-0546010000006453-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000006453-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000015515" name="Van der Werfstraat 34D" originalIdInSource="BAG:0546010000015515" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160754" lon="4.493172"/>
          <port xsi:type="esdl:InPort" id="W-0546010000015515-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000015515-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016513" name="Vollersgracht 21B" originalIdInSource="BAG:0546010000016513" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161514" lon="4.492765"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016513-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016513-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016514" name="Vollersgracht 21C" originalIdInSource="BAG:0546010000016514" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161556" lon="4.492767"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016514-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016514-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016515" name="Vollersgracht 21D" originalIdInSource="BAG:0546010000016515" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161588" lon="4.492764"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016515-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016515-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016516" name="Vollersgracht 21E" originalIdInSource="BAG:0546010000016516" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161622" lon="4.492761"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016516-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016516-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016517" name="Vollersgracht 21F" originalIdInSource="BAG:0546010000016517" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161641" lon="4.492766"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016517-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016517-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016518" name="Vollersgracht 21G" originalIdInSource="BAG:0546010000016518" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161665" lon="4.492788"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016518-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016518-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016568" name="Schagensteeg 18" originalIdInSource="BAG:0546010000016568" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160815" lon="4.49299"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016568-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016568-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016569" name="Schagensteeg 19" originalIdInSource="BAG:0546010000016569" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161068" lon="4.493068"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016569-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016569-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016571" name="Schagensteeg 20" originalIdInSource="BAG:0546010000016571" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160887" lon="4.492981"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016571-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016571-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016572" name="Schagensteeg 7" originalIdInSource="BAG:0546010000016572" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160811" lon="4.493103"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016572-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016572-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016573" name="Noord Rundersteeg 10" originalIdInSource="BAG:0546010000016573" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.1612" lon="4.493"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016573-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016573-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016576" name="Noord Rundersteeg 4" originalIdInSource="BAG:0546010000016576" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161192" lon="4.492816"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016576-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016576-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016577" name="Noord Rundersteeg 4A" originalIdInSource="BAG:0546010000016577" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161202" lon="4.492811"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016577-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016577-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016578" name="Noord Rundersteeg 8" originalIdInSource="BAG:0546010000016578" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161198" lon="4.492943"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016578-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016578-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016579" name="Zuid Rundersteeg 1" originalIdInSource="BAG:0546010000016579" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160965" lon="4.492695"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016579-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016579-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016580" name="Zuid Rundersteeg 3" originalIdInSource="BAG:0546010000016580" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160969" lon="4.492768"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016580-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016580-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016582" name="Zuid Rundersteeg 5" originalIdInSource="BAG:0546010000016582" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160971" lon="4.492806"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016582-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016582-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016583" name="Zuid Rundersteeg 7" originalIdInSource="BAG:0546010000016583" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160974" lon="4.492878"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016583-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016583-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016584" name="Zuid Rundersteeg 7A" originalIdInSource="BAG:0546010000016584" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.16096" lon="4.49288"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016584-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016584-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016595" name="Van der Werfstraat 19A" originalIdInSource="BAG:0546010000016595" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160643" lon="4.49328"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016595-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016595-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016631" name="Van der Werfstraat 20A" originalIdInSource="BAG:0546010000016631" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160731" lon="4.492626"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016631-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016631-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016632" name="Van der Werfstraat 22" originalIdInSource="BAG:0546010000016632" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160732" lon="4.492681"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016632-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016632-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016633" name="Van der Werfstraat 24" originalIdInSource="BAG:0546010000016633" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160734" lon="4.492728"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016633-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016633-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016634" name="Van der Werfstraat 26" originalIdInSource="BAG:0546010000016634" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160738" lon="4.492792"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016634-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016634-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016635" name="Van der Werfstraat 28" originalIdInSource="BAG:0546010000016635" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160751" lon="4.492791"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016635-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016635-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016636" name="Van der Werfstraat 32" originalIdInSource="BAG:0546010000016636" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160745" lon="4.492906"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016636-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016636-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016637" name="Van der Werfstraat 34" originalIdInSource="BAG:0546010000016637" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160748" lon="4.492962"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016637-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016637-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016650" name="Van der Werfstraat 34E" originalIdInSource="BAG:0546010000016650" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160767" lon="4.493165"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016650-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016650-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016674" name="Janvossensteeg 11A" originalIdInSource="BAG:0546010000016674" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161778" lon="4.492302"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016674-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016674-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016675" name="Janvossensteeg 11B" originalIdInSource="BAG:0546010000016675" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161776" lon="4.492281"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016675-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016675-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016676" name="Janvossensteeg 13A" originalIdInSource="BAG:0546010000016676" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161744" lon="4.492309"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016676-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016676-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016677" name="Janvossensteeg 13B" originalIdInSource="BAG:0546010000016677" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161742" lon="4.492287"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016677-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016677-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016678" name="Janvossensteeg 15" originalIdInSource="BAG:0546010000016678" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161717" lon="4.492336"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016678-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016678-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016679" name="Janvossensteeg 17" originalIdInSource="BAG:0546010000016679" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161668" lon="4.49234"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016679-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016679-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016681" name="Janvossensteeg 1A" originalIdInSource="BAG:0546010000016681" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.16203" lon="4.492299"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016681-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016681-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016683" name="Janvossensteeg 25" originalIdInSource="BAG:0546010000016683" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161504" lon="4.492366"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016683-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016683-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016685" name="Janvossensteeg 27A" originalIdInSource="BAG:0546010000016685" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161463" lon="4.492348"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016685-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016685-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016690" name="Janvossensteeg 5" originalIdInSource="BAG:0546010000016690" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161911" lon="4.492317"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016690-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016690-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016692" name="Janvossensteeg 7B" originalIdInSource="BAG:0546010000016692" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161868" lon="4.492126"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016692-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016692-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016693" name="Janvossensteeg 9" originalIdInSource="BAG:0546010000016693" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161811" lon="4.492328"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016693-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016693-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016696" name="Janvossensteeg 35" originalIdInSource="BAG:0546010000016696" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161206" lon="4.492413"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016696-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016696-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016697" name="Janvossensteeg 37" originalIdInSource="BAG:0546010000016697" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161163" lon="4.492423"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016697-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016697-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016699" name="Janvossensteeg 41" originalIdInSource="BAG:0546010000016699" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161083" lon="4.492433"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016699-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016699-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016701" name="Janvossensteeg 46" originalIdInSource="BAG:0546010000016701" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160949" lon="4.492572"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016701-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016701-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016703" name="Janvossensteeg 48" originalIdInSource="BAG:0546010000016703" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160883" lon="4.492578"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016703-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016703-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016705" name="Janvossensteeg 50" originalIdInSource="BAG:0546010000016705" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160848" lon="4.492587"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016705-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016705-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016706" name="Janvossensteeg 50A" originalIdInSource="BAG:0546010000016706" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160819" lon="4.492592"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016706-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016706-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016725" name="Janvossensteeg 10" originalIdInSource="BAG:0546010000016725" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161828" lon="4.492439"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016725-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016725-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016726" name="Janvossensteeg 12A" originalIdInSource="BAG:0546010000016726" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161798" lon="4.492474"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016726-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016726-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016727" name="Janvossensteeg 14" originalIdInSource="BAG:0546010000016727" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161757" lon="4.492447"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016727-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016727-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016728" name="Janvossensteeg 16" originalIdInSource="BAG:0546010000016728" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161707" lon="4.492454"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016728-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016728-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016729" name="Janvossensteeg 18" originalIdInSource="BAG:0546010000016729" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161665" lon="4.492463"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016729-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016729-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016730" name="Janvossensteeg 18A" originalIdInSource="BAG:0546010000016730" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161667" lon="4.492483"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016730-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016730-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016731" name="Janvossensteeg 2" originalIdInSource="BAG:0546010000016731" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162005" lon="4.492413"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016731-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016731-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016732" name="Janvossensteeg 20" originalIdInSource="BAG:0546010000016732" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161621" lon="4.492467"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016732-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016732-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016735" name="Janvossensteeg 24" originalIdInSource="BAG:0546010000016735" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161548" lon="4.492477"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016735-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016735-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016736" name="Janvossensteeg 26A" originalIdInSource="BAG:0546010000016736" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161512" lon="4.492482"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016736-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016736-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016737" name="Janvossensteeg 26B" originalIdInSource="BAG:0546010000016737" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161514" lon="4.492517"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016737-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016737-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016738" name="Janvossensteeg 26C" originalIdInSource="BAG:0546010000016738" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161515" lon="4.492545"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016738-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016738-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016739" name="Janvossensteeg 28" originalIdInSource="BAG:0546010000016739" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.16146" lon="4.49249"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016739-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016739-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016741" name="Janvossensteeg 2A" originalIdInSource="BAG:0546010000016741" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162048" lon="4.492409"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016741-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016741-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016742" name="Janvossensteeg 30" originalIdInSource="BAG:0546010000016742" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161416" lon="4.492496"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016742-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016742-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016743" name="Janvossensteeg 32" originalIdInSource="BAG:0546010000016743" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161373" lon="4.492503"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016743-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016743-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016744" name="Janvossensteeg 34" originalIdInSource="BAG:0546010000016744" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161333" lon="4.492512"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016744-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016744-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016745" name="Janvossensteeg 36" originalIdInSource="BAG:0546010000016745" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161283" lon="4.49252"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016745-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016745-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016747" name="Janvossensteeg 4" originalIdInSource="BAG:0546010000016747" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161957" lon="4.492419"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016747-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016747-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016748" name="Janvossensteeg 6A" originalIdInSource="BAG:0546010000016748" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161913" lon="4.492447"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016748-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016748-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016749" name="Janvossensteeg 8" originalIdInSource="BAG:0546010000016749" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161865" lon="4.492434"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016749-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016749-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017174" name="Oude Vest 101" originalIdInSource="BAG:0546010000017174" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162161" lon="4.492527"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017174-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017174-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017175" name="Oude Vest 103" originalIdInSource="BAG:0546010000017175" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162155" lon="4.4926"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017175-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017175-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017176" name="Oude Vest 105" originalIdInSource="BAG:0546010000017176" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161949" lon="4.492653"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017176-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017176-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017177" name="Oude Vest 107" originalIdInSource="BAG:0546010000017177" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162142" lon="4.492765"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017177-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017177-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017178" name="Oude Vest 107A" originalIdInSource="BAG:0546010000017178" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162122" lon="4.49277"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017178-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017178-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017179" name="Zakpoort 11" originalIdInSource="BAG:0546010000017179" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161957" lon="4.492767"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017179-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017179-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017180" name="Oude Vest 109" originalIdInSource="BAG:0546010000017180" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162133" lon="4.492828"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017180-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017180-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017181" name="Oude Vest 109A" originalIdInSource="BAG:0546010000017181" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.16209" lon="4.492918"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017181-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017181-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017182" name="Oude Vest 109B" originalIdInSource="BAG:0546010000017182" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162114" lon="4.493017"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017182-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017182-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000017190" name="Oude Vest 99" originalIdInSource="BAG:0546010000017190" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.16217" lon="4.492427"/>
          <port xsi:type="esdl:InPort" id="W-0546010000017190-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000017190-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000018000" name="Van der Werfstraat 34F" originalIdInSource="BAG:0546010000018000" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160778" lon="4.493158"/>
          <port xsi:type="esdl:InPort" id="W-0546010000018000-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000018000-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055492" name="Van der Werfstraat 30" originalIdInSource="BAG:0546010000055492" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160762" lon="4.49279"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055492-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055492-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055527" name="Noord Rundersteeg 6" originalIdInSource="BAG:0546010000055527" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161194" lon="4.492869"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055527-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055527-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055530" name="Schagensteeg 22" originalIdInSource="BAG:0546010000055530" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160941" lon="4.492975"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055530-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055530-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055536" name="Janvossensteeg 5A" originalIdInSource="BAG:0546010000055536" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161906" lon="4.492288"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055536-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055536-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057512" name="Janvossensteeg 3A" originalIdInSource="BAG:0546010000057512" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.16196" lon="4.492106"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057512-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057512-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060054" name="Zuid Rundersteeg 7B" originalIdInSource="BAG:0546010000060054" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160941" lon="4.49288"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060054-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060054-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060058" name="Vollersgracht 37" originalIdInSource="BAG:0546010000060058" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.16121" lon="4.493176"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060058-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060058-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060215" name="Noord Rundersteeg 4B" originalIdInSource="BAG:0546010000060215" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161212" lon="4.49281"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060215-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060215-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062019" name="Janvossensteeg 45" originalIdInSource="BAG:0546010000062019" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161007" lon="4.492435"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062019-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062019-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062091" name="Janvossensteeg 1D" originalIdInSource="BAG:0546010000062091" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162056" lon="4.492252"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062091-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062091-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062092" name="Janvossensteeg 1E" originalIdInSource="BAG:0546010000062092" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162071" lon="4.492249"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062092-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062092-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062093" name="Janvossensteeg 1C" originalIdInSource="BAG:0546010000062093" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162074" lon="4.492271"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062093-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062093-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062094" name="Oude Vest 97" originalIdInSource="BAG:0546010000062094" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162116" lon="4.492289"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062094-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062094-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062095" name="Janvossensteeg 1B" originalIdInSource="BAG:0546010000062095" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162056" lon="4.492275"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062095-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062095-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063835" name="Janvossensteeg 29" originalIdInSource="BAG:0546010000063835" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161417" lon="4.492376"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063835-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063835-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068218" name="Janvossensteeg 3" originalIdInSource="BAG:0546010000068218" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161954" lon="4.492242"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068218-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068218-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068219" name="Janvossensteeg 3B" originalIdInSource="BAG:0546010000068219" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161955" lon="4.492211"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068219-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068219-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068582" name="Janvossensteeg 1F" originalIdInSource="BAG:0546010000068582" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161996" lon="4.492271"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068582-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068582-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068583" name="Janvossensteeg 1G" originalIdInSource="BAG:0546010000068583" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161994" lon="4.492238"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068583-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068583-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068584" name="Janvossensteeg 1H" originalIdInSource="BAG:0546010000068584" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161993" lon="4.492207"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068584-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068584-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000071302" name="Zuid Rundersteeg 5A" originalIdInSource="BAG:0546010000071302" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.160942" lon="4.492805"/>
          <port xsi:type="esdl:InPort" id="W-0546010000071302-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000071302-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000072441" name="Janvossensteeg 28A" originalIdInSource="BAG:0546010000072441" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161467" lon="4.492561"/>
          <port xsi:type="esdl:InPort" id="W-0546010000072441-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000072441-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000072442" name="Janvossensteeg 28B" originalIdInSource="BAG:0546010000072442" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.16147" lon="4.492596"/>
          <port xsi:type="esdl:InPort" id="W-0546010000072442-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000072442-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073698" name="Janvossensteeg 20A" originalIdInSource="BAG:0546010000073698" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161619" lon="4.492548"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073698-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073698-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073699" name="Janvossensteeg 20B" originalIdInSource="BAG:0546010000073699" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161619" lon="4.49258"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073699-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073699-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074403" name="Noord Rundersteeg 2" originalIdInSource="BAG:0546010000074403" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161209" lon="4.49275"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074403-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074403-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074404" name="Noord Rundersteeg 2A" originalIdInSource="BAG:0546010000074404" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.16123" lon="4.492748"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074404-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074404-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074530" name="Oude Vest 105A" originalIdInSource="BAG:0546010000074530" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162143" lon="4.492694"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074530-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074530-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074531" name="Oude Vest 105B" originalIdInSource="BAG:0546010000074531" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162122" lon="4.492693"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074531-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074531-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074532" name="Oude Vest 105C" originalIdInSource="BAG:0546010000074532" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.1621" lon="4.492693"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074532-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074532-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074557" name="Janvossensteeg 2B" originalIdInSource="BAG:0546010000074557" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.16207" lon="4.492414"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074557-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074557-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074558" name="Janvossensteeg 2C" originalIdInSource="BAG:0546010000074558" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162096" lon="4.492415"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074558-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074558-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076721" name="Janvossensteeg 7" originalIdInSource="BAG:0546010000076721" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161845" lon="4.492278"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076721-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076721-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076722" name="Janvossensteeg 7A" originalIdInSource="BAG:0546010000076722" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161856" lon="4.492251"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076722-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076722-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076723" name="Janvossensteeg 7A-1" originalIdInSource="BAG:0546010000076723" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161869" lon="4.492222"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076723-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076723-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078963" name="Janvossensteeg 27" originalIdInSource="BAG:0546010000078963" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161464" lon="4.492304"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078963-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078963-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078964" name="Janvossensteeg 27B" originalIdInSource="BAG:0546010000078964" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161462" lon="4.492276"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078964-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078964-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078965" name="Janvossensteeg 27C" originalIdInSource="BAG:0546010000078965" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161459" lon="4.492247"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078965-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078965-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079036" name="Janvossensteeg 19" originalIdInSource="BAG:0546010000079036" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161619" lon="4.492283"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079036-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079036-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079037" name="Janvossensteeg 19A" originalIdInSource="BAG:0546010000079037" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161616" lon="4.49223"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079037-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079037-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000079038" name="Janvossensteeg 19B" originalIdInSource="BAG:0546010000079038" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161615" lon="4.492141"/>
          <port xsi:type="esdl:InPort" id="W-0546010000079038-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000079038-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000083998" name="Janvossensteeg 22" originalIdInSource="BAG:0546010000083998" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161575" lon="4.492475"/>
          <port xsi:type="esdl:InPort" id="W-0546010000083998-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000083998-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000083999" name="Janvossensteeg 22A" originalIdInSource="BAG:0546010000083999" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161579" lon="4.492517"/>
          <port xsi:type="esdl:InPort" id="W-0546010000083999-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000083999-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084072" name="Janvossensteeg 43" originalIdInSource="BAG:0546010000084072" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161048" lon="4.49244"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084072-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084072-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084073" name="Olieslagerspoort 2A" originalIdInSource="BAG:0546010000084073" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.16102" lon="4.49221"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084073-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084073-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084310" name="Noord Rundersteeg 2B" originalIdInSource="BAG:0546010000084310" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161184" lon="4.492662"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084310-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084310-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084311" name="Noord Rundersteeg 2C" originalIdInSource="BAG:0546010000084311" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161195" lon="4.492707"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084311-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084311-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084312" name="Noord Rundersteeg 2D" originalIdInSource="BAG:0546010000084312" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.161225" lon="4.492701"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084312-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084312-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000085362" name="Oude Vest 109A" originalIdInSource="BAG:0546010000085362" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.1621" lon="4.492824"/>
          <port xsi:type="esdl:InPort" id="W-0546010000085362-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000085362-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000085363" name="Oude Vest 109A-1" originalIdInSource="BAG:0546010000085363" power="574.63">
          <geometry xsi:type="esdl:Point" lat="52.162128" lon="4.492924"/>
          <port xsi:type="esdl:InPort" id="W-0546010000085363-in" name="InPort" carrier="elektriciteit" connectedTo="S06-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000085363-p" multiplier="574.63" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-MS" name="S07 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16117213" lon="4.491217964"/>
          <port xsi:type="esdl:InPort" id="S07-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K07-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-in K08-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S07" name="Marewijk S07" description="Liander: capaciteit 250, gemeten piek 74 kW; 156 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002877-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16117213" lon="4.491217964"/>
          <port xsi:type="esdl:InPort" id="S07-in" name="InPort" carrier="elektriciteit" connectedTo="S07-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S07-LS" name="S07 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16117213" lon="4.491217964"/>
          <port xsi:type="esdl:InPort" id="S07-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S07-uit"/>
          <port xsi:type="esdl:OutPort" id="S07-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000006122-in W-0546010000006728-in W-0546010000012967-in W-0546010000012968-in W-0546010000012969-in W-0546010000012970-in W-0546010000012971-in W-0546010000012972-in W-0546010000012974-in W-0546010000012975-in W-0546010000012977-in W-0546010000012978-in W-0546010000012979-in W-0546010000012980-in W-0546010000012981-in W-0546010000012989-in W-0546010000012991-in W-0546010000012994-in W-0546010000016641-in W-0546010000016642-in W-0546010000016643-in W-0546010000016644-in W-0546010000016646-in W-0546010000016647-in W-0546010000016649-in W-0546010000016653-in W-0546010000016660-in W-0546010000016661-in W-0546010000016689-in W-0546010000016750-in W-0546010000016751-in W-0546010000016752-in W-0546010000016753-in W-0546010000016754-in W-0546010000016755-in W-0546010000016756-in W-0546010000016757-in W-0546010000016758-in W-0546010000016759-in W-0546010000016760-in W-0546010000016761-in W-0546010000016762-in W-0546010000016764-in W-0546010000016765-in W-0546010000016766-in W-0546010000016767-in W-0546010000016768-in W-0546010000016769-in W-0546010000016770-in W-0546010000016771-in W-0546010000016772-in W-0546010000016773-in W-0546010000016774-in W-0546010000016775-in W-0546010000016776-in W-0546010000016777-in W-0546010000016778-in W-0546010000016779-in W-0546010000016780-in W-0546010000016781-in W-0546010000016782-in W-0546010000016783-in W-0546010000016784-in W-0546010000016785-in W-0546010000016786-in W-0546010000016788-in W-0546010000016789-in W-0546010000016790-in W-0546010000016791-in W-0546010000016792-in W-0546010000016793-in W-0546010000016794-in W-0546010000016795-in W-0546010000016796-in W-0546010000016797-in W-0546010000016798-in W-0546010000016799-in W-0546010000016800-in W-0546010000016801-in W-0546010000016802-in W-0546010000016803-in W-0546010000016804-in W-0546010000016805-in W-0546010000016806-in W-0546010000016807-in W-0546010000016808-in W-0546010000016809-in W-0546010000016810-in W-0546010000016811-in W-0546010000016812-in W-0546010000016813-in W-0546010000016814-in W-0546010000016815-in W-0546010000016816-in W-0546010000016817-in W-0546010000016818-in W-0546010000016819-in W-0546010000016820-in W-0546010000016823-in W-0546010000016824-in W-0546010000016825-in W-0546010000016826-in W-0546010000016827-in W-0546010000016828-in W-0546010000016829-in W-0546010000016830-in W-0546010000016831-in W-0546010000016832-in W-0546010000016833-in W-0546010000016834-in W-0546010000016835-in W-0546010000016836-in W-0546010000016837-in W-0546010000016838-in W-0546010000016839-in W-0546010000016840-in W-0546010000016841-in W-0546010000016842-in W-0546010000029079-in W-0546010000029080-in W-0546010000055682-in W-0546010000055684-in W-0546010000059341-in W-0546010000059342-in W-0546010000061114-in W-0546010000063892-in W-0546010000063893-in W-0546010000063894-in W-0546010000063896-in W-0546010000063950-in W-0546010000065089-in W-0546010000065096-in W-0546010000065097-in W-0546010000065098-in W-0546010000065099-in W-0546010000067712-in W-0546010000067713-in W-0546010000068653-in W-0546010000072805-in W-0546010000072806-in W-0546010000072807-in W-0546010000072808-in W-0546010000072809-in W-0546010000073933-in W-0546010000073934-in W-0546010000073935-in W-0546010000074052-in W-0546010000077804-in W-0546010000077933-in W-0546010000081663-in W-0546010000084099-in W-0546010000084100-in W-0546010000084304-in W-0546010000084305-in W-0546010000085325-in W-0546010000085944-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000006122" name="Koddesteeg 1A" originalIdInSource="BAG:0546010000006122" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.162211" lon="4.490999"/>
          <port xsi:type="esdl:InPort" id="W-0546010000006122-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000006122-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000006728" name="Clarensteeg 5" originalIdInSource="BAG:0546010000006728" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161161" lon="4.491088"/>
          <port xsi:type="esdl:InPort" id="W-0546010000006728-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000006728-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012967" name="Lange Mare 46" originalIdInSource="BAG:0546010000012967" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16211" lon="4.490377"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012967-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012967-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012968" name="Lange Mare 50" originalIdInSource="BAG:0546010000012968" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161908" lon="4.490394"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012968-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012968-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012969" name="Lange Mare 52" originalIdInSource="BAG:0546010000012969" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161858" lon="4.4904"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012969-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012969-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012970" name="Lange Mare 54" originalIdInSource="BAG:0546010000012970" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161814" lon="4.490405"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012970-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012970-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012971" name="Lange Mare 56" originalIdInSource="BAG:0546010000012971" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161774" lon="4.490411"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012971-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012971-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012972" name="Lange Mare 58" originalIdInSource="BAG:0546010000012972" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161744" lon="4.490417"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012972-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012972-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012974" name="Lange Mare 62" originalIdInSource="BAG:0546010000012974" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161658" lon="4.490435"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012974-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012974-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012975" name="Lange Mare 64" originalIdInSource="BAG:0546010000012975" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161621" lon="4.49045"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012975-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012975-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012977" name="Lange Mare 68" originalIdInSource="BAG:0546010000012977" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161542" lon="4.490481"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012977-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012977-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012978" name="Lange Mare 68A" originalIdInSource="BAG:0546010000012978" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161545" lon="4.490501"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012978-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012978-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012979" name="Lange Mare 68B" originalIdInSource="BAG:0546010000012979" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161548" lon="4.490524"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012979-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012979-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012980" name="Lange Mare 70A" originalIdInSource="BAG:0546010000012980" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161506" lon="4.490495"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012980-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012980-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012981" name="Lange Mare 70B" originalIdInSource="BAG:0546010000012981" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161509" lon="4.490519"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012981-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012981-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012989" name="Lange Mare 88" originalIdInSource="BAG:0546010000012989" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161088" lon="4.490787"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012989-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012989-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012991" name="Lange Mare 92" originalIdInSource="BAG:0546010000012991" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160994" lon="4.490876"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012991-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012991-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012994" name="Lange Mare 98A" originalIdInSource="BAG:0546010000012994" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160873" lon="4.491053"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012994-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012994-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016641" name="Olieslagerspoort 10" originalIdInSource="BAG:0546010000016641" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161007" lon="4.491876"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016641-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016641-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016642" name="Olieslagerspoort 12" originalIdInSource="BAG:0546010000016642" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160964" lon="4.491885"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016642-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016642-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016643" name="Olieslagerspoort 14" originalIdInSource="BAG:0546010000016643" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160912" lon="4.491896"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016643-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016643-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016644" name="Olieslagerspoort 16" originalIdInSource="BAG:0546010000016644" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160872" lon="4.491904"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016644-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016644-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016646" name="Olieslagerspoort 2" originalIdInSource="BAG:0546010000016646" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161138" lon="4.491851"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016646-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016646-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016647" name="Olieslagerspoort 20" originalIdInSource="BAG:0546010000016647" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160729" lon="4.491922"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016647-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016647-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016649" name="Olieslagerspoort 22" originalIdInSource="BAG:0546010000016649" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160727" lon="4.491983"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016649-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016649-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016653" name="Olieslagerspoort 4" originalIdInSource="BAG:0546010000016653" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16114" lon="4.491882"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016653-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016653-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016660" name="Olieslagerspoort 6" originalIdInSource="BAG:0546010000016660" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16114" lon="4.49191"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016660-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016660-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016661" name="Olieslagerspoort 8" originalIdInSource="BAG:0546010000016661" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16104" lon="4.491871"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016661-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016661-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016689" name="Janvossensteeg 33" originalIdInSource="BAG:0546010000016689" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161311" lon="4.492399"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016689-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016689-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016750" name="Mirakelsteeg 1" originalIdInSource="BAG:0546010000016750" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16202" lon="4.491455"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016750-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016750-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016751" name="Mirakelsteeg 10" originalIdInSource="BAG:0546010000016751" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161904" lon="4.4917"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016751-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016751-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016752" name="Mirakelsteeg 11" originalIdInSource="BAG:0546010000016752" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161776" lon="4.49158"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016752-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016752-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016753" name="Mirakelsteeg 12" originalIdInSource="BAG:0546010000016753" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161851" lon="4.491706"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016753-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016753-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016754" name="Mirakelsteeg 12A" originalIdInSource="BAG:0546010000016754" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161906" lon="4.491885"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016754-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016754-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016755" name="Mirakelsteeg 12B" originalIdInSource="BAG:0546010000016755" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161905" lon="4.491954"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016755-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016755-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016756" name="Mirakelsteeg 13" originalIdInSource="BAG:0546010000016756" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16172" lon="4.491585"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016756-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016756-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016757" name="Mirakelsteeg 14" originalIdInSource="BAG:0546010000016757" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161778" lon="4.491714"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016757-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016757-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016758" name="Mirakelsteeg 15" originalIdInSource="BAG:0546010000016758" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161679" lon="4.491589"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016758-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016758-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016759" name="Mirakelsteeg 16" originalIdInSource="BAG:0546010000016759" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161737" lon="4.491718"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016759-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016759-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016760" name="Mirakelsteeg 17" originalIdInSource="BAG:0546010000016760" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161646" lon="4.491594"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016760-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016760-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016761" name="Mirakelsteeg 18" originalIdInSource="BAG:0546010000016761" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161702" lon="4.491722"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016761-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016761-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016762" name="Mirakelsteeg 19" originalIdInSource="BAG:0546010000016762" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161603" lon="4.491594"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016762-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016762-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016764" name="Mirakelsteeg 20" originalIdInSource="BAG:0546010000016764" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161654" lon="4.491726"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016764-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016764-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016765" name="Mirakelsteeg 21" originalIdInSource="BAG:0546010000016765" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161559" lon="4.491598"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016765-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016765-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016766" name="Mirakelsteeg 22" originalIdInSource="BAG:0546010000016766" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161595" lon="4.491798"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016766-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016766-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016767" name="Mirakelsteeg 23" originalIdInSource="BAG:0546010000016767" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161515" lon="4.491603"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016767-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016767-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016768" name="Mirakelsteeg 25" originalIdInSource="BAG:0546010000016768" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161459" lon="4.49161"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016768-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016768-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016769" name="Mirakelsteeg 27" originalIdInSource="BAG:0546010000016769" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16142" lon="4.491614"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016769-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016769-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016770" name="Mirakelsteeg 29" originalIdInSource="BAG:0546010000016770" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161351" lon="4.491619"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016770-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016770-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016771" name="Mirakelsteeg 3" originalIdInSource="BAG:0546010000016771" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.162018" lon="4.491354"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016771-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016771-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016772" name="Mirakelsteeg 5" originalIdInSource="BAG:0546010000016772" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161918" lon="4.491479"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016772-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016772-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016773" name="Mirakelsteeg 54" originalIdInSource="BAG:0546010000016773" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161569" lon="4.491732"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016773-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016773-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016774" name="Mirakelsteeg 56" originalIdInSource="BAG:0546010000016774" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161524" lon="4.491738"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016774-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016774-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016775" name="Mirakelsteeg 58" originalIdInSource="BAG:0546010000016775" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16149" lon="4.491741"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016775-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016775-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016776" name="Mirakelsteeg 6" originalIdInSource="BAG:0546010000016776" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161977" lon="4.491568"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016776-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016776-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016777" name="Mirakelsteeg 60" originalIdInSource="BAG:0546010000016777" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161437" lon="4.491746"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016777-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016777-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016778" name="Mirakelsteeg 7" originalIdInSource="BAG:0546010000016778" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161877" lon="4.491482"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016778-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016778-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016779" name="Mirakelsteeg 8" originalIdInSource="BAG:0546010000016779" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161949" lon="4.491693"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016779-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016779-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016780" name="Mirakelsteeg 9" originalIdInSource="BAG:0546010000016780" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161829" lon="4.491487"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016780-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016780-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016781" name="Koddesteeg 10" originalIdInSource="BAG:0546010000016781" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161893" lon="4.491091"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016781-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016781-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016782" name="Koddesteeg 12" originalIdInSource="BAG:0546010000016782" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16186" lon="4.491093"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016782-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016782-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016783" name="Koddesteeg 14" originalIdInSource="BAG:0546010000016783" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161815" lon="4.491096"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016783-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016783-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016784" name="Koddesteeg 16" originalIdInSource="BAG:0546010000016784" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161787" lon="4.491098"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016784-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016784-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016785" name="Koddesteeg 18" originalIdInSource="BAG:0546010000016785" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161748" lon="4.4911"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016785-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016785-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016786" name="Koddesteeg 20" originalIdInSource="BAG:0546010000016786" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161712" lon="4.491104"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016786-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016786-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016788" name="Koddesteeg 24" originalIdInSource="BAG:0546010000016788" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161629" lon="4.491109"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016788-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016788-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016789" name="Koddesteeg 28" originalIdInSource="BAG:0546010000016789" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161562" lon="4.491112"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016789-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016789-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016790" name="Koddesteeg 2A" originalIdInSource="BAG:0546010000016790" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.162238" lon="4.491104"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016790-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016790-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016791" name="Koddesteeg 30" originalIdInSource="BAG:0546010000016791" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161515" lon="4.491115"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016791-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016791-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016792" name="Koddesteeg 32" originalIdInSource="BAG:0546010000016792" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161471" lon="4.491118"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016792-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016792-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016793" name="Koddesteeg 36" originalIdInSource="BAG:0546010000016793" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161398" lon="4.491124"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016793-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016793-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016794" name="Koddesteeg 4" originalIdInSource="BAG:0546010000016794" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.162018" lon="4.491084"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016794-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016794-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016795" name="Koddesteeg 40" originalIdInSource="BAG:0546010000016795" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161332" lon="4.491126"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016795-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016795-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016796" name="Koddesteeg 5" originalIdInSource="BAG:0546010000016796" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161886" lon="4.491009"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016796-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016796-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016797" name="Koddesteeg 5B" originalIdInSource="BAG:0546010000016797" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161594" lon="4.490885"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016797-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016797-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016798" name="Koddesteeg 6" originalIdInSource="BAG:0546010000016798" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161974" lon="4.491087"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016798-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016798-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016799" name="Koddesteeg 7" originalIdInSource="BAG:0546010000016799" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161539" lon="4.491034"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016799-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016799-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016800" name="Koddesteeg 8" originalIdInSource="BAG:0546010000016800" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16193" lon="4.491089"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016800-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016800-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016801" name="Clarensteeg 1" originalIdInSource="BAG:0546010000016801" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161153" lon="4.490974"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016801-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016801-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016802" name="Clarensteeg 17" originalIdInSource="BAG:0546010000016802" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161186" lon="4.491499"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016802-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016802-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016803" name="Clarensteeg 19" originalIdInSource="BAG:0546010000016803" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16119" lon="4.491564"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016803-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016803-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016804" name="Clarensteeg 2" originalIdInSource="BAG:0546010000016804" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161216" lon="4.490914"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016804-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016804-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016805" name="Clarensteeg 21" originalIdInSource="BAG:0546010000016805" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161194" lon="4.491632"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016805-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016805-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016806" name="Clarensteeg 21A" originalIdInSource="BAG:0546010000016806" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161178" lon="4.491642"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016806-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016806-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016807" name="Clarensteeg 23" originalIdInSource="BAG:0546010000016807" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161198" lon="4.491693"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016807-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016807-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016808" name="Clarensteeg 2A" originalIdInSource="BAG:0546010000016808" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161229" lon="4.490911"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016808-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016808-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016809" name="Clarensteeg 2B" originalIdInSource="BAG:0546010000016809" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161242" lon="4.490907"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016809-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016809-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016810" name="Clarensteeg 2C" originalIdInSource="BAG:0546010000016810" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161256" lon="4.490904"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016810-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016810-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016811" name="Clarensteeg 2D" originalIdInSource="BAG:0546010000016811" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161268" lon="4.4909"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016811-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016811-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016812" name="Clarensteeg 2E" originalIdInSource="BAG:0546010000016812" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161281" lon="4.490899"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016812-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016812-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016813" name="Clarensteeg 2F" originalIdInSource="BAG:0546010000016813" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161293" lon="4.490897"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016813-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016813-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016814" name="Clarensteeg 2G" originalIdInSource="BAG:0546010000016814" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161307" lon="4.490892"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016814-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016814-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016815" name="Clarensteeg 2H" originalIdInSource="BAG:0546010000016815" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161318" lon="4.49089"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016815-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016815-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016816" name="Clarensteeg 37" originalIdInSource="BAG:0546010000016816" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161215" lon="4.491987"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016816-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016816-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016817" name="Clarensteeg 39" originalIdInSource="BAG:0546010000016817" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161218" lon="4.492053"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016817-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016817-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016818" name="Clarensteeg 4" originalIdInSource="BAG:0546010000016818" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161223" lon="4.490975"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016818-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016818-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016819" name="Clarensteeg 41" originalIdInSource="BAG:0546010000016819" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161219" lon="4.492123"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016819-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016819-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016820" name="Clarensteeg 43" originalIdInSource="BAG:0546010000016820" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161221" lon="4.492185"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016820-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016820-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016823" name="Clarensteeg 10" originalIdInSource="BAG:0546010000016823" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161238" lon="4.491201"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016823-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016823-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016824" name="Clarensteeg 12" originalIdInSource="BAG:0546010000016824" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161252" lon="4.491196"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016824-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016824-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016825" name="Clarensteeg 12A" originalIdInSource="BAG:0546010000016825" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161269" lon="4.49119"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016825-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016825-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016826" name="Clarensteeg 14" originalIdInSource="BAG:0546010000016826" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161244" lon="4.49129"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016826-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016826-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016827" name="Clarensteeg 16" originalIdInSource="BAG:0546010000016827" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16125" lon="4.49137"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016827-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016827-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016828" name="Clarensteeg 18" originalIdInSource="BAG:0546010000016828" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161254" lon="4.491436"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016828-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016828-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016829" name="Clarensteeg 20" originalIdInSource="BAG:0546010000016829" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161259" lon="4.491513"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016829-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016829-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016830" name="Clarensteeg 22" originalIdInSource="BAG:0546010000016830" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161277" lon="4.491509"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016830-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016830-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016831" name="Clarensteeg 22A" originalIdInSource="BAG:0546010000016831" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161262" lon="4.491585"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016831-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016831-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016832" name="Clarensteeg 24" originalIdInSource="BAG:0546010000016832" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161277" lon="4.491777"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016832-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016832-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016833" name="Clarensteeg 26" originalIdInSource="BAG:0546010000016833" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16128" lon="4.491828"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016833-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016833-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016834" name="Clarensteeg 30" originalIdInSource="BAG:0546010000016834" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161285" lon="4.491925"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016834-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016834-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016835" name="Clarensteeg 32" originalIdInSource="BAG:0546010000016835" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161287" lon="4.491987"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016835-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016835-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016836" name="Clarensteeg 34" originalIdInSource="BAG:0546010000016836" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161289" lon="4.492049"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016836-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016836-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016837" name="Clarensteeg 34A" originalIdInSource="BAG:0546010000016837" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161306" lon="4.49204"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016837-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016837-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016838" name="Clarensteeg 36" originalIdInSource="BAG:0546010000016838" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161291" lon="4.492116"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016838-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016838-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016839" name="Clarensteeg 38" originalIdInSource="BAG:0546010000016839" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161293" lon="4.492172"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016839-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016839-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016840" name="Clarensteeg 40" originalIdInSource="BAG:0546010000016840" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161294" lon="4.492212"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016840-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016840-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016841" name="Clarensteeg 42" originalIdInSource="BAG:0546010000016841" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161296" lon="4.492272"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016841-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016841-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016842" name="Clarensteeg 44" originalIdInSource="BAG:0546010000016842" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161298" lon="4.492335"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016842-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016842-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029079" name="Koddesteeg 2B" originalIdInSource="BAG:0546010000029079" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.162127" lon="4.491079"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029079-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029079-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000029080" name="Koddesteeg 2C" originalIdInSource="BAG:0546010000029080" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.162077" lon="4.491082"/>
          <port xsi:type="esdl:InPort" id="W-0546010000029080-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000029080-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055682" name="Lange Mare 104A" originalIdInSource="BAG:0546010000055682" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160743" lon="4.491197"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055682-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055682-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055684" name="Lange Mare 96A" originalIdInSource="BAG:0546010000055684" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160911" lon="4.491008"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055684-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055684-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059341" name="Clarensteeg 26A" originalIdInSource="BAG:0546010000059341" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161294" lon="4.491834"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059341-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059341-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059342" name="Clarensteeg 26B" originalIdInSource="BAG:0546010000059342" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161308" lon="4.491834"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059342-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059342-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000061114" name="Koddesteeg 2" originalIdInSource="BAG:0546010000061114" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16224" lon="4.491074"/>
          <port xsi:type="esdl:InPort" id="W-0546010000061114-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000061114-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063892" name="Lange Mare 66C" originalIdInSource="BAG:0546010000063892" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161599" lon="4.49054"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063892-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063892-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063893" name="Lange Mare 66D" originalIdInSource="BAG:0546010000063893" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161604" lon="4.490559"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063893-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063893-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063894" name="Lange Mare 66B" originalIdInSource="BAG:0546010000063894" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161598" lon="4.49052"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063894-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063894-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063896" name="Lange Mare 66A" originalIdInSource="BAG:0546010000063896" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161594" lon="4.490502"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063896-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063896-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063950" name="Olieslagerspoort 1A" originalIdInSource="BAG:0546010000063950" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160936" lon="4.491405"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063950-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063950-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065089" name="Lange Mare 94A" originalIdInSource="BAG:0546010000065089" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160954" lon="4.490981"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065089-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065089-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065096" name="Lange Mare 72A" originalIdInSource="BAG:0546010000065096" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161452" lon="4.490551"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065096-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065096-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065097" name="Lange Mare 72B" originalIdInSource="BAG:0546010000065097" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161454" lon="4.490577"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065097-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065097-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065098" name="Lange Mare 72C" originalIdInSource="BAG:0546010000065098" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161456" lon="4.490598"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065098-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065098-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000065099" name="Lange Mare 72D" originalIdInSource="BAG:0546010000065099" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161458" lon="4.490621"/>
          <port xsi:type="esdl:InPort" id="W-0546010000065099-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000065099-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067712" name="Lange Mare 66E" originalIdInSource="BAG:0546010000067712" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161588" lon="4.490468"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067712-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067712-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000067713" name="Lange Mare 66F" originalIdInSource="BAG:0546010000067713" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161587" lon="4.490452"/>
          <port xsi:type="esdl:InPort" id="W-0546010000067713-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000067713-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000068653" name="Clarensteeg 15A" originalIdInSource="BAG:0546010000068653" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161151" lon="4.491438"/>
          <port xsi:type="esdl:InPort" id="W-0546010000068653-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000068653-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000072805" name="Olieslagerspoort 18" originalIdInSource="BAG:0546010000072805" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160836" lon="4.491911"/>
          <port xsi:type="esdl:InPort" id="W-0546010000072805-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000072805-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000072806" name="Olieslagerspoort 18A" originalIdInSource="BAG:0546010000072806" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160817" lon="4.491914"/>
          <port xsi:type="esdl:InPort" id="W-0546010000072806-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000072806-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000072807" name="Olieslagerspoort 18B" originalIdInSource="BAG:0546010000072807" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160797" lon="4.491918"/>
          <port xsi:type="esdl:InPort" id="W-0546010000072807-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000072807-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000072808" name="Olieslagerspoort 18C" originalIdInSource="BAG:0546010000072808" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160765" lon="4.491925"/>
          <port xsi:type="esdl:InPort" id="W-0546010000072808-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000072808-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000072809" name="Olieslagerspoort 18D" originalIdInSource="BAG:0546010000072809" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160818" lon="4.491962"/>
          <port xsi:type="esdl:InPort" id="W-0546010000072809-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000072809-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073933" name="Koddesteeg 9B" originalIdInSource="BAG:0546010000073933" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161481" lon="4.49099"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073933-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073933-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073934" name="Koddesteeg 9C" originalIdInSource="BAG:0546010000073934" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161476" lon="4.490949"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073934-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073934-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000073935" name="Koddesteeg 9D" originalIdInSource="BAG:0546010000073935" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161473" lon="4.490906"/>
          <port xsi:type="esdl:InPort" id="W-0546010000073935-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000073935-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074052" name="Clarensteeg 3" originalIdInSource="BAG:0546010000074052" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16113" lon="4.490981"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074052-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074052-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077804" name="Olieslagerspoort 1B" originalIdInSource="BAG:0546010000077804" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160955" lon="4.491739"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077804-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077804-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000077933" name="Clarensteeg 7A" originalIdInSource="BAG:0546010000077933" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.16114" lon="4.491323"/>
          <port xsi:type="esdl:InPort" id="W-0546010000077933-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000077933-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081663" name="Clarensteeg 2K" originalIdInSource="BAG:0546010000081663" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161217" lon="4.490826"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081663-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081663-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084099" name="Lange Mare 74" originalIdInSource="BAG:0546010000084099" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161405" lon="4.490552"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084099-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084099-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084100" name="Lange Mare 74A" originalIdInSource="BAG:0546010000084100" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161409" lon="4.4906"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084100-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084100-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084304" name="Olieslagerspoort 1" originalIdInSource="BAG:0546010000084304" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160875" lon="4.491774"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084304-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084304-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084305" name="Olieslagerspoort 3" originalIdInSource="BAG:0546010000084305" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.160812" lon="4.491785"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084305-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084305-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000085325" name="Clarensteeg 6" originalIdInSource="BAG:0546010000085325" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161247" lon="4.491029"/>
          <port xsi:type="esdl:InPort" id="W-0546010000085325-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000085325-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000085944" name="Koddesteeg 22" originalIdInSource="BAG:0546010000085944" power="474.36">
          <geometry xsi:type="esdl:Point" lat="52.161664" lon="4.491105"/>
          <port xsi:type="esdl:InPort" id="W-0546010000085944-in" name="InPort" carrier="elektriciteit" connectedTo="S07-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000085944-p" multiplier="474.36" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-MS" name="S08 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16089502" lon="4.490648697"/>
          <port xsi:type="esdl:InPort" id="S08-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K08-uit"/>
          <port xsi:type="esdl:OutPort" id="S08-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-in K09-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S08" name="Marewijk S08" description="Liander: capaciteit 630, gemeten piek 222 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2007183-EL-T01" capacity="630000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16089502" lon="4.490648697"/>
          <port xsi:type="esdl:InPort" id="S08-in" name="InPort" carrier="elektriciteit" connectedTo="S08-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S08-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S08-LS" name="S08 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16089502" lon="4.490648697"/>
          <port xsi:type="esdl:InPort" id="S08-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S08-uit"/>
          <port xsi:type="esdl:OutPort" id="S08-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S08-VRAAG" name="Bestaande vraag S08 (0 woningen)" power="222000.0">
          <geometry xsi:type="esdl:Point" lat="52.160775019999996" lon="4.490648697"/>
          <port xsi:type="esdl:InPort" id="S08-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S08-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S08-VRAAG-p" multiplier="222000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S09-MS" name="S09 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16091031" lon="4.490275306"/>
          <port xsi:type="esdl:InPort" id="S09-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K09-uit"/>
          <port xsi:type="esdl:OutPort" id="S09-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-in K10-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S09" name="Marewijk S09" description="Liander: capaciteit 250, gemeten piek 151 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002878-EL-T02" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16091031" lon="4.490275306"/>
          <port xsi:type="esdl:InPort" id="S09-in" name="InPort" carrier="elektriciteit" connectedTo="S09-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S09-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S09-LS" name="S09 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16091031" lon="4.490275306"/>
          <port xsi:type="esdl:InPort" id="S09-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S09-uit"/>
          <port xsi:type="esdl:OutPort" id="S09-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S09-VRAAG" name="Bestaande vraag S09 (0 woningen)" power="151000.0">
          <geometry xsi:type="esdl:Point" lat="52.160790309999996" lon="4.490275306"/>
          <port xsi:type="esdl:InPort" id="S09-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S09-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S09-VRAAG-p" multiplier="151000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S10-MS" name="S10 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16091024" lon="4.490266538"/>
          <port xsi:type="esdl:InPort" id="S10-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K10-uit"/>
          <port xsi:type="esdl:OutPort" id="S10-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-in K11-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S10" name="Marewijk S10" description="Liander: capaciteit 250, gemeten piek 165 kW; 0 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002878-EL-T01" capacity="250000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16091024" lon="4.490266538"/>
          <port xsi:type="esdl:InPort" id="S10-in" name="InPort" carrier="elektriciteit" connectedTo="S10-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S10-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S10-LS" name="S10 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16091024" lon="4.490266538"/>
          <port xsi:type="esdl:InPort" id="S10-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S10-uit"/>
          <port xsi:type="esdl:OutPort" id="S10-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-VRAAG-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="S10-VRAAG" name="Bestaande vraag S10 (0 woningen)" power="165000.0">
          <geometry xsi:type="esdl:Point" lat="52.16079024" lon="4.490266538"/>
          <port xsi:type="esdl:InPort" id="S10-VRAAG-in" name="InPort" carrier="elektriciteit" connectedTo="S10-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="S10-VRAAG-p" multiplier="165000.0" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-MS" name="S11 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16065046" lon="4.492178292"/>
          <port xsi:type="esdl:InPort" id="S11-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K11-uit"/>
          <port xsi:type="esdl:OutPort" id="S11-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-in K12-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S11" name="Marewijk S11" description="Liander: capaciteit 400, gemeten piek 115 kW; 18 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002873-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16065046" lon="4.492178292"/>
          <port xsi:type="esdl:InPort" id="S11-in" name="InPort" carrier="elektriciteit" connectedTo="S11-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S11-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S11-LS" name="S11 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16065046" lon="4.492178292"/>
          <port xsi:type="esdl:InPort" id="S11-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S11-uit"/>
          <port xsi:type="esdl:OutPort" id="S11-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000000261-in W-0546010000016586-in W-0546010000016587-in W-0546010000016589-in W-0546010000016648-in W-0546010000016651-in W-0546010000055483-in W-0546010000055484-in W-0546010000058434-in W-0546010000060403-in W-0546010000060404-in W-0546010000060405-in W-0546010000066306-in W-0546010000076179-in W-0546010000076180-in W-0546010000080821-in W-0546010000081853-in W-0546010000084306-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000000261" name="Van der Werfstraat 3E" originalIdInSource="BAG:0546010000000261" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160536" lon="4.491887"/>
          <port xsi:type="esdl:InPort" id="W-0546010000000261-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000000261-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016586" name="Van der Werfstraat 1A" originalIdInSource="BAG:0546010000016586" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160554" lon="4.491507"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016586-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016586-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016587" name="Van der Werfstraat 3A" originalIdInSource="BAG:0546010000016587" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160554" lon="4.491606"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016587-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016587-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016589" name="Van der Werfstraat 3D" originalIdInSource="BAG:0546010000016589" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160547" lon="4.491975"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016589-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016589-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016648" name="Olieslagerspoort 21" originalIdInSource="BAG:0546010000016648" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160687" lon="4.491744"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016648-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016648-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016651" name="Olieslagerspoort 24" originalIdInSource="BAG:0546010000016651" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160729" lon="4.492071"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016651-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016651-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055483" name="Van der Werfstraat 3G" originalIdInSource="BAG:0546010000055483" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160516" lon="4.49186"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055483-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055483-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055484" name="Van der Werfstraat 3F" originalIdInSource="BAG:0546010000055484" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160536" lon="4.49181"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055484-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055484-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000058434" name="Lange Mare 106A" originalIdInSource="BAG:0546010000058434" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160697" lon="4.49123"/>
          <port xsi:type="esdl:InPort" id="W-0546010000058434-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000058434-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060403" name="Van der Werfstraat 1B" originalIdInSource="BAG:0546010000060403" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160541" lon="4.491441"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060403-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060403-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060404" name="Van der Werfstraat 1C" originalIdInSource="BAG:0546010000060404" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160527" lon="4.491444"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060404-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060404-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060405" name="Van der Werfstraat 1D" originalIdInSource="BAG:0546010000060405" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160513" lon="4.491446"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060405-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060405-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000066306" name="Lange Mare 108A" originalIdInSource="BAG:0546010000066306" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160661" lon="4.491295"/>
          <port xsi:type="esdl:InPort" id="W-0546010000066306-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000066306-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076179" name="Van der Werfstraat 10" originalIdInSource="BAG:0546010000076179" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160662" lon="4.492061"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076179-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076179-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000076180" name="Van der Werfstraat 10A" originalIdInSource="BAG:0546010000076180" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160683" lon="4.492057"/>
          <port xsi:type="esdl:InPort" id="W-0546010000076180-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000076180-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080821" name="Van der Werfstraat 1F-1" originalIdInSource="BAG:0546010000080821" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160479" lon="4.491581"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080821-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080821-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081853" name="Van der Werfstraat 1E" originalIdInSource="BAG:0546010000081853" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.160471" lon="4.491441"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081853-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081853-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084306" name="Olieslagerspoort 5" originalIdInSource="BAG:0546010000084306" power="6388.89">
          <geometry xsi:type="esdl:Point" lat="52.16076" lon="4.491793"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084306-in" name="InPort" carrier="elektriciteit" connectedTo="S11-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084306-p" multiplier="6388.89" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-MS" name="S12 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.15986619" lon="4.492208402"/>
          <port xsi:type="esdl:InPort" id="S12-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K12-uit"/>
          <port xsi:type="esdl:OutPort" id="S12-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-in K13-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S12" name="Marewijk S12" description="Liander: capaciteit 400, gemeten piek 204 kW; 41 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002875-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.15986619" lon="4.492208402"/>
          <port xsi:type="esdl:InPort" id="S12-in" name="InPort" carrier="elektriciteit" connectedTo="S12-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S12-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S12-LS" name="S12 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15986619" lon="4.492208402"/>
          <port xsi:type="esdl:InPort" id="S12-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S12-uit"/>
          <port xsi:type="esdl:OutPort" id="S12-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000000225-in W-0546010000006135-in W-0546010000006823-in W-0546010000012639-in W-0546010000012640-in W-0546010000013034-in W-0546010000013125-in W-0546010000013127-in W-0546010000013128-in W-0546010000013130-in W-0546010000013131-in W-0546010000013132-in W-0546010000013133-in W-0546010000013134-in W-0546010000013135-in W-0546010000013136-in W-0546010000013137-in W-0546010000013138-in W-0546010000013139-in W-0546010000013234-in W-0546010000013236-in W-0546010000057608-in W-0546010000057609-in W-0546010000057611-in W-0546010000057612-in W-0546010000058933-in W-0546010000060707-in W-0546010000072257-in W-0546010000072258-in W-0546010000072259-in W-0546010000072260-in W-0546010000072261-in W-0546010000072263-in W-0546010000072264-in W-0546010000074547-in W-0546010000074548-in W-0546010000078043-in W-0546010000078044-in W-0546010000078045-in W-0546010000078046-in W-0546010000078047-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000000225" name="Oude Rijn 24C" originalIdInSource="BAG:0546010000000225" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159737" lon="4.492453"/>
          <port xsi:type="esdl:InPort" id="W-0546010000000225-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000000225-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000006135" name="Kuiperssteeg 7" originalIdInSource="BAG:0546010000006135" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159804" lon="4.492129"/>
          <port xsi:type="esdl:InPort" id="W-0546010000006135-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000006135-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000006823" name="Kuiperssteeg 7A" originalIdInSource="BAG:0546010000006823" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159762" lon="4.492131"/>
          <port xsi:type="esdl:InPort" id="W-0546010000006823-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000006823-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012639" name="Stille Mare 8" originalIdInSource="BAG:0546010000012639" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.1598" lon="4.491323"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012639-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012639-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012640" name="Stille Mare 8A" originalIdInSource="BAG:0546010000012640" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159802" lon="4.491366"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012640-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012640-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013034" name="Donkersteeg 19" originalIdInSource="BAG:0546010000013034" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159733" lon="4.491219"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013034-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013034-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013125" name="Oude Rijn 10" originalIdInSource="BAG:0546010000013125" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159666" lon="4.491916"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013125-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013125-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013127" name="Oude Rijn 12A" originalIdInSource="BAG:0546010000013127" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159673" lon="4.49201"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013127-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013127-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013128" name="Oude Rijn 14" originalIdInSource="BAG:0546010000013128" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159679" lon="4.492061"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013128-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013128-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013130" name="Oude Rijn 2A" originalIdInSource="BAG:0546010000013130" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159687" lon="4.491553"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013130-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013130-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013131" name="Oude Rijn 8" originalIdInSource="BAG:0546010000013131" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159664" lon="4.491847"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013131-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013131-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013132" name="Oude Rijn 20" originalIdInSource="BAG:0546010000013132" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159698" lon="4.492277"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013132-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013132-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013133" name="Oude Rijn 22" originalIdInSource="BAG:0546010000013133" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159707" lon="4.492347"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013133-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013133-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013134" name="Oude Rijn 24" originalIdInSource="BAG:0546010000013134" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159712" lon="4.492439"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013134-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013134-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013135" name="Oude Rijn 24A" originalIdInSource="BAG:0546010000013135" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159724" lon="4.492434"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013135-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013135-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013136" name="Oude Rijn 26" originalIdInSource="BAG:0546010000013136" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159718" lon="4.492528"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013136-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013136-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013137" name="Oude Rijn 28" originalIdInSource="BAG:0546010000013137" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159726" lon="4.492613"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013137-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013137-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013138" name="Oude Rijn 30" originalIdInSource="BAG:0546010000013138" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159735" lon="4.49268"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013138-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013138-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013139" name="Oude Rijn 32" originalIdInSource="BAG:0546010000013139" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159743" lon="4.492744"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013139-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013139-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013234" name="Kuiperssteeg 5" originalIdInSource="BAG:0546010000013234" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159842" lon="4.49212"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013234-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013234-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000013236" name="Kuiperssteeg 9" originalIdInSource="BAG:0546010000013236" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159729" lon="4.492139"/>
          <port xsi:type="esdl:InPort" id="W-0546010000013236-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000013236-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057608" name="Oude Rijn 4A" originalIdInSource="BAG:0546010000057608" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159692" lon="4.491696"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057608-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057608-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057609" name="Oude Rijn 4B" originalIdInSource="BAG:0546010000057609" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159705" lon="4.491699"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057609-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057609-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057611" name="Oude Rijn 6A" originalIdInSource="BAG:0546010000057611" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159684" lon="4.491778"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057611-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057611-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057612" name="Oude Rijn 6B" originalIdInSource="BAG:0546010000057612" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.15967" lon="4.491779"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057612-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057612-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000058933" name="Oude Rijn 22A" originalIdInSource="BAG:0546010000058933" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159879" lon="4.492394"/>
          <port xsi:type="esdl:InPort" id="W-0546010000058933-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000058933-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000060707" name="Oude Rijn 24B" originalIdInSource="BAG:0546010000060707" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159733" lon="4.492411"/>
          <port xsi:type="esdl:InPort" id="W-0546010000060707-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000060707-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000072257" name="Kuiperssteeg 8" originalIdInSource="BAG:0546010000072257" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159871" lon="4.492247"/>
          <port xsi:type="esdl:InPort" id="W-0546010000072257-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000072257-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000072258" name="Kuiperssteeg 8A" originalIdInSource="BAG:0546010000072258" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159873" lon="4.492273"/>
          <port xsi:type="esdl:InPort" id="W-0546010000072258-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000072258-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000072259" name="Kuiperssteeg 8B" originalIdInSource="BAG:0546010000072259" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159876" lon="4.492298"/>
          <port xsi:type="esdl:InPort" id="W-0546010000072259-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000072259-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000072260" name="Kuiperssteeg 8C" originalIdInSource="BAG:0546010000072260" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159878" lon="4.492326"/>
          <port xsi:type="esdl:InPort" id="W-0546010000072260-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000072260-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000072261" name="Kuiperssteeg 8D" originalIdInSource="BAG:0546010000072261" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159878" lon="4.492352"/>
          <port xsi:type="esdl:InPort" id="W-0546010000072261-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000072261-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000072263" name="Kuiperssteeg 8e" originalIdInSource="BAG:0546010000072263" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159763" lon="4.492238"/>
          <port xsi:type="esdl:InPort" id="W-0546010000072263-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000072263-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000072264" name="Kuiperssteeg 8F" originalIdInSource="BAG:0546010000072264" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159734" lon="4.49224"/>
          <port xsi:type="esdl:InPort" id="W-0546010000072264-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000072264-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074547" name="Stille Mare 8B" originalIdInSource="BAG:0546010000074547" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159752" lon="4.491302"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074547-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074547-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074548" name="Stille Mare 8C" originalIdInSource="BAG:0546010000074548" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159745" lon="4.491355"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074548-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074548-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078043" name="Oude Rijn 2B" originalIdInSource="BAG:0546010000078043" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159683" lon="4.491657"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078043-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078043-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078044" name="Oude Rijn 2C" originalIdInSource="BAG:0546010000078044" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159697" lon="4.491659"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078044-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078044-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078045" name="Oude Rijn 2D" originalIdInSource="BAG:0546010000078045" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159712" lon="4.49166"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078045-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078045-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078046" name="Oude Rijn 2E" originalIdInSource="BAG:0546010000078046" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159729" lon="4.49166"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078046-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078046-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000078047" name="Oude Rijn 2F" originalIdInSource="BAG:0546010000078047" power="4975.61">
          <geometry xsi:type="esdl:Point" lat="52.159745" lon="4.491659"/>
          <port xsi:type="esdl:InPort" id="W-0546010000078047-in" name="InPort" carrier="elektriciteit" connectedTo="S12-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000078047-p" multiplier="4975.61" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S13-MS" name="S13 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.15998727" lon="4.492197"/>
          <port xsi:type="esdl:InPort" id="S13-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K13-uit"/>
          <port xsi:type="esdl:OutPort" id="S13-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-in K14-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S13" name="Marewijk S13" description="Liander: capaciteit 400, gemeten piek 206 kW; 15 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002874-EL-T01" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.15998727" lon="4.492197"/>
          <port xsi:type="esdl:InPort" id="S13-in" name="InPort" carrier="elektriciteit" connectedTo="S13-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S13-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S13-LS" name="S13 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.15998727" lon="4.492197"/>
          <port xsi:type="esdl:InPort" id="S13-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S13-uit"/>
          <port xsi:type="esdl:OutPort" id="S13-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000005816-in W-0546010000012692-in W-0546010000012693-in W-0546010000016588-in W-0546010000074783-in W-0546010000074784-in W-0546010000074785-in W-0546010000080822-in W-0546010000080823-in W-0546010000080824-in W-0546010000080825-in W-0546010000080826-in W-0546010000080827-in W-0546010000080828-in W-0546010000080829-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005816" name="Van der Werfstraat 3C" originalIdInSource="BAG:0546010000005816" power="13733.33">
          <geometry xsi:type="esdl:Point" lat="52.160332" lon="4.491721"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005816-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005816-p" multiplier="13733.33" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012692" name="Haarlemmerstraat 155" originalIdInSource="BAG:0546010000012692" power="13733.33">
          <geometry xsi:type="esdl:Point" lat="52.16016" lon="4.492842"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012692-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012692-p" multiplier="13733.33" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000012693" name="Haarlemmerstraat 159" originalIdInSource="BAG:0546010000012693" power="13733.33">
          <geometry xsi:type="esdl:Point" lat="52.160165" lon="4.492998"/>
          <port xsi:type="esdl:InPort" id="W-0546010000012693-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000012693-p" multiplier="13733.33" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016588" name="Van der Werfstraat 3B" originalIdInSource="BAG:0546010000016588" power="13733.33">
          <geometry xsi:type="esdl:Point" lat="52.160405" lon="4.491721"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016588-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016588-p" multiplier="13733.33" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074783" name="Kuiperssteeg 1" originalIdInSource="BAG:0546010000074783" power="13733.33">
          <geometry xsi:type="esdl:Point" lat="52.160087" lon="4.49209"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074783-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074783-p" multiplier="13733.33" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074784" name="Kuiperssteeg 1A" originalIdInSource="BAG:0546010000074784" power="13733.33">
          <geometry xsi:type="esdl:Point" lat="52.160061" lon="4.492094"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074784-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074784-p" multiplier="13733.33" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000074785" name="Kuiperssteeg 1B" originalIdInSource="BAG:0546010000074785" power="13733.33">
          <geometry xsi:type="esdl:Point" lat="52.160033" lon="4.492097"/>
          <port xsi:type="esdl:InPort" id="W-0546010000074785-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000074785-p" multiplier="13733.33" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080822" name="Van der Werfstraat 1F-2" originalIdInSource="BAG:0546010000080822" power="13733.33">
          <geometry xsi:type="esdl:Point" lat="52.16028" lon="4.491641"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080822-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080822-p" multiplier="13733.33" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080823" name="Van der Werfstraat 1F-3" originalIdInSource="BAG:0546010000080823" power="13733.33">
          <geometry xsi:type="esdl:Point" lat="52.160285" lon="4.491595"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080823-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080823-p" multiplier="13733.33" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080824" name="Van der Werfstraat 1F-4" originalIdInSource="BAG:0546010000080824" power="13733.33">
          <geometry xsi:type="esdl:Point" lat="52.160291" lon="4.491536"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080824-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080824-p" multiplier="13733.33" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080825" name="Van der Werfstraat 1F-5" originalIdInSource="BAG:0546010000080825" power="13733.33">
          <geometry xsi:type="esdl:Point" lat="52.160301" lon="4.49164"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080825-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080825-p" multiplier="13733.33" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080826" name="Van der Werfstraat 1F-6" originalIdInSource="BAG:0546010000080826" power="13733.33">
          <geometry xsi:type="esdl:Point" lat="52.160307" lon="4.491591"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080826-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080826-p" multiplier="13733.33" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080827" name="Van der Werfstraat 1F-7" originalIdInSource="BAG:0546010000080827" power="13733.33">
          <geometry xsi:type="esdl:Point" lat="52.160312" lon="4.491533"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080827-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080827-p" multiplier="13733.33" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080828" name="Van der Werfstraat 1F-8" originalIdInSource="BAG:0546010000080828" power="13733.33">
          <geometry xsi:type="esdl:Point" lat="52.160327" lon="4.491589"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080828-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080828-p" multiplier="13733.33" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000080829" name="Van der Werfstraat 1F-9" originalIdInSource="BAG:0546010000080829" power="13733.33">
          <geometry xsi:type="esdl:Point" lat="52.160334" lon="4.491531"/>
          <port xsi:type="esdl:InPort" id="W-0546010000080829-in" name="InPort" carrier="elektriciteit" connectedTo="S13-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000080829-p" multiplier="13733.33" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:Joint" id="S14-MS" name="S14 10 kV-rail">
          <geometry xsi:type="esdl:Point" lat="52.16065053" lon="4.492187059"/>
          <port xsi:type="esdl:InPort" id="S14-MS-in" name="InPort" carrier="elektriciteit" connectedTo="K14-uit"/>
          <port xsi:type="esdl:OutPort" id="S14-MS-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-in K15-in"/>
        </asset>
        <asset xsi:type="esdl:Transformer" id="S14" name="Marewijk S14" description="Liander: capaciteit 400, gemeten piek 117 kW; 41 woningen (BAG, dichtstbijzijnde trafo)" originalIdInSource="2002873-EL-T02" capacity="400000.0" voltagePrimary="10500.0" voltageSecundary="400.0">
          <geometry xsi:type="esdl:Point" lat="52.16065053" lon="4.492187059"/>
          <port xsi:type="esdl:InPort" id="S14-in" name="InPort" carrier="elektriciteit" connectedTo="S14-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="S14-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-LS-in"/>
        </asset>
        <asset xsi:type="esdl:Joint" id="S14-LS" name="S14 400 V-rail">
          <geometry xsi:type="esdl:Point" lat="52.16065053" lon="4.492187059"/>
          <port xsi:type="esdl:InPort" id="S14-LS-in" name="InPort" carrier="elektriciteit" connectedTo="S14-uit"/>
          <port xsi:type="esdl:OutPort" id="S14-LS-uit" name="OutPort" carrier="elektriciteit" connectedTo="W-0546010000005817-in W-0546010000005818-in W-0546010000005828-in W-0546010000006097-in W-0546010000016567-in W-0546010000016570-in W-0546010000016590-in W-0546010000016591-in W-0546010000016592-in W-0546010000016593-in W-0546010000016594-in W-0546010000016702-in W-0546010000016707-in W-0546010000016708-in W-0546010000016719-in W-0546010000055509-in W-0546010000055510-in W-0546010000057491-in W-0546010000057492-in W-0546010000057493-in W-0546010000057494-in W-0546010000059277-in W-0546010000062751-in W-0546010000062752-in W-0546010000063816-in W-0546010000063817-in W-0546010000063819-in W-0546010000075720-in W-0546010000081378-in W-0546010000081379-in W-0546010000081380-in W-0546010000081381-in W-0546010000081382-in W-0546010000081383-in W-0546010000081384-in W-0546010000081385-in W-0546010000081386-in W-0546010000084198-in W-0546010000084199-in W-0546010000084200-in W-0546010000084201-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005817" name="Van der Werfstraat 7B" originalIdInSource="BAG:0546010000005817" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160577" lon="4.49244"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005817-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005817-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005818" name="Van der Werfstraat 7E" originalIdInSource="BAG:0546010000005818" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160466" lon="4.49248"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005818-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005818-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000005828" name="Janvossensteeg 73" originalIdInSource="BAG:0546010000005828" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160415" lon="4.492534"/>
          <port xsi:type="esdl:InPort" id="W-0546010000005828-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000005828-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000006097" name="Janvossensteeg 55" originalIdInSource="BAG:0546010000006097" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.16082" lon="4.492486"/>
          <port xsi:type="esdl:InPort" id="W-0546010000006097-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000006097-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016567" name="Schagensteeg 1" originalIdInSource="BAG:0546010000016567" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160398" lon="4.493165"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016567-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016567-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016570" name="Schagensteeg 2" originalIdInSource="BAG:0546010000016570" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160369" lon="4.49309"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016570-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016570-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016590" name="Van der Werfstraat 7C" originalIdInSource="BAG:0546010000016590" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.16054" lon="4.492458"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016590-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016590-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016591" name="Van der Werfstraat 7D" originalIdInSource="BAG:0546010000016591" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160507" lon="4.492472"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016591-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016591-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016592" name="Van der Werfstraat 9" originalIdInSource="BAG:0546010000016592" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160623" lon="4.492663"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016592-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016592-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016593" name="Van der Werfstraat 9A" originalIdInSource="BAG:0546010000016593" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160614" lon="4.492716"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016593-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016593-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016594" name="Kuipersgang 1" originalIdInSource="BAG:0546010000016594" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160611" lon="4.493295"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016594-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016594-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016702" name="Janvossensteeg 47" originalIdInSource="BAG:0546010000016702" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160936" lon="4.492457"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016702-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016702-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016707" name="Janvossensteeg 51A" originalIdInSource="BAG:0546010000016707" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160853" lon="4.49245"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016707-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016707-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016708" name="Janvossensteeg 53" originalIdInSource="BAG:0546010000016708" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160813" lon="4.492479"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016708-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016708-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000016719" name="Janvossensteeg 54" originalIdInSource="BAG:0546010000016719" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160533" lon="4.492639"/>
          <port xsi:type="esdl:InPort" id="W-0546010000016719-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000016719-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055509" name="Janvossensteeg 49" originalIdInSource="BAG:0546010000055509" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160894" lon="4.492464"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055509-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055509-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000055510" name="Janvossensteeg 51" originalIdInSource="BAG:0546010000055510" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160858" lon="4.492471"/>
          <port xsi:type="esdl:InPort" id="W-0546010000055510-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000055510-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057491" name="Van der Werfstraat 11" originalIdInSource="BAG:0546010000057491" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160632" lon="4.492942"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057491-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057491-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057492" name="Van der Werfstraat 13" originalIdInSource="BAG:0546010000057492" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160634" lon="4.492967"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057492-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057492-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057493" name="Van der Werfstraat 15" originalIdInSource="BAG:0546010000057493" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160614" lon="4.492946"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057493-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057493-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000057494" name="Van der Werfstraat 17" originalIdInSource="BAG:0546010000057494" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160616" lon="4.492971"/>
          <port xsi:type="esdl:InPort" id="W-0546010000057494-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000057494-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000059277" name="Janvossensteeg 53A" originalIdInSource="BAG:0546010000059277" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160811" lon="4.492455"/>
          <port xsi:type="esdl:InPort" id="W-0546010000059277-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000059277-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062751" name="Janvossensteeg 61B" originalIdInSource="BAG:0546010000062751" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160704" lon="4.492432"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062751-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062751-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000062752" name="Janvossensteeg 61" originalIdInSource="BAG:0546010000062752" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160702" lon="4.492392"/>
          <port xsi:type="esdl:InPort" id="W-0546010000062752-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000062752-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063816" name="Janvossensteeg 62A" originalIdInSource="BAG:0546010000063816" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160373" lon="4.492676"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063816-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063816-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063817" name="Janvossensteeg 62B" originalIdInSource="BAG:0546010000063817" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160374" lon="4.492695"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063817-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063817-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000063819" name="Janvossensteeg 62" originalIdInSource="BAG:0546010000063819" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160371" lon="4.492658"/>
          <port xsi:type="esdl:InPort" id="W-0546010000063819-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000063819-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000075720" name="Van der Werfstraat 12" originalIdInSource="BAG:0546010000075720" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160653" lon="4.492334"/>
          <port xsi:type="esdl:InPort" id="W-0546010000075720-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000075720-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081378" name="Schagensteeg 4" originalIdInSource="BAG:0546010000081378" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160409" lon="4.493026"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081378-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081378-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081379" name="Schagensteeg 4A" originalIdInSource="BAG:0546010000081379" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160301" lon="4.492978"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081379-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081379-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081380" name="Schagensteeg 4B" originalIdInSource="BAG:0546010000081380" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.1603" lon="4.492943"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081380-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081380-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081381" name="Schagensteeg 4C" originalIdInSource="BAG:0546010000081381" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.1603" lon="4.492911"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081381-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081381-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081382" name="Schagensteeg 4D" originalIdInSource="BAG:0546010000081382" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160408" lon="4.492968"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081382-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081382-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081383" name="Schagensteeg 6" originalIdInSource="BAG:0546010000081383" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160435" lon="4.493046"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081383-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081383-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081384" name="Schagensteeg 8" originalIdInSource="BAG:0546010000081384" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160487" lon="4.493062"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081384-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081384-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081385" name="Schagensteeg 8A" originalIdInSource="BAG:0546010000081385" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160483" lon="4.492958"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081385-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081385-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000081386" name="Schagensteeg 8B" originalIdInSource="BAG:0546010000081386" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160523" lon="4.493008"/>
          <port xsi:type="esdl:InPort" id="W-0546010000081386-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000081386-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084198" name="Haarlemmerstraat 144A" originalIdInSource="BAG:0546010000084198" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160283" lon="4.492741"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084198-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084198-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084199" name="Haarlemmerstraat 144B" originalIdInSource="BAG:0546010000084199" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160292" lon="4.492832"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084199-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084199-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084200" name="Haarlemmerstraat 144C" originalIdInSource="BAG:0546010000084200" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160299" lon="4.492741"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084200-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084200-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityDemand" id="W-0546010000084201" name="Haarlemmerstraat 144D" originalIdInSource="BAG:0546010000084201" power="2853.66">
          <geometry xsi:type="esdl:Point" lat="52.160321" lon="4.492824"/>
          <port xsi:type="esdl:InPort" id="W-0546010000084201-in" name="InPort" carrier="elektriciteit" connectedTo="S14-LS-uit">
            <profile xsi:type="esdl:ProfileReference" id="W-0546010000084201-p" multiplier="2853.66" reference="vorm-afname"/>
          </port>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K01" name="Ringkabel 1" capacity="6928203.230275509" length="1476.0">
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
          <port xsi:type="esdl:InPort" id="K01-in" name="InPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-uit"/>
          <port xsi:type="esdl:OutPort" id="K01-uit" name="OutPort" carrier="elektriciteit" connectedTo="S01-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K02" name="Ringkabel 2" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.160883" lon="4.493707"/>
            <point xsi:type="esdl:Point" lat="52.160884" lon="4.493738"/>
            <point xsi:type="esdl:Point" lat="52.160883" lon="4.493704"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K02-in" name="InPort" carrier="elektriciteit" connectedTo="S01-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K02-uit" name="OutPort" carrier="elektriciteit" connectedTo="S02-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K03" name="Ringkabel 3" capacity="6928203.230275509" length="212.0">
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
          <port xsi:type="esdl:InPort" id="K03-in" name="InPort" carrier="elektriciteit" connectedTo="S02-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K03-uit" name="OutPort" carrier="elektriciteit" connectedTo="S03-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K04" name="Ringkabel 4" capacity="6928203.230275509" length="430.0">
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
          <port xsi:type="esdl:InPort" id="K04-in" name="InPort" carrier="elektriciteit" connectedTo="S03-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K04-uit" name="OutPort" carrier="elektriciteit" connectedTo="S04-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K05" name="Ringkabel 5" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.16" lon="4.494174"/>
            <point xsi:type="esdl:Point" lat="52.159994" lon="4.494196"/>
            <point xsi:type="esdl:Point" lat="52.16" lon="4.494165"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K05-in" name="InPort" carrier="elektriciteit" connectedTo="S04-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K05-uit" name="OutPort" carrier="elektriciteit" connectedTo="S05-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K06" name="Ringkabel 6 (netopening)" capacity="6928203.230275509" length="589.0" state="DISABLED">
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
          <port xsi:type="esdl:InPort" id="K06-in" name="InPort" carrier="elektriciteit" connectedTo="S05-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K06-uit" name="OutPort" carrier="elektriciteit" connectedTo="S06-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K07" name="Ringkabel 7" capacity="6928203.230275509" length="739.0">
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
          <port xsi:type="esdl:InPort" id="K07-in" name="InPort" carrier="elektriciteit" connectedTo="S06-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K07-uit" name="OutPort" carrier="elektriciteit" connectedTo="S07-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K08" name="Ringkabel 8" capacity="6928203.230275509" length="103.0">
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
          <port xsi:type="esdl:InPort" id="K08-in" name="InPort" carrier="elektriciteit" connectedTo="S07-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K08-uit" name="OutPort" carrier="elektriciteit" connectedTo="S08-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K09" name="Ringkabel 9" capacity="6928203.230275509" length="93.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.160895" lon="4.490649"/>
            <point xsi:type="esdl:Point" lat="52.160972" lon="4.490669"/>
            <point xsi:type="esdl:Point" lat="52.161009" lon="4.490624"/>
            <point xsi:type="esdl:Point" lat="52.160943" lon="4.490315"/>
            <point xsi:type="esdl:Point" lat="52.160911" lon="4.490315"/>
            <point xsi:type="esdl:Point" lat="52.1609" lon="4.490292"/>
            <point xsi:type="esdl:Point" lat="52.16091" lon="4.490275"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K09-in" name="InPort" carrier="elektriciteit" connectedTo="S08-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K09-uit" name="OutPort" carrier="elektriciteit" connectedTo="S09-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K10" name="Ringkabel 10" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.16091" lon="4.490275"/>
            <point xsi:type="esdl:Point" lat="52.1609" lon="4.490292"/>
            <point xsi:type="esdl:Point" lat="52.16091" lon="4.490267"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K10-in" name="InPort" carrier="elektriciteit" connectedTo="S09-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K10-uit" name="OutPort" carrier="elektriciteit" connectedTo="S10-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K11" name="Ringkabel 11" capacity="6928203.230275509" length="304.0">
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
          <port xsi:type="esdl:InPort" id="K11-in" name="InPort" carrier="elektriciteit" connectedTo="S10-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K11-uit" name="OutPort" carrier="elektriciteit" connectedTo="S11-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K12" name="Ringkabel 12" capacity="6928203.230275509" length="169.0">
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
          <port xsi:type="esdl:InPort" id="K12-in" name="InPort" carrier="elektriciteit" connectedTo="S11-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K12-uit" name="OutPort" carrier="elektriciteit" connectedTo="S12-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K13" name="Ringkabel 13" capacity="6928203.230275509" length="20.0">
          <geometry xsi:type="esdl:Line">
            <point xsi:type="esdl:Point" lat="52.159866" lon="4.492208"/>
            <point xsi:type="esdl:Point" lat="52.159874" lon="4.492188"/>
            <point xsi:type="esdl:Point" lat="52.159873" lon="4.492173"/>
            <point xsi:type="esdl:Point" lat="52.159886" lon="4.492171"/>
            <point xsi:type="esdl:Point" lat="52.159975" lon="4.492159"/>
            <point xsi:type="esdl:Point" lat="52.159987" lon="4.492197"/>
          </geometry>
          <port xsi:type="esdl:InPort" id="K13-in" name="InPort" carrier="elektriciteit" connectedTo="S12-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K13-uit" name="OutPort" carrier="elektriciteit" connectedTo="S13-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K14" name="Ringkabel 14" capacity="6928203.230275509" length="152.0">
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
          <port xsi:type="esdl:InPort" id="K14-in" name="InPort" carrier="elektriciteit" connectedTo="S13-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K14-uit" name="OutPort" carrier="elektriciteit" connectedTo="S14-MS-in"/>
        </asset>
        <asset xsi:type="esdl:ElectricityCable" id="K15" name="Ringkabel 15" capacity="6928203.230275509" length="1718.0">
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
          <port xsi:type="esdl:InPort" id="K15-in" name="InPort" carrier="elektriciteit" connectedTo="S14-MS-uit"/>
          <port xsi:type="esdl:OutPort" id="K15-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-MS-RAIL-in"/>
        </asset>
      </area>
      <asset xsi:type="esdl:Import" id="NET-HS" name="Net 50 kV" power="40000000.0">
        <geometry xsi:type="esdl:Point" lat="52.1679465" lon="4.4931732"/>
        <port xsi:type="esdl:OutPort" id="NET-HS-uit" name="OutPort" carrier="elektriciteit" connectedTo="OS-T1-in OS-T2-in"/>
      </asset>
      <asset xsi:type="esdl:Bus" id="OS-MS-RAIL" name="OS Leiden Noord 10 kV-rail" voltage="10500.0">
        <geometry xsi:type="esdl:Point" lat="52.1675465" lon="4.4931732"/>
        <port xsi:type="esdl:InPort" id="OS-MS-RAIL-in" name="InPort" carrier="elektriciteit" connectedTo="OS-T1-uit OS-T2-uit K15-uit"/>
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
      <profile xsi:type="esdl:TimeSeriesProfile" name="Vorm stroomafname Marewijk, kwartier, 1 = jaarpiek" id="vorm-afname" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.3273 0.3039 0.2909 0.2805 0.2675 0.2649 0.2545 0.2519 0.2494 0.2442 0.239 0.2338 0.2364 0.2338 0.2338 0.2338 0.2338 0.2312 0.2364 0.2364 0.239 0.2416 0.2468 0.2545 0.2857 0.3091 0.3247 0.3532 0.4338 0.4442 0.4519 0.4649 0.4935 0.5013 0.5195 0.5403 0.5455 0.5532 0.5532 0.5558 0.5584 0.5481 0.5455 0.5481 0.5558 0.561 0.5662 0.5818 0.5948 0.5896 0.587 0.5766 0.5818 0.587 0.5662 0.5558 0.5636 0.5714 0.5766 0.5792 0.5584 0.5636 0.561 0.574 0.561 0.5792 0.5974 0.6026 0.6234 0.6675 0.6961 0.7221 0.6961 0.6597 0.6234 0.6156 0.6052 0.587 0.5792 0.5766 0.5662 0.5766 0.5714 0.5688 0.5169 0.5143 0.5013 0.4857 0.4597 0.4494 0.439 0.426 0.3974 0.3844 0.3662 0.3481 0.3351 0.3247 0.3039 0.2935 0.2831 0.2805 0.2649 0.2597 0.2545 0.2519 0.2468 0.2468 0.2416 0.2416 0.2364 0.2364 0.2364 0.2364 0.239 0.2416 0.2442 0.2442 0.2494 0.2597 0.2805 0.2987 0.3143 0.3429 0.4234 0.4519 0.4701 0.4805 0.4935 0.5117 0.5299 0.5351 0.5403 0.5481 0.5506 0.5844 0.587 0.5714 0.5714 0.5714 0.5662 0.5688 0.5662 0.5636 0.5714 0.5766 0.5558 0.561 0.5558 0.5532 0.5532 0.5506 0.5429 0.5429 0.5455 0.5351 0.5377 0.5403 0.5455 0.5558 0.5455 0.5506 0.5584 0.574 0.6078 0.6234 0.6597 0.6805 0.6753 0.6338 0.626 0.6026 0.5922 0.5844 0.5818 0.5844 0.5818 0.5714 0.5636 0.5636 0.5039 0.5065 0.4987 0.4831 0.4623 0.4442 0.439 0.4208 0.4052 0.3844 0.3688 0.3506 0.3325 0.3169 0.3013 0.2883 0.2779 0.2675 0.2623 0.2545 0.2545 0.2442 0.2442 0.2416 0.239 0.2364 0.2338 0.2312 0.2338 0.2338 0.2364 0.2416 0.2442 0.2468 0.2494 0.2597 0.2935 0.3065 0.3221 0.3481 0.4364 0.4442 0.4701 0.4831 0.5117 0.5273 0.5532 0.5481 0.5714 0.5792 0.5792 0.5766 0.5688 0.5792 0.574 0.5714 0.5662 0.5714 0.574 0.5792 0.5844 0.5792 0.587 0.5844 0.5844 0.5662 0.5584 0.574 0.5558 0.5532 0.5558 0.5481 0.5429 0.5558 0.5481 0.5403 0.5584 0.5558 0.5662 0.5896 0.6 0.6312 0.6701 0.6727 0.6623 0.6571 0.6234 0.6026 0.5896 0.5714 0.5584 0.5506 0.5455 0.5455 0.5429 0.5403 0.4935 0.4935 0.4883 0.4857 0.4779 0.4519 0.4338 0.413 0.3974 0.387 0.3688 0.3481 0.3377 0.3169 0.3065 0.2935 0.2831 0.2701 0.2597 0.2545 0.2494 0.2442 0.2416 0.239 0.2364 0.2338 0.2312 0.2286 0.2312 0.2286 0.2312 0.239 0.239 0.2442 0.2494 0.2571 0.2805 0.3039 0.3221 0.3403 0.4156 0.4182 0.4416 0.4623 0.4883 0.4935 0.5091 0.5273 0.5325 0.5351 0.5299 0.5558 0.5688 0.561 0.5532 0.5584 0.5532 0.5584 0.5636 0.5584 0.5558 0.5636 0.5662 0.5532 0.5636 0.5532 0.5506 0.5558 0.5584 0.5429 0.5403 0.5299 0.5351 0.5403 0.5506 0.5429 0.5584 0.5481 0.5584 0.5766 0.5948 0.626 0.6494 0.6701 0.6753 0.6753 0.6545 0.6519 0.6468 0.6286 0.6286 0.6286 0.6234 0.6182 0.613 0.6078 0.5558 0.5351 0.5065 0.4883 0.4649 0.4519 0.4442 0.4312 0.4208 0.4026 0.3818 0.3584 0.3429 0.3273 0.3117 0.2987 0.2909 0.2779 0.2675 0.2597 0.2571 0.2519 0.2468 0.2442 0.239 0.2416 0.239 0.239 0.239 0.2416 0.2416 0.2468 0.2468 0.2494 0.2519 0.2649 0.2857 0.3065 0.3221 0.3403 0.4208 0.4234 0.4364 0.4597 0.5039 0.5195 0.5403 0.5558 0.5896 0.5792 0.5844 0.5844 0.5792 0.587 0.5818 0.5766 0.5818 0.5766 0.5844 0.574 0.5818 0.5896 0.587 0.5792 0.5844 0.5714 0.5662 0.5662 0.5662 0.5688 0.5688 0.5532 0.5481 0.5429 0.5481 0.5506 0.5636 0.5506 0.561 0.5688 0.5844 0.6078 0.639 0.6494 0.6442 0.6156 0.5974 0.5844 0.574 0.561 0.5506 0.5481 0.5429 0.5403 0.5351 0.5351 0.4909 0.4909 0.4857 0.4753 0.4545 0.4494 0.4364 0.426 0.413 0.3948 0.3792 0.3714 0.3532 0.3429 0.3299 0.3143 0.3013 0.2961 0.2883 0.2805 0.2701 0.2675 0.2623 0.2545 0.2494 0.2442 0.2442 0.2442 0.2442 0.239 0.2416 0.2468 0.2442 0.2468 0.2468 0.2494 0.2701 0.2805 0.2909 0.3117 0.3403 0.3455 0.3506 0.374 0.3922 0.4026 0.4364 0.4623 0.4857 0.4935 0.5039 0.5195 0.5351 0.5351 0.5325 0.5299 0.5377 0.5351 0.5351 0.5351 0.5377 0.5481 0.5455 0.5429 0.5325 0.5299 0.5221 0.5221 0.5273 0.5117 0.5013 0.5039 0.4935 0.4987 0.5091 0.4961 0.4857 0.4909 0.5013 0.5013 0.5065 0.5221 0.5429 0.5688 0.5584 0.5325 0.5195 0.4987 0.5065 0.4935 0.4779 0.4805 0.4805 0.4831 0.4857 0.4701 0.4727 0.4649 0.4545 0.4519 0.4442 0.4286 0.4208 0.4078 0.3948 0.3766 0.361 0.3506 0.3299 0.3117 0.3013 0.2935 0.2831 0.2753 0.2701 0.2623 0.2623 0.2597 0.2545 0.2442 0.2468 0.239 0.2364 0.2364 0.2338 0.2364 0.239 0.239 0.2338 0.2364 0.239 0.239 0.2494 0.2545 0.2545 0.2571 0.2675 0.2727 0.2909 0.3117 0.3455 0.3584 0.3688 0.4 0.4156 0.4312 0.4286 0.4675 0.4935 0.4961 0.4883 0.4831 0.4831 0.4909 0.4857 0.5143 0.5143 0.5169 0.5169 0.5195 0.5065 0.5013 0.4935 0.4883 0.5013 0.5039 0.4805 0.4727 0.4805 0.4779 0.4909 0.4675 0.4701 0.4753 0.4753 0.4935 0.4935 0.4883 0.5013 0.5143 0.5195 0.5195 0.5013 0.4961 0.4935 0.4909 0.4857 0.4831 0.4779 0.4779 0.4675 0.4597 0.4649 0.4649 0.4545 0.4416 0.4312 0.4182 0.4156 0.3922 0.3792 0.3662 0.3558 0.3455">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-afname-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Zon in W per Wp, kwartier: gemeten straling KNMI Voorschoten in het profieljaar zelf, omgerekend naar 35 graden zuid" id="vorm-zon" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.0051 0.0146 0.0241 0.0336 0.0431 0.0623 0.0814 0.1005 0.1197 0.1402 0.1607 0.1812 0.2018 0.2364 0.2711 0.3058 0.3405 0.3391 0.3377 0.3363 0.3349 0.361 0.387 0.4131 0.4392 0.4194 0.3996 0.3799 0.3601 0.3834 0.4068 0.4301 0.4534 0.4343 0.4152 0.3961 0.3771 0.3761 0.3751 0.3742 0.3732 0.3605 0.3478 0.3351 0.3224 0.299 0.2756 0.2522 0.2288 0.1919 0.1551 0.1182 0.0813 0.0666 0.0518 0.037 0.0222 0.0167 0.0111 0.0056 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0006 0.0013 0.0019 0.0025 0.0111 0.0197 0.0284 0.037 0.0768 0.1166 0.1564 0.1962 0.241 0.2858 0.3306 0.3755 0.4164 0.4572 0.4981 0.539 0.5723 0.6056 0.6389 0.6722 0.6936 0.7149 0.7363 0.7577 0.7653 0.7729 0.7805 0.7881 0.7844 0.7807 0.7771 0.7734 0.7582 0.743 0.7278 0.7126 0.6843 0.656 0.6277 0.5994 0.5621 0.5248 0.4875 0.4502 0.4058 0.3613 0.3169 0.2724 0.2279 0.1833 0.1388 0.0942 0.0737 0.0532 0.0327 0.0123 0.0092 0.0061 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0056 0.0075 0.0171 0.0267 0.0362 0.0458 0.0864 0.1269 0.1675 0.2081 0.2539 0.2998 0.3457 0.3916 0.4323 0.4731 0.5139 0.5547 0.5855 0.6163 0.6471 0.6779 0.6987 0.7195 0.7403 0.7611 0.7682 0.7752 0.7823 0.7894 0.783 0.7767 0.7704 0.7641 0.7492 0.7342 0.7193 0.7044 0.6772 0.65 0.6228 0.5956 0.558 0.5205 0.4829 0.4453 0.4022 0.359 0.3158 0.2727 0.2285 0.1843 0.1401 0.0958 0.075 0.0542 0.0333 0.0125 0.0094 0.0063 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0128 0.0207 0.0285 0.0363 0.0742 0.112 0.1498 0.1876 0.2415 0.2955 0.3494 0.4034 0.4429 0.4824 0.5219 0.5614 0.5925 0.6236 0.6547 0.6858 0.7055 0.7251 0.7448 0.7645 0.7745 0.7846 0.7947 0.8047 0.8002 0.7957 0.7912 0.7867 0.7695 0.7522 0.735 0.7178 0.6919 0.6661 0.6403 0.6144 0.5769 0.5393 0.5017 0.4641 0.4197 0.3752 0.3308 0.2864 0.2405 0.1946 0.1487 0.1028 0.081 0.0592 0.0373 0.0155 0.0116 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0019 0.0038 0.0057 0.0076 0.0163 0.025 0.0336 0.0423 0.0705 0.0987 0.1269 0.1551 0.1944 0.2337 0.2729 0.3122 0.374 0.4358 0.4976 0.5595 0.5877 0.6159 0.6441 0.6723 0.6937 0.7151 0.7365 0.7579 0.7704 0.783 0.7955 0.808 0.8014 0.7948 0.7881 0.7815 0.7676 0.7536 0.7396 0.7256 0.7 0.6743 0.6486 0.6229 0.5835 0.5441 0.5047 0.4654 0.4205 0.3756 0.3307 0.2858 0.2404 0.195 0.1496 0.1042 0.082 0.0599 0.0377 0.0155 0.0117 0.0078 0.0039 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0013 0.0025 0.0038 0.005 0.0101 0.0152 0.0203 0.0254 0.0505 0.0756 0.1007 0.1257 0.1964 0.267 0.3377 0.4083 0.4471 0.486 0.5248 0.5637 0.5966 0.6295 0.6624 0.6954 0.7159 0.7364 0.7569 0.7774 0.7853 0.7931 0.801 0.8089 0.8052 0.8015 0.7978 0.7941 0.7784 0.7627 0.747 0.7313 0.704 0.6767 0.6494 0.6222 0.5834 0.5446 0.5058 0.467 0.4198 0.3726 0.3253 0.2781 0.2326 0.1871 0.1417 0.0962 0.0753 0.0543 0.0334 0.0125 0.0094 0.0062 0.0031 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0025 0.005 0.0075 0.01 0.0168 0.0236 0.0304 0.0372 0.0663 0.0954 0.1245 0.1536 0.206 0.2585 0.3109 0.3634 0.3958 0.4282 0.4606 0.4931 0.5274 0.5617 0.596 0.6304 0.658 0.6857 0.7134 0.7411 0.7499 0.7587 0.7675 0.7763 0.7726 0.769 0.7654 0.7617 0.7413 0.7208 0.7003 0.6798 0.6473 0.6147 0.5822 0.5496 0.5227 0.4958 0.4689 0.442 0.3986 0.3551 0.3117 0.2683 0.2212 0.174 0.1268 0.0796 0.064 0.0484 0.0328 0.0172 0.0129 0.0086 0.0043 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-zon-qau"/>
      </profile>
      <profile xsi:type="esdl:TimeSeriesProfile" name="Stroomvraag warmtepomp per woning in W: uurgas Marewijk x 8.79 kWh/m3 x 0.9 / COP 2.5, gelijk verdeeld over 1477 woningen" id="vorm-warmtepomp" startDateTime="2026-04-20T00:00:00.000000" timestep="900" values="92.1254 92.1254 92.1254 92.1254 83.5556 83.5556 83.5556 83.5556 89.9829 89.9829 89.9829 89.9829 107.1225 107.1225 107.1225 107.1225 134.9744 134.9744 134.9744 134.9744 203.5328 203.5328 203.5328 203.5328 355.6469 355.6469 355.6469 355.6469 471.3392 471.3392 471.3392 471.3392 404.9232 404.9232 404.9232 404.9232 319.2252 319.2252 319.2252 319.2252 269.9488 269.9488 269.9488 269.9488 252.8092 252.8092 252.8092 252.8092 222.8149 222.8149 222.8149 222.8149 182.1083 182.1083 182.1083 182.1083 179.9659 179.9659 179.9659 179.9659 190.6781 190.6781 190.6781 190.6781 209.9602 209.9602 209.9602 209.9602 272.0913 272.0913 272.0913 272.0913 282.8035 282.8035 282.8035 282.8035 280.6611 280.6611 280.6611 280.6611 306.3705 306.3705 306.3705 306.3705 274.2337 274.2337 274.2337 274.2337 212.1026 212.1026 212.1026 212.1026 139.2593 139.2593 139.2593 139.2593 111.4074 111.4074 111.4074 111.4074 111.4074 111.4074 111.4074 111.4074 117.8348 117.8348 117.8348 117.8348 128.5471 128.5471 128.5471 128.5471 162.8263 162.8263 162.8263 162.8263 244.2394 244.2394 244.2394 244.2394 415.6355 415.6355 415.6355 415.6355 524.9005 524.9005 524.9005 524.9005 428.4902 428.4902 428.4902 428.4902 319.2252 319.2252 319.2252 319.2252 242.097 242.097 242.097 242.097 190.6781 190.6781 190.6781 190.6781 171.3961 171.3961 171.3961 171.3961 149.9716 149.9716 149.9716 149.9716 128.5471 128.5471 128.5471 128.5471 126.4046 126.4046 126.4046 126.4046 152.114 152.114 152.114 152.114 203.5328 203.5328 203.5328 203.5328 227.0998 227.0998 227.0998 227.0998 229.2422 229.2422 229.2422 229.2422 237.8121 237.8121 237.8121 237.8121 233.5271 233.5271 233.5271 233.5271 184.2508 184.2508 184.2508 184.2508 122.1197 122.1197 122.1197 122.1197 94.2678 94.2678 94.2678 94.2678 94.2678 94.2678 94.2678 94.2678 102.8376 102.8376 102.8376 102.8376 119.9773 119.9773 119.9773 119.9773 152.114 152.114 152.114 152.114 224.9573 224.9573 224.9573 224.9573 387.7836 387.7836 387.7836 387.7836 479.909 479.909 479.909 479.909 387.7836 387.7836 387.7836 387.7836 276.3762 276.3762 276.3762 276.3762 192.8206 192.8206 192.8206 192.8206 154.2565 154.2565 154.2565 154.2565 137.1169 137.1169 137.1169 137.1169 117.8348 117.8348 117.8348 117.8348 102.8376 102.8376 102.8376 102.8376 104.9801 104.9801 104.9801 104.9801 122.1197 122.1197 122.1197 122.1197 169.2536 169.2536 169.2536 169.2536 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 197.1055 190.6781 190.6781 190.6781 190.6781 156.3989 156.3989 156.3989 156.3989 102.8376 102.8376 102.8376 102.8376 74.9858 74.9858 74.9858 74.9858 74.9858 74.9858 74.9858 74.9858 81.4131 81.4131 81.4131 81.4131 92.1254 92.1254 92.1254 92.1254 113.5499 113.5499 113.5499 113.5499 171.3961 171.3961 171.3961 171.3961 306.3705 306.3705 306.3705 306.3705 413.493 413.493 413.493 413.493 366.3591 366.3591 366.3591 366.3591 267.8064 267.8064 267.8064 267.8064 190.6781 190.6781 190.6781 190.6781 164.9687 164.9687 164.9687 164.9687 147.8291 147.8291 147.8291 147.8291 130.6895 130.6895 130.6895 130.6895 117.8348 117.8348 117.8348 117.8348 122.1197 122.1197 122.1197 122.1197 143.5442 143.5442 143.5442 143.5442 188.5357 188.5357 188.5357 188.5357 214.2451 214.2451 214.2451 214.2451 214.2451 214.2451 214.2451 214.2451 218.53 218.53 218.53 218.53 214.2451 214.2451 214.2451 214.2451 173.5385 173.5385 173.5385 173.5385 119.9773 119.9773 119.9773 119.9773 94.2678 94.2678 94.2678 94.2678 92.1254 92.1254 92.1254 92.1254 98.5527 98.5527 98.5527 98.5527 115.6923 115.6923 115.6923 115.6923 145.6867 145.6867 145.6867 145.6867 212.1026 212.1026 212.1026 212.1026 351.3619 351.3619 351.3619 351.3619 443.4873 443.4873 443.4873 443.4873 409.2081 409.2081 409.2081 409.2081 327.795 327.795 327.795 327.795 216.3875 216.3875 216.3875 216.3875 173.5385 173.5385 173.5385 173.5385 158.5414 158.5414 158.5414 158.5414 147.8291 147.8291 147.8291 147.8291 132.832 132.832 132.832 132.832 137.1169 137.1169 137.1169 137.1169 160.6838 160.6838 160.6838 160.6838 197.1055 197.1055 197.1055 197.1055 220.6724 220.6724 220.6724 220.6724 231.3847 231.3847 231.3847 231.3847 237.8121 237.8121 237.8121 237.8121 231.3847 231.3847 231.3847 231.3847 188.5357 188.5357 188.5357 188.5357 141.4018 141.4018 141.4018 141.4018 122.1197 122.1197 122.1197 122.1197 117.8348 117.8348 117.8348 117.8348 126.4046 126.4046 126.4046 126.4046 132.832 132.832 132.832 132.832 145.6867 145.6867 145.6867 145.6867 179.9659 179.9659 179.9659 179.9659 272.0913 272.0913 272.0913 272.0913 396.3534 396.3534 396.3534 396.3534 454.1996 454.1996 454.1996 454.1996 387.7836 387.7836 387.7836 387.7836 267.8064 267.8064 267.8064 267.8064 203.5328 203.5328 203.5328 203.5328 179.9659 179.9659 179.9659 179.9659 156.3989 156.3989 156.3989 156.3989 132.832 132.832 132.832 132.832 132.832 132.832 132.832 132.832 134.9744 134.9744 134.9744 134.9744 160.6838 160.6838 160.6838 160.6838 186.3932 186.3932 186.3932 186.3932 203.5328 203.5328 203.5328 203.5328 207.8177 207.8177 207.8177 207.8177 197.1055 197.1055 197.1055 197.1055 160.6838 160.6838 160.6838 160.6838 122.1197 122.1197 122.1197 122.1197 100.6952 100.6952 100.6952 100.6952 92.1254 92.1254 92.1254 92.1254 98.5527 98.5527 98.5527 98.5527 107.1225 107.1225 107.1225 107.1225 124.2622 124.2622 124.2622 124.2622 154.2565 154.2565 154.2565 154.2565 222.8149 222.8149 222.8149 222.8149 317.0827 317.0827 317.0827 317.0827 349.2195 349.2195 349.2195 349.2195 317.0827 317.0827 317.0827 317.0827 261.379 261.379 261.379 261.379 203.5328 203.5328 203.5328 203.5328 169.2536 169.2536 169.2536 169.2536 145.6867 145.6867 145.6867 145.6867 119.9773 119.9773 119.9773 119.9773 117.8348 117.8348 117.8348 117.8348 117.8348 117.8348 117.8348 117.8348 143.5442 143.5442 143.5442 143.5442 167.1112 167.1112 167.1112 167.1112 177.8234 177.8234 177.8234 177.8234 182.1083 182.1083 182.1083 182.1083 175.681 175.681 175.681 175.681 147.8291 147.8291 147.8291 147.8291 111.4074 111.4074 111.4074 111.4074">
        <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="vorm-warmtepomp-qau"/>
      </profile>
    </profiles>
  </energySystemInformation>
</esdl:EnergySystem>

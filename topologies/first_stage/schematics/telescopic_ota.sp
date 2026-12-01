* Fully differential NMOS-input telescopic cascode OTA core.
* Reference topology only: W/L values are drawing placeholders, not a PDK design.
* @RNL(type="header") { @VERSION("0.4"); @USE-PACKAGE(name="rnl-std-all", version="0.4");}
.model nch nmos level=1
.model pch pmos level=1
.subckt telescopic_ota vinp vinn outp outn vdd vss vbias_tail vbias_ncas vbias_pcas vbias_p
M1 n1 vinp tail vss nch W=2u L=1u
M2 n2 vinn tail vss nch W=2u L=1u
M3 outp vbias_ncas n1 vss nch W=2u L=1u
M4 outn vbias_ncas n2 vss nch W=2u L=1u
M5 outp vbias_pcas p1 vdd pch W=2u L=1u
M6 outn vbias_pcas p2 vdd pch W=2u L=1u
M7 p1 vbias_p vdd vdd pch W=4u L=1u
M8 p2 vbias_p vdd vdd pch W=4u L=1u
M9 tail vbias_tail vss vss nch W=4u L=1u
* @RNL {
*   &vdd @ADD-TO $SUPPLY_NET_SET;
*   &vss @ADD-TO $GROUND_NET_SET;
*   &vbias_tail @ADD-TO $BIAS_NET_SET;
*   &vbias_ncas @ADD-TO $BIAS_NET_SET;
*   &vbias_pcas @ADD-TO $BIAS_NET_SET;
*   &vbias_p @ADD-TO $BIAS_NET_SET;
*   %dp = #M1(left) #M2(right) #M9(tail) @AS $DIFFERENTIAL_PAIR_N;
*   %left = {#M7 #M5 #M3 #M1} @AS $BRANCH;
*   %right = {#M8 #M6 #M4 #M2} @AS $BRANCH;
*   {%left %right} @ORDER("left-to-right");
*   %nets = # @SELECT-NET;
*   %nets @ROUTE-NET;
*   $PORT_LIST @ATTACH;
* }
.ends telescopic_ota
.end

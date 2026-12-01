* Fully differential NMOS-input folded-cascode OTA core.
* PMOS devices M3/M4 provide fold currents; M8/M9 are PMOS folding cascodes.
* M10/M11 and M12/M13 form cascoded NMOS output sinks.
* Reference topology only: W/L values are drawing placeholders, not a PDK design.
* @RNL(type="header") { @VERSION("0.4"); @USE-PACKAGE(name="rnl-std-all", version="0.4");}
.model nch nmos level=1
.model pch pmos level=1
.subckt folded_cascode_nmos vinp vinn outp outn vdd vss vbias_tail vbias_pcs vbias_pfold vbias_ncas vbias_sink
M1 n1 vinp tail vss nch W=2u L=1u
M2 n2 vinn tail vss nch W=2u L=1u
M3 n1 vbias_pcs vdd vdd pch W=4u L=1u
M4 n2 vbias_pcs vdd vdd pch W=4u L=1u
M5 tail vbias_tail vss vss nch W=4u L=1u
M8 outp vbias_pfold n1 vdd pch W=2u L=1u
M9 outn vbias_pfold n2 vdd pch W=2u L=1u
M10 outp vbias_ncas s1 vss nch W=2u L=1u
M11 outn vbias_ncas s2 vss nch W=2u L=1u
M12 s1 vbias_sink vss vss nch W=4u L=1u
M13 s2 vbias_sink vss vss nch W=4u L=1u
* @RNL {
*   &vdd @ADD-TO $SUPPLY_NET_SET;
*   &vss @ADD-TO $GROUND_NET_SET;
*   &vbias_tail @ADD-TO $BIAS_NET_SET;
*   &vbias_pcs @ADD-TO $BIAS_NET_SET;
*   &vbias_pfold @ADD-TO $BIAS_NET_SET;
*   &vbias_ncas @ADD-TO $BIAS_NET_SET;
*   &vbias_sink @ADD-TO $BIAS_NET_SET;
*   %dp = #M1(left) #M2(right) #M5(tail) @AS $DIFFERENTIAL_PAIR_N;
*   %fold_left = #M1(source) #M8(cascode) #M3(bias) @AS $FOLDED_CASCODE;
*   %fold_right = #M2(source) #M9(cascode) #M4(bias) @AS $FOLDED_CASCODE;
*   %left_sink = {#M10 #M12} @AS $BRANCH;
*   %right_sink = {#M11 #M13} @AS $BRANCH;
*   {%fold_left %left_sink %dp %fold_right %right_sink} @ORDER("left-to-right");
*   #M3:s @CURRENT("in"); #M3:d @CURRENT("out");
*   #M8:s @CURRENT("in"); #M8:d @CURRENT("out");
*   #M1:d @CURRENT("in"); #M1:s @CURRENT("out");
*   #M5:d @CURRENT("in"); #M5:s @CURRENT("out");
*   #M10:d @CURRENT("in"); #M10:s @CURRENT("out");
*   #M12:d @CURRENT("in"); #M12:s @CURRENT("out");
*   #M4:s @CURRENT("in"); #M4:d @CURRENT("out");
*   #M9:s @CURRENT("in"); #M9:d @CURRENT("out");
*   #M2:d @CURRENT("in"); #M2:s @CURRENT("out");
*   #M11:d @CURRENT("in"); #M11:s @CURRENT("out");
*   #M13:d @CURRENT("in"); #M13:s @CURRENT("out");
*   %nets = # @SELECT-NET;
*   %nets @ROUTE-NET;
*   $PORT_LIST @ATTACH;
* }
.ends folded_cascode_nmos
.end

* Fully differential PMOS common-source second stage with NMOS current-sink loads.
* The first-stage outputs drive XINP/XINN. Bias and CMFB are external.
* Reference topology only: W/L values are drawing placeholders, not a PDK design.
* @RNL(type="header") { @VERSION("0.4"); @USE-PACKAGE(name="rnl-std-all", version="0.4");}
.model nch nmos level=1
.model pch pmos level=1
.subckt common_source_diff xin_p xin_n outp outn vdd vss vbias_n
M1P outp xin_p vdd vdd pch W=8u L=1u
M2P outn xin_n vdd vdd pch W=8u L=1u
M3N outp vbias_n vss vss nch W=4u L=1u
M4N outn vbias_n vss vss nch W=4u L=1u
* @RNL {
*   &vdd @ADD-TO $SUPPLY_NET_SET;
*   &vss @ADD-TO $GROUND_NET_SET;
*   &vbias_n @ADD-TO $BIAS_NET_SET;
*   %left = #M1P(input) #M3N(load) @AS $COMMON_SOURCE_AMPLIFIER;
*   %right = #M2P(input) #M4N(load) @AS $COMMON_SOURCE_AMPLIFIER;
*   {%left %right} @ORDER("left-to-right");
*   %nets = # @SELECT-NET;
*   %nets @ROUTE-NET;
*   $PORT_LIST @ATTACH;
* }
.ends common_source_diff
.end

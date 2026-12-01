* Continuous-time CMFB sensing amplifier.
* R1/R2 average VOP/VON; M1/M2 compare sensed common-mode with VCM_REF.
* M3/M4 form a PMOS mirror load; VCM_CTRL is the single-ended error output.
* Reference topology only: values and W/L are illustrative, not a PDK design.
* @RNL(type="header") { @VERSION("0.4"); @USE-PACKAGE(name="rnl-std-all", version="0.4");}
.model nch nmos level=1
.model pch pmos level=1
.subckt cmfb_continuous_time vop von vcm_ref vcm_ctrl vdd vss vbias_tail
R1 vop vcm_sense 100k
R2 von vcm_sense 100k
M1 x1 vcm_sense tail vss nch W=2u L=1u
M2 vcm_ctrl vcm_ref tail vss nch W=2u L=1u
M3 x1 x1 vdd vdd pch W=4u L=1u
M4 vcm_ctrl x1 vdd vdd pch W=4u L=1u
M5 tail vbias_tail vss vss nch W=4u L=1u
* @RNL {
*   &vdd @ADD-TO $SUPPLY_NET_SET;
*   &vss @ADD-TO $GROUND_NET_SET;
*   &vbias_tail @ADD-TO $BIAS_NET_SET;
*   %dp = #M1(left) #M2(right) #M5(tail) @AS $DIFFERENTIAL_PAIR_N;
*   %mirror = #M3(ref) #M4(out) @AS $CURRENT_MIRROR_P;
*   {%dp::position %mirror} @ORDER("left-to-right");
*   #M1:d @CURRENT("in"); #M1:s @CURRENT("out");
*   #M2:d @CURRENT("in"); #M2:s @CURRENT("out");
*   #M5:d @CURRENT("in"); #M5:s @CURRENT("out");
*   #M3:s @CURRENT("in"); #M3:d @CURRENT("out");
*   #M4:s @CURRENT("in"); #M4:d @CURRENT("out");
*   %nets = # @SELECT-NET;
*   %nets @ROUTE-NET;
*   $PORT_LIST @ATTACH;
* }
.ends cmfb_continuous_time
.end

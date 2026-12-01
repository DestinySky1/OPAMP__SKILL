* Continuous-time CMFB sensing amplifier.
* R1/R2 average the differential outputs; M1/M2 compare sensed common-mode with VCM_REF.
* VCM_CTRL is the error-amplifier output and must drive the selected OTA common-mode actuator.
* Reference topology only: values and W/L are illustrative, not a PDK design.
* @RNL(type="header") { @VERSION("0.4"); @USE-PACKAGE(name="rnl-std-all", version="0.4");}
.model nch nmos level=1
.model pch pmos level=1
.subckt cmfb_continuous_time vop von vcm_ref vcm_ctrl vdd vss vbias_tail
R1 vop vcm_sense 100k
R2 von vcm_sense 100k
M1 x1 vcm_sense tail vss nch W=2u L=1u
M2 x2 vcm_ref tail vss nch W=2u L=1u
M3 x1 x1 vdd vdd pch W=4u L=1u
M4 vcm_ctrl x1 vdd vdd pch W=4u L=1u
M5 tail vbias_tail vss vss nch W=4u L=1u
* @RNL {
*   &vdd @ADD-TO $SUPPLY_NET_SET;
*   &vss @ADD-TO $GROUND_NET_SET;
*   &vbias_tail @ADD-TO $BIAS_NET_SET;
*   %dp = #M1(left) #M2(right) #M5(tail) @AS $DIFFERENTIAL_PAIR_N;
*   %mirror = #M3(ref) #M4(out) @AS $CURRENT_MIRROR_P;
*   {%dp %mirror #R1 #R2} @GROUP;
*   %nets = # @SELECT-NET;
*   %nets @ROUTE-NET;
*   $PORT_LIST @ATTACH;
* }
.ends cmfb_continuous_time
.end

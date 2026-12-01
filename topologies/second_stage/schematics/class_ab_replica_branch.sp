* Replica output branch for a complementary common-source Class-AB stage.
* VSENSE allows the replica branch current to be measured by the simulator.
* VGP_REP/VGN_REP are driven by an external bias servo / floating level shifter.
* This is the replica branch only, not a complete error amplifier or bias servo.
* Reference topology only: W/L values are illustrative and must be PDK-sized.
* @RNL(type="header") { @VERSION("0.4"); @USE-PACKAGE(name="rnl-std-all", version="0.4");}
.model nch nmos level=1
.model pch pmos level=1
.subckt class_ab_replica_branch vgp_rep vgn_rep repout vdd vss
VSENSE vdd vdd_rep 0
MPR repout vgp_rep vdd_rep vdd pch W=4u L=0.5u
MNR repout vgn_rep vss vss nch W=2u L=0.5u
* @RNL {
*   &vdd @ADD-TO $SUPPLY_NET_SET;
*   &vss @ADD-TO $GROUND_NET_SET;
*   %branch = {#VSENSE #MPR #MNR} @AS $BRANCH;
*   %nets = # @SELECT-NET;
*   %nets @ROUTE-NET;
*   $PORT_LIST @ATTACH;
* }
.ends class_ab_replica_branch
.end

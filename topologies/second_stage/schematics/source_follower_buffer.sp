* NMOS source follower with a current-sink bias load.
* This is a buffer reference cell; it is not a high-voltage-gain common-source stage.
* Reference topology only: W/L values are drawing placeholders, not a PDK design.
* @RNL(type="header") { @VERSION("0.4"); @USE-PACKAGE(name="rnl-std-all", version="0.4");}
.model nch nmos level=1
.subckt source_follower in out vdd vss vbias_sink
M1 out in vdd vss nch W=12u L=1u
M2 out vbias_sink vss vss nch W=4u L=1u
* @RNL {
*   &vdd @ADD-TO $SUPPLY_NET_SET;
*   &vss @ADD-TO $GROUND_NET_SET;
*   &vbias_sink @ADD-TO $BIAS_NET_SET;
*   %branch = {#M1 #M2} @AS $BRANCH;
*   %nets = # @SELECT-NET;
*   %nets @ROUTE-NET;
*   $PORT_LIST @ATTACH;
* }
.ends source_follower
.end

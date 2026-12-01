* <TOPOLOGY NAME> — RNL 0.4 schematic template.
* Electrical connectivity must be written in SPICE lines below.
* Replace all generic model cards and placeholder dimensions with target PDK devices before simulation.
* @RNL(type="header") { @VERSION("0.4"); @USE-PACKAGE(name="rnl-std-all", version="0.4");}
.model nch nmos level=1
.model pch pmos level=1
.subckt topology_template in out vdd vss vbias
* M1 drain gate source bulk model W=... L=...
* RNL records below affect only schematic semantics and drawing.
* @RNL {
*   &vdd @ADD-TO $SUPPLY_NET_SET;
*   &vss @ADD-TO $GROUND_NET_SET;
*   &vbias @ADD-TO $BIAS_NET_SET;
*   %nets = # @SELECT-NET;
*   %nets @ROUTE-NET;
*   $PORT_LIST @ATTACH;
* }
.ends topology_template
.end

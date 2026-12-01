* Complementary common-source Class-AB push-pull output stage.
* VGP/VGN are supplied by a separate Class-AB bias/driver network.
* This file is the output-device core, not a complete bias generator.
* Reference topology only: W/L values are drawing placeholders, not a PDK design.
* @RNL(type="header") { @VERSION("0.4"); @USE-PACKAGE(name="rnl-std-all", version="0.4");}
.model nch nmos level=1
.model pch pmos level=1
.subckt class_ab_common_source vgp vgn out vdd vss
MPU out vgp vdd vdd pch W=40u L=0.5u
MND out vgn vss vss nch W=20u L=0.5u
* @RNL {
*   &vdd @ADD-TO $SUPPLY_NET_SET;
*   &vss @ADD-TO $GROUND_NET_SET;
*   %nets = # @SELECT-NET;
*   %nets @ROUTE-NET;
*   $PORT_LIST @ATTACH;
* }
.ends class_ab_common_source
.end

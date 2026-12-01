* Fully differential series-Rz Miller compensation network.
* Connect XOP/XON to the first-stage outputs and OUTP/OUTN to the second-stage outputs.
* Values are illustrative placeholders; derive Cc/Rz from the actual loop model.
* @RNL(type="header") { @VERSION("0.4"); @USE-PACKAGE(name="rnl-std-all", version="0.4");}
.subckt miller_rc_diff xop xon outp outn
CCP xop ncp 1p
RZP ncp outp 1k
CCN xon ncn 1p
RZN ncn outn 1k
* @RNL {
*   %left = {#CCP #RZP} @AS $BRANCH;
*   %right = {#CCN #RZN} @AS $BRANCH;
*   {%left %right} @ORDER("left-to-right");
*   %nets = # @SELECT-NET;
*   %nets @ROUTE-NET;
*   $PORT_LIST @ATTACH;
* }
.ends miller_rc_diff
.end

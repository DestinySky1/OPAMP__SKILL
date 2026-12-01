* Switched-capacitor CMFB common-mode sampler and error interface.
* PHI1 samples VOP/VON onto matched capacitors; PHI2 charge-shares them onto VCM_SAMP.
* EERR is an idealized error interface; the clocked actuator/loop amplifier is external.
* Values are illustrative placeholders and require sampled-data transient verification.
* @RNL(type="header") { @VERSION("0.4"); @USE-PACKAGE(name="rnl-std-all", version="0.4");}
.model swmod sw ron=10 roff=1e9 vt=0.5 vh=0.05
.subckt cmfb_switched_cap vop von vcm_ref phi1 phi2 vcm_samp vcm_err vss
S1 vop sp phi1 vss swmod
S2 von sn phi1 vss swmod
C1 sp vss 1p
C2 sn vss 1p
S3 sp vcm_samp phi2 vss swmod
S4 sn vcm_samp phi2 vss swmod
CH vcm_samp vss 2p
RLEAK vcm_samp vss 1G
EERR vcm_err vss vcm_samp vcm_ref 1
* @RNL {
*   &vss @ADD-TO $GROUND_NET_SET;
*   %nets = # @SELECT-NET;
*   %nets @ROUTE-NET;
*   $PORT_LIST @ATTACH;
* }
.ends cmfb_switched_cap
.end

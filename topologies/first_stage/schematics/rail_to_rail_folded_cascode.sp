* Rail-to-rail input folded-cascode current-summing core.
* Parallel NMOS and PMOS differential pairs share VINP/VINN.
* NMOS-pair signal currents fold through PMOS devices M8P/M9P.
* PMOS-pair signal currents fold through NMOS devices M8N/M9N.
* Both folded currents meet at OUTP/OUTN; the net branch current is balanced by M10/M12 and M11/M13.
* VBias_NTail and VBias_PTail are supplied by an external VCM-dependent gm-control network.
* VBias_PFoldSink sets the NMOS bias sinks M14N/M15N at the PMOS-input folding nodes.
* Reference topology only: W/L values are drawing placeholders, not a PDK design.
* @RNL(type="header") { @VERSION("0.4"); @USE-PACKAGE(name="rnl-std-all", version="0.4");}
.model nch nmos level=1
.model pch pmos level=1
.subckt rail_to_rail_folded_cascode vinp vinn outp outn vdd vss vbias_ntail vbias_ptail vbias_nfold vbias_pfold vbias_ncas vbias_sink vbias_npcs vbias_pfold_sink
* NMOS input pair and its PMOS folding-current sources.
M1N n1 vinp ntail vss nch W=2u L=1u
M2N n2 vinn ntail vss nch W=2u L=1u
M5N ntail vbias_ntail vss vss nch W=4u L=1u
M3P n1 vbias_npcs vdd vdd pch W=4u L=1u
M4P n2 vbias_npcs vdd vdd pch W=4u L=1u
M8P outp vbias_pfold n1 vdd pch W=2u L=1u
M9P outn vbias_pfold n2 vdd pch W=2u L=1u
* PMOS input pair and its NMOS folding cascodes with local bias sinks.
M1P p1 vinp ptail vdd pch W=2u L=1u
M2P p2 vinn ptail vdd pch W=2u L=1u
M5P ptail vbias_ptail vdd vdd pch W=4u L=1u
M8N outp vbias_nfold p1 vss nch W=2u L=1u
M9N outn vbias_nfold p2 vss nch W=2u L=1u
M14N p1 vbias_pfold_sink vss vss nch W=4u L=1u
M15N p2 vbias_pfold_sink vss vss nch W=4u L=1u
* Shared cascoded output-current sinks.
M10N outp vbias_ncas s1 vss nch W=2u L=1u
M11N outn vbias_ncas s2 vss nch W=2u L=1u
M12N s1 vbias_sink vss vss nch W=4u L=1u
M13N s2 vbias_sink vss vss nch W=4u L=1u
* @RNL {
*   &vdd @ADD-TO $SUPPLY_NET_SET;
*   &vss @ADD-TO $GROUND_NET_SET;
*   &vbias_ntail @ADD-TO $BIAS_NET_SET;
*   &vbias_ptail @ADD-TO $BIAS_NET_SET;
*   &vbias_nfold @ADD-TO $BIAS_NET_SET;
*   &vbias_pfold @ADD-TO $BIAS_NET_SET;
*   &vbias_ncas @ADD-TO $BIAS_NET_SET;
*   &vbias_sink @ADD-TO $BIAS_NET_SET;
*   &vbias_npcs @ADD-TO $BIAS_NET_SET;
*   &vbias_pfold_sink @ADD-TO $BIAS_NET_SET;
*   %npair = #M1N(left) #M2N(right) #M5N(tail) @AS $DIFFERENTIAL_PAIR_N;
*   %ppair = #M1P(left) #M2P(right) #M5P(tail) @AS $DIFFERENTIAL_PAIR_P;
*   %rr_input = %ppair(pairup) %npair(pairdown) @AS $COMPLEMENTARY_DIFFERENTIAL_PAIR;
*   %fold_n_left = #M1N(source) #M8P(cascode) #M3P(bias) @AS $FOLDED_CASCODE;
*   %fold_n_right = #M2N(source) #M9P(cascode) #M4P(bias) @AS $FOLDED_CASCODE;
*   %fold_p_left = #M1P(source) #M8N(cascode) #M14N(bias) @AS $FOLDED_CASCODE;
*   %fold_p_right = #M2P(source) #M9N(cascode) #M15N(bias) @AS $FOLDED_CASCODE;
*   %left_main = {#M3P #M8P #M10N #M12N} @AS $BRANCH;
*   %left_pfold = {#M8N #M14N} @AS $BRANCH;
*   %right_main = {#M4P #M9P #M11N #M13N} @AS $BRANCH;
*   %right_pfold = {#M9N #M15N} @AS $BRANCH;
*   {%left_main %left_pfold %rr_input %right_main %right_pfold} @ORDER("left-to-right");
*   #M1N:d @CURRENT("in"); #M1N:s @CURRENT("out");
*   #M2N:d @CURRENT("in"); #M2N:s @CURRENT("out");
*   #M5N:d @CURRENT("in"); #M5N:s @CURRENT("out");
*   #M3P:s @CURRENT("in"); #M3P:d @CURRENT("out");
*   #M4P:s @CURRENT("in"); #M4P:d @CURRENT("out");
*   #M8P:s @CURRENT("in"); #M8P:d @CURRENT("out");
*   #M9P:s @CURRENT("in"); #M9P:d @CURRENT("out");
*   #M1P:s @CURRENT("in"); #M1P:d @CURRENT("out");
*   #M2P:s @CURRENT("in"); #M2P:d @CURRENT("out");
*   #M5P:s @CURRENT("in"); #M5P:d @CURRENT("out");
*   #M8N:d @CURRENT("in"); #M8N:s @CURRENT("out");
*   #M9N:d @CURRENT("in"); #M9N:s @CURRENT("out");
*   #M14N:d @CURRENT("in"); #M14N:s @CURRENT("out");
*   #M15N:d @CURRENT("in"); #M15N:s @CURRENT("out");
*   #M10N:d @CURRENT("in"); #M10N:s @CURRENT("out");
*   #M11N:d @CURRENT("in"); #M11N:s @CURRENT("out");
*   #M12N:d @CURRENT("in"); #M12N:s @CURRENT("out");
*   #M13N:d @CURRENT("in"); #M13N:s @CURRENT("out");
*   %nets = # @SELECT-NET;
*   %nets @ROUTE-NET;
*   $PORT_LIST @ATTACH;
* }
.ends rail_to_rail_folded_cascode
.end

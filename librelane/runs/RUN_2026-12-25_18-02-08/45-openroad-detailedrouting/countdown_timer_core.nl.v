module countdown_timer_core (clk,
    pause,
    reset,
    resume,
    start,
    digit_select,
    seg);
 input clk;
 input pause;
 input reset;
 input resume;
 input start;
 output [1:0] digit_select;
 output [6:0] seg;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;
 wire _108_;
 wire _109_;
 wire _110_;
 wire _111_;
 wire _112_;
 wire _113_;
 wire _114_;
 wire _115_;
 wire _116_;
 wire _117_;
 wire _118_;
 wire _119_;
 wire _120_;
 wire _121_;
 wire _122_;
 wire _123_;
 wire _124_;
 wire _125_;
 wire _126_;
 wire _127_;
 wire _128_;
 wire _129_;
 wire _130_;
 wire _131_;
 wire _132_;
 wire _133_;
 wire _134_;
 wire _135_;
 wire _136_;
 wire _137_;
 wire _138_;
 wire _139_;
 wire _140_;
 wire _141_;
 wire _142_;
 wire _143_;
 wire _144_;
 wire _145_;
 wire _146_;
 wire _147_;
 wire _148_;
 wire _149_;
 wire _150_;
 wire _151_;
 wire _152_;
 wire _153_;
 wire _154_;
 wire _155_;
 wire _156_;
 wire _157_;
 wire _158_;
 wire _159_;
 wire _160_;
 wire _161_;
 wire _162_;
 wire _163_;
 wire _164_;
 wire _165_;
 wire _166_;
 wire _167_;
 wire _168_;
 wire _169_;
 wire _170_;
 wire _171_;
 wire _172_;
 wire _173_;
 wire _174_;
 wire _175_;
 wire _176_;
 wire _177_;
 wire _178_;
 wire _179_;
 wire _180_;
 wire _181_;
 wire _182_;
 wire _183_;
 wire _184_;
 wire _185_;
 wire _186_;
 wire _187_;
 wire _188_;
 wire _189_;
 wire _190_;
 wire _191_;
 wire _192_;
 wire _193_;
 wire _194_;
 wire _195_;
 wire _196_;
 wire _197_;
 wire _198_;
 wire _199_;
 wire _200_;
 wire _201_;
 wire _202_;
 wire _203_;
 wire _204_;
 wire _205_;
 wire _206_;
 wire _207_;
 wire _208_;
 wire _209_;
 wire _210_;
 wire _211_;
 wire _212_;
 wire _213_;
 wire _214_;
 wire _215_;
 wire _216_;
 wire _217_;
 wire _218_;
 wire _219_;
 wire _220_;
 wire _221_;
 wire _222_;
 wire _223_;
 wire _224_;
 wire _225_;
 wire _226_;
 wire _227_;
 wire _228_;
 wire _229_;
 wire _230_;
 wire _231_;
 wire _232_;
 wire _233_;
 wire _234_;
 wire _235_;
 wire _236_;
 wire _237_;
 wire _238_;
 wire _239_;
 wire _240_;
 wire _241_;
 wire _242_;
 wire _243_;
 wire _244_;
 wire _245_;
 wire _246_;
 wire _247_;
 wire _248_;
 wire _249_;
 wire _250_;
 wire _251_;
 wire _252_;
 wire _253_;
 wire _254_;
 wire _255_;
 wire _256_;
 wire _257_;
 wire _258_;
 wire _259_;
 wire _260_;
 wire _261_;
 wire _262_;
 wire _263_;
 wire _264_;
 wire _265_;
 wire _266_;
 wire _267_;
 wire _268_;
 wire _269_;
 wire _270_;
 wire _271_;
 wire _272_;
 wire _273_;
 wire _274_;
 wire _275_;
 wire _276_;
 wire _277_;
 wire _278_;
 wire _279_;
 wire _280_;
 wire _281_;
 wire _282_;
 wire _283_;
 wire _284_;
 wire _285_;
 wire _286_;
 wire _287_;
 wire _288_;
 wire _289_;
 wire _290_;
 wire _291_;
 wire _292_;
 wire _293_;
 wire _294_;
 wire _295_;
 wire _296_;
 wire _297_;
 wire _298_;
 wire _299_;
 wire _300_;
 wire _301_;
 wire _302_;
 wire _303_;
 wire _304_;
 wire _305_;
 wire _306_;
 wire _307_;
 wire _308_;
 wire _309_;
 wire _310_;
 wire _311_;
 wire _312_;
 wire _313_;
 wire _314_;
 wire _315_;
 wire _316_;
 wire _317_;
 wire _318_;
 wire _319_;
 wire _320_;
 wire _321_;
 wire _322_;
 wire _323_;
 wire _324_;
 wire _325_;
 wire _326_;
 wire _327_;
 wire _328_;
 wire _329_;
 wire _330_;
 wire _331_;
 wire _332_;
 wire _333_;
 wire _334_;
 wire _335_;
 wire _336_;
 wire _337_;
 wire _338_;
 wire _339_;
 wire _340_;
 wire _341_;
 wire _342_;
 wire _343_;
 wire _344_;
 wire _345_;
 wire _346_;
 wire _347_;
 wire _348_;
 wire _349_;
 wire _350_;
 wire _351_;
 wire _352_;
 wire _353_;
 wire _354_;
 wire _355_;
 wire _356_;
 wire _357_;
 wire _358_;
 wire _359_;
 wire _360_;
 wire _361_;
 wire _362_;
 wire _363_;
 wire _364_;
 wire _365_;
 wire _366_;
 wire _367_;
 wire _368_;
 wire _369_;
 wire _370_;
 wire _371_;
 wire _372_;
 wire _373_;
 wire _374_;
 wire _375_;
 wire _376_;
 wire _377_;
 wire _378_;
 wire _379_;
 wire _380_;
 wire _381_;
 wire _382_;
 wire _383_;
 wire clknet_0_clk;
 wire \count[0] ;
 wire \count[1] ;
 wire \count[2] ;
 wire \count[3] ;
 wire \count[4] ;
 wire \count[5] ;
 wire net5;
 wire net6;
 wire net1;
 wire pause_pulse;
 wire net2;
 wire reset_ff1;
 wire reset_sync;
 wire net3;
 wire resume_pulse;
 wire scan_toggle;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net4;
 wire start_pulse;
 wire \u_pause.button_level ;
 wire \u_pause.debounce_count[0] ;
 wire \u_pause.debounce_count[10] ;
 wire \u_pause.debounce_count[11] ;
 wire \u_pause.debounce_count[12] ;
 wire \u_pause.debounce_count[13] ;
 wire \u_pause.debounce_count[14] ;
 wire \u_pause.debounce_count[15] ;
 wire \u_pause.debounce_count[16] ;
 wire \u_pause.debounce_count[1] ;
 wire \u_pause.debounce_count[2] ;
 wire \u_pause.debounce_count[3] ;
 wire \u_pause.debounce_count[4] ;
 wire \u_pause.debounce_count[5] ;
 wire \u_pause.debounce_count[6] ;
 wire \u_pause.debounce_count[7] ;
 wire \u_pause.debounce_count[8] ;
 wire \u_pause.debounce_count[9] ;
 wire \u_pause.sync_ff1 ;
 wire \u_pause.sync_ff2 ;
 wire \u_resume.button_level ;
 wire \u_resume.debounce_count[0] ;
 wire \u_resume.debounce_count[10] ;
 wire \u_resume.debounce_count[11] ;
 wire \u_resume.debounce_count[12] ;
 wire \u_resume.debounce_count[13] ;
 wire \u_resume.debounce_count[14] ;
 wire \u_resume.debounce_count[15] ;
 wire \u_resume.debounce_count[16] ;
 wire \u_resume.debounce_count[1] ;
 wire \u_resume.debounce_count[2] ;
 wire \u_resume.debounce_count[3] ;
 wire \u_resume.debounce_count[4] ;
 wire \u_resume.debounce_count[5] ;
 wire \u_resume.debounce_count[6] ;
 wire \u_resume.debounce_count[7] ;
 wire \u_resume.debounce_count[8] ;
 wire \u_resume.debounce_count[9] ;
 wire \u_resume.sync_ff1 ;
 wire \u_resume.sync_ff2 ;
 wire \u_start.button_level ;
 wire \u_start.debounce_count[0] ;
 wire \u_start.debounce_count[10] ;
 wire \u_start.debounce_count[11] ;
 wire \u_start.debounce_count[12] ;
 wire \u_start.debounce_count[13] ;
 wire \u_start.debounce_count[14] ;
 wire \u_start.debounce_count[15] ;
 wire \u_start.debounce_count[16] ;
 wire \u_start.debounce_count[1] ;
 wire \u_start.debounce_count[2] ;
 wire \u_start.debounce_count[3] ;
 wire \u_start.debounce_count[4] ;
 wire \u_start.debounce_count[5] ;
 wire \u_start.debounce_count[6] ;
 wire \u_start.debounce_count[7] ;
 wire \u_start.debounce_count[8] ;
 wire \u_start.debounce_count[9] ;
 wire \u_start.sync_ff1 ;
 wire \u_start.sync_ff2 ;
 wire \u_timer.load ;
 wire \u_timer.u_clock.scan_count[0] ;
 wire \u_timer.u_clock.scan_count[10] ;
 wire \u_timer.u_clock.scan_count[11] ;
 wire \u_timer.u_clock.scan_count[12] ;
 wire \u_timer.u_clock.scan_count[1] ;
 wire \u_timer.u_clock.scan_count[2] ;
 wire \u_timer.u_clock.scan_count[3] ;
 wire \u_timer.u_clock.scan_count[4] ;
 wire \u_timer.u_clock.scan_count[5] ;
 wire \u_timer.u_clock.scan_count[6] ;
 wire \u_timer.u_clock.scan_count[7] ;
 wire \u_timer.u_clock.scan_count[8] ;
 wire \u_timer.u_clock.scan_count[9] ;
 wire \u_timer.u_clock.sec_count[0] ;
 wire \u_timer.u_clock.sec_count[10] ;
 wire \u_timer.u_clock.sec_count[11] ;
 wire \u_timer.u_clock.sec_count[12] ;
 wire \u_timer.u_clock.sec_count[13] ;
 wire \u_timer.u_clock.sec_count[14] ;
 wire \u_timer.u_clock.sec_count[15] ;
 wire \u_timer.u_clock.sec_count[16] ;
 wire \u_timer.u_clock.sec_count[17] ;
 wire \u_timer.u_clock.sec_count[18] ;
 wire \u_timer.u_clock.sec_count[19] ;
 wire \u_timer.u_clock.sec_count[1] ;
 wire \u_timer.u_clock.sec_count[20] ;
 wire \u_timer.u_clock.sec_count[21] ;
 wire \u_timer.u_clock.sec_count[22] ;
 wire \u_timer.u_clock.sec_count[23] ;
 wire \u_timer.u_clock.sec_count[2] ;
 wire \u_timer.u_clock.sec_count[3] ;
 wire \u_timer.u_clock.sec_count[4] ;
 wire \u_timer.u_clock.sec_count[5] ;
 wire \u_timer.u_clock.sec_count[6] ;
 wire \u_timer.u_clock.sec_count[7] ;
 wire \u_timer.u_clock.sec_count[8] ;
 wire \u_timer.u_clock.sec_count[9] ;
 wire \u_timer.u_fsm.state[1] ;
 wire \u_timer.u_fsm.state[2] ;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net20;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net;
 wire clknet_1_0_0_clk;
 wire clknet_1_1_0_clk;
 wire clknet_2_0_0_clk;
 wire clknet_2_1_0_clk;
 wire clknet_2_2_0_clk;
 wire clknet_2_3_0_clk;
 wire clknet_4_0_0_clk;
 wire clknet_4_1_0_clk;
 wire clknet_4_2_0_clk;
 wire clknet_4_3_0_clk;
 wire clknet_4_4_0_clk;
 wire clknet_4_5_0_clk;
 wire clknet_4_6_0_clk;
 wire clknet_4_7_0_clk;
 wire clknet_4_8_0_clk;
 wire clknet_4_9_0_clk;
 wire clknet_4_10_0_clk;
 wire clknet_4_11_0_clk;
 wire clknet_4_12_0_clk;
 wire clknet_4_13_0_clk;
 wire clknet_4_14_0_clk;
 wire clknet_4_15_0_clk;
 wire net28;
 wire net29;
 wire net30;
 wire net31;
 wire net32;
 wire net33;
 wire net34;
 wire net35;
 wire net36;
 wire net37;
 wire net38;
 wire net39;
 wire net40;
 wire net41;
 wire net42;
 wire net43;
 wire net44;
 wire net45;
 wire net46;
 wire net47;
 wire net48;
 wire net49;
 wire net50;
 wire net51;
 wire net52;
 wire net53;
 wire net54;
 wire net55;
 wire net56;
 wire net57;
 wire net58;
 wire net59;
 wire net60;
 wire net61;
 wire net62;
 wire net63;
 wire net64;
 wire net65;
 wire net66;
 wire net67;
 wire net68;
 wire net69;
 wire net70;
 wire net71;
 wire net72;
 wire net73;
 wire net74;
 wire net75;
 wire net76;
 wire net77;
 wire net78;
 wire net79;
 wire net80;
 wire net81;
 wire net82;
 wire net83;
 wire net84;
 wire net85;
 wire net86;
 wire net87;
 wire net88;
 wire net89;
 wire net90;
 wire net91;
 wire net92;
 wire net93;
 wire net94;
 wire net95;
 wire net96;
 wire net97;
 wire net98;
 wire net99;
 wire net100;
 wire net101;
 wire net102;
 wire net103;
 wire net104;
 wire net105;
 wire net106;
 wire net107;
 wire net108;
 wire net109;
 wire net110;
 wire net111;
 wire net112;
 wire net113;
 wire net114;
 wire net115;
 wire net116;
 wire net117;
 wire net118;
 wire net119;
 wire net120;
 wire net121;
 wire net122;
 wire net123;
 wire net124;
 wire net125;
 wire net126;
 wire net127;
 wire net128;
 wire net129;
 wire net130;
 wire net131;
 wire net132;
 wire net133;
 wire net134;
 wire net135;
 wire net136;
 wire net137;
 wire net138;
 wire net139;
 wire net140;
 wire net141;
 wire net142;
 wire net143;
 wire net144;
 wire net145;

 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_43 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_53 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Left_54 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Right_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Left_55 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Right_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Left_56 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Right_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Left_57 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Right_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Left_58 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Right_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Left_59 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Right_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Left_60 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Right_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Left_61 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Right_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Left_62 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Right_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_44 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Left_63 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Right_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Left_64 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Right_21 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Left_65 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Right_22 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Left_66 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Right_23 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Left_67 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Right_24 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Left_68 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Right_25 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Left_69 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Right_26 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Left_70 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Right_27 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_28_Left_71 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_28_Right_28 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_29_Left_72 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_29_Right_29 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_45 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_30_Left_73 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_30_Right_30 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_31_Left_74 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_31_Right_31 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_32_Left_75 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_32_Right_32 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_33_Left_76 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_33_Right_33 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_34_Left_77 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_34_Right_34 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_35_Left_78 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_35_Right_35 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_36_Left_79 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_36_Right_36 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_37_Left_80 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_37_Right_37 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_38_Left_81 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_38_Right_38 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_39_Left_82 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_39_Right_39 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_46 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_40_Left_83 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_40_Right_40 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_41_Left_84 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_41_Right_41 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_42_Left_85 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_42_Right_42 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_47 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_48 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_49 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_50 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_51 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_52 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_86 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_87 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_88 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_89 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_90 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_91 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_92 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_93 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_94 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_135 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_136 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_137 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_138 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_139 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_140 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_141 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_142 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_143 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_144 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_145 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_146 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_147 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_148 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_149 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_150 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_151 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_152 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_153 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_154 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_155 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_156 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_157 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_158 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_159 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_160 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_161 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_162 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_163 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_164 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_165 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_166 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_167 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_168 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_169 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_170 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_171 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_172 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_173 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_174 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_175 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_176 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_177 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_178 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_179 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_95 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_96 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_97 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_98 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_180 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_181 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_182 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_183 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_184 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_185 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_186 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_187 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_188 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_189 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_190 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_191 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_192 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_193 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_194 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_195 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_196 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_197 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_198 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_199 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_200 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_201 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_202 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_203 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_204 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_205 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_206 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_207 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_208 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_209 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_210 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_211 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_212 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_213 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_214 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_215 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_216 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_217 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_218 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_219 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_220 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_221 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_222 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_223 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_224 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_100 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_101 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_102 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_103 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_99 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_225 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_226 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_227 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_228 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_229 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_230 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_231 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_232 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_233 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_234 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_235 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_236 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_237 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_238 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_239 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_240 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_241 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_242 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_243 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_244 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_245 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_246 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_247 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_248 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_249 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_250 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_251 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_252 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_253 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_254 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_255 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_256 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_257 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_258 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_259 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_260 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_261 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_262 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_263 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_264 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_265 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_266 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_267 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_268 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_269 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_104 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_105 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_106 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_107 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_270 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_271 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_272 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_273 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_274 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_275 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_276 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_277 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_278 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_279 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_280 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_281 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_282 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_283 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_284 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_285 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_286 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_287 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_108 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_109 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_110 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_111 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_112 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_113 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_114 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_115 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_116 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_117 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_118 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_119 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_120 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_121 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_122 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_123 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_124 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_125 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_126 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_127 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_128 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_129 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_130 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_131 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_132 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_133 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_134 ();
 sky130_fd_sc_hd__inv_2 _385_ (.A(net24),
    .Y(net6));
 sky130_fd_sc_hd__inv_2 _386_ (.A(net109),
    .Y(_112_));
 sky130_fd_sc_hd__inv_2 _387_ (.A(net100),
    .Y(_113_));
 sky130_fd_sc_hd__inv_2 _388_ (.A(net115),
    .Y(_114_));
 sky130_fd_sc_hd__inv_2 _389_ (.A(\count[5] ),
    .Y(_115_));
 sky130_fd_sc_hd__inv_2 _390_ (.A(\count[4] ),
    .Y(_116_));
 sky130_fd_sc_hd__inv_2 _391_ (.A(\count[3] ),
    .Y(_117_));
 sky130_fd_sc_hd__inv_2 _392_ (.A(net26),
    .Y(_118_));
 sky130_fd_sc_hd__inv_2 _393_ (.A(reset_sync),
    .Y(_119_));
 sky130_fd_sc_hd__inv_2 _394_ (.A(net2),
    .Y(_003_));
 sky130_fd_sc_hd__and2b_2 _395_ (.A_N(pause_pulse),
    .B(\u_timer.u_fsm.state[2] ),
    .X(_120_));
 sky130_fd_sc_hd__or3_2 _396_ (.A(\count[5] ),
    .B(\count[3] ),
    .C(net25),
    .X(_121_));
 sky130_fd_sc_hd__or2_2 _397_ (.A(net26),
    .B(_121_),
    .X(_122_));
 sky130_fd_sc_hd__nor2_2 _398_ (.A(net25),
    .B(net26),
    .Y(_123_));
 sky130_fd_sc_hd__or3_2 _399_ (.A(\count[3] ),
    .B(net25),
    .C(net26),
    .X(_124_));
 sky130_fd_sc_hd__or2_2 _400_ (.A(\count[5] ),
    .B(\count[4] ),
    .X(_125_));
 sky130_fd_sc_hd__nor2_2 _401_ (.A(_124_),
    .B(_125_),
    .Y(_126_));
 sky130_fd_sc_hd__and4bb_2 _402_ (.A_N(reset_sync),
    .B_N(pause_pulse),
    .C(\u_timer.u_fsm.state[2] ),
    .D(\u_timer.u_clock.sec_count[0] ),
    .X(_127_));
 sky130_fd_sc_hd__inv_2 _403_ (.A(_127_),
    .Y(_128_));
 sky130_fd_sc_hd__and2_2 _404_ (.A(\u_timer.u_clock.sec_count[2] ),
    .B(\u_timer.u_clock.sec_count[1] ),
    .X(_129_));
 sky130_fd_sc_hd__and2_2 _405_ (.A(\u_timer.u_clock.sec_count[1] ),
    .B(_127_),
    .X(_130_));
 sky130_fd_sc_hd__and3_2 _406_ (.A(\u_timer.u_clock.sec_count[3] ),
    .B(_127_),
    .C(_129_),
    .X(_131_));
 sky130_fd_sc_hd__and2_2 _407_ (.A(\u_timer.u_clock.sec_count[5] ),
    .B(\u_timer.u_clock.sec_count[4] ),
    .X(_132_));
 sky130_fd_sc_hd__and4_2 _408_ (.A(\u_timer.u_clock.sec_count[3] ),
    .B(_127_),
    .C(_129_),
    .D(_132_),
    .X(_133_));
 sky130_fd_sc_hd__nand2_2 _409_ (.A(_131_),
    .B(_132_),
    .Y(_134_));
 sky130_fd_sc_hd__and2_2 _410_ (.A(net101),
    .B(\u_timer.u_clock.sec_count[19] ),
    .X(_135_));
 sky130_fd_sc_hd__and3_2 _411_ (.A(\u_timer.u_clock.sec_count[23] ),
    .B(\u_timer.u_clock.sec_count[20] ),
    .C(\u_timer.u_clock.sec_count[19] ),
    .X(_136_));
 sky130_fd_sc_hd__or4b_2 _412_ (.A(\u_timer.u_clock.sec_count[22] ),
    .B(\u_timer.u_clock.sec_count[21] ),
    .C(\u_timer.u_clock.sec_count[18] ),
    .D_N(_136_),
    .X(_137_));
 sky130_fd_sc_hd__or4bb_2 _413_ (.A(\u_timer.u_clock.sec_count[8] ),
    .B(\u_timer.u_clock.sec_count[7] ),
    .C_N(\u_timer.u_clock.sec_count[6] ),
    .D_N(\u_timer.u_clock.sec_count[9] ),
    .X(_138_));
 sky130_fd_sc_hd__or4bb_2 _414_ (.A(\u_timer.u_clock.sec_count[13] ),
    .B(\u_timer.u_clock.sec_count[11] ),
    .C_N(\u_timer.u_clock.sec_count[10] ),
    .D_N(\u_timer.u_clock.sec_count[12] ),
    .X(_139_));
 sky130_fd_sc_hd__or4b_2 _415_ (.A(\u_timer.u_clock.sec_count[16] ),
    .B(\u_timer.u_clock.sec_count[14] ),
    .C(_138_),
    .D_N(\u_timer.u_clock.sec_count[15] ),
    .X(_140_));
 sky130_fd_sc_hd__or4_2 _416_ (.A(\u_timer.u_clock.sec_count[17] ),
    .B(_137_),
    .C(_139_),
    .D(_140_),
    .X(_141_));
 sky130_fd_sc_hd__or3_2 _417_ (.A(\u_timer.load ),
    .B(_134_),
    .C(_141_),
    .X(_142_));
 sky130_fd_sc_hd__and2_2 _418_ (.A(\count[0] ),
    .B(_142_),
    .X(_143_));
 sky130_fd_sc_hd__o31a_2 _419_ (.A1(\count[4] ),
    .A2(_122_),
    .A3(_143_),
    .B1(_120_),
    .X(_144_));
 sky130_fd_sc_hd__a22o_2 _420_ (.A1(net80),
    .A2(\u_timer.u_fsm.state[1] ),
    .B1(net29),
    .B2(\u_timer.load ),
    .X(_145_));
 sky130_fd_sc_hd__o21a_2 _421_ (.A1(_144_),
    .A2(net81),
    .B1(net23),
    .X(_002_));
 sky130_fd_sc_hd__and2b_2 _422_ (.A_N(resume_pulse),
    .B(\u_timer.u_fsm.state[1] ),
    .X(_146_));
 sky130_fd_sc_hd__o311a_2 _423_ (.A1(\count[0] ),
    .A2(_124_),
    .A3(_125_),
    .B1(net103),
    .C1(\u_timer.u_fsm.state[2] ),
    .X(_147_));
 sky130_fd_sc_hd__o21a_2 _424_ (.A1(_146_),
    .A2(net104),
    .B1(net23),
    .X(_001_));
 sky130_fd_sc_hd__nor2_2 _425_ (.A(reset_sync),
    .B(\u_timer.load ),
    .Y(_148_));
 sky130_fd_sc_hd__or2_2 _426_ (.A(reset_sync),
    .B(\u_timer.load ),
    .X(_149_));
 sky130_fd_sc_hd__a21oi_2 _427_ (.A1(_119_),
    .A2(net29),
    .B1(net21),
    .Y(_000_));
 sky130_fd_sc_hd__nand2_2 _428_ (.A(\count[3] ),
    .B(net25),
    .Y(_150_));
 sky130_fd_sc_hd__and2_2 _429_ (.A(\count[5] ),
    .B(\count[4] ),
    .X(_151_));
 sky130_fd_sc_hd__and3_2 _430_ (.A(\count[3] ),
    .B(net25),
    .C(_151_),
    .X(_152_));
 sky130_fd_sc_hd__o21ai_2 _431_ (.A1(\count[4] ),
    .A2(\count[3] ),
    .B1(\count[5] ),
    .Y(_153_));
 sky130_fd_sc_hd__a31o_2 _432_ (.A1(_121_),
    .A2(_125_),
    .A3(_153_),
    .B1(_152_),
    .X(_154_));
 sky130_fd_sc_hd__a41oi_2 _433_ (.A1(\count[4] ),
    .A2(\count[3] ),
    .A3(net25),
    .A4(net26),
    .B1(\count[5] ),
    .Y(_155_));
 sky130_fd_sc_hd__nand2b_2 _434_ (.A_N(_155_),
    .B(_153_),
    .Y(_156_));
 sky130_fd_sc_hd__nand2_2 _435_ (.A(_124_),
    .B(_151_),
    .Y(_157_));
 sky130_fd_sc_hd__and2_2 _436_ (.A(_124_),
    .B(_151_),
    .X(_158_));
 sky130_fd_sc_hd__o21a_2 _437_ (.A1(net25),
    .A2(net26),
    .B1(\count[3] ),
    .X(_159_));
 sky130_fd_sc_hd__o21ai_2 _438_ (.A1(net25),
    .A2(net26),
    .B1(\count[3] ),
    .Y(_160_));
 sky130_fd_sc_hd__mux2_1 _439_ (.A0(_160_),
    .A1(_121_),
    .S(_125_),
    .X(_161_));
 sky130_fd_sc_hd__a31o_2 _440_ (.A1(_156_),
    .A2(_157_),
    .A3(_161_),
    .B1(_152_),
    .X(_162_));
 sky130_fd_sc_hd__nand2_2 _441_ (.A(net27),
    .B(_162_),
    .Y(_163_));
 sky130_fd_sc_hd__o21a_2 _442_ (.A1(net27),
    .A2(_162_),
    .B1(net24),
    .X(_164_));
 sky130_fd_sc_hd__a2bb2o_2 _443_ (.A1_N(net24),
    .A2_N(_154_),
    .B1(_163_),
    .B2(_164_),
    .X(_165_));
 sky130_fd_sc_hd__inv_2 _444_ (.A(_165_),
    .Y(_166_));
 sky130_fd_sc_hd__a21o_2 _445_ (.A1(_121_),
    .A2(_125_),
    .B1(_118_),
    .X(_167_));
 sky130_fd_sc_hd__o221a_2 _446_ (.A1(_115_),
    .A2(net27),
    .B1(_125_),
    .B2(_159_),
    .C1(_153_),
    .X(_168_));
 sky130_fd_sc_hd__nand2_2 _447_ (.A(_167_),
    .B(_168_),
    .Y(_169_));
 sky130_fd_sc_hd__xnor2_2 _448_ (.A(net25),
    .B(_169_),
    .Y(_170_));
 sky130_fd_sc_hd__a311o_2 _449_ (.A1(_117_),
    .A2(\count[2] ),
    .A3(net27),
    .B1(_116_),
    .C1(_115_),
    .X(_171_));
 sky130_fd_sc_hd__o221a_2 _450_ (.A1(_158_),
    .A2(_170_),
    .B1(_171_),
    .B2(_123_),
    .C1(net24),
    .X(_172_));
 sky130_fd_sc_hd__o21bai_2 _451_ (.A1(net24),
    .A2(_153_),
    .B1_N(_172_),
    .Y(_173_));
 sky130_fd_sc_hd__nand2_2 _452_ (.A(net24),
    .B(\count[0] ),
    .Y(_174_));
 sky130_fd_sc_hd__o21a_2 _453_ (.A1(_165_),
    .A2(_174_),
    .B1(_173_),
    .X(_175_));
 sky130_fd_sc_hd__nor2_2 _454_ (.A(_165_),
    .B(_173_),
    .Y(_176_));
 sky130_fd_sc_hd__o21ai_2 _455_ (.A1(_123_),
    .A2(_125_),
    .B1(_122_),
    .Y(_177_));
 sky130_fd_sc_hd__a31o_2 _456_ (.A1(_121_),
    .A2(_125_),
    .A3(_150_),
    .B1(_177_),
    .X(_178_));
 sky130_fd_sc_hd__a311o_2 _457_ (.A1(\count[2] ),
    .A2(net27),
    .A3(_178_),
    .B1(_155_),
    .C1(_151_),
    .X(_179_));
 sky130_fd_sc_hd__o2bb2a_2 _458_ (.A1_N(_155_),
    .A2_N(_178_),
    .B1(_115_),
    .B2(_117_),
    .X(_180_));
 sky130_fd_sc_hd__a22o_2 _459_ (.A1(net27),
    .A2(_151_),
    .B1(_179_),
    .B2(_180_),
    .X(_181_));
 sky130_fd_sc_hd__o21ai_2 _460_ (.A1(_117_),
    .A2(\count[2] ),
    .B1(_158_),
    .Y(_182_));
 sky130_fd_sc_hd__and3_2 _461_ (.A(net24),
    .B(_181_),
    .C(_182_),
    .X(_183_));
 sky130_fd_sc_hd__or3_2 _462_ (.A(_175_),
    .B(_176_),
    .C(_183_),
    .X(net7));
 sky130_fd_sc_hd__o21ai_2 _463_ (.A1(scan_toggle),
    .A2(_162_),
    .B1(_174_),
    .Y(_184_));
 sky130_fd_sc_hd__nor2_2 _464_ (.A(_173_),
    .B(_184_),
    .Y(_185_));
 sky130_fd_sc_hd__a211o_2 _465_ (.A1(_165_),
    .A2(_185_),
    .B1(_183_),
    .C1(_175_),
    .X(net8));
 sky130_fd_sc_hd__a21oi_2 _466_ (.A1(_165_),
    .A2(_173_),
    .B1(_184_),
    .Y(net9));
 sky130_fd_sc_hd__nor3_2 _467_ (.A(_176_),
    .B(_183_),
    .C(_185_),
    .Y(_186_));
 sky130_fd_sc_hd__o21ai_2 _468_ (.A1(_166_),
    .A2(_184_),
    .B1(_173_),
    .Y(_187_));
 sky130_fd_sc_hd__a21o_2 _469_ (.A1(_166_),
    .A2(_184_),
    .B1(_187_),
    .X(net12));
 sky130_fd_sc_hd__nand2_2 _470_ (.A(_186_),
    .B(net12),
    .Y(net10));
 sky130_fd_sc_hd__nand2_2 _471_ (.A(_166_),
    .B(_185_),
    .Y(net11));
 sky130_fd_sc_hd__nand2_2 _472_ (.A(_186_),
    .B(_187_),
    .Y(net13));
 sky130_fd_sc_hd__nand2_2 _473_ (.A(net95),
    .B(\u_timer.u_clock.scan_count[1] ),
    .Y(_188_));
 sky130_fd_sc_hd__and3_2 _474_ (.A(\u_timer.u_clock.scan_count[0] ),
    .B(\u_timer.u_clock.scan_count[1] ),
    .C(\u_timer.u_clock.scan_count[2] ),
    .X(_189_));
 sky130_fd_sc_hd__or3b_2 _475_ (.A(\u_timer.u_clock.scan_count[10] ),
    .B(\u_timer.u_clock.scan_count[11] ),
    .C_N(\u_timer.u_clock.scan_count[12] ),
    .X(_190_));
 sky130_fd_sc_hd__and4bb_2 _476_ (.A_N(\u_timer.u_clock.scan_count[4] ),
    .B_N(\u_timer.u_clock.scan_count[5] ),
    .C(\u_timer.u_clock.scan_count[7] ),
    .D(\u_timer.u_clock.scan_count[9] ),
    .X(_191_));
 sky130_fd_sc_hd__and4bb_2 _477_ (.A_N(_190_),
    .B_N(\u_timer.u_clock.scan_count[3] ),
    .C(_189_),
    .D(_191_),
    .X(_192_));
 sky130_fd_sc_hd__and3b_2 _478_ (.A_N(\u_timer.u_clock.scan_count[6] ),
    .B(\u_timer.u_clock.scan_count[8] ),
    .C(_192_),
    .X(_193_));
 sky130_fd_sc_hd__nor2_2 _479_ (.A(reset_sync),
    .B(_193_),
    .Y(_194_));
 sky130_fd_sc_hd__a21oi_2 _480_ (.A1(\u_timer.u_clock.scan_count[0] ),
    .A2(\u_timer.u_clock.scan_count[1] ),
    .B1(net57),
    .Y(_195_));
 sky130_fd_sc_hd__nor3_2 _481_ (.A(reset_sync),
    .B(_189_),
    .C(net58),
    .Y(_005_));
 sky130_fd_sc_hd__xor2_2 _482_ (.A(\u_timer.u_clock.scan_count[3] ),
    .B(_189_),
    .X(_196_));
 sky130_fd_sc_hd__and2_2 _483_ (.A(net20),
    .B(_196_),
    .X(_006_));
 sky130_fd_sc_hd__nand3_2 _484_ (.A(\u_timer.u_clock.scan_count[3] ),
    .B(net126),
    .C(_189_),
    .Y(_197_));
 sky130_fd_sc_hd__a21o_2 _485_ (.A1(\u_timer.u_clock.scan_count[3] ),
    .A2(_189_),
    .B1(\u_timer.u_clock.scan_count[4] ),
    .X(_198_));
 sky130_fd_sc_hd__and3_2 _486_ (.A(net20),
    .B(_197_),
    .C(_198_),
    .X(_007_));
 sky130_fd_sc_hd__and4_2 _487_ (.A(\u_timer.u_clock.scan_count[3] ),
    .B(\u_timer.u_clock.scan_count[4] ),
    .C(\u_timer.u_clock.scan_count[5] ),
    .D(_189_),
    .X(_199_));
 sky130_fd_sc_hd__a31o_2 _488_ (.A1(\u_timer.u_clock.scan_count[3] ),
    .A2(\u_timer.u_clock.scan_count[4] ),
    .A3(_189_),
    .B1(net121),
    .X(_200_));
 sky130_fd_sc_hd__and3b_2 _489_ (.A_N(_199_),
    .B(_200_),
    .C(net20),
    .X(_008_));
 sky130_fd_sc_hd__a21boi_2 _490_ (.A1(net79),
    .A2(_199_),
    .B1_N(net20),
    .Y(_201_));
 sky130_fd_sc_hd__o21a_2 _491_ (.A1(net79),
    .A2(_199_),
    .B1(_201_),
    .X(_009_));
 sky130_fd_sc_hd__a21o_2 _492_ (.A1(\u_timer.u_clock.scan_count[6] ),
    .A2(_199_),
    .B1(net120),
    .X(_202_));
 sky130_fd_sc_hd__and3_2 _493_ (.A(\u_timer.u_clock.scan_count[6] ),
    .B(\u_timer.u_clock.scan_count[7] ),
    .C(_199_),
    .X(_203_));
 sky130_fd_sc_hd__and3b_2 _494_ (.A_N(_203_),
    .B(net138),
    .C(_202_),
    .X(_010_));
 sky130_fd_sc_hd__and2_2 _495_ (.A(net74),
    .B(_203_),
    .X(_204_));
 sky130_fd_sc_hd__o21ai_2 _496_ (.A1(net74),
    .A2(_203_),
    .B1(net138),
    .Y(_205_));
 sky130_fd_sc_hd__nor2_2 _497_ (.A(_204_),
    .B(_205_),
    .Y(_011_));
 sky130_fd_sc_hd__and3_2 _498_ (.A(\u_timer.u_clock.scan_count[8] ),
    .B(\u_timer.u_clock.scan_count[9] ),
    .C(_203_),
    .X(_206_));
 sky130_fd_sc_hd__o21ai_2 _499_ (.A1(net65),
    .A2(_204_),
    .B1(_194_),
    .Y(_207_));
 sky130_fd_sc_hd__nor2_2 _500_ (.A(_206_),
    .B(_207_),
    .Y(_012_));
 sky130_fd_sc_hd__and2_2 _501_ (.A(net73),
    .B(_206_),
    .X(_208_));
 sky130_fd_sc_hd__o21ai_2 _502_ (.A1(net73),
    .A2(_206_),
    .B1(net138),
    .Y(_209_));
 sky130_fd_sc_hd__nor2_2 _503_ (.A(_208_),
    .B(_209_),
    .Y(_013_));
 sky130_fd_sc_hd__and3_2 _504_ (.A(net133),
    .B(\u_timer.u_clock.scan_count[11] ),
    .C(_206_),
    .X(_210_));
 sky130_fd_sc_hd__o21ai_2 _505_ (.A1(net62),
    .A2(_208_),
    .B1(net138),
    .Y(_211_));
 sky130_fd_sc_hd__nor2_2 _506_ (.A(_210_),
    .B(_211_),
    .Y(_014_));
 sky130_fd_sc_hd__o21ai_2 _507_ (.A1(net31),
    .A2(_210_),
    .B1(net20),
    .Y(_212_));
 sky130_fd_sc_hd__a21oi_2 _508_ (.A1(net31),
    .A2(_210_),
    .B1(_212_),
    .Y(_015_));
 sky130_fd_sc_hd__o211a_2 _509_ (.A1(net67),
    .A2(_120_),
    .B1(_128_),
    .C1(net21),
    .X(_016_));
 sky130_fd_sc_hd__nor2_2 _510_ (.A(_130_),
    .B(_149_),
    .Y(_213_));
 sky130_fd_sc_hd__o21a_2 _511_ (.A1(net43),
    .A2(_127_),
    .B1(_213_),
    .X(_017_));
 sky130_fd_sc_hd__a21oi_2 _512_ (.A1(_127_),
    .A2(_129_),
    .B1(_149_),
    .Y(_214_));
 sky130_fd_sc_hd__o21a_2 _513_ (.A1(net37),
    .A2(_130_),
    .B1(_214_),
    .X(_018_));
 sky130_fd_sc_hd__a21o_2 _514_ (.A1(_127_),
    .A2(_129_),
    .B1(net112),
    .X(_215_));
 sky130_fd_sc_hd__and3b_2 _515_ (.A_N(_131_),
    .B(net21),
    .C(_215_),
    .X(_019_));
 sky130_fd_sc_hd__and2_2 _516_ (.A(\u_timer.u_clock.sec_count[4] ),
    .B(_131_),
    .X(_216_));
 sky130_fd_sc_hd__nor2_2 _517_ (.A(_149_),
    .B(_216_),
    .Y(_217_));
 sky130_fd_sc_hd__o21a_2 _518_ (.A1(net39),
    .A2(_131_),
    .B1(_217_),
    .X(_020_));
 sky130_fd_sc_hd__o211a_2 _519_ (.A1(net69),
    .A2(_216_),
    .B1(net22),
    .C1(_134_),
    .X(_021_));
 sky130_fd_sc_hd__and2_2 _520_ (.A(\u_timer.u_clock.sec_count[6] ),
    .B(_133_),
    .X(_218_));
 sky130_fd_sc_hd__o21ai_2 _521_ (.A1(net76),
    .A2(_133_),
    .B1(net21),
    .Y(_219_));
 sky130_fd_sc_hd__nor2_2 _522_ (.A(_218_),
    .B(_219_),
    .Y(_022_));
 sky130_fd_sc_hd__and3_2 _523_ (.A(\u_timer.u_clock.sec_count[7] ),
    .B(\u_timer.u_clock.sec_count[6] ),
    .C(_133_),
    .X(_220_));
 sky130_fd_sc_hd__o21a_2 _524_ (.A1(_134_),
    .A2(_141_),
    .B1(net22),
    .X(_221_));
 sky130_fd_sc_hd__o21ai_2 _525_ (.A1(net68),
    .A2(_218_),
    .B1(_221_),
    .Y(_222_));
 sky130_fd_sc_hd__nor2_2 _526_ (.A(_220_),
    .B(_222_),
    .Y(_023_));
 sky130_fd_sc_hd__and4_2 _527_ (.A(\u_timer.u_clock.sec_count[8] ),
    .B(\u_timer.u_clock.sec_count[7] ),
    .C(\u_timer.u_clock.sec_count[6] ),
    .D(_133_),
    .X(_223_));
 sky130_fd_sc_hd__o21ai_2 _528_ (.A1(net60),
    .A2(_220_),
    .B1(net21),
    .Y(_224_));
 sky130_fd_sc_hd__nor2_2 _529_ (.A(_223_),
    .B(_224_),
    .Y(_024_));
 sky130_fd_sc_hd__o21ai_2 _530_ (.A1(net44),
    .A2(_223_),
    .B1(_221_),
    .Y(_225_));
 sky130_fd_sc_hd__a21oi_2 _531_ (.A1(net44),
    .A2(_223_),
    .B1(_225_),
    .Y(_025_));
 sky130_fd_sc_hd__a21o_2 _532_ (.A1(\u_timer.u_clock.sec_count[9] ),
    .A2(_223_),
    .B1(net127),
    .X(_226_));
 sky130_fd_sc_hd__and3_2 _533_ (.A(\u_timer.u_clock.sec_count[10] ),
    .B(\u_timer.u_clock.sec_count[9] ),
    .C(_223_),
    .X(_227_));
 sky130_fd_sc_hd__and3b_2 _534_ (.A_N(_227_),
    .B(_221_),
    .C(_226_),
    .X(_026_));
 sky130_fd_sc_hd__and4_2 _535_ (.A(\u_timer.u_clock.sec_count[11] ),
    .B(\u_timer.u_clock.sec_count[10] ),
    .C(\u_timer.u_clock.sec_count[9] ),
    .D(_223_),
    .X(_228_));
 sky130_fd_sc_hd__o21ai_2 _536_ (.A1(net64),
    .A2(_227_),
    .B1(net21),
    .Y(_229_));
 sky130_fd_sc_hd__nor2_2 _537_ (.A(_228_),
    .B(_229_),
    .Y(_027_));
 sky130_fd_sc_hd__nand2_2 _538_ (.A(net106),
    .B(_228_),
    .Y(_230_));
 sky130_fd_sc_hd__o211a_2 _539_ (.A1(net106),
    .A2(_228_),
    .B1(_230_),
    .C1(_221_),
    .X(_028_));
 sky130_fd_sc_hd__a21o_2 _540_ (.A1(\u_timer.u_clock.sec_count[12] ),
    .A2(_228_),
    .B1(net130),
    .X(_231_));
 sky130_fd_sc_hd__and3_2 _541_ (.A(\u_timer.u_clock.sec_count[13] ),
    .B(\u_timer.u_clock.sec_count[12] ),
    .C(_228_),
    .X(_232_));
 sky130_fd_sc_hd__and3b_2 _542_ (.A_N(_232_),
    .B(net21),
    .C(_231_),
    .X(_029_));
 sky130_fd_sc_hd__and4_2 _543_ (.A(\u_timer.u_clock.sec_count[14] ),
    .B(\u_timer.u_clock.sec_count[13] ),
    .C(\u_timer.u_clock.sec_count[12] ),
    .D(_228_),
    .X(_233_));
 sky130_fd_sc_hd__o21ai_2 _544_ (.A1(net66),
    .A2(_232_),
    .B1(net21),
    .Y(_234_));
 sky130_fd_sc_hd__nor2_2 _545_ (.A(_233_),
    .B(_234_),
    .Y(_030_));
 sky130_fd_sc_hd__o21ai_2 _546_ (.A1(net40),
    .A2(_233_),
    .B1(_221_),
    .Y(_235_));
 sky130_fd_sc_hd__a21oi_2 _547_ (.A1(net40),
    .A2(_233_),
    .B1(_235_),
    .Y(_031_));
 sky130_fd_sc_hd__a21o_2 _548_ (.A1(\u_timer.u_clock.sec_count[15] ),
    .A2(_233_),
    .B1(net129),
    .X(_236_));
 sky130_fd_sc_hd__and3_2 _549_ (.A(\u_timer.u_clock.sec_count[16] ),
    .B(\u_timer.u_clock.sec_count[15] ),
    .C(_233_),
    .X(_237_));
 sky130_fd_sc_hd__and3b_2 _550_ (.A_N(_237_),
    .B(net21),
    .C(_236_),
    .X(_032_));
 sky130_fd_sc_hd__and4_2 _551_ (.A(\u_timer.u_clock.sec_count[17] ),
    .B(\u_timer.u_clock.sec_count[16] ),
    .C(\u_timer.u_clock.sec_count[15] ),
    .D(_233_),
    .X(_238_));
 sky130_fd_sc_hd__o21ai_2 _552_ (.A1(net61),
    .A2(_237_),
    .B1(net21),
    .Y(_239_));
 sky130_fd_sc_hd__nor2_2 _553_ (.A(_238_),
    .B(_239_),
    .Y(_033_));
 sky130_fd_sc_hd__and2_2 _554_ (.A(\u_timer.u_clock.sec_count[18] ),
    .B(_238_),
    .X(_240_));
 sky130_fd_sc_hd__o21ai_2 _555_ (.A1(net94),
    .A2(_238_),
    .B1(net22),
    .Y(_241_));
 sky130_fd_sc_hd__nor2_2 _556_ (.A(_240_),
    .B(_241_),
    .Y(_034_));
 sky130_fd_sc_hd__o21ai_2 _557_ (.A1(net38),
    .A2(_240_),
    .B1(_221_),
    .Y(_242_));
 sky130_fd_sc_hd__a21oi_2 _558_ (.A1(net38),
    .A2(_240_),
    .B1(_242_),
    .Y(_035_));
 sky130_fd_sc_hd__a31o_2 _559_ (.A1(\u_timer.u_clock.sec_count[19] ),
    .A2(\u_timer.u_clock.sec_count[18] ),
    .A3(_238_),
    .B1(net101),
    .X(_243_));
 sky130_fd_sc_hd__nand2_2 _560_ (.A(_221_),
    .B(_243_),
    .Y(_244_));
 sky130_fd_sc_hd__a21oi_2 _561_ (.A1(_135_),
    .A2(_240_),
    .B1(_244_),
    .Y(_036_));
 sky130_fd_sc_hd__a31o_2 _562_ (.A1(\u_timer.u_clock.sec_count[18] ),
    .A2(_135_),
    .A3(_238_),
    .B1(net124),
    .X(_245_));
 sky130_fd_sc_hd__and4_2 _563_ (.A(\u_timer.u_clock.sec_count[21] ),
    .B(\u_timer.u_clock.sec_count[18] ),
    .C(_135_),
    .D(_238_),
    .X(_246_));
 sky130_fd_sc_hd__and3b_2 _564_ (.A_N(_246_),
    .B(net22),
    .C(_245_),
    .X(_037_));
 sky130_fd_sc_hd__a21oi_2 _565_ (.A1(net83),
    .A2(_246_),
    .B1(_149_),
    .Y(_247_));
 sky130_fd_sc_hd__o21a_2 _566_ (.A1(net83),
    .A2(_246_),
    .B1(_247_),
    .X(_038_));
 sky130_fd_sc_hd__a21o_2 _567_ (.A1(\u_timer.u_clock.sec_count[22] ),
    .A2(_246_),
    .B1(net107),
    .X(_248_));
 sky130_fd_sc_hd__nand3_2 _568_ (.A(net107),
    .B(net83),
    .C(_246_),
    .Y(_249_));
 sky130_fd_sc_hd__and3_2 _569_ (.A(_221_),
    .B(_248_),
    .C(_249_),
    .X(_039_));
 sky130_fd_sc_hd__or3_2 _570_ (.A(\count[0] ),
    .B(_126_),
    .C(_142_),
    .X(_250_));
 sky130_fd_sc_hd__inv_2 _571_ (.A(_250_),
    .Y(_251_));
 sky130_fd_sc_hd__o21a_2 _572_ (.A1(_143_),
    .A2(_251_),
    .B1(net22),
    .X(_040_));
 sky130_fd_sc_hd__nand2_2 _573_ (.A(net26),
    .B(_250_),
    .Y(_252_));
 sky130_fd_sc_hd__or2_2 _574_ (.A(net26),
    .B(_250_),
    .X(_253_));
 sky130_fd_sc_hd__a21oi_2 _575_ (.A1(_252_),
    .A2(_253_),
    .B1(_149_),
    .Y(_041_));
 sky130_fd_sc_hd__o21a_2 _576_ (.A1(net26),
    .A2(_250_),
    .B1(net25),
    .X(_254_));
 sky130_fd_sc_hd__a211o_2 _577_ (.A1(_123_),
    .A2(_251_),
    .B1(_254_),
    .C1(_149_),
    .X(_042_));
 sky130_fd_sc_hd__a21oi_2 _578_ (.A1(_123_),
    .A2(_251_),
    .B1(_117_),
    .Y(_255_));
 sky130_fd_sc_hd__or2_2 _579_ (.A(_124_),
    .B(_250_),
    .X(_256_));
 sky130_fd_sc_hd__or3b_2 _580_ (.A(_149_),
    .B(_255_),
    .C_N(_256_),
    .X(_043_));
 sky130_fd_sc_hd__a21oi_2 _581_ (.A1(\count[4] ),
    .A2(_256_),
    .B1(_149_),
    .Y(_257_));
 sky130_fd_sc_hd__o21ai_2 _582_ (.A1(net110),
    .A2(_256_),
    .B1(_257_),
    .Y(_044_));
 sky130_fd_sc_hd__o21ai_2 _583_ (.A1(net134),
    .A2(_256_),
    .B1(net91),
    .Y(_258_));
 sky130_fd_sc_hd__nand2_2 _584_ (.A(net22),
    .B(_258_),
    .Y(_045_));
 sky130_fd_sc_hd__and3_2 _585_ (.A(\u_pause.debounce_count[0] ),
    .B(\u_pause.debounce_count[1] ),
    .C(\u_pause.debounce_count[2] ),
    .X(_259_));
 sky130_fd_sc_hd__and4_2 _586_ (.A(\u_pause.debounce_count[0] ),
    .B(\u_pause.debounce_count[1] ),
    .C(\u_pause.debounce_count[2] ),
    .D(\u_pause.debounce_count[3] ),
    .X(_260_));
 sky130_fd_sc_hd__nand2_2 _587_ (.A(\u_pause.debounce_count[4] ),
    .B(_260_),
    .Y(_261_));
 sky130_fd_sc_hd__nand2_2 _588_ (.A(\u_pause.debounce_count[15] ),
    .B(\u_pause.debounce_count[16] ),
    .Y(_262_));
 sky130_fd_sc_hd__or4b_2 _589_ (.A(\u_pause.debounce_count[5] ),
    .B(\u_pause.debounce_count[6] ),
    .C(\u_pause.debounce_count[8] ),
    .D_N(\u_pause.debounce_count[7] ),
    .X(_263_));
 sky130_fd_sc_hd__nand2_2 _590_ (.A(\u_pause.debounce_count[9] ),
    .B(\u_pause.debounce_count[10] ),
    .Y(_264_));
 sky130_fd_sc_hd__or4_2 _591_ (.A(\u_pause.debounce_count[11] ),
    .B(\u_pause.debounce_count[12] ),
    .C(_263_),
    .D(_264_),
    .X(_265_));
 sky130_fd_sc_hd__or4_2 _592_ (.A(\u_pause.debounce_count[13] ),
    .B(\u_pause.debounce_count[14] ),
    .C(_262_),
    .D(_265_),
    .X(_266_));
 sky130_fd_sc_hd__or4_2 _593_ (.A(\u_pause.debounce_count[11] ),
    .B(\u_pause.debounce_count[12] ),
    .C(\u_pause.debounce_count[13] ),
    .D(\u_pause.debounce_count[14] ),
    .X(_267_));
 sky130_fd_sc_hd__nand4_2 _594_ (.A(\u_pause.debounce_count[9] ),
    .B(\u_pause.debounce_count[10] ),
    .C(\u_pause.debounce_count[15] ),
    .D(\u_pause.debounce_count[16] ),
    .Y(_268_));
 sky130_fd_sc_hd__nor4_2 _595_ (.A(_261_),
    .B(_263_),
    .C(_267_),
    .D(_268_),
    .Y(_269_));
 sky130_fd_sc_hd__mux2_1 _596_ (.A0(\u_pause.button_level ),
    .A1(\u_pause.sync_ff2 ),
    .S(_269_),
    .X(_270_));
 sky130_fd_sc_hd__and2_2 _597_ (.A(_119_),
    .B(_270_),
    .X(_046_));
 sky130_fd_sc_hd__a21oi_2 _598_ (.A1(\u_pause.button_level ),
    .A2(\u_pause.sync_ff2 ),
    .B1(reset_sync),
    .Y(_271_));
 sky130_fd_sc_hd__o21ai_2 _599_ (.A1(\u_pause.button_level ),
    .A2(\u_pause.sync_ff2 ),
    .B1(_271_),
    .Y(_272_));
 sky130_fd_sc_hd__or4_2 _600_ (.A(_114_),
    .B(_261_),
    .C(_266_),
    .D(_272_),
    .X(_273_));
 sky130_fd_sc_hd__inv_2 _601_ (.A(_273_),
    .Y(_047_));
 sky130_fd_sc_hd__nor2_2 _602_ (.A(net145),
    .B(_272_),
    .Y(_274_));
 sky130_fd_sc_hd__and2b_2 _603_ (.A_N(net122),
    .B(net140),
    .X(_048_));
 sky130_fd_sc_hd__o21ai_2 _604_ (.A1(\u_pause.debounce_count[0] ),
    .A2(net46),
    .B1(net140),
    .Y(_275_));
 sky130_fd_sc_hd__a21oi_2 _605_ (.A1(\u_pause.debounce_count[0] ),
    .A2(net46),
    .B1(_275_),
    .Y(_049_));
 sky130_fd_sc_hd__a21o_2 _606_ (.A1(\u_pause.debounce_count[0] ),
    .A2(\u_pause.debounce_count[1] ),
    .B1(net114),
    .X(_276_));
 sky130_fd_sc_hd__and3b_2 _607_ (.A_N(_259_),
    .B(net140),
    .C(_276_),
    .X(_050_));
 sky130_fd_sc_hd__nor2_2 _608_ (.A(_260_),
    .B(_272_),
    .Y(_277_));
 sky130_fd_sc_hd__o21a_2 _609_ (.A1(net34),
    .A2(_259_),
    .B1(_277_),
    .X(_051_));
 sky130_fd_sc_hd__or2_2 _610_ (.A(\u_pause.debounce_count[4] ),
    .B(_260_),
    .X(_278_));
 sky130_fd_sc_hd__and3_2 _611_ (.A(_261_),
    .B(net18),
    .C(_278_),
    .X(_052_));
 sky130_fd_sc_hd__and3_2 _612_ (.A(\u_pause.debounce_count[4] ),
    .B(\u_pause.debounce_count[5] ),
    .C(_260_),
    .X(_279_));
 sky130_fd_sc_hd__a21o_2 _613_ (.A1(\u_pause.debounce_count[4] ),
    .A2(_260_),
    .B1(net117),
    .X(_280_));
 sky130_fd_sc_hd__and3b_2 _614_ (.A_N(_279_),
    .B(_280_),
    .C(net140),
    .X(_053_));
 sky130_fd_sc_hd__and4_2 _615_ (.A(\u_pause.debounce_count[4] ),
    .B(\u_pause.debounce_count[5] ),
    .C(\u_pause.debounce_count[6] ),
    .D(_260_),
    .X(_281_));
 sky130_fd_sc_hd__inv_2 _616_ (.A(_281_),
    .Y(_282_));
 sky130_fd_sc_hd__o211a_2 _617_ (.A1(net78),
    .A2(_279_),
    .B1(_282_),
    .C1(net140),
    .X(_054_));
 sky130_fd_sc_hd__o21ai_2 _618_ (.A1(net50),
    .A2(_281_),
    .B1(net140),
    .Y(_283_));
 sky130_fd_sc_hd__a21oi_2 _619_ (.A1(net50),
    .A2(_281_),
    .B1(_283_),
    .Y(_055_));
 sky130_fd_sc_hd__a21o_2 _620_ (.A1(\u_pause.debounce_count[7] ),
    .A2(_281_),
    .B1(net128),
    .X(_284_));
 sky130_fd_sc_hd__and3_2 _621_ (.A(\u_pause.debounce_count[7] ),
    .B(\u_pause.debounce_count[8] ),
    .C(_281_),
    .X(_285_));
 sky130_fd_sc_hd__and3b_2 _622_ (.A_N(_285_),
    .B(net140),
    .C(_284_),
    .X(_056_));
 sky130_fd_sc_hd__and4_2 _623_ (.A(\u_pause.debounce_count[7] ),
    .B(\u_pause.debounce_count[8] ),
    .C(\u_pause.debounce_count[9] ),
    .D(_281_),
    .X(_286_));
 sky130_fd_sc_hd__o21ai_2 _624_ (.A1(net88),
    .A2(_285_),
    .B1(net140),
    .Y(_287_));
 sky130_fd_sc_hd__nor2_2 _625_ (.A(_286_),
    .B(_287_),
    .Y(_057_));
 sky130_fd_sc_hd__and2_2 _626_ (.A(\u_pause.debounce_count[10] ),
    .B(_286_),
    .X(_288_));
 sky130_fd_sc_hd__o21ai_2 _627_ (.A1(net99),
    .A2(_286_),
    .B1(net18),
    .Y(_289_));
 sky130_fd_sc_hd__nor2_2 _628_ (.A(_288_),
    .B(_289_),
    .Y(_058_));
 sky130_fd_sc_hd__and3_2 _629_ (.A(\u_pause.debounce_count[10] ),
    .B(\u_pause.debounce_count[11] ),
    .C(_286_),
    .X(_290_));
 sky130_fd_sc_hd__o21ai_2 _630_ (.A1(net71),
    .A2(_288_),
    .B1(net139),
    .Y(_291_));
 sky130_fd_sc_hd__nor2_2 _631_ (.A(_290_),
    .B(_291_),
    .Y(_059_));
 sky130_fd_sc_hd__and2_2 _632_ (.A(net135),
    .B(_290_),
    .X(_292_));
 sky130_fd_sc_hd__o21ai_2 _633_ (.A1(net82),
    .A2(_290_),
    .B1(net139),
    .Y(_293_));
 sky130_fd_sc_hd__nor2_2 _634_ (.A(_292_),
    .B(_293_),
    .Y(_060_));
 sky130_fd_sc_hd__o21ai_2 _635_ (.A1(net54),
    .A2(_292_),
    .B1(net19),
    .Y(_294_));
 sky130_fd_sc_hd__a21oi_2 _636_ (.A1(net54),
    .A2(_292_),
    .B1(_294_),
    .Y(_061_));
 sky130_fd_sc_hd__a31o_2 _637_ (.A1(\u_pause.debounce_count[12] ),
    .A2(\u_pause.debounce_count[13] ),
    .A3(_290_),
    .B1(\u_pause.debounce_count[14] ),
    .X(_295_));
 sky130_fd_sc_hd__and3_2 _638_ (.A(\u_pause.debounce_count[13] ),
    .B(\u_pause.debounce_count[14] ),
    .C(_292_),
    .X(_296_));
 sky130_fd_sc_hd__and3b_2 _639_ (.A_N(_296_),
    .B(net139),
    .C(_295_),
    .X(_062_));
 sky130_fd_sc_hd__and2_2 _640_ (.A(\u_pause.debounce_count[15] ),
    .B(_296_),
    .X(_297_));
 sky130_fd_sc_hd__o21ai_2 _641_ (.A1(net90),
    .A2(_296_),
    .B1(net139),
    .Y(_298_));
 sky130_fd_sc_hd__nor2_2 _642_ (.A(_297_),
    .B(_298_),
    .Y(_063_));
 sky130_fd_sc_hd__o21ai_2 _643_ (.A1(net59),
    .A2(_297_),
    .B1(net139),
    .Y(_299_));
 sky130_fd_sc_hd__a21oi_2 _644_ (.A1(net59),
    .A2(_297_),
    .B1(_299_),
    .Y(_064_));
 sky130_fd_sc_hd__and2_2 _645_ (.A(net23),
    .B(net1),
    .X(_065_));
 sky130_fd_sc_hd__and2_2 _646_ (.A(net23),
    .B(net30),
    .X(_066_));
 sky130_fd_sc_hd__and3_2 _647_ (.A(\u_resume.debounce_count[0] ),
    .B(\u_resume.debounce_count[1] ),
    .C(\u_resume.debounce_count[2] ),
    .X(_300_));
 sky130_fd_sc_hd__and4_2 _648_ (.A(\u_resume.debounce_count[0] ),
    .B(\u_resume.debounce_count[1] ),
    .C(\u_resume.debounce_count[2] ),
    .D(\u_resume.debounce_count[3] ),
    .X(_301_));
 sky130_fd_sc_hd__nand2_2 _649_ (.A(\u_resume.debounce_count[4] ),
    .B(_301_),
    .Y(_302_));
 sky130_fd_sc_hd__nand2_2 _650_ (.A(\u_resume.debounce_count[15] ),
    .B(\u_resume.debounce_count[16] ),
    .Y(_303_));
 sky130_fd_sc_hd__or4b_2 _651_ (.A(\u_resume.debounce_count[5] ),
    .B(\u_resume.debounce_count[6] ),
    .C(\u_resume.debounce_count[8] ),
    .D_N(\u_resume.debounce_count[7] ),
    .X(_304_));
 sky130_fd_sc_hd__nand2_2 _652_ (.A(\u_resume.debounce_count[9] ),
    .B(\u_resume.debounce_count[10] ),
    .Y(_305_));
 sky130_fd_sc_hd__or4_2 _653_ (.A(\u_resume.debounce_count[11] ),
    .B(\u_resume.debounce_count[12] ),
    .C(_304_),
    .D(_305_),
    .X(_306_));
 sky130_fd_sc_hd__or4_2 _654_ (.A(\u_resume.debounce_count[13] ),
    .B(\u_resume.debounce_count[14] ),
    .C(_303_),
    .D(_306_),
    .X(_307_));
 sky130_fd_sc_hd__or4_2 _655_ (.A(\u_resume.debounce_count[11] ),
    .B(\u_resume.debounce_count[12] ),
    .C(\u_resume.debounce_count[13] ),
    .D(\u_resume.debounce_count[14] ),
    .X(_308_));
 sky130_fd_sc_hd__nand4_2 _656_ (.A(\u_resume.debounce_count[9] ),
    .B(\u_resume.debounce_count[10] ),
    .C(\u_resume.debounce_count[15] ),
    .D(\u_resume.debounce_count[16] ),
    .Y(_309_));
 sky130_fd_sc_hd__nor4_2 _657_ (.A(_302_),
    .B(_304_),
    .C(_308_),
    .D(_309_),
    .Y(_310_));
 sky130_fd_sc_hd__mux2_1 _658_ (.A0(\u_resume.button_level ),
    .A1(\u_resume.sync_ff2 ),
    .S(_310_),
    .X(_311_));
 sky130_fd_sc_hd__and2_2 _659_ (.A(net23),
    .B(_311_),
    .X(_067_));
 sky130_fd_sc_hd__a21oi_2 _660_ (.A1(\u_resume.button_level ),
    .A2(\u_resume.sync_ff2 ),
    .B1(reset_sync),
    .Y(_312_));
 sky130_fd_sc_hd__o21ai_2 _661_ (.A1(\u_resume.button_level ),
    .A2(\u_resume.sync_ff2 ),
    .B1(_312_),
    .Y(_313_));
 sky130_fd_sc_hd__or4_2 _662_ (.A(_113_),
    .B(_302_),
    .C(_307_),
    .D(_313_),
    .X(_314_));
 sky130_fd_sc_hd__inv_2 _663_ (.A(_314_),
    .Y(_068_));
 sky130_fd_sc_hd__nor2_2 _664_ (.A(net144),
    .B(_313_),
    .Y(_315_));
 sky130_fd_sc_hd__and2b_2 _665_ (.A_N(net123),
    .B(net16),
    .X(_069_));
 sky130_fd_sc_hd__o21ai_2 _666_ (.A1(\u_resume.debounce_count[0] ),
    .A2(net48),
    .B1(net16),
    .Y(_316_));
 sky130_fd_sc_hd__a21oi_2 _667_ (.A1(\u_resume.debounce_count[0] ),
    .A2(net48),
    .B1(_316_),
    .Y(_070_));
 sky130_fd_sc_hd__a21o_2 _668_ (.A1(\u_resume.debounce_count[0] ),
    .A2(\u_resume.debounce_count[1] ),
    .B1(net118),
    .X(_317_));
 sky130_fd_sc_hd__and3b_2 _669_ (.A_N(_300_),
    .B(net16),
    .C(_317_),
    .X(_071_));
 sky130_fd_sc_hd__nor2_2 _670_ (.A(_301_),
    .B(_313_),
    .Y(_318_));
 sky130_fd_sc_hd__o21a_2 _671_ (.A1(net36),
    .A2(_300_),
    .B1(_318_),
    .X(_072_));
 sky130_fd_sc_hd__or2_2 _672_ (.A(\u_resume.debounce_count[4] ),
    .B(_301_),
    .X(_319_));
 sky130_fd_sc_hd__and3_2 _673_ (.A(_302_),
    .B(net16),
    .C(_319_),
    .X(_073_));
 sky130_fd_sc_hd__and3_2 _674_ (.A(\u_resume.debounce_count[4] ),
    .B(\u_resume.debounce_count[5] ),
    .C(_301_),
    .X(_320_));
 sky130_fd_sc_hd__a21o_2 _675_ (.A1(\u_resume.debounce_count[4] ),
    .A2(_301_),
    .B1(net125),
    .X(_321_));
 sky130_fd_sc_hd__and3b_2 _676_ (.A_N(_320_),
    .B(_321_),
    .C(net16),
    .X(_074_));
 sky130_fd_sc_hd__and4_2 _677_ (.A(\u_resume.debounce_count[4] ),
    .B(\u_resume.debounce_count[5] ),
    .C(\u_resume.debounce_count[6] ),
    .D(_301_),
    .X(_322_));
 sky130_fd_sc_hd__o21ai_2 _678_ (.A1(net63),
    .A2(_320_),
    .B1(net16),
    .Y(_323_));
 sky130_fd_sc_hd__nor2_2 _679_ (.A(_322_),
    .B(_323_),
    .Y(_075_));
 sky130_fd_sc_hd__o21ai_2 _680_ (.A1(net53),
    .A2(_322_),
    .B1(net16),
    .Y(_324_));
 sky130_fd_sc_hd__a21oi_2 _681_ (.A1(net53),
    .A2(_322_),
    .B1(_324_),
    .Y(_076_));
 sky130_fd_sc_hd__a21o_2 _682_ (.A1(\u_resume.debounce_count[7] ),
    .A2(_322_),
    .B1(net132),
    .X(_325_));
 sky130_fd_sc_hd__and3_2 _683_ (.A(\u_resume.debounce_count[7] ),
    .B(\u_resume.debounce_count[8] ),
    .C(_322_),
    .X(_326_));
 sky130_fd_sc_hd__and3b_2 _684_ (.A_N(_326_),
    .B(net16),
    .C(_325_),
    .X(_077_));
 sky130_fd_sc_hd__and4_2 _685_ (.A(\u_resume.debounce_count[7] ),
    .B(\u_resume.debounce_count[8] ),
    .C(\u_resume.debounce_count[9] ),
    .D(_322_),
    .X(_327_));
 sky130_fd_sc_hd__o21ai_2 _686_ (.A1(net89),
    .A2(_326_),
    .B1(net16),
    .Y(_328_));
 sky130_fd_sc_hd__nor2_2 _687_ (.A(_327_),
    .B(_328_),
    .Y(_078_));
 sky130_fd_sc_hd__and2_2 _688_ (.A(\u_resume.debounce_count[10] ),
    .B(_327_),
    .X(_329_));
 sky130_fd_sc_hd__o21ai_2 _689_ (.A1(net98),
    .A2(_327_),
    .B1(net16),
    .Y(_330_));
 sky130_fd_sc_hd__nor2_2 _690_ (.A(_329_),
    .B(_330_),
    .Y(_079_));
 sky130_fd_sc_hd__and3_2 _691_ (.A(\u_resume.debounce_count[10] ),
    .B(\u_resume.debounce_count[11] ),
    .C(_327_),
    .X(_331_));
 sky130_fd_sc_hd__o21ai_2 _692_ (.A1(net72),
    .A2(_329_),
    .B1(net141),
    .Y(_332_));
 sky130_fd_sc_hd__nor2_2 _693_ (.A(_331_),
    .B(_332_),
    .Y(_080_));
 sky130_fd_sc_hd__and2_2 _694_ (.A(net137),
    .B(_331_),
    .X(_333_));
 sky130_fd_sc_hd__o21ai_2 _695_ (.A1(net84),
    .A2(_331_),
    .B1(net141),
    .Y(_334_));
 sky130_fd_sc_hd__nor2_2 _696_ (.A(_333_),
    .B(_334_),
    .Y(_081_));
 sky130_fd_sc_hd__o21ai_2 _697_ (.A1(net45),
    .A2(_333_),
    .B1(net17),
    .Y(_335_));
 sky130_fd_sc_hd__a21oi_2 _698_ (.A1(net45),
    .A2(_333_),
    .B1(_335_),
    .Y(_082_));
 sky130_fd_sc_hd__a31o_2 _699_ (.A1(\u_resume.debounce_count[12] ),
    .A2(\u_resume.debounce_count[13] ),
    .A3(_331_),
    .B1(\u_resume.debounce_count[14] ),
    .X(_336_));
 sky130_fd_sc_hd__and3_2 _700_ (.A(\u_resume.debounce_count[13] ),
    .B(\u_resume.debounce_count[14] ),
    .C(_333_),
    .X(_337_));
 sky130_fd_sc_hd__and3b_2 _701_ (.A_N(_337_),
    .B(net141),
    .C(_336_),
    .X(_083_));
 sky130_fd_sc_hd__and2_2 _702_ (.A(\u_resume.debounce_count[15] ),
    .B(_337_),
    .X(_338_));
 sky130_fd_sc_hd__o21ai_2 _703_ (.A1(net86),
    .A2(_337_),
    .B1(net141),
    .Y(_339_));
 sky130_fd_sc_hd__nor2_2 _704_ (.A(_338_),
    .B(_339_),
    .Y(_084_));
 sky130_fd_sc_hd__o21ai_2 _705_ (.A1(net56),
    .A2(_338_),
    .B1(net141),
    .Y(_340_));
 sky130_fd_sc_hd__a21oi_2 _706_ (.A1(net56),
    .A2(_338_),
    .B1(_340_),
    .Y(_085_));
 sky130_fd_sc_hd__and2_2 _707_ (.A(net23),
    .B(net3),
    .X(_086_));
 sky130_fd_sc_hd__and2_2 _708_ (.A(net23),
    .B(net32),
    .X(_087_));
 sky130_fd_sc_hd__and3_2 _709_ (.A(\u_start.debounce_count[0] ),
    .B(\u_start.debounce_count[1] ),
    .C(net136),
    .X(_341_));
 sky130_fd_sc_hd__and4_2 _710_ (.A(\u_start.debounce_count[0] ),
    .B(\u_start.debounce_count[1] ),
    .C(\u_start.debounce_count[2] ),
    .D(\u_start.debounce_count[3] ),
    .X(_342_));
 sky130_fd_sc_hd__nand2_2 _711_ (.A(\u_start.debounce_count[4] ),
    .B(_342_),
    .Y(_343_));
 sky130_fd_sc_hd__nand2_2 _712_ (.A(\u_start.debounce_count[15] ),
    .B(\u_start.debounce_count[16] ),
    .Y(_344_));
 sky130_fd_sc_hd__or4b_2 _713_ (.A(\u_start.debounce_count[5] ),
    .B(\u_start.debounce_count[6] ),
    .C(\u_start.debounce_count[8] ),
    .D_N(\u_start.debounce_count[7] ),
    .X(_345_));
 sky130_fd_sc_hd__nand2_2 _714_ (.A(\u_start.debounce_count[9] ),
    .B(\u_start.debounce_count[10] ),
    .Y(_346_));
 sky130_fd_sc_hd__or4_2 _715_ (.A(\u_start.debounce_count[11] ),
    .B(\u_start.debounce_count[12] ),
    .C(_345_),
    .D(_346_),
    .X(_347_));
 sky130_fd_sc_hd__or4_2 _716_ (.A(\u_start.debounce_count[13] ),
    .B(\u_start.debounce_count[14] ),
    .C(_344_),
    .D(_347_),
    .X(_348_));
 sky130_fd_sc_hd__or4_2 _717_ (.A(\u_start.debounce_count[11] ),
    .B(\u_start.debounce_count[12] ),
    .C(\u_start.debounce_count[13] ),
    .D(\u_start.debounce_count[14] ),
    .X(_349_));
 sky130_fd_sc_hd__nand4_2 _718_ (.A(\u_start.debounce_count[9] ),
    .B(\u_start.debounce_count[10] ),
    .C(\u_start.debounce_count[15] ),
    .D(\u_start.debounce_count[16] ),
    .Y(_350_));
 sky130_fd_sc_hd__nor4_2 _719_ (.A(_343_),
    .B(_345_),
    .C(_349_),
    .D(_350_),
    .Y(_351_));
 sky130_fd_sc_hd__mux2_1 _720_ (.A0(\u_start.button_level ),
    .A1(\u_start.sync_ff2 ),
    .S(_351_),
    .X(_352_));
 sky130_fd_sc_hd__and2_2 _721_ (.A(net23),
    .B(_352_),
    .X(_088_));
 sky130_fd_sc_hd__a21oi_2 _722_ (.A1(\u_start.button_level ),
    .A2(\u_start.sync_ff2 ),
    .B1(reset_sync),
    .Y(_353_));
 sky130_fd_sc_hd__o21ai_2 _723_ (.A1(\u_start.button_level ),
    .A2(\u_start.sync_ff2 ),
    .B1(_353_),
    .Y(_354_));
 sky130_fd_sc_hd__or4_2 _724_ (.A(_112_),
    .B(_343_),
    .C(_348_),
    .D(_354_),
    .X(_355_));
 sky130_fd_sc_hd__inv_2 _725_ (.A(_355_),
    .Y(_089_));
 sky130_fd_sc_hd__nor2_2 _726_ (.A(net143),
    .B(_354_),
    .Y(_356_));
 sky130_fd_sc_hd__and2b_2 _727_ (.A_N(net119),
    .B(net14),
    .X(_090_));
 sky130_fd_sc_hd__o21ai_2 _728_ (.A1(\u_start.debounce_count[0] ),
    .A2(net51),
    .B1(net14),
    .Y(_357_));
 sky130_fd_sc_hd__a21oi_2 _729_ (.A1(\u_start.debounce_count[0] ),
    .A2(net51),
    .B1(_357_),
    .Y(_091_));
 sky130_fd_sc_hd__a21o_2 _730_ (.A1(\u_start.debounce_count[0] ),
    .A2(\u_start.debounce_count[1] ),
    .B1(net113),
    .X(_358_));
 sky130_fd_sc_hd__and3b_2 _731_ (.A_N(_341_),
    .B(net14),
    .C(_358_),
    .X(_092_));
 sky130_fd_sc_hd__nor2_2 _732_ (.A(_342_),
    .B(_354_),
    .Y(_359_));
 sky130_fd_sc_hd__o21a_2 _733_ (.A1(net35),
    .A2(_341_),
    .B1(_359_),
    .X(_093_));
 sky130_fd_sc_hd__or2_2 _734_ (.A(\u_start.debounce_count[4] ),
    .B(_342_),
    .X(_360_));
 sky130_fd_sc_hd__and3_2 _735_ (.A(_343_),
    .B(net14),
    .C(_360_),
    .X(_094_));
 sky130_fd_sc_hd__and3_2 _736_ (.A(\u_start.debounce_count[4] ),
    .B(\u_start.debounce_count[5] ),
    .C(_342_),
    .X(_361_));
 sky130_fd_sc_hd__a21o_2 _737_ (.A1(\u_start.debounce_count[4] ),
    .A2(_342_),
    .B1(net116),
    .X(_362_));
 sky130_fd_sc_hd__and3b_2 _738_ (.A_N(_361_),
    .B(_362_),
    .C(net14),
    .X(_095_));
 sky130_fd_sc_hd__and4_2 _739_ (.A(\u_start.debounce_count[4] ),
    .B(\u_start.debounce_count[5] ),
    .C(\u_start.debounce_count[6] ),
    .D(_342_),
    .X(_363_));
 sky130_fd_sc_hd__inv_2 _740_ (.A(_363_),
    .Y(_364_));
 sky130_fd_sc_hd__o211a_2 _741_ (.A1(net75),
    .A2(_361_),
    .B1(_364_),
    .C1(net14),
    .X(_096_));
 sky130_fd_sc_hd__o21ai_2 _742_ (.A1(net42),
    .A2(_363_),
    .B1(net14),
    .Y(_365_));
 sky130_fd_sc_hd__a21oi_2 _743_ (.A1(net42),
    .A2(_363_),
    .B1(_365_),
    .Y(_097_));
 sky130_fd_sc_hd__a21o_2 _744_ (.A1(\u_start.debounce_count[7] ),
    .A2(_363_),
    .B1(net131),
    .X(_366_));
 sky130_fd_sc_hd__and3_2 _745_ (.A(\u_start.debounce_count[7] ),
    .B(\u_start.debounce_count[8] ),
    .C(_363_),
    .X(_367_));
 sky130_fd_sc_hd__and3b_2 _746_ (.A_N(_367_),
    .B(net14),
    .C(_366_),
    .X(_098_));
 sky130_fd_sc_hd__and4_2 _747_ (.A(\u_start.debounce_count[7] ),
    .B(\u_start.debounce_count[8] ),
    .C(\u_start.debounce_count[9] ),
    .D(_363_),
    .X(_368_));
 sky130_fd_sc_hd__o21ai_2 _748_ (.A1(net92),
    .A2(_367_),
    .B1(net14),
    .Y(_369_));
 sky130_fd_sc_hd__nor2_2 _749_ (.A(_368_),
    .B(_369_),
    .Y(_099_));
 sky130_fd_sc_hd__and2_2 _750_ (.A(\u_start.debounce_count[10] ),
    .B(_368_),
    .X(_370_));
 sky130_fd_sc_hd__o21ai_2 _751_ (.A1(net93),
    .A2(_368_),
    .B1(net14),
    .Y(_371_));
 sky130_fd_sc_hd__nor2_2 _752_ (.A(_370_),
    .B(_371_),
    .Y(_100_));
 sky130_fd_sc_hd__and3_2 _753_ (.A(\u_start.debounce_count[10] ),
    .B(\u_start.debounce_count[11] ),
    .C(_368_),
    .X(_372_));
 sky130_fd_sc_hd__o21ai_2 _754_ (.A1(net70),
    .A2(_370_),
    .B1(net142),
    .Y(_373_));
 sky130_fd_sc_hd__nor2_2 _755_ (.A(_372_),
    .B(_373_),
    .Y(_101_));
 sky130_fd_sc_hd__and2_2 _756_ (.A(\u_start.debounce_count[12] ),
    .B(_372_),
    .X(_374_));
 sky130_fd_sc_hd__o21ai_2 _757_ (.A1(net85),
    .A2(_372_),
    .B1(net142),
    .Y(_375_));
 sky130_fd_sc_hd__nor2_2 _758_ (.A(_374_),
    .B(_375_),
    .Y(_102_));
 sky130_fd_sc_hd__o21ai_2 _759_ (.A1(net41),
    .A2(_374_),
    .B1(net15),
    .Y(_376_));
 sky130_fd_sc_hd__a21oi_2 _760_ (.A1(net41),
    .A2(_374_),
    .B1(_376_),
    .Y(_103_));
 sky130_fd_sc_hd__a31o_2 _761_ (.A1(\u_start.debounce_count[12] ),
    .A2(\u_start.debounce_count[13] ),
    .A3(_372_),
    .B1(\u_start.debounce_count[14] ),
    .X(_377_));
 sky130_fd_sc_hd__and3_2 _762_ (.A(\u_start.debounce_count[13] ),
    .B(\u_start.debounce_count[14] ),
    .C(_374_),
    .X(_378_));
 sky130_fd_sc_hd__and3b_2 _763_ (.A_N(_378_),
    .B(net142),
    .C(_377_),
    .X(_104_));
 sky130_fd_sc_hd__and2_2 _764_ (.A(\u_start.debounce_count[15] ),
    .B(_378_),
    .X(_379_));
 sky130_fd_sc_hd__o21ai_2 _765_ (.A1(net87),
    .A2(_378_),
    .B1(net142),
    .Y(_380_));
 sky130_fd_sc_hd__nor2_2 _766_ (.A(_379_),
    .B(_380_),
    .Y(_105_));
 sky130_fd_sc_hd__o21ai_2 _767_ (.A1(net55),
    .A2(_379_),
    .B1(net142),
    .Y(_381_));
 sky130_fd_sc_hd__a21oi_2 _768_ (.A1(net55),
    .A2(_379_),
    .B1(_381_),
    .Y(_106_));
 sky130_fd_sc_hd__and2_2 _769_ (.A(net23),
    .B(net4),
    .X(_107_));
 sky130_fd_sc_hd__and2_2 _770_ (.A(net23),
    .B(net33),
    .X(_108_));
 sky130_fd_sc_hd__or2_2 _771_ (.A(net24),
    .B(_193_),
    .X(_382_));
 sky130_fd_sc_hd__nand2_2 _772_ (.A(net24),
    .B(_193_),
    .Y(_383_));
 sky130_fd_sc_hd__and3_2 _773_ (.A(_119_),
    .B(_382_),
    .C(_383_),
    .X(_109_));
 sky130_fd_sc_hd__and2b_2 _774_ (.A_N(net95),
    .B(net20),
    .X(_110_));
 sky130_fd_sc_hd__o211a_2 _775_ (.A1(net95),
    .A2(\u_timer.u_clock.scan_count[1] ),
    .B1(_119_),
    .C1(net96),
    .X(_111_));
 sky130_fd_sc_hd__inv_2 _776_ (.A(net2),
    .Y(_004_));
 sky130_fd_sc_hd__dfxtp_2 _777_ (.CLK(clknet_4_6_0_clk),
    .D(_005_),
    .Q(\u_timer.u_clock.scan_count[2] ));
 sky130_fd_sc_hd__dfxtp_2 _778_ (.CLK(clknet_4_7_0_clk),
    .D(_006_),
    .Q(\u_timer.u_clock.scan_count[3] ));
 sky130_fd_sc_hd__dfxtp_2 _779_ (.CLK(clknet_4_7_0_clk),
    .D(_007_),
    .Q(\u_timer.u_clock.scan_count[4] ));
 sky130_fd_sc_hd__dfxtp_2 _780_ (.CLK(clknet_4_13_0_clk),
    .D(_008_),
    .Q(\u_timer.u_clock.scan_count[5] ));
 sky130_fd_sc_hd__dfxtp_2 _781_ (.CLK(clknet_4_13_0_clk),
    .D(_009_),
    .Q(\u_timer.u_clock.scan_count[6] ));
 sky130_fd_sc_hd__dfxtp_2 _782_ (.CLK(clknet_4_15_0_clk),
    .D(_010_),
    .Q(\u_timer.u_clock.scan_count[7] ));
 sky130_fd_sc_hd__dfxtp_2 _783_ (.CLK(clknet_4_15_0_clk),
    .D(_011_),
    .Q(\u_timer.u_clock.scan_count[8] ));
 sky130_fd_sc_hd__dfxtp_2 _784_ (.CLK(clknet_4_13_0_clk),
    .D(_012_),
    .Q(\u_timer.u_clock.scan_count[9] ));
 sky130_fd_sc_hd__dfxtp_2 _785_ (.CLK(clknet_4_13_0_clk),
    .D(_013_),
    .Q(\u_timer.u_clock.scan_count[10] ));
 sky130_fd_sc_hd__dfxtp_2 _786_ (.CLK(clknet_4_7_0_clk),
    .D(_014_),
    .Q(\u_timer.u_clock.scan_count[11] ));
 sky130_fd_sc_hd__dfxtp_2 _787_ (.CLK(clknet_4_7_0_clk),
    .D(_015_),
    .Q(\u_timer.u_clock.scan_count[12] ));
 sky130_fd_sc_hd__dfxtp_2 _788_ (.CLK(clknet_4_14_0_clk),
    .D(_016_),
    .Q(\u_timer.u_clock.sec_count[0] ));
 sky130_fd_sc_hd__dfxtp_2 _789_ (.CLK(clknet_4_12_0_clk),
    .D(_017_),
    .Q(\u_timer.u_clock.sec_count[1] ));
 sky130_fd_sc_hd__dfxtp_2 _790_ (.CLK(clknet_4_12_0_clk),
    .D(_018_),
    .Q(\u_timer.u_clock.sec_count[2] ));
 sky130_fd_sc_hd__dfxtp_2 _791_ (.CLK(clknet_4_12_0_clk),
    .D(_019_),
    .Q(\u_timer.u_clock.sec_count[3] ));
 sky130_fd_sc_hd__dfxtp_2 _792_ (.CLK(clknet_4_14_0_clk),
    .D(_020_),
    .Q(\u_timer.u_clock.sec_count[4] ));
 sky130_fd_sc_hd__dfxtp_2 _793_ (.CLK(clknet_4_14_0_clk),
    .D(_021_),
    .Q(\u_timer.u_clock.sec_count[5] ));
 sky130_fd_sc_hd__dfxtp_2 _794_ (.CLK(clknet_4_9_0_clk),
    .D(net77),
    .Q(\u_timer.u_clock.sec_count[6] ));
 sky130_fd_sc_hd__dfxtp_2 _795_ (.CLK(clknet_4_11_0_clk),
    .D(_023_),
    .Q(\u_timer.u_clock.sec_count[7] ));
 sky130_fd_sc_hd__dfxtp_2 _796_ (.CLK(clknet_4_11_0_clk),
    .D(_024_),
    .Q(\u_timer.u_clock.sec_count[8] ));
 sky130_fd_sc_hd__dfxtp_2 _797_ (.CLK(clknet_4_10_0_clk),
    .D(_025_),
    .Q(\u_timer.u_clock.sec_count[9] ));
 sky130_fd_sc_hd__dfxtp_2 _798_ (.CLK(clknet_4_10_0_clk),
    .D(_026_),
    .Q(\u_timer.u_clock.sec_count[10] ));
 sky130_fd_sc_hd__dfxtp_2 _799_ (.CLK(clknet_4_10_0_clk),
    .D(_027_),
    .Q(\u_timer.u_clock.sec_count[11] ));
 sky130_fd_sc_hd__dfxtp_2 _800_ (.CLK(clknet_4_10_0_clk),
    .D(_028_),
    .Q(\u_timer.u_clock.sec_count[12] ));
 sky130_fd_sc_hd__dfxtp_2 _801_ (.CLK(clknet_4_10_0_clk),
    .D(_029_),
    .Q(\u_timer.u_clock.sec_count[13] ));
 sky130_fd_sc_hd__dfxtp_2 _802_ (.CLK(clknet_4_10_0_clk),
    .D(_030_),
    .Q(\u_timer.u_clock.sec_count[14] ));
 sky130_fd_sc_hd__dfxtp_2 _803_ (.CLK(clknet_4_11_0_clk),
    .D(_031_),
    .Q(\u_timer.u_clock.sec_count[15] ));
 sky130_fd_sc_hd__dfxtp_2 _804_ (.CLK(clknet_4_11_0_clk),
    .D(_032_),
    .Q(\u_timer.u_clock.sec_count[16] ));
 sky130_fd_sc_hd__dfxtp_2 _805_ (.CLK(clknet_4_10_0_clk),
    .D(_033_),
    .Q(\u_timer.u_clock.sec_count[17] ));
 sky130_fd_sc_hd__dfxtp_2 _806_ (.CLK(clknet_4_11_0_clk),
    .D(_034_),
    .Q(\u_timer.u_clock.sec_count[18] ));
 sky130_fd_sc_hd__dfxtp_2 _807_ (.CLK(clknet_4_14_0_clk),
    .D(_035_),
    .Q(\u_timer.u_clock.sec_count[19] ));
 sky130_fd_sc_hd__dfxtp_2 _808_ (.CLK(clknet_4_14_0_clk),
    .D(net102),
    .Q(\u_timer.u_clock.sec_count[20] ));
 sky130_fd_sc_hd__dfxtp_2 _809_ (.CLK(clknet_4_11_0_clk),
    .D(_037_),
    .Q(\u_timer.u_clock.sec_count[21] ));
 sky130_fd_sc_hd__dfxtp_2 _810_ (.CLK(clknet_4_14_0_clk),
    .D(_038_),
    .Q(\u_timer.u_clock.sec_count[22] ));
 sky130_fd_sc_hd__dfxtp_2 _811_ (.CLK(clknet_4_11_0_clk),
    .D(net108),
    .Q(\u_timer.u_clock.sec_count[23] ));
 sky130_fd_sc_hd__dfxtp_2 _812_ (.CLK(clknet_4_13_0_clk),
    .D(_040_),
    .Q(\count[0] ));
 sky130_fd_sc_hd__dfxtp_2 _813_ (.CLK(clknet_4_15_0_clk),
    .D(_041_),
    .Q(\count[1] ));
 sky130_fd_sc_hd__dfxtp_2 _814_ (.CLK(clknet_4_15_0_clk),
    .D(_042_),
    .Q(\count[2] ));
 sky130_fd_sc_hd__dfxtp_2 _815_ (.CLK(clknet_4_15_0_clk),
    .D(_043_),
    .Q(\count[3] ));
 sky130_fd_sc_hd__dfxtp_2 _816_ (.CLK(clknet_4_14_0_clk),
    .D(net111),
    .Q(\count[4] ));
 sky130_fd_sc_hd__dfxtp_2 _817_ (.CLK(clknet_4_15_0_clk),
    .D(_045_),
    .Q(\count[5] ));
 sky130_fd_sc_hd__dfxtp_2 _818_ (.CLK(clknet_4_12_0_clk),
    .D(_000_),
    .Q(\u_timer.load ));
 sky130_fd_sc_hd__dfxtp_2 _819_ (.CLK(clknet_4_13_0_clk),
    .D(net105),
    .Q(\u_timer.u_fsm.state[1] ));
 sky130_fd_sc_hd__dfxtp_2 _820_ (.CLK(clknet_4_13_0_clk),
    .D(_002_),
    .Q(\u_timer.u_fsm.state[2] ));
 sky130_fd_sc_hd__dfstp_2 _821_ (.CLK(clknet_4_1_0_clk),
    .D(net),
    .SET_B(_003_),
    .Q(reset_ff1));
 sky130_fd_sc_hd__conb_1 _821__28 (.LO(net));
 sky130_fd_sc_hd__dfstp_2 _822_ (.CLK(clknet_4_1_0_clk),
    .D(net28),
    .SET_B(_004_),
    .Q(reset_sync));
 sky130_fd_sc_hd__dfxtp_2 _823_ (.CLK(clknet_4_12_0_clk),
    .D(_046_),
    .Q(\u_pause.button_level ));
 sky130_fd_sc_hd__dfxtp_2 _824_ (.CLK(clknet_4_12_0_clk),
    .D(_047_),
    .Q(pause_pulse));
 sky130_fd_sc_hd__dfxtp_2 _825_ (.CLK(clknet_4_8_0_clk),
    .D(_048_),
    .Q(\u_pause.debounce_count[0] ));
 sky130_fd_sc_hd__dfxtp_2 _826_ (.CLK(clknet_4_8_0_clk),
    .D(net47),
    .Q(\u_pause.debounce_count[1] ));
 sky130_fd_sc_hd__dfxtp_2 _827_ (.CLK(clknet_4_8_0_clk),
    .D(_050_),
    .Q(\u_pause.debounce_count[2] ));
 sky130_fd_sc_hd__dfxtp_2 _828_ (.CLK(clknet_4_8_0_clk),
    .D(_051_),
    .Q(\u_pause.debounce_count[3] ));
 sky130_fd_sc_hd__dfxtp_2 _829_ (.CLK(clknet_4_8_0_clk),
    .D(_052_),
    .Q(\u_pause.debounce_count[4] ));
 sky130_fd_sc_hd__dfxtp_2 _830_ (.CLK(clknet_4_8_0_clk),
    .D(_053_),
    .Q(\u_pause.debounce_count[5] ));
 sky130_fd_sc_hd__dfxtp_2 _831_ (.CLK(clknet_4_8_0_clk),
    .D(_054_),
    .Q(\u_pause.debounce_count[6] ));
 sky130_fd_sc_hd__dfxtp_2 _832_ (.CLK(clknet_4_3_0_clk),
    .D(_055_),
    .Q(\u_pause.debounce_count[7] ));
 sky130_fd_sc_hd__dfxtp_2 _833_ (.CLK(clknet_4_3_0_clk),
    .D(_056_),
    .Q(\u_pause.debounce_count[8] ));
 sky130_fd_sc_hd__dfxtp_2 _834_ (.CLK(clknet_4_3_0_clk),
    .D(_057_),
    .Q(\u_pause.debounce_count[9] ));
 sky130_fd_sc_hd__dfxtp_2 _835_ (.CLK(clknet_4_9_0_clk),
    .D(_058_),
    .Q(\u_pause.debounce_count[10] ));
 sky130_fd_sc_hd__dfxtp_2 _836_ (.CLK(clknet_4_3_0_clk),
    .D(_059_),
    .Q(\u_pause.debounce_count[11] ));
 sky130_fd_sc_hd__dfxtp_2 _837_ (.CLK(clknet_4_3_0_clk),
    .D(_060_),
    .Q(\u_pause.debounce_count[12] ));
 sky130_fd_sc_hd__dfxtp_2 _838_ (.CLK(clknet_4_9_0_clk),
    .D(_061_),
    .Q(\u_pause.debounce_count[13] ));
 sky130_fd_sc_hd__dfxtp_2 _839_ (.CLK(clknet_4_9_0_clk),
    .D(_062_),
    .Q(\u_pause.debounce_count[14] ));
 sky130_fd_sc_hd__dfxtp_2 _840_ (.CLK(clknet_4_9_0_clk),
    .D(_063_),
    .Q(\u_pause.debounce_count[15] ));
 sky130_fd_sc_hd__dfxtp_2 _841_ (.CLK(clknet_4_9_0_clk),
    .D(_064_),
    .Q(\u_pause.debounce_count[16] ));
 sky130_fd_sc_hd__dfxtp_2 _842_ (.CLK(clknet_4_1_0_clk),
    .D(_065_),
    .Q(\u_pause.sync_ff1 ));
 sky130_fd_sc_hd__dfxtp_2 _843_ (.CLK(clknet_4_12_0_clk),
    .D(_066_),
    .Q(\u_pause.sync_ff2 ));
 sky130_fd_sc_hd__dfxtp_2 _844_ (.CLK(clknet_4_1_0_clk),
    .D(_067_),
    .Q(\u_resume.button_level ));
 sky130_fd_sc_hd__dfxtp_2 _845_ (.CLK(clknet_4_6_0_clk),
    .D(_068_),
    .Q(resume_pulse));
 sky130_fd_sc_hd__dfxtp_2 _846_ (.CLK(clknet_4_2_0_clk),
    .D(_069_),
    .Q(\u_resume.debounce_count[0] ));
 sky130_fd_sc_hd__dfxtp_2 _847_ (.CLK(clknet_4_2_0_clk),
    .D(net49),
    .Q(\u_resume.debounce_count[1] ));
 sky130_fd_sc_hd__dfxtp_2 _848_ (.CLK(clknet_4_3_0_clk),
    .D(_071_),
    .Q(\u_resume.debounce_count[2] ));
 sky130_fd_sc_hd__dfxtp_2 _849_ (.CLK(clknet_4_2_0_clk),
    .D(_072_),
    .Q(\u_resume.debounce_count[3] ));
 sky130_fd_sc_hd__dfxtp_2 _850_ (.CLK(clknet_4_2_0_clk),
    .D(_073_),
    .Q(\u_resume.debounce_count[4] ));
 sky130_fd_sc_hd__dfxtp_2 _851_ (.CLK(clknet_4_2_0_clk),
    .D(_074_),
    .Q(\u_resume.debounce_count[5] ));
 sky130_fd_sc_hd__dfxtp_2 _852_ (.CLK(clknet_4_0_0_clk),
    .D(_075_),
    .Q(\u_resume.debounce_count[6] ));
 sky130_fd_sc_hd__dfxtp_2 _853_ (.CLK(clknet_4_2_0_clk),
    .D(_076_),
    .Q(\u_resume.debounce_count[7] ));
 sky130_fd_sc_hd__dfxtp_2 _854_ (.CLK(clknet_4_0_0_clk),
    .D(_077_),
    .Q(\u_resume.debounce_count[8] ));
 sky130_fd_sc_hd__dfxtp_2 _855_ (.CLK(clknet_4_2_0_clk),
    .D(_078_),
    .Q(\u_resume.debounce_count[9] ));
 sky130_fd_sc_hd__dfxtp_2 _856_ (.CLK(clknet_4_0_0_clk),
    .D(_079_),
    .Q(\u_resume.debounce_count[10] ));
 sky130_fd_sc_hd__dfxtp_2 _857_ (.CLK(clknet_4_0_0_clk),
    .D(_080_),
    .Q(\u_resume.debounce_count[11] ));
 sky130_fd_sc_hd__dfxtp_2 _858_ (.CLK(clknet_4_3_0_clk),
    .D(_081_),
    .Q(\u_resume.debounce_count[12] ));
 sky130_fd_sc_hd__dfxtp_2 _859_ (.CLK(clknet_4_9_0_clk),
    .D(_082_),
    .Q(\u_resume.debounce_count[13] ));
 sky130_fd_sc_hd__dfxtp_2 _860_ (.CLK(clknet_4_0_0_clk),
    .D(_083_),
    .Q(\u_resume.debounce_count[14] ));
 sky130_fd_sc_hd__dfxtp_2 _861_ (.CLK(clknet_4_0_0_clk),
    .D(_084_),
    .Q(\u_resume.debounce_count[15] ));
 sky130_fd_sc_hd__dfxtp_2 _862_ (.CLK(clknet_4_0_0_clk),
    .D(_085_),
    .Q(\u_resume.debounce_count[16] ));
 sky130_fd_sc_hd__dfxtp_2 _863_ (.CLK(clknet_4_1_0_clk),
    .D(_086_),
    .Q(\u_resume.sync_ff1 ));
 sky130_fd_sc_hd__dfxtp_2 _864_ (.CLK(clknet_4_1_0_clk),
    .D(_087_),
    .Q(\u_resume.sync_ff2 ));
 sky130_fd_sc_hd__dfxtp_2 _865_ (.CLK(clknet_4_4_0_clk),
    .D(_088_),
    .Q(\u_start.button_level ));
 sky130_fd_sc_hd__dfxtp_2 _866_ (.CLK(clknet_4_6_0_clk),
    .D(_089_),
    .Q(start_pulse));
 sky130_fd_sc_hd__dfxtp_2 _867_ (.CLK(clknet_4_6_0_clk),
    .D(_090_),
    .Q(\u_start.debounce_count[0] ));
 sky130_fd_sc_hd__dfxtp_2 _868_ (.CLK(clknet_4_6_0_clk),
    .D(net52),
    .Q(\u_start.debounce_count[1] ));
 sky130_fd_sc_hd__dfxtp_2 _869_ (.CLK(clknet_4_4_0_clk),
    .D(_092_),
    .Q(\u_start.debounce_count[2] ));
 sky130_fd_sc_hd__dfxtp_2 _870_ (.CLK(clknet_4_1_0_clk),
    .D(_093_),
    .Q(\u_start.debounce_count[3] ));
 sky130_fd_sc_hd__dfxtp_2 _871_ (.CLK(clknet_4_4_0_clk),
    .D(_094_),
    .Q(\u_start.debounce_count[4] ));
 sky130_fd_sc_hd__dfxtp_2 _872_ (.CLK(clknet_4_4_0_clk),
    .D(_095_),
    .Q(\u_start.debounce_count[5] ));
 sky130_fd_sc_hd__dfxtp_2 _873_ (.CLK(clknet_4_5_0_clk),
    .D(_096_),
    .Q(\u_start.debounce_count[6] ));
 sky130_fd_sc_hd__dfxtp_2 _874_ (.CLK(clknet_4_5_0_clk),
    .D(_097_),
    .Q(\u_start.debounce_count[7] ));
 sky130_fd_sc_hd__dfxtp_2 _875_ (.CLK(clknet_4_5_0_clk),
    .D(_098_),
    .Q(\u_start.debounce_count[8] ));
 sky130_fd_sc_hd__dfxtp_2 _876_ (.CLK(clknet_4_5_0_clk),
    .D(_099_),
    .Q(\u_start.debounce_count[9] ));
 sky130_fd_sc_hd__dfxtp_2 _877_ (.CLK(clknet_4_5_0_clk),
    .D(_100_),
    .Q(\u_start.debounce_count[10] ));
 sky130_fd_sc_hd__dfxtp_2 _878_ (.CLK(clknet_4_5_0_clk),
    .D(_101_),
    .Q(\u_start.debounce_count[11] ));
 sky130_fd_sc_hd__dfxtp_2 _879_ (.CLK(clknet_4_7_0_clk),
    .D(_102_),
    .Q(\u_start.debounce_count[12] ));
 sky130_fd_sc_hd__dfxtp_2 _880_ (.CLK(clknet_4_6_0_clk),
    .D(_103_),
    .Q(\u_start.debounce_count[13] ));
 sky130_fd_sc_hd__dfxtp_2 _881_ (.CLK(clknet_4_7_0_clk),
    .D(_104_),
    .Q(\u_start.debounce_count[14] ));
 sky130_fd_sc_hd__dfxtp_2 _882_ (.CLK(clknet_4_7_0_clk),
    .D(_105_),
    .Q(\u_start.debounce_count[15] ));
 sky130_fd_sc_hd__dfxtp_2 _883_ (.CLK(clknet_4_5_0_clk),
    .D(_106_),
    .Q(\u_start.debounce_count[16] ));
 sky130_fd_sc_hd__dfxtp_2 _884_ (.CLK(clknet_4_4_0_clk),
    .D(_107_),
    .Q(\u_start.sync_ff1 ));
 sky130_fd_sc_hd__dfxtp_2 _885_ (.CLK(clknet_4_4_0_clk),
    .D(_108_),
    .Q(\u_start.sync_ff2 ));
 sky130_fd_sc_hd__dfxtp_2 _886_ (.CLK(clknet_4_15_0_clk),
    .D(_109_),
    .Q(scan_toggle));
 sky130_fd_sc_hd__dfxtp_2 _887_ (.CLK(clknet_4_4_0_clk),
    .D(_110_),
    .Q(\u_timer.u_clock.scan_count[0] ));
 sky130_fd_sc_hd__dfxtp_2 _888_ (.CLK(clknet_4_6_0_clk),
    .D(net97),
    .Q(\u_timer.u_clock.scan_count[1] ));
 sky130_fd_sc_hd__buf_2 _890_ (.A(net24),
    .X(net5));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_1_0_0_clk (.A(clknet_0_clk),
    .X(clknet_1_0_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_1_1_0_clk (.A(clknet_0_clk),
    .X(clknet_1_1_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_2_0_0_clk (.A(clknet_1_0_0_clk),
    .X(clknet_2_0_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_2_1_0_clk (.A(clknet_1_0_0_clk),
    .X(clknet_2_1_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_2_2_0_clk (.A(clknet_1_1_0_clk),
    .X(clknet_2_2_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_2_3_0_clk (.A(clknet_1_1_0_clk),
    .X(clknet_2_3_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_0_0_clk (.A(clknet_2_0_0_clk),
    .X(clknet_4_0_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_10_0_clk (.A(clknet_2_2_0_clk),
    .X(clknet_4_10_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_11_0_clk (.A(clknet_2_2_0_clk),
    .X(clknet_4_11_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_12_0_clk (.A(clknet_2_3_0_clk),
    .X(clknet_4_12_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_13_0_clk (.A(clknet_2_3_0_clk),
    .X(clknet_4_13_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_14_0_clk (.A(clknet_2_3_0_clk),
    .X(clknet_4_14_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_15_0_clk (.A(clknet_2_3_0_clk),
    .X(clknet_4_15_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_1_0_clk (.A(clknet_2_0_0_clk),
    .X(clknet_4_1_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_2_0_clk (.A(clknet_2_0_0_clk),
    .X(clknet_4_2_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_3_0_clk (.A(clknet_2_0_0_clk),
    .X(clknet_4_3_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_4_0_clk (.A(clknet_2_1_0_clk),
    .X(clknet_4_4_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_5_0_clk (.A(clknet_2_1_0_clk),
    .X(clknet_4_5_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_6_0_clk (.A(clknet_2_1_0_clk),
    .X(clknet_4_6_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_7_0_clk (.A(clknet_2_1_0_clk),
    .X(clknet_4_7_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_8_0_clk (.A(clknet_2_2_0_clk),
    .X(clknet_4_8_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_9_0_clk (.A(clknet_2_2_0_clk),
    .X(clknet_4_9_0_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload0 (.A(clknet_4_1_0_clk));
 sky130_fd_sc_hd__buf_2 fanout14 (.A(_356_),
    .X(net14));
 sky130_fd_sc_hd__buf_1 fanout15 (.A(_356_),
    .X(net15));
 sky130_fd_sc_hd__buf_2 fanout16 (.A(_315_),
    .X(net16));
 sky130_fd_sc_hd__buf_1 fanout17 (.A(_315_),
    .X(net17));
 sky130_fd_sc_hd__buf_1 fanout18 (.A(_274_),
    .X(net18));
 sky130_fd_sc_hd__buf_1 fanout19 (.A(_274_),
    .X(net19));
 sky130_fd_sc_hd__buf_1 fanout20 (.A(_194_),
    .X(net20));
 sky130_fd_sc_hd__buf_2 fanout21 (.A(_148_),
    .X(net21));
 sky130_fd_sc_hd__buf_1 fanout22 (.A(_148_),
    .X(net22));
 sky130_fd_sc_hd__buf_1 fanout23 (.A(_119_),
    .X(net23));
 sky130_fd_sc_hd__buf_2 fanout24 (.A(scan_toggle),
    .X(net24));
 sky130_fd_sc_hd__buf_2 fanout25 (.A(\count[2] ),
    .X(net25));
 sky130_fd_sc_hd__buf_2 fanout26 (.A(\count[1] ),
    .X(net26));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout27 (.A(\count[1] ),
    .X(net27));
 sky130_fd_sc_hd__dlygate4sd3_1 hold100 (.A(\u_pause.debounce_count[10] ),
    .X(net99));
 sky130_fd_sc_hd__dlygate4sd3_1 hold101 (.A(\u_resume.sync_ff2 ),
    .X(net100));
 sky130_fd_sc_hd__dlygate4sd3_1 hold102 (.A(\u_timer.u_clock.sec_count[20] ),
    .X(net101));
 sky130_fd_sc_hd__dlygate4sd3_1 hold103 (.A(_036_),
    .X(net102));
 sky130_fd_sc_hd__dlygate4sd3_1 hold104 (.A(pause_pulse),
    .X(net103));
 sky130_fd_sc_hd__dlygate4sd3_1 hold105 (.A(_147_),
    .X(net104));
 sky130_fd_sc_hd__dlygate4sd3_1 hold106 (.A(_001_),
    .X(net105));
 sky130_fd_sc_hd__dlygate4sd3_1 hold107 (.A(\u_timer.u_clock.sec_count[12] ),
    .X(net106));
 sky130_fd_sc_hd__dlygate4sd3_1 hold108 (.A(\u_timer.u_clock.sec_count[23] ),
    .X(net107));
 sky130_fd_sc_hd__dlygate4sd3_1 hold109 (.A(_039_),
    .X(net108));
 sky130_fd_sc_hd__dlygate4sd3_1 hold110 (.A(\u_start.sync_ff2 ),
    .X(net109));
 sky130_fd_sc_hd__dlygate4sd3_1 hold111 (.A(\count[4] ),
    .X(net110));
 sky130_fd_sc_hd__dlygate4sd3_1 hold112 (.A(_044_),
    .X(net111));
 sky130_fd_sc_hd__dlygate4sd3_1 hold113 (.A(\u_timer.u_clock.sec_count[3] ),
    .X(net112));
 sky130_fd_sc_hd__dlygate4sd3_1 hold114 (.A(\u_start.debounce_count[2] ),
    .X(net113));
 sky130_fd_sc_hd__dlygate4sd3_1 hold115 (.A(\u_pause.debounce_count[2] ),
    .X(net114));
 sky130_fd_sc_hd__dlygate4sd3_1 hold116 (.A(\u_pause.sync_ff2 ),
    .X(net115));
 sky130_fd_sc_hd__dlygate4sd3_1 hold117 (.A(\u_start.debounce_count[5] ),
    .X(net116));
 sky130_fd_sc_hd__dlygate4sd3_1 hold118 (.A(\u_pause.debounce_count[5] ),
    .X(net117));
 sky130_fd_sc_hd__dlygate4sd3_1 hold119 (.A(\u_resume.debounce_count[2] ),
    .X(net118));
 sky130_fd_sc_hd__dlygate4sd3_1 hold120 (.A(\u_start.debounce_count[0] ),
    .X(net119));
 sky130_fd_sc_hd__dlygate4sd3_1 hold121 (.A(\u_timer.u_clock.scan_count[7] ),
    .X(net120));
 sky130_fd_sc_hd__dlygate4sd3_1 hold122 (.A(\u_timer.u_clock.scan_count[5] ),
    .X(net121));
 sky130_fd_sc_hd__dlygate4sd3_1 hold123 (.A(\u_pause.debounce_count[0] ),
    .X(net122));
 sky130_fd_sc_hd__dlygate4sd3_1 hold124 (.A(\u_resume.debounce_count[0] ),
    .X(net123));
 sky130_fd_sc_hd__dlygate4sd3_1 hold125 (.A(\u_timer.u_clock.sec_count[21] ),
    .X(net124));
 sky130_fd_sc_hd__dlygate4sd3_1 hold126 (.A(\u_resume.debounce_count[5] ),
    .X(net125));
 sky130_fd_sc_hd__dlygate4sd3_1 hold127 (.A(\u_timer.u_clock.scan_count[4] ),
    .X(net126));
 sky130_fd_sc_hd__dlygate4sd3_1 hold128 (.A(\u_timer.u_clock.sec_count[10] ),
    .X(net127));
 sky130_fd_sc_hd__dlygate4sd3_1 hold129 (.A(\u_pause.debounce_count[8] ),
    .X(net128));
 sky130_fd_sc_hd__dlygate4sd3_1 hold130 (.A(\u_timer.u_clock.sec_count[16] ),
    .X(net129));
 sky130_fd_sc_hd__dlygate4sd3_1 hold131 (.A(\u_timer.u_clock.sec_count[13] ),
    .X(net130));
 sky130_fd_sc_hd__dlygate4sd3_1 hold132 (.A(\u_start.debounce_count[8] ),
    .X(net131));
 sky130_fd_sc_hd__dlygate4sd3_1 hold133 (.A(\u_resume.debounce_count[8] ),
    .X(net132));
 sky130_fd_sc_hd__dlygate4sd3_1 hold134 (.A(\u_timer.u_clock.scan_count[10] ),
    .X(net133));
 sky130_fd_sc_hd__dlygate4sd3_1 hold135 (.A(\count[4] ),
    .X(net134));
 sky130_fd_sc_hd__dlygate4sd3_1 hold136 (.A(\u_pause.debounce_count[12] ),
    .X(net135));
 sky130_fd_sc_hd__dlygate4sd3_1 hold137 (.A(\u_start.debounce_count[2] ),
    .X(net136));
 sky130_fd_sc_hd__dlygate4sd3_1 hold138 (.A(\u_resume.debounce_count[12] ),
    .X(net137));
 sky130_fd_sc_hd__dlygate4sd3_1 hold29 (.A(reset_ff1),
    .X(net28));
 sky130_fd_sc_hd__dlygate4sd3_1 hold30 (.A(start_pulse),
    .X(net29));
 sky130_fd_sc_hd__dlygate4sd3_1 hold31 (.A(\u_pause.sync_ff1 ),
    .X(net30));
 sky130_fd_sc_hd__dlygate4sd3_1 hold32 (.A(\u_timer.u_clock.scan_count[12] ),
    .X(net31));
 sky130_fd_sc_hd__dlygate4sd3_1 hold33 (.A(\u_resume.sync_ff1 ),
    .X(net32));
 sky130_fd_sc_hd__dlygate4sd3_1 hold34 (.A(\u_start.sync_ff1 ),
    .X(net33));
 sky130_fd_sc_hd__dlygate4sd3_1 hold35 (.A(\u_pause.debounce_count[3] ),
    .X(net34));
 sky130_fd_sc_hd__dlygate4sd3_1 hold36 (.A(\u_start.debounce_count[3] ),
    .X(net35));
 sky130_fd_sc_hd__dlygate4sd3_1 hold37 (.A(\u_resume.debounce_count[3] ),
    .X(net36));
 sky130_fd_sc_hd__dlygate4sd3_1 hold38 (.A(\u_timer.u_clock.sec_count[2] ),
    .X(net37));
 sky130_fd_sc_hd__dlygate4sd3_1 hold39 (.A(\u_timer.u_clock.sec_count[19] ),
    .X(net38));
 sky130_fd_sc_hd__dlygate4sd3_1 hold40 (.A(\u_timer.u_clock.sec_count[4] ),
    .X(net39));
 sky130_fd_sc_hd__dlygate4sd3_1 hold41 (.A(\u_timer.u_clock.sec_count[15] ),
    .X(net40));
 sky130_fd_sc_hd__dlygate4sd3_1 hold42 (.A(\u_start.debounce_count[13] ),
    .X(net41));
 sky130_fd_sc_hd__dlygate4sd3_1 hold43 (.A(\u_start.debounce_count[7] ),
    .X(net42));
 sky130_fd_sc_hd__dlygate4sd3_1 hold44 (.A(\u_timer.u_clock.sec_count[1] ),
    .X(net43));
 sky130_fd_sc_hd__dlygate4sd3_1 hold45 (.A(\u_timer.u_clock.sec_count[9] ),
    .X(net44));
 sky130_fd_sc_hd__dlygate4sd3_1 hold46 (.A(\u_resume.debounce_count[13] ),
    .X(net45));
 sky130_fd_sc_hd__dlygate4sd3_1 hold47 (.A(\u_pause.debounce_count[1] ),
    .X(net46));
 sky130_fd_sc_hd__dlygate4sd3_1 hold48 (.A(_049_),
    .X(net47));
 sky130_fd_sc_hd__dlygate4sd3_1 hold49 (.A(\u_resume.debounce_count[1] ),
    .X(net48));
 sky130_fd_sc_hd__dlygate4sd3_1 hold50 (.A(_070_),
    .X(net49));
 sky130_fd_sc_hd__dlygate4sd3_1 hold51 (.A(\u_pause.debounce_count[7] ),
    .X(net50));
 sky130_fd_sc_hd__dlygate4sd3_1 hold52 (.A(\u_start.debounce_count[1] ),
    .X(net51));
 sky130_fd_sc_hd__dlygate4sd3_1 hold53 (.A(_091_),
    .X(net52));
 sky130_fd_sc_hd__dlygate4sd3_1 hold54 (.A(\u_resume.debounce_count[7] ),
    .X(net53));
 sky130_fd_sc_hd__dlygate4sd3_1 hold55 (.A(\u_pause.debounce_count[13] ),
    .X(net54));
 sky130_fd_sc_hd__dlygate4sd3_1 hold56 (.A(\u_start.debounce_count[16] ),
    .X(net55));
 sky130_fd_sc_hd__dlygate4sd3_1 hold57 (.A(\u_resume.debounce_count[16] ),
    .X(net56));
 sky130_fd_sc_hd__dlygate4sd3_1 hold58 (.A(\u_timer.u_clock.scan_count[2] ),
    .X(net57));
 sky130_fd_sc_hd__dlygate4sd3_1 hold59 (.A(_195_),
    .X(net58));
 sky130_fd_sc_hd__dlygate4sd3_1 hold60 (.A(\u_pause.debounce_count[16] ),
    .X(net59));
 sky130_fd_sc_hd__dlygate4sd3_1 hold61 (.A(\u_timer.u_clock.sec_count[8] ),
    .X(net60));
 sky130_fd_sc_hd__dlygate4sd3_1 hold62 (.A(\u_timer.u_clock.sec_count[17] ),
    .X(net61));
 sky130_fd_sc_hd__dlygate4sd3_1 hold63 (.A(\u_timer.u_clock.scan_count[11] ),
    .X(net62));
 sky130_fd_sc_hd__dlygate4sd3_1 hold64 (.A(\u_resume.debounce_count[6] ),
    .X(net63));
 sky130_fd_sc_hd__dlygate4sd3_1 hold65 (.A(\u_timer.u_clock.sec_count[11] ),
    .X(net64));
 sky130_fd_sc_hd__dlygate4sd3_1 hold66 (.A(\u_timer.u_clock.scan_count[9] ),
    .X(net65));
 sky130_fd_sc_hd__dlygate4sd3_1 hold67 (.A(\u_timer.u_clock.sec_count[14] ),
    .X(net66));
 sky130_fd_sc_hd__dlygate4sd3_1 hold68 (.A(\u_timer.u_clock.sec_count[0] ),
    .X(net67));
 sky130_fd_sc_hd__dlygate4sd3_1 hold69 (.A(\u_timer.u_clock.sec_count[7] ),
    .X(net68));
 sky130_fd_sc_hd__dlygate4sd3_1 hold70 (.A(\u_timer.u_clock.sec_count[5] ),
    .X(net69));
 sky130_fd_sc_hd__dlygate4sd3_1 hold71 (.A(\u_start.debounce_count[11] ),
    .X(net70));
 sky130_fd_sc_hd__dlygate4sd3_1 hold72 (.A(\u_pause.debounce_count[11] ),
    .X(net71));
 sky130_fd_sc_hd__dlygate4sd3_1 hold73 (.A(\u_resume.debounce_count[11] ),
    .X(net72));
 sky130_fd_sc_hd__dlygate4sd3_1 hold74 (.A(\u_timer.u_clock.scan_count[10] ),
    .X(net73));
 sky130_fd_sc_hd__dlygate4sd3_1 hold75 (.A(\u_timer.u_clock.scan_count[8] ),
    .X(net74));
 sky130_fd_sc_hd__dlygate4sd3_1 hold76 (.A(\u_start.debounce_count[6] ),
    .X(net75));
 sky130_fd_sc_hd__dlygate4sd3_1 hold77 (.A(\u_timer.u_clock.sec_count[6] ),
    .X(net76));
 sky130_fd_sc_hd__dlygate4sd3_1 hold78 (.A(_022_),
    .X(net77));
 sky130_fd_sc_hd__dlygate4sd3_1 hold79 (.A(\u_pause.debounce_count[6] ),
    .X(net78));
 sky130_fd_sc_hd__dlygate4sd3_1 hold80 (.A(\u_timer.u_clock.scan_count[6] ),
    .X(net79));
 sky130_fd_sc_hd__dlygate4sd3_1 hold81 (.A(resume_pulse),
    .X(net80));
 sky130_fd_sc_hd__dlygate4sd3_1 hold82 (.A(_145_),
    .X(net81));
 sky130_fd_sc_hd__dlygate4sd3_1 hold83 (.A(\u_pause.debounce_count[12] ),
    .X(net82));
 sky130_fd_sc_hd__dlygate4sd3_1 hold84 (.A(\u_timer.u_clock.sec_count[22] ),
    .X(net83));
 sky130_fd_sc_hd__dlygate4sd3_1 hold85 (.A(\u_resume.debounce_count[12] ),
    .X(net84));
 sky130_fd_sc_hd__dlygate4sd3_1 hold86 (.A(\u_start.debounce_count[12] ),
    .X(net85));
 sky130_fd_sc_hd__dlygate4sd3_1 hold87 (.A(\u_resume.debounce_count[15] ),
    .X(net86));
 sky130_fd_sc_hd__dlygate4sd3_1 hold88 (.A(\u_start.debounce_count[15] ),
    .X(net87));
 sky130_fd_sc_hd__dlygate4sd3_1 hold89 (.A(\u_pause.debounce_count[9] ),
    .X(net88));
 sky130_fd_sc_hd__dlygate4sd3_1 hold90 (.A(\u_resume.debounce_count[9] ),
    .X(net89));
 sky130_fd_sc_hd__dlygate4sd3_1 hold91 (.A(\u_pause.debounce_count[15] ),
    .X(net90));
 sky130_fd_sc_hd__dlygate4sd3_1 hold92 (.A(\count[5] ),
    .X(net91));
 sky130_fd_sc_hd__dlygate4sd3_1 hold93 (.A(\u_start.debounce_count[9] ),
    .X(net92));
 sky130_fd_sc_hd__dlygate4sd3_1 hold94 (.A(\u_start.debounce_count[10] ),
    .X(net93));
 sky130_fd_sc_hd__dlygate4sd3_1 hold95 (.A(\u_timer.u_clock.sec_count[18] ),
    .X(net94));
 sky130_fd_sc_hd__dlygate4sd3_1 hold96 (.A(\u_timer.u_clock.scan_count[0] ),
    .X(net95));
 sky130_fd_sc_hd__dlygate4sd3_1 hold97 (.A(_188_),
    .X(net96));
 sky130_fd_sc_hd__dlygate4sd3_1 hold98 (.A(_111_),
    .X(net97));
 sky130_fd_sc_hd__dlygate4sd3_1 hold99 (.A(\u_resume.debounce_count[10] ),
    .X(net98));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input1 (.A(pause),
    .X(net1));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input2 (.A(reset),
    .X(net2));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input3 (.A(resume),
    .X(net3));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input4 (.A(start),
    .X(net4));
 sky130_fd_sc_hd__clkbuf_2 max_cap139 (.A(net20),
    .X(net138));
 sky130_fd_sc_hd__buf_2 max_cap140 (.A(net19),
    .X(net139));
 sky130_fd_sc_hd__buf_2 max_cap141 (.A(net18),
    .X(net140));
 sky130_fd_sc_hd__buf_2 max_cap142 (.A(net17),
    .X(net141));
 sky130_fd_sc_hd__buf_2 max_cap143 (.A(net15),
    .X(net142));
 sky130_fd_sc_hd__clkdlybuf4s25_1 max_cap144 (.A(_351_),
    .X(net143));
 sky130_fd_sc_hd__clkdlybuf4s25_1 max_cap145 (.A(_310_),
    .X(net144));
 sky130_fd_sc_hd__clkdlybuf4s25_1 max_cap146 (.A(_269_),
    .X(net145));
 sky130_fd_sc_hd__buf_1 output10 (.A(net10),
    .X(seg[3]));
 sky130_fd_sc_hd__buf_1 output11 (.A(net11),
    .X(seg[4]));
 sky130_fd_sc_hd__buf_1 output12 (.A(net12),
    .X(seg[5]));
 sky130_fd_sc_hd__buf_1 output13 (.A(net13),
    .X(seg[6]));
 sky130_fd_sc_hd__buf_1 output5 (.A(net5),
    .X(digit_select[0]));
 sky130_fd_sc_hd__buf_1 output6 (.A(net6),
    .X(digit_select[1]));
 sky130_fd_sc_hd__buf_1 output7 (.A(net7),
    .X(seg[0]));
 sky130_fd_sc_hd__buf_1 output8 (.A(net8),
    .X(seg[1]));
 sky130_fd_sc_hd__buf_1 output9 (.A(net9),
    .X(seg[2]));
endmodule

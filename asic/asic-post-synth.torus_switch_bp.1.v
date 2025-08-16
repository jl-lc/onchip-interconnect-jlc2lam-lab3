/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : V-2023.12-SP2
// Date      : Wed Jul  9 03:18:27 2025
/////////////////////////////////////////////////////////////


module shadow_reg_combi_D_W5_0 ( clk, rst, i_v, i_d, o_b, i_b, o_v, o_d );
  input [4:0] i_d;
  output [4:0] o_d;
  input clk, rst, i_v, o_b;
  output i_b, o_v;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23;

  DFD1 \s_d_r_reg[0]  ( .D(n23), .CP(clk), .QN(n5) );
  DFD1 \s_d_r_reg[2]  ( .D(n21), .CP(clk), .QN(n3) );
  DFD1 \s_d_r_reg[1]  ( .D(n22), .CP(clk), .QN(n4) );
  DFD1 \s_d_r_reg[4]  ( .D(n19), .CP(clk), .QN(n1) );
  DFD1 \s_d_r_reg[3]  ( .D(n20), .CP(clk), .QN(n2) );
  DFD1 s_v_r_reg ( .D(n18), .CP(clk), .QN(n8) );
  DFD1 o_b_r_reg ( .D(n9), .CP(clk), .Q(i_b), .QN(n7) );
  INVD1 U3 ( .I(n17), .ZN(n6) );
  ND2D1 U4 ( .A1(n9), .A2(n7), .ZN(n17) );
  INVD1 U5 ( .I(n16), .ZN(n9) );
  OAI22D1 U6 ( .A1(n7), .A2(n5), .B1(i_b), .B2(n15), .ZN(o_d[0]) );
  OAI22D1 U7 ( .A1(n7), .A2(n8), .B1(i_b), .B2(n10), .ZN(o_v) );
  OAI22D1 U8 ( .A1(n15), .A2(n17), .B1(n6), .B2(n5), .ZN(n23) );
  OAI22D1 U9 ( .A1(n14), .A2(n17), .B1(n6), .B2(n4), .ZN(n22) );
  OAI22D1 U10 ( .A1(n13), .A2(n17), .B1(n6), .B2(n3), .ZN(n21) );
  OAI22D1 U11 ( .A1(n12), .A2(n17), .B1(n6), .B2(n2), .ZN(n20) );
  OAI22D1 U12 ( .A1(n11), .A2(n17), .B1(n6), .B2(n1), .ZN(n19) );
  IND2D1 U13 ( .A1(rst), .B1(o_b), .ZN(n16) );
  OAI32D1 U14 ( .A1(n16), .A2(n7), .A3(n8), .B1(n10), .B2(n17), .ZN(n18) );
  OAI22D1 U15 ( .A1(n7), .A2(n1), .B1(i_b), .B2(n11), .ZN(o_d[4]) );
  OAI22D1 U16 ( .A1(n7), .A2(n2), .B1(i_b), .B2(n12), .ZN(o_d[3]) );
  OAI22D1 U17 ( .A1(n7), .A2(n3), .B1(i_b), .B2(n13), .ZN(o_d[2]) );
  OAI22D1 U18 ( .A1(n7), .A2(n4), .B1(i_b), .B2(n14), .ZN(o_d[1]) );
  INVD1 U19 ( .I(i_v), .ZN(n10) );
  INVD1 U20 ( .I(i_d[4]), .ZN(n11) );
  INVD1 U21 ( .I(i_d[3]), .ZN(n12) );
  INVD1 U22 ( .I(i_d[2]), .ZN(n13) );
  INVD1 U23 ( .I(i_d[1]), .ZN(n14) );
  INVD1 U24 ( .I(i_d[0]), .ZN(n15) );
endmodule


module DOR_BP_X_W2_Y_W2_X2_Y2 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, 
        e_b, s_b, client_b, w_b, n_b, e_v, s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v, e_b, s_b, client_b;
  output w_b, n_b, e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   n1, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24;

  MAOI22D1 U20 ( .A1(n21), .A2(e_b), .B1(n24), .B2(n21), .ZN(n9) );
  MOAI22D1 U22 ( .A1(n24), .A2(n23), .B1(n23), .B2(e_b), .ZN(n22) );
  INVD1 U3 ( .I(n11), .ZN(w2s) );
  INVD1 U4 ( .I(n12), .ZN(w2e) );
  INVD1 U5 ( .I(n21), .ZN(n5) );
  INVD1 U6 ( .I(n14), .ZN(n2s) );
  ND3D1 U7 ( .A1(n9), .A2(n5), .A3(w_v), .ZN(n11) );
  IND2D1 U8 ( .A1(w_x[0]), .B1(w_x[1]), .ZN(n21) );
  ND3D1 U9 ( .A1(n9), .A2(n21), .A3(w_v), .ZN(n12) );
  OAI31D1 U10 ( .A1(n8), .A2(n7), .A3(n22), .B(n12), .ZN(e_v) );
  INVD1 U11 ( .I(n23), .ZN(n7) );
  OAI221D0 U12 ( .A1(n8), .A2(n13), .B1(n1), .B2(n14), .C(n15), .ZN(s_v) );
  ND2D1 U13 ( .A1(n18), .A2(n19), .ZN(n13) );
  INVD1 U14 ( .I(n17), .ZN(n1) );
  ND4D1 U15 ( .A1(w_v), .A2(n9), .A3(n5), .A4(n16), .ZN(n15) );
  IIND4D1 U16 ( .A1(n_y[0]), .A2(n_x[0]), .B1(n_y[1]), .B2(n_x[1]), .ZN(n17)
         );
  ND2D1 U17 ( .A1(n24), .A2(n_v), .ZN(n14) );
  IND2D1 U18 ( .A1(w_y[0]), .B1(w_y[1]), .ZN(n16) );
  NR2D1 U19 ( .A1(n22), .A2(n23), .ZN(n18) );
  NR2D1 U21 ( .A1(n22), .A2(n8), .ZN(i_ack) );
  AOI21D1 U23 ( .A1(n9), .A2(n10), .B(n6), .ZN(w_b) );
  INVD1 U24 ( .I(w_v), .ZN(n6) );
  ND2D1 U25 ( .A1(n_v), .A2(n5), .ZN(n10) );
  OAI222D0 U26 ( .A1(n19), .A2(n20), .B1(n16), .B2(n11), .C1(n14), .C2(n17), 
        .ZN(o_v) );
  ND2D1 U27 ( .A1(i_v), .A2(n18), .ZN(n20) );
  NR2D1 U28 ( .A1(client_b), .A2(s_b), .ZN(n24) );
  INR2D1 U29 ( .A1(n_v), .B1(n24), .ZN(n_b) );
  IND2D1 U30 ( .A1(i_x[0]), .B1(i_x[1]), .ZN(n23) );
  IND2D1 U31 ( .A1(i_y[0]), .B1(i_y[1]), .ZN(n19) );
  INVD1 U32 ( .I(i_v), .ZN(n8) );
endmodule


module torus_xbar_1b_0 ( wtoe, wtos, ntos, ni, wi, pi, so, eo );
  input wtoe, wtos, ntos, ni, wi, pi;
  output so, eo;
  wire   n1, n2;

  MOAI22D1 U1 ( .A1(ntos), .A2(n2), .B1(ntos), .B2(ni), .ZN(so) );
  MAOI22D1 U2 ( .A1(wtos), .A2(wi), .B1(n1), .B2(wtos), .ZN(n2) );
  MOAI22D1 U3 ( .A1(wtoe), .A2(n1), .B1(wi), .B2(wtoe), .ZN(eo) );
  INVD1 U4 ( .I(pi), .ZN(n1) );
endmodule


module shadow_reg_combi_D_W6 ( clk, rst, i_v, i_d, o_b, i_b, o_v, o_d );
  input [5:0] i_d;
  output [5:0] o_d;
  input clk, rst, i_v, o_b;
  output i_b, o_v;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26;

  DFD1 \s_d_r_reg[5]  ( .D(n21), .CP(clk), .QN(n1) );
  DFD1 \s_d_r_reg[4]  ( .D(n22), .CP(clk), .QN(n2) );
  DFD1 \s_d_r_reg[3]  ( .D(n23), .CP(clk), .QN(n3) );
  DFD1 \s_d_r_reg[2]  ( .D(n24), .CP(clk), .QN(n4) );
  DFD1 \s_d_r_reg[1]  ( .D(n25), .CP(clk), .QN(n5) );
  DFD1 \s_d_r_reg[0]  ( .D(n26), .CP(clk), .QN(n6) );
  DFD1 s_v_r_reg ( .D(n20), .CP(clk), .QN(n9) );
  DFQD1 o_b_r_reg ( .D(n10), .CP(clk), .Q(i_b) );
  INVD1 U3 ( .I(n19), .ZN(n7) );
  INVD1 U4 ( .I(i_d[2]), .ZN(n15) );
  INVD1 U5 ( .I(i_d[4]), .ZN(n13) );
  INVD1 U6 ( .I(i_d[1]), .ZN(n16) );
  INVD1 U7 ( .I(i_d[3]), .ZN(n14) );
  INVD1 U8 ( .I(i_d[5]), .ZN(n12) );
  ND2D1 U9 ( .A1(n10), .A2(n8), .ZN(n19) );
  INVD1 U10 ( .I(n18), .ZN(n10) );
  OAI22D1 U11 ( .A1(n15), .A2(n19), .B1(n7), .B2(n4), .ZN(n24) );
  OAI22D1 U12 ( .A1(n13), .A2(n19), .B1(n7), .B2(n2), .ZN(n22) );
  OAI22D1 U13 ( .A1(n16), .A2(n19), .B1(n7), .B2(n5), .ZN(n25) );
  OAI22D1 U14 ( .A1(n14), .A2(n19), .B1(n7), .B2(n3), .ZN(n23) );
  OAI22D1 U15 ( .A1(n17), .A2(n19), .B1(n7), .B2(n6), .ZN(n26) );
  INVD1 U16 ( .I(i_d[0]), .ZN(n17) );
  OAI32D1 U17 ( .A1(n18), .A2(n8), .A3(n9), .B1(n11), .B2(n19), .ZN(n20) );
  INVD1 U18 ( .I(i_v), .ZN(n11) );
  OAI22D1 U19 ( .A1(n12), .A2(n19), .B1(n7), .B2(n1), .ZN(n21) );
  INVD1 U20 ( .I(i_b), .ZN(n8) );
  OAI22D1 U21 ( .A1(n8), .A2(n6), .B1(i_b), .B2(n17), .ZN(o_d[0]) );
  OAI22D1 U22 ( .A1(n8), .A2(n5), .B1(i_b), .B2(n16), .ZN(o_d[1]) );
  OAI22D1 U23 ( .A1(n8), .A2(n4), .B1(i_b), .B2(n15), .ZN(o_d[2]) );
  OAI22D1 U24 ( .A1(n8), .A2(n3), .B1(i_b), .B2(n14), .ZN(o_d[3]) );
  OAI22D1 U25 ( .A1(n8), .A2(n2), .B1(i_b), .B2(n13), .ZN(o_d[4]) );
  OAI22D1 U26 ( .A1(n8), .A2(n1), .B1(i_b), .B2(n12), .ZN(o_d[5]) );
  OAI22D1 U27 ( .A1(n8), .A2(n9), .B1(i_b), .B2(n11), .ZN(o_v) );
  IND2D1 U28 ( .A1(rst), .B1(o_b), .ZN(n18) );
endmodule


module shadow_reg_combi_D_W5_1 ( clk, rst, i_v, i_d, o_b, i_b, o_v, o_d );
  input [4:0] i_d;
  output [4:0] o_d;
  input clk, rst, i_v, o_b;
  output i_b, o_v;
  wire   n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37,
         n38, n39, n40, n41, n42, n43, n44, n45, n46;

  DFQD1 o_b_r_reg ( .D(n38), .CP(clk), .Q(i_b) );
  DFD1 \s_d_r_reg[4]  ( .D(n28), .CP(clk), .QN(n46) );
  DFD1 \s_d_r_reg[3]  ( .D(n27), .CP(clk), .QN(n45) );
  DFD1 \s_d_r_reg[2]  ( .D(n26), .CP(clk), .QN(n44) );
  DFD1 \s_d_r_reg[1]  ( .D(n25), .CP(clk), .QN(n43) );
  DFD1 \s_d_r_reg[0]  ( .D(n24), .CP(clk), .QN(n42) );
  DFD1 s_v_r_reg ( .D(n29), .CP(clk), .QN(n39) );
  INVD1 U3 ( .I(n30), .ZN(n41) );
  INVD1 U4 ( .I(i_d[0]), .ZN(n32) );
  INVD1 U5 ( .I(i_d[1]), .ZN(n33) );
  INVD1 U6 ( .I(i_d[2]), .ZN(n34) );
  INVD1 U7 ( .I(i_d[3]), .ZN(n35) );
  INVD1 U8 ( .I(i_d[4]), .ZN(n36) );
  INVD1 U9 ( .I(i_v), .ZN(n37) );
  ND2D1 U10 ( .A1(n38), .A2(n40), .ZN(n30) );
  INVD1 U11 ( .I(n31), .ZN(n38) );
  OAI22D1 U12 ( .A1(n32), .A2(n30), .B1(n41), .B2(n42), .ZN(n24) );
  OAI22D1 U13 ( .A1(n33), .A2(n30), .B1(n41), .B2(n43), .ZN(n25) );
  OAI22D1 U14 ( .A1(n34), .A2(n30), .B1(n41), .B2(n44), .ZN(n26) );
  OAI22D1 U15 ( .A1(n35), .A2(n30), .B1(n41), .B2(n45), .ZN(n27) );
  OAI22D1 U16 ( .A1(n36), .A2(n30), .B1(n41), .B2(n46), .ZN(n28) );
  OAI32D1 U17 ( .A1(n31), .A2(n40), .A3(n39), .B1(n37), .B2(n30), .ZN(n29) );
  INVD1 U18 ( .I(i_b), .ZN(n40) );
  OAI22D1 U19 ( .A1(n40), .A2(n42), .B1(i_b), .B2(n32), .ZN(o_d[0]) );
  OAI22D1 U20 ( .A1(n40), .A2(n43), .B1(i_b), .B2(n33), .ZN(o_d[1]) );
  OAI22D1 U21 ( .A1(n40), .A2(n44), .B1(i_b), .B2(n34), .ZN(o_d[2]) );
  OAI22D1 U22 ( .A1(n40), .A2(n45), .B1(i_b), .B2(n35), .ZN(o_d[3]) );
  OAI22D1 U23 ( .A1(n40), .A2(n46), .B1(i_b), .B2(n36), .ZN(o_d[4]) );
  OAI22D1 U24 ( .A1(n40), .A2(n39), .B1(i_b), .B2(n37), .ZN(o_v) );
  IND2D1 U25 ( .A1(rst), .B1(o_b), .ZN(n31) );
endmodule


module shadow_reg_combi_D_W5_2 ( clk, rst, i_v, i_d, o_b, i_b, o_v, o_d );
  input [4:0] i_d;
  output [4:0] o_d;
  input clk, rst, i_v, o_b;
  output i_b, o_v;
  wire   n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37,
         n38, n39, n40, n41, n42, n43, n44, n45, n46;

  DFD1 \s_d_r_reg[0]  ( .D(n24), .CP(clk), .QN(n42) );
  DFD1 \s_d_r_reg[2]  ( .D(n26), .CP(clk), .QN(n44) );
  DFD1 \s_d_r_reg[1]  ( .D(n25), .CP(clk), .QN(n43) );
  DFD1 s_v_r_reg ( .D(n29), .CP(clk), .QN(n39) );
  DFD1 \s_d_r_reg[4]  ( .D(n28), .CP(clk), .QN(n46) );
  DFD1 \s_d_r_reg[3]  ( .D(n27), .CP(clk), .QN(n45) );
  DFD1 o_b_r_reg ( .D(n38), .CP(clk), .Q(i_b), .QN(n40) );
  INVD1 U3 ( .I(n30), .ZN(n41) );
  ND2D1 U4 ( .A1(n38), .A2(n40), .ZN(n30) );
  INVD1 U5 ( .I(n31), .ZN(n38) );
  OAI22D1 U6 ( .A1(n40), .A2(n45), .B1(i_b), .B2(n35), .ZN(o_d[3]) );
  OAI22D1 U7 ( .A1(n32), .A2(n30), .B1(n41), .B2(n42), .ZN(n24) );
  OAI22D1 U8 ( .A1(n33), .A2(n30), .B1(n41), .B2(n43), .ZN(n25) );
  OAI22D1 U9 ( .A1(n34), .A2(n30), .B1(n41), .B2(n44), .ZN(n26) );
  OAI22D1 U10 ( .A1(n35), .A2(n30), .B1(n41), .B2(n45), .ZN(n27) );
  OAI22D1 U11 ( .A1(n36), .A2(n30), .B1(n41), .B2(n46), .ZN(n28) );
  IND2D1 U12 ( .A1(rst), .B1(o_b), .ZN(n31) );
  OAI22D1 U13 ( .A1(n40), .A2(n46), .B1(i_b), .B2(n36), .ZN(o_d[4]) );
  OAI32D1 U14 ( .A1(n31), .A2(n40), .A3(n39), .B1(n37), .B2(n30), .ZN(n29) );
  OAI22D1 U15 ( .A1(n40), .A2(n39), .B1(i_b), .B2(n37), .ZN(o_v) );
  OAI22D1 U16 ( .A1(n40), .A2(n43), .B1(i_b), .B2(n33), .ZN(o_d[1]) );
  OAI22D1 U17 ( .A1(n40), .A2(n44), .B1(i_b), .B2(n34), .ZN(o_d[2]) );
  OAI22D1 U18 ( .A1(n40), .A2(n42), .B1(i_b), .B2(n32), .ZN(o_d[0]) );
  INVD1 U19 ( .I(i_v), .ZN(n37) );
  INVD1 U20 ( .I(i_d[0]), .ZN(n32) );
  INVD1 U21 ( .I(i_d[1]), .ZN(n33) );
  INVD1 U22 ( .I(i_d[2]), .ZN(n34) );
  INVD1 U23 ( .I(i_d[3]), .ZN(n35) );
  INVD1 U24 ( .I(i_d[4]), .ZN(n36) );
endmodule


module torus_xbar_1b_1 ( wtoe, wtos, ntos, ni, wi, pi, so, eo );
  input wtoe, wtos, ntos, ni, wi, pi;
  output so, eo;
  wire   n3, n4;

  MOAI22D1 U1 ( .A1(ntos), .A2(n3), .B1(ntos), .B2(ni), .ZN(so) );
  MAOI22D1 U2 ( .A1(wtos), .A2(wi), .B1(n4), .B2(wtos), .ZN(n3) );
  MOAI22D1 U3 ( .A1(wtoe), .A2(n4), .B1(wi), .B2(wtoe), .ZN(eo) );
  INVD1 U4 ( .I(pi), .ZN(n4) );
endmodule


module torus_xbar_1b_2 ( wtoe, wtos, ntos, ni, wi, pi, so, eo );
  input wtoe, wtos, ntos, ni, wi, pi;
  output so, eo;
  wire   n3, n4;

  MOAI22D1 U1 ( .A1(ntos), .A2(n3), .B1(ntos), .B2(ni), .ZN(so) );
  MAOI22D1 U2 ( .A1(wtos), .A2(wi), .B1(n4), .B2(wtos), .ZN(n3) );
  MOAI22D1 U3 ( .A1(wtoe), .A2(n4), .B1(wi), .B2(wtoe), .ZN(eo) );
  INVD1 U4 ( .I(pi), .ZN(n4) );
endmodule


module torus_xbar_1b_3 ( wtoe, wtos, ntos, ni, wi, pi, so, eo );
  input wtoe, wtos, ntos, ni, wi, pi;
  output so, eo;
  wire   n3, n4;

  MOAI22D1 U1 ( .A1(ntos), .A2(n3), .B1(ntos), .B2(ni), .ZN(so) );
  MAOI22D1 U2 ( .A1(wtos), .A2(wi), .B1(n4), .B2(wtos), .ZN(n3) );
  MOAI22D1 U3 ( .A1(wtoe), .A2(n4), .B1(wi), .B2(wtoe), .ZN(eo) );
  INVD1 U4 ( .I(pi), .ZN(n4) );
endmodule


module torus_xbar_1b_4 ( wtoe, wtos, ntos, ni, wi, pi, so, eo );
  input wtoe, wtos, ntos, ni, wi, pi;
  output so, eo;
  wire   n3, n4;

  MOAI22D1 U1 ( .A1(ntos), .A2(n3), .B1(ntos), .B2(ni), .ZN(so) );
  MAOI22D1 U2 ( .A1(wtos), .A2(wi), .B1(n4), .B2(wtos), .ZN(n3) );
  MOAI22D1 U3 ( .A1(wtoe), .A2(n4), .B1(wi), .B2(wtoe), .ZN(eo) );
  INVD1 U4 ( .I(pi), .ZN(n4) );
endmodule


module torus_switch_bp_D_W1 ( clk, rst, n_in_v, n_in_x, n_in_y, n_in_data, 
        w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, e_b, s_b, 
        client_b, w_b, n_b, i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, 
        e_out_v, e_out_x, e_out_y, e_out_data );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [0:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [0:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [0:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [0:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [0:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v, e_b, s_b, client_b;
  output w_b, n_b, i_ack, o_v, s_out_v, e_out_v;
  wire   n_b_c, w_b_c, e_b_c, s_b_c, o_v_c, n2s, w2s, w2e;
  wire   [5:0] n_c;
  wire   [5:0] w_c;
  wire   [5:0] e_c;
  wire   [5:0] s_c;

  shadow_reg_combi_D_W5_0 s_n ( .clk(clk), .rst(rst), .i_v(n_in_v), .i_d({
        n_in_x, n_in_y, n_in_data[0]}), .o_b(n_b_c), .i_b(n_b), .o_v(n_c[5]), 
        .o_d(n_c[4:0]) );
  shadow_reg_combi_D_W5_2 s_w ( .clk(clk), .rst(rst), .i_v(w_in_v), .i_d({
        w_in_x, w_in_y, w_in_data[0]}), .o_b(w_b_c), .i_b(w_b), .o_v(w_c[5]), 
        .o_d(w_c[4:0]) );
  DOR_BP_X_W2_Y_W2_X2_Y2 u_DOR_BP ( .n_x(n_c[4:3]), .n_y(n_c[2:1]), .n_v(
        n_c[5]), .w_x(w_c[4:3]), .w_y(w_c[2:1]), .w_v(w_c[5]), .i_x(i_x), 
        .i_y(i_y), .i_v(i_v), .e_b(e_b_c), .s_b(s_b_c), .client_b(client_b), 
        .w_b(w_b_c), .n_b(n_b_c), .e_v(e_c[5]), .s_v(s_c[5]), .o_v(o_v_c), 
        .n2s(n2s), .w2s(w2s), .w2e(w2e), .i_ack(i_ack) );
  torus_xbar_1b_0 \genblk1[0].u_torus_xbar_1b  ( .wtoe(w2e), .wtos(w2s), 
        .ntos(n2s), .ni(n_c[0]), .wi(w_c[0]), .pi(i_data[0]), .so(s_c[0]), 
        .eo(e_c[0]) );
  torus_xbar_1b_4 \genblk1[1].u_torus_xbar_1b  ( .wtoe(w2e), .wtos(w2s), 
        .ntos(n2s), .ni(n_c[1]), .wi(w_c[1]), .pi(i_y[0]), .so(s_c[1]), .eo(
        e_c[1]) );
  torus_xbar_1b_3 \genblk1[2].u_torus_xbar_1b  ( .wtoe(w2e), .wtos(w2s), 
        .ntos(n2s), .ni(n_c[2]), .wi(w_c[2]), .pi(i_y[1]), .so(s_c[2]), .eo(
        e_c[2]) );
  torus_xbar_1b_2 \genblk1[3].u_torus_xbar_1b  ( .wtoe(w2e), .wtos(w2s), 
        .ntos(n2s), .ni(n_c[3]), .wi(w_c[3]), .pi(i_x[0]), .so(s_c[3]), .eo(
        e_c[3]) );
  torus_xbar_1b_1 \genblk1[4].u_torus_xbar_1b  ( .wtoe(w2e), .wtos(w2s), 
        .ntos(n2s), .ni(n_c[4]), .wi(w_c[4]), .pi(i_x[1]), .so(s_c[4]), .eo(
        e_c[4]) );
  shadow_reg_combi_D_W6 s_s ( .clk(clk), .rst(rst), .i_v(o_v_c), .i_d(s_c), 
        .o_b(s_b), .i_b(s_b_c), .o_v(o_v), .o_d({s_out_v, s_out_x, s_out_y, 
        s_out_data[0]}) );
  shadow_reg_combi_D_W5_1 s_e ( .clk(clk), .rst(rst), .i_v(e_c[5]), .i_d(
        e_c[4:0]), .o_b(e_b), .i_b(e_b_c), .o_v(e_out_v), .o_d({e_out_x, 
        e_out_y, e_out_data[0]}) );
endmodule


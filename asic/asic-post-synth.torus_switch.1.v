/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : V-2023.12-SP2
// Date      : Wed Jul  9 03:17:49 2025
/////////////////////////////////////////////////////////////


module dor_X_W2_Y_W2_X2_Y2 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   n_v, i_v, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13;
  assign n2s = n_v;
  assign i_ack = i_v;

  INVD1 U3 ( .I(w2s), .ZN(n3) );
  OAI21D1 U4 ( .A1(n4), .A2(n2), .B(n6), .ZN(w2e) );
  NR2D1 U5 ( .A1(n4), .A2(n13), .ZN(w2s) );
  INVD1 U6 ( .I(n9), .ZN(n1) );
  INVD1 U7 ( .I(n_v), .ZN(n2) );
  IND2D1 U8 ( .A1(w_x[0]), .B1(w_x[1]), .ZN(n13) );
  OAI222D0 U9 ( .A1(n7), .A2(n3), .B1(n5), .B2(n8), .C1(n1), .C2(n2), .ZN(s_v)
         );
  ND2D1 U10 ( .A1(n10), .A2(n11), .ZN(n8) );
  INR2D1 U11 ( .A1(w_y[1]), .B1(w_y[0]), .ZN(n7) );
  OAI222D0 U12 ( .A1(n3), .A2(n12), .B1(n5), .B2(n11), .C1(n2), .C2(n9), .ZN(
        o_v) );
  IND2D1 U13 ( .A1(w_y[0]), .B1(w_y[1]), .ZN(n12) );
  INVD1 U14 ( .I(w_v), .ZN(n4) );
  ND2D1 U15 ( .A1(w_v), .A2(n13), .ZN(n6) );
  IIND4D1 U16 ( .A1(n_y[0]), .A2(n_x[0]), .B1(n_y[1]), .B2(n_x[1]), .ZN(n9) );
  OAI211D1 U17 ( .A1(n10), .A2(n5), .B(n6), .C(n2), .ZN(e_v) );
  IND3D1 U18 ( .A1(i_y[0]), .B1(n10), .B2(i_y[1]), .ZN(n11) );
  INR2D1 U19 ( .A1(i_x[1]), .B1(i_x[0]), .ZN(n10) );
  INVD1 U20 ( .I(i_v), .ZN(n5) );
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


module torus_switch_D_W1 ( clk, rst, n_in_v, n_in_x, n_in_y, n_in_data, w_in_v, 
        w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, i_ack, o_v, s_out_v, 
        s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, e_out_y, e_out_data );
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
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v;
  wire   N2, N3, N4, N5, N6, N7, N9, N10, N11, N12, N13, N14, o_v_r, n2s, w2s,
         w2e, n1;
  wire   [5:0] n;
  wire   [5:0] w;
  wire   [5:0] e;
  wire   [5:0] s;

  dor_X_W2_Y_W2_X2_Y2 u_dor ( .n_x(n[4:3]), .n_y(n[2:1]), .n_v(n[5]), .w_x(
        w[4:3]), .w_y(w[2:1]), .w_v(w[5]), .i_x(i_x), .i_y(i_y), .i_v(i_v), 
        .e_v(e[5]), .s_v(s[5]), .o_v(o_v_r), .n2s(n2s), .w2s(w2s), .w2e(w2e), 
        .i_ack(i_ack) );
  torus_xbar_1b_0 \genblk1[0].u_torus_xbar_1b  ( .wtoe(w2e), .wtos(w2s), 
        .ntos(n2s), .ni(n[0]), .wi(w[0]), .pi(i_data[0]), .so(s[0]), .eo(e[0])
         );
  torus_xbar_1b_4 \genblk1[1].u_torus_xbar_1b  ( .wtoe(w2e), .wtos(w2s), 
        .ntos(n2s), .ni(n[1]), .wi(w[1]), .pi(i_y[0]), .so(s[1]), .eo(e[1]) );
  torus_xbar_1b_3 \genblk1[2].u_torus_xbar_1b  ( .wtoe(w2e), .wtos(w2s), 
        .ntos(n2s), .ni(n[2]), .wi(w[2]), .pi(i_y[1]), .so(s[2]), .eo(e[2]) );
  torus_xbar_1b_2 \genblk1[3].u_torus_xbar_1b  ( .wtoe(w2e), .wtos(w2s), 
        .ntos(n2s), .ni(n[3]), .wi(w[3]), .pi(i_x[0]), .so(s[3]), .eo(e[3]) );
  torus_xbar_1b_1 \genblk1[4].u_torus_xbar_1b  ( .wtoe(w2e), .wtos(w2s), 
        .ntos(n2s), .ni(n[4]), .wi(w[4]), .pi(i_x[1]), .so(s[4]), .eo(e[4]) );
  DFQD1 \w_reg[5]  ( .D(N14), .CP(clk), .Q(w[5]) );
  DFQD1 \w_reg[4]  ( .D(N13), .CP(clk), .Q(w[4]) );
  DFQD1 \w_reg[3]  ( .D(N12), .CP(clk), .Q(w[3]) );
  DFQD1 \w_reg[2]  ( .D(N11), .CP(clk), .Q(w[2]) );
  DFQD1 \w_reg[1]  ( .D(N10), .CP(clk), .Q(w[1]) );
  DFQD1 \w_reg[0]  ( .D(N9), .CP(clk), .Q(w[0]) );
  DFQD1 \n_reg[5]  ( .D(N7), .CP(clk), .Q(n[5]) );
  DFQD1 \n_reg[4]  ( .D(N6), .CP(clk), .Q(n[4]) );
  DFQD1 \n_reg[3]  ( .D(N5), .CP(clk), .Q(n[3]) );
  DFQD1 \n_reg[2]  ( .D(N4), .CP(clk), .Q(n[2]) );
  DFQD1 \n_reg[1]  ( .D(N3), .CP(clk), .Q(n[1]) );
  DFQD1 \n_reg[0]  ( .D(N2), .CP(clk), .Q(n[0]) );
  DFKCNQD1 e_out_v_reg ( .CN(n1), .D(e[5]), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \e_out_y_reg[1]  ( .CN(n1), .D(e[2]), .CP(clk), .Q(e_out_y[1]) );
  DFKCNQD1 \e_out_y_reg[0]  ( .CN(n1), .D(e[1]), .CP(clk), .Q(e_out_y[0]) );
  DFKCNQD1 \e_out_x_reg[1]  ( .CN(n1), .D(e[4]), .CP(clk), .Q(e_out_x[1]) );
  DFKCNQD1 \e_out_x_reg[0]  ( .CN(n1), .D(e[3]), .CP(clk), .Q(e_out_x[0]) );
  DFKCNQD1 \e_out_data_reg[0]  ( .CN(n1), .D(e[0]), .CP(clk), .Q(e_out_data[0]) );
  DFKCNQD1 \s_out_y_reg[1]  ( .CN(n1), .D(s[2]), .CP(clk), .Q(s_out_y[1]) );
  DFKCNQD1 \s_out_y_reg[0]  ( .CN(n1), .D(s[1]), .CP(clk), .Q(s_out_y[0]) );
  DFKCNQD1 \s_out_x_reg[1]  ( .CN(n1), .D(s[4]), .CP(clk), .Q(s_out_x[1]) );
  DFKCNQD1 \s_out_x_reg[0]  ( .CN(n1), .D(s[3]), .CP(clk), .Q(s_out_x[0]) );
  DFKCNQD1 \s_out_data_reg[0]  ( .CN(n1), .D(s[0]), .CP(clk), .Q(s_out_data[0]) );
  DFKCNQD1 o_v_reg ( .CN(n1), .D(o_v_r), .CP(clk), .Q(o_v) );
  DFKCNQD1 s_out_v_reg ( .CN(n1), .D(s[5]), .CP(clk), .Q(s_out_v) );
  CKND0 U28 ( .I(rst), .ZN(n1) );
  INR2D1 U29 ( .A1(n_in_data[0]), .B1(rst), .ZN(N2) );
  INR2D1 U30 ( .A1(n_in_y[0]), .B1(rst), .ZN(N3) );
  INR2D1 U31 ( .A1(n_in_y[1]), .B1(rst), .ZN(N4) );
  INR2D1 U32 ( .A1(n_in_x[0]), .B1(rst), .ZN(N5) );
  INR2D1 U33 ( .A1(n_in_x[1]), .B1(rst), .ZN(N6) );
  INR2D1 U34 ( .A1(n_in_v), .B1(rst), .ZN(N7) );
  INR2D1 U35 ( .A1(w_in_data[0]), .B1(rst), .ZN(N9) );
  INR2D1 U36 ( .A1(w_in_y[0]), .B1(rst), .ZN(N10) );
  INR2D1 U37 ( .A1(w_in_y[1]), .B1(rst), .ZN(N11) );
  INR2D1 U38 ( .A1(w_in_x[0]), .B1(rst), .ZN(N12) );
  INR2D1 U39 ( .A1(w_in_x[1]), .B1(rst), .ZN(N13) );
  INR2D1 U40 ( .A1(w_in_v), .B1(rst), .ZN(N14) );
endmodule


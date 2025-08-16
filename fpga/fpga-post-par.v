// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (lin64) Build 5239630 Fri Nov 08 22:34:34 MST 2024
// Date        : Wed Jul  9 03:23:23 2025
// Host        : haulcraft running 64-bit AlmaLinux release 8.10 (Cerulean Leopard)
// Command     : write_verilog -force -mode timesim -sdf_anno true -sdf_file fpga-post-par.sdf fpga-post-par.v
// Design      : torus_switch_credit
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

module RAM32M_UNIQ_BASE_
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD10
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD6
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD7
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD8
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD9
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module credit_bp_rx
   (\from_north_tx\.vc_credit_gnt ,
    o_v,
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ,
    \grant_reg[2] ,
    \grant_reg[2]_0 ,
    E,
    i_vc_0_sp_1,
    o_empty_reg,
    \to_south_rx\.vc_target ,
    o_empty_reg_0,
    \to_south_rx\.vc_target[2]_INST_0_i_10 ,
    \to_south_rx\.vc_credit_gnt[1] ,
    \grant_reg[1] ,
    \grant_reg[1]_0 ,
    \to_south_rx\.vc_credit_gnt[2] ,
    \grant_reg[2]_1 ,
    o_empty_reg_1,
    \to_south_rx\.packet[routeinfo][addr] ,
    i_ack,
    i_b_1_sp_1,
    \grant_reg[2]_2 ,
    \grant_reg[2]_3 ,
    \grant_reg[2]_4 ,
    \grant_reg[0] ,
    \grant_reg[1]_1 ,
    \grant_reg[2]_5 ,
    clk,
    \from_north_tx\.vc_target ,
    \from_north_tx\.packet[payload][data] ,
    rst,
    i_ack_0,
    o_v_0,
    \to_south_rx\.vc_credit_gnt ,
    \to_south_rx\.vc_target_0_sp_1 ,
    i_vc,
    \gen_vc_logic[0].credits_reg[4] ,
    i_ack_1,
    \to_south_rx\.vc_target[0]_0 ,
    Q,
    \fifo_tail_reg[4] ,
    \to_south_rx\.vc_target_1_sp_1 ,
    \gen_vc_logic[1].credits_reg[4] ,
    \to_south_rx\.vc_target[1]_0 ,
    i_ack_2,
    \to_south_rx\.vc_target_2_sp_1 ,
    \gen_vc_logic[2].credits_reg[4] ,
    \fifo_tail_reg[4]_0 ,
    i_x,
    i_ack_3,
    i_ack_4,
    \fifo_tail_reg[4]_1 ,
    o_v_1,
    \gen_vc_logic[2].credits[3]_i_2 ,
    \gen_vc_logic[2].credits[3]_i_2_0 ,
    o_v_2,
    o_v_3,
    i_b,
    i_y,
    \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias );
  output [2:0]\from_north_tx\.vc_credit_gnt ;
  output o_v;
  output \from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ;
  output \grant_reg[2] ;
  output \grant_reg[2]_0 ;
  output [0:0]E;
  output i_vc_0_sp_1;
  output o_empty_reg;
  output [2:0]\to_south_rx\.vc_target ;
  output o_empty_reg_0;
  output \to_south_rx\.vc_target[2]_INST_0_i_10 ;
  output [0:0]\to_south_rx\.vc_credit_gnt[1] ;
  output \grant_reg[1] ;
  output \grant_reg[1]_0 ;
  output [0:0]\to_south_rx\.vc_credit_gnt[2] ;
  output \grant_reg[2]_1 ;
  output o_empty_reg_1;
  output [1:0]\to_south_rx\.packet[routeinfo][addr] ;
  output i_ack;
  output i_b_1_sp_1;
  output \grant_reg[2]_2 ;
  output \grant_reg[2]_3 ;
  output \grant_reg[2]_4 ;
  output \grant_reg[0] ;
  output \grant_reg[1]_1 ;
  output \grant_reg[2]_5 ;
  input clk;
  input [2:0]\from_north_tx\.vc_target ;
  input [4:0]\from_north_tx\.packet[payload][data] ;
  input rst;
  input i_ack_0;
  input o_v_0;
  input [2:0]\to_south_rx\.vc_credit_gnt ;
  input \to_south_rx\.vc_target_0_sp_1 ;
  input [2:0]i_vc;
  input \gen_vc_logic[0].credits_reg[4] ;
  input i_ack_1;
  input \to_south_rx\.vc_target[0]_0 ;
  input [0:0]Q;
  input \fifo_tail_reg[4] ;
  input \to_south_rx\.vc_target_1_sp_1 ;
  input \gen_vc_logic[1].credits_reg[4] ;
  input \to_south_rx\.vc_target[1]_0 ;
  input i_ack_2;
  input \to_south_rx\.vc_target_2_sp_1 ;
  input \gen_vc_logic[2].credits_reg[4] ;
  input \fifo_tail_reg[4]_0 ;
  input [1:0]i_x;
  input i_ack_3;
  input i_ack_4;
  input \fifo_tail_reg[4]_1 ;
  input o_v_1;
  input \gen_vc_logic[2].credits[3]_i_2 ;
  input \gen_vc_logic[2].credits[3]_i_2_0 ;
  input o_v_2;
  input o_v_3;
  input [2:0]i_b;
  input [1:0]i_y;
  output \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ;

  wire [0:0]E;
  wire [0:0]Q;
  wire clk;
  wire \fifo_tail_reg[4] ;
  wire \fifo_tail_reg[4]_0 ;
  wire \fifo_tail_reg[4]_1 ;
  wire [4:0]\from_north_tx\.packet[payload][data] ;
  wire [2:0]\from_north_tx\.vc_credit_gnt ;
  wire [2:0]\from_north_tx\.vc_target ;
  wire \from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ;
  wire \gen_vc_logic[0].credits_reg[4] ;
  wire \gen_vc_logic[1].credits_reg[4] ;
  wire \gen_vc_logic[1].vc_fifo_n_11 ;
  wire \gen_vc_logic[2].credits[3]_i_2 ;
  wire \gen_vc_logic[2].credits[3]_i_2_0 ;
  wire \gen_vc_logic[2].credits_reg[4] ;
  wire \gen_vc_logic[2].vc_fifo_n_11 ;
  wire \gen_vc_logic[2].vc_fifo_n_12 ;
  wire \gen_vc_logic[2].vc_fifo_n_13 ;
  wire \gen_vc_logic[2].vc_fifo_n_14 ;
  wire \grant_reg[0] ;
  wire \grant_reg[1] ;
  wire \grant_reg[1]_0 ;
  wire \grant_reg[1]_1 ;
  wire \grant_reg[2] ;
  wire \grant_reg[2]_0 ;
  wire \grant_reg[2]_1 ;
  wire \grant_reg[2]_2 ;
  wire \grant_reg[2]_3 ;
  wire \grant_reg[2]_4 ;
  wire \grant_reg[2]_5 ;
  wire i_ack;
  wire i_ack_0;
  wire i_ack_1;
  wire i_ack_2;
  wire i_ack_3;
  wire i_ack_4;
  wire [2:0]i_b;
  wire i_b_1_sn_1;
  wire [2:0]i_vc;
  wire i_vc_0_sn_1;
  wire [1:0]i_x;
  wire [1:0]i_y;
  wire o_empty;
  wire o_empty_reg;
  wire o_empty_reg_0;
  wire o_empty_reg_1;
  wire o_v;
  wire o_v_0;
  wire o_v_1;
  wire o_v_2;
  wire o_v_3;
  wire [4:0]\rdata_e[0]_0 ;
  wire [4:0]\rdata_e[1]_1 ;
  wire [4:0]\rdata_e[2]_2 ;
  wire rst;
  wire [1:0]\to_south_rx\.packet[routeinfo][addr] ;
  wire [2:0]\to_south_rx\.vc_credit_gnt ;
  wire [0:0]\to_south_rx\.vc_credit_gnt[1] ;
  wire [0:0]\to_south_rx\.vc_credit_gnt[2] ;
  wire [2:0]\to_south_rx\.vc_target ;
  wire \to_south_rx\.vc_target[0]_0 ;
  wire \to_south_rx\.vc_target[1]_0 ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_10 ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ;
  wire \to_south_rx\.vc_target_0_sn_1 ;
  wire \to_south_rx\.vc_target_1_sn_1 ;
  wire \to_south_rx\.vc_target_2_sn_1 ;

  assign i_b_1_sp_1 = i_b_1_sn_1;
  assign i_vc_0_sp_1 = i_vc_0_sn_1;
  assign \to_south_rx\.vc_target_0_sn_1  = \to_south_rx\.vc_target_0_sp_1 ;
  assign \to_south_rx\.vc_target_1_sn_1  = \to_south_rx\.vc_target_1_sp_1 ;
  assign \to_south_rx\.vc_target_2_sn_1  = \to_south_rx\.vc_target_2_sp_1 ;
  fifo32_4 \gen_vc_logic[0].vc_fifo 
       (.clk(clk),
        .\fifo_tail_reg[4]_0 (\from_north_tx\.vc_credit_gnt [0]),
        .\from_north_tx\.packet[payload][data] (\from_north_tx\.packet[payload][data] ),
        .\from_north_tx\.vc_target (\from_north_tx\.vc_target [0]),
        .o_empty(o_empty),
        .\rdata_e[0]_0 (\rdata_e[0]_0 ),
        .rst(rst));
  fifo32_5 \gen_vc_logic[1].vc_fifo 
       (.clk(clk),
        .\fifo_tail_reg[4]_0 (\from_north_tx\.vc_credit_gnt [1]),
        .\from_north_tx\.packet[payload][data] (\from_north_tx\.packet[payload][data] ),
        .\from_north_tx\.vc_target (\from_north_tx\.vc_target [1]),
        .o_empty_reg_0(\gen_vc_logic[1].vc_fifo_n_11 ),
        .\rdata_e[1]_1 (\rdata_e[1]_1 ),
        .rst(rst));
  fifo32_6 \gen_vc_logic[2].vc_fifo 
       (.D({\gen_vc_logic[2].vc_fifo_n_12 ,\gen_vc_logic[2].vc_fifo_n_13 }),
        .clk(clk),
        .\fifo_tail_reg[4]_0 (\from_north_tx\.vc_credit_gnt [2]),
        .\from_north_tx\.packet[payload][data] (\from_north_tx\.packet[payload][data] ),
        .\from_north_tx\.vc_target (\from_north_tx\.vc_target [2]),
        .\grant_reg[0] (\gen_vc_logic[1].vc_fifo_n_11 ),
        .o_empty(o_empty),
        .o_empty_reg_0(\gen_vc_logic[2].vc_fifo_n_11 ),
        .o_empty_reg_1(\gen_vc_logic[2].vc_fifo_n_14 ),
        .\rdata_e[2]_2 (\rdata_e[2]_2 ),
        .rst(rst));
  matrix_arbiter_7 u_matrix_arbiter
       (.D({\gen_vc_logic[2].vc_fifo_n_12 ,\gen_vc_logic[2].vc_fifo_n_13 }),
        .E(E),
        .Q(Q),
        .clk(clk),
        .\fifo_tail_reg[4] (\fifo_tail_reg[4] ),
        .\fifo_tail_reg[4]_0 (\gen_vc_logic[1].vc_fifo_n_11 ),
        .\fifo_tail_reg[4]_1 (\gen_vc_logic[2].vc_fifo_n_11 ),
        .\fifo_tail_reg[4]_2 (\fifo_tail_reg[4]_0 ),
        .\fifo_tail_reg[4]_3 (\fifo_tail_reg[4]_1 ),
        .\from_north_tx\.vc_credit_gnt (\from_north_tx\.vc_credit_gnt ),
        .\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 (\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ),
        .\gen_vc_logic[0].credits_reg[4] (\gen_vc_logic[0].credits_reg[4] ),
        .\gen_vc_logic[1].credits_reg[4] (\gen_vc_logic[1].credits_reg[4] ),
        .\gen_vc_logic[2].credits[3]_i_2 (\gen_vc_logic[2].credits[3]_i_2 ),
        .\gen_vc_logic[2].credits[3]_i_2_0 (\gen_vc_logic[2].credits[3]_i_2_0 ),
        .\gen_vc_logic[2].credits_reg[4] (\gen_vc_logic[2].credits_reg[4] ),
        .\grant_reg[0]_0 (\grant_reg[0] ),
        .\grant_reg[1]_0 (\grant_reg[1] ),
        .\grant_reg[1]_1 (\grant_reg[1]_0 ),
        .\grant_reg[1]_2 (\grant_reg[1]_1 ),
        .\grant_reg[2]_0 (\grant_reg[2] ),
        .\grant_reg[2]_1 (\grant_reg[2]_0 ),
        .\grant_reg[2]_2 (\grant_reg[2]_1 ),
        .\grant_reg[2]_3 (\grant_reg[2]_2 ),
        .\grant_reg[2]_4 (\grant_reg[2]_3 ),
        .\grant_reg[2]_5 (\grant_reg[2]_4 ),
        .\grant_reg[2]_6 (\grant_reg[2]_5 ),
        .\grant_reg[2]_7 (\gen_vc_logic[2].vc_fifo_n_14 ),
        .i_ack(i_ack),
        .i_ack_0(i_ack_0),
        .i_ack_1(i_ack_1),
        .i_ack_2(i_ack_2),
        .i_ack_3(i_ack_3),
        .i_ack_4(i_ack_4),
        .i_b(i_b),
        .i_b_1_sp_1(i_b_1_sn_1),
        .i_vc(i_vc),
        .i_vc_0_sp_1(i_vc_0_sn_1),
        .i_x(i_x),
        .i_y(i_y),
        .o_empty(o_empty),
        .o_empty_reg(o_empty_reg),
        .o_empty_reg_0(o_empty_reg_0),
        .o_empty_reg_1(o_empty_reg_1),
        .o_v(o_v),
        .o_v_0(o_v_0),
        .o_v_1(o_v_1),
        .o_v_2(o_v_2),
        .o_v_3(o_v_3),
        .\rdata_e[0]_0 (\rdata_e[0]_0 ),
        .\rdata_e[1]_1 (\rdata_e[1]_1 ),
        .\rdata_e[2]_2 (\rdata_e[2]_2 ),
        .rst(rst),
        .\to_south_rx\.packet[routeinfo][addr] (\to_south_rx\.packet[routeinfo][addr] ),
        .\to_south_rx\.vc_credit_gnt (\to_south_rx\.vc_credit_gnt ),
        .\to_south_rx\.vc_credit_gnt[1] (\to_south_rx\.vc_credit_gnt[1] ),
        .\to_south_rx\.vc_credit_gnt[2] (\to_south_rx\.vc_credit_gnt[2] ),
        .\to_south_rx\.vc_target (\to_south_rx\.vc_target ),
        .\to_south_rx\.vc_target[0]_0 (\to_south_rx\.vc_target[0]_0 ),
        .\to_south_rx\.vc_target[1]_0 (\to_south_rx\.vc_target[1]_0 ),
        .\to_south_rx\.vc_target[2]_INST_0_i_10 (\to_south_rx\.vc_target[2]_INST_0_i_10 ),
        .\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias (\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ),
        .\to_south_rx\.vc_target_0_sp_1 (\to_south_rx\.vc_target_0_sn_1 ),
        .\to_south_rx\.vc_target_1_sp_1 (\to_south_rx\.vc_target_1_sn_1 ),
        .\to_south_rx\.vc_target_2_sp_1 (\to_south_rx\.vc_target_2_sn_1 ));
endmodule

(* ORIG_REF_NAME = "credit_bp_rx" *) 
module credit_bp_rx_1
   (o_empty_reg,
    \from_west_tx\.vc_credit_gnt ,
    o_empty_reg_0,
    \to_south_rx\.packet[routeinfo][addr] ,
    \grant_reg[2] ,
    i_b_1_sp_1,
    \to_south_rx\.packet[payload][data] ,
    \grant_reg[2]_0 ,
    \grant_reg[1] ,
    i_vc_0_sp_1,
    \grant_reg[2]_1 ,
    \grant_reg[2]_2 ,
    i_vc_1_sp_1,
    i_vc_2_sp_1,
    \i_b[1]_0 ,
    \grant_reg[2]_3 ,
    \i_vc[2]_0 ,
    o_empty_reg_1,
    \grant_reg[2]_4 ,
    Q,
    o_empty_reg_2,
    \grant_reg[1]_0 ,
    \grant_reg[2]_5 ,
    \grant_reg[2]_6 ,
    o_empty_reg_3,
    \grant_reg[1]_1 ,
    clk,
    \from_west_tx\.vc_target ,
    \from_west_tx\.packet[payload][data] ,
    rst,
    i_y,
    \to_south_rx\.packet[routeinfo][addr]_1_sp_1 ,
    \to_south_rx\.packet[routeinfo][addr]_0_sp_1 ,
    i_data,
    \to_south_rx\.packet[payload][data]_0_sp_1 ,
    \to_south_rx\.packet[routeinfo][addr][1]_0 ,
    i_vc,
    \to_south_rx\.packet[routeinfo][addr][1]_1 ,
    \gen_vc_logic[2].credits_reg[4] ,
    \to_south_rx\.packet[routeinfo][addr][1]_2 ,
    \fifo_tail_reg[4] ,
    \fifo_tail_reg[4]_0 ,
    \fifo_tail_reg[4]_1 ,
    \fifo_tail_reg[4]_2 ,
    \fifo_tail_reg[4]_3 ,
    \fifo_tail_reg[4]_4 ,
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1 ,
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_0 ,
    i_b,
    \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias );
  output o_empty_reg;
  output [1:0]\from_west_tx\.vc_credit_gnt ;
  output o_empty_reg_0;
  output [1:0]\to_south_rx\.packet[routeinfo][addr] ;
  output \grant_reg[2] ;
  output i_b_1_sp_1;
  output [0:0]\to_south_rx\.packet[payload][data] ;
  output \grant_reg[2]_0 ;
  output \grant_reg[1] ;
  output i_vc_0_sp_1;
  output \grant_reg[2]_1 ;
  output \grant_reg[2]_2 ;
  output i_vc_1_sp_1;
  output i_vc_2_sp_1;
  output \i_b[1]_0 ;
  output \grant_reg[2]_3 ;
  output \i_vc[2]_0 ;
  output o_empty_reg_1;
  output \grant_reg[2]_4 ;
  output [0:0]Q;
  output o_empty_reg_2;
  output \grant_reg[1]_0 ;
  output \grant_reg[2]_5 ;
  output \grant_reg[2]_6 ;
  output o_empty_reg_3;
  output \grant_reg[1]_1 ;
  input clk;
  input [2:0]\from_west_tx\.vc_target ;
  input [4:0]\from_west_tx\.packet[payload][data] ;
  input rst;
  input [1:0]i_y;
  input \to_south_rx\.packet[routeinfo][addr]_1_sp_1 ;
  input \to_south_rx\.packet[routeinfo][addr]_0_sp_1 ;
  input [0:0]i_data;
  input \to_south_rx\.packet[payload][data]_0_sp_1 ;
  input \to_south_rx\.packet[routeinfo][addr][1]_0 ;
  input [2:0]i_vc;
  input \to_south_rx\.packet[routeinfo][addr][1]_1 ;
  input \gen_vc_logic[2].credits_reg[4] ;
  input \to_south_rx\.packet[routeinfo][addr][1]_2 ;
  input \fifo_tail_reg[4] ;
  input \fifo_tail_reg[4]_0 ;
  input \fifo_tail_reg[4]_1 ;
  input \fifo_tail_reg[4]_2 ;
  input \fifo_tail_reg[4]_3 ;
  input \fifo_tail_reg[4]_4 ;
  input \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1 ;
  input \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_0 ;
  input [2:0]i_b;
  input \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ;

  wire [0:0]Q;
  wire clk;
  wire \fifo_tail_reg[4] ;
  wire \fifo_tail_reg[4]_0 ;
  wire \fifo_tail_reg[4]_1 ;
  wire \fifo_tail_reg[4]_2 ;
  wire \fifo_tail_reg[4]_3 ;
  wire \fifo_tail_reg[4]_4 ;
  wire [4:0]\from_west_tx\.packet[payload][data] ;
  wire [1:0]\from_west_tx\.vc_credit_gnt ;
  wire \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1 ;
  wire \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_0 ;
  wire [2:0]\from_west_tx\.vc_target ;
  wire \gen_vc_logic[1].vc_fifo_n_11 ;
  wire \gen_vc_logic[2].credits_reg[4] ;
  wire \gen_vc_logic[2].vc_fifo_n_11 ;
  wire \gen_vc_logic[2].vc_fifo_n_13 ;
  wire \gen_vc_logic[2].vc_fifo_n_14 ;
  wire \gen_vc_logic[2].vc_fifo_n_15 ;
  wire \grant_reg[1] ;
  wire \grant_reg[1]_0 ;
  wire \grant_reg[1]_1 ;
  wire \grant_reg[2] ;
  wire \grant_reg[2]_0 ;
  wire \grant_reg[2]_1 ;
  wire \grant_reg[2]_2 ;
  wire \grant_reg[2]_3 ;
  wire \grant_reg[2]_3_repN_alias ;
  wire \grant_reg[2]_4 ;
  wire \grant_reg[2]_5 ;
  wire \grant_reg[2]_6 ;
  wire [2:0]i_b;
  wire \i_b[1]_0 ;
  wire i_b_1_sn_1;
  wire [0:0]i_data;
  wire [2:0]i_vc;
  wire \i_vc[2]_0 ;
  wire i_vc_0_sn_1;
  wire i_vc_1_sn_1;
  wire i_vc_2_sn_1;
  wire [1:0]i_y;
  wire o_empty_reg;
  wire o_empty_reg_0;
  wire o_empty_reg_1;
  wire o_empty_reg_2;
  wire o_empty_reg_3;
  wire o_v_INST_0_i_4_n_6_alias;
  wire p_1_in0_in;
  wire p_2_in1_in;
  wire [4:0]\rdata_e[0]_0 ;
  wire [4:0]\rdata_e[1]_1 ;
  wire [4:0]\rdata_e[2]_2 ;
  wire rst;
  wire [0:0]\to_south_rx\.packet[payload][data] ;
  wire \to_south_rx\.packet[payload][data]_0_sn_1 ;
  wire [1:0]\to_south_rx\.packet[routeinfo][addr] ;
  wire \to_south_rx\.packet[routeinfo][addr][1]_0 ;
  wire \to_south_rx\.packet[routeinfo][addr][1]_1 ;
  wire \to_south_rx\.packet[routeinfo][addr][1]_2 ;
  wire \to_south_rx\.packet[routeinfo][addr]_0_sn_1 ;
  wire \to_south_rx\.packet[routeinfo][addr]_1_sn_1 ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ;

  assign i_b_1_sp_1 = i_b_1_sn_1;
  assign i_vc_0_sp_1 = i_vc_0_sn_1;
  assign i_vc_1_sp_1 = i_vc_1_sn_1;
  assign i_vc_2_sp_1 = i_vc_2_sn_1;
  assign \to_south_rx\.packet[payload][data]_0_sn_1  = \to_south_rx\.packet[payload][data]_0_sp_1 ;
  assign \to_south_rx\.packet[routeinfo][addr]_0_sn_1  = \to_south_rx\.packet[routeinfo][addr]_0_sp_1 ;
  assign \to_south_rx\.packet[routeinfo][addr]_1_sn_1  = \to_south_rx\.packet[routeinfo][addr]_1_sp_1 ;
  fifo32 \gen_vc_logic[0].vc_fifo 
       (.Q(Q),
        .clk(clk),
        .\fifo_tail_reg[0]_0 (o_empty_reg),
        .\from_west_tx\.packet[payload][data] (\from_west_tx\.packet[payload][data] ),
        .\from_west_tx\.vc_target (\from_west_tx\.vc_target [0]),
        .o_empty_reg_0(o_empty_reg_0),
        .o_empty_reg_1(o_empty_reg_2),
        .\rdata_e[0]_0 (\rdata_e[0]_0 ),
        .rst(rst));
  fifo32_2 \gen_vc_logic[1].vc_fifo 
       (.Q(p_1_in0_in),
        .clk(clk),
        .\fifo_tail_reg[4]_0 (\from_west_tx\.vc_credit_gnt [0]),
        .\from_west_tx\.packet[payload][data] (\from_west_tx\.packet[payload][data] ),
        .\from_west_tx\.vc_credit_gnt[2]_INST_0_i_4 (o_empty_reg_2),
        .\from_west_tx\.vc_target (\from_west_tx\.vc_target [1]),
        .i_b(i_b[1:0]),
        .i_b_1_sp_1(\i_b[1]_0 ),
        .i_vc(i_vc[1:0]),
        .o_empty_reg_0(\gen_vc_logic[1].vc_fifo_n_11 ),
        .o_empty_reg_1(o_empty_reg_1),
        .\rdata_e[1]_1 (\rdata_e[1]_1 ),
        .rst(rst));
  fifo32_3 \gen_vc_logic[2].vc_fifo 
       (.D({\gen_vc_logic[2].vc_fifo_n_13 ,\gen_vc_logic[2].vc_fifo_n_14 }),
        .clk(clk),
        .\fifo_tail_reg[0]_0 (\from_west_tx\.vc_credit_gnt [1]),
        .\from_west_tx\.packet[payload][data] (\from_west_tx\.packet[payload][data] ),
        .\from_west_tx\.vc_target (\from_west_tx\.vc_target [2]),
        .\grant_reg[0] (\gen_vc_logic[1].vc_fifo_n_11 ),
        .\grant_reg[0]_0 (o_empty_reg_0),
        .\grant_reg[2]_3_repN_alias (\grant_reg[2]_3_repN_alias ),
        .\grant_reg[2]_7_alias (\grant_reg[2]_6 ),
        .i_b(i_b[2]),
        .i_vc(i_vc[2]),
        .\i_vc[2] (\i_vc[2]_0 ),
        .o_empty_reg_0(\gen_vc_logic[2].vc_fifo_n_11 ),
        .o_empty_reg_1(\gen_vc_logic[2].vc_fifo_n_15 ),
        .o_v(\i_b[1]_0 ),
        .o_v_0(\fifo_tail_reg[4] ),
        .o_v_1(\fifo_tail_reg[4]_0 ),
        .o_v_2(\fifo_tail_reg[4]_1 ),
        .o_v_3(\grant_reg[2]_2 ),
        .o_v_INST_0_i_4_n_6_alias(o_v_INST_0_i_4_n_6_alias),
        .p_2_in1_in(p_2_in1_in),
        .\rdata_e[2]_2 (\rdata_e[2]_2 ),
        .rst(rst));
  matrix_arbiter u_matrix_arbiter
       (.D({\gen_vc_logic[2].vc_fifo_n_13 ,\gen_vc_logic[2].vc_fifo_n_14 }),
        .Q({p_1_in0_in,Q}),
        .clk(clk),
        .\fifo_tail_reg[0] (\gen_vc_logic[2].vc_fifo_n_11 ),
        .\fifo_tail_reg[0]_0 (o_empty_reg_2),
        .\fifo_tail_reg[4] (o_empty_reg_1),
        .\fifo_tail_reg[4]_0 (\fifo_tail_reg[4]_2 ),
        .\fifo_tail_reg[4]_1 (\fifo_tail_reg[4]_3 ),
        .\fifo_tail_reg[4]_2 (\fifo_tail_reg[4]_4 ),
        .\fifo_tail_reg[4]_3 (\fifo_tail_reg[4]_1 ),
        .\fifo_tail_reg[4]_4 (\fifo_tail_reg[4]_0 ),
        .\fifo_tail_reg[4]_5 (\fifo_tail_reg[4] ),
        .\from_west_tx\.vc_credit_gnt (\from_west_tx\.vc_credit_gnt ),
        .\from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_0 (\from_west_tx\.vc_credit_gnt[2]_INST_0_i_1 ),
        .\from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_1 (o_empty_reg_0),
        .\from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_2 (\from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_0 ),
        .\gen_vc_logic[1].credits[4]_i_4 (\gen_vc_logic[1].vc_fifo_n_11 ),
        .\gen_vc_logic[2].credits_reg[4] (\gen_vc_logic[2].credits_reg[4] ),
        .\grant_reg[1]_0 (\grant_reg[1] ),
        .\grant_reg[1]_1 (\grant_reg[1]_0 ),
        .\grant_reg[1]_2 (\grant_reg[1]_1 ),
        .\grant_reg[2]_0 (\grant_reg[2] ),
        .\grant_reg[2]_1 (\grant_reg[2]_0 ),
        .\grant_reg[2]_2 (\grant_reg[2]_1 ),
        .\grant_reg[2]_3 (\grant_reg[2]_2 ),
        .\grant_reg[2]_3_repN_alias (\grant_reg[2]_3_repN_alias ),
        .\grant_reg[2]_4 (\grant_reg[2]_3 ),
        .\grant_reg[2]_5 (\grant_reg[2]_4 ),
        .\grant_reg[2]_6 (\grant_reg[2]_5 ),
        .\grant_reg[2]_7 (\grant_reg[2]_6 ),
        .\grant_reg[2]_8 (\gen_vc_logic[2].vc_fifo_n_15 ),
        .i_b(i_b[2]),
        .\i_b[1] (i_b_1_sn_1),
        .i_data(i_data),
        .i_vc(i_vc),
        .i_vc_0_sp_1(i_vc_0_sn_1),
        .i_vc_1_sp_1(i_vc_1_sn_1),
        .i_vc_2_sp_1(i_vc_2_sn_1),
        .i_y(i_y),
        .o_empty_reg(o_empty_reg),
        .o_empty_reg_0(o_empty_reg_3),
        .o_v_INST_0_i_4_n_6_alias(o_v_INST_0_i_4_n_6_alias),
        .p_2_in1_in(p_2_in1_in),
        .\rdata_e[0]_0 (\rdata_e[0]_0 ),
        .\rdata_e[1]_1 (\rdata_e[1]_1 ),
        .\rdata_e[2]_2 (\rdata_e[2]_2 ),
        .rst(rst),
        .\to_south_rx\.packet[payload][data] (\to_south_rx\.packet[payload][data] ),
        .\to_south_rx\.packet[payload][data]_0_sp_1 (\to_south_rx\.packet[payload][data]_0_sn_1 ),
        .\to_south_rx\.packet[routeinfo][addr] (\to_south_rx\.packet[routeinfo][addr] ),
        .\to_south_rx\.packet[routeinfo][addr][1]_0 (\to_south_rx\.packet[routeinfo][addr][1]_0 ),
        .\to_south_rx\.packet[routeinfo][addr][1]_1 (\to_south_rx\.packet[routeinfo][addr][1]_1 ),
        .\to_south_rx\.packet[routeinfo][addr][1]_2 (\i_b[1]_0 ),
        .\to_south_rx\.packet[routeinfo][addr][1]_3 (\to_south_rx\.packet[routeinfo][addr][1]_2 ),
        .\to_south_rx\.packet[routeinfo][addr]_0_sp_1 (\to_south_rx\.packet[routeinfo][addr]_0_sn_1 ),
        .\to_south_rx\.packet[routeinfo][addr]_1_sp_1 (\to_south_rx\.packet[routeinfo][addr]_1_sn_1 ),
        .\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias (\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ));
endmodule

module credit_bp_tx
   (i_vc_2_sp_1,
    i_vc_0_sp_1,
    i_vc_1_sp_1,
    \i_vc[0]_0 ,
    \to_east_rx\.packet[payload][data] ,
    \to_east_rx\.packet[routeinfo][addr] ,
    \gen_vc_logic[0].credits_reg[2]_0 ,
    \to_east_rx\.vc_credit_gnt ,
    i_vc,
    \to_east_rx\.vc_target[2] ,
    \to_east_rx\.vc_target[0] ,
    \to_east_rx\.vc_target[1] ,
    i_x,
    i_data,
    \to_east_rx\.packet[payload][data]_0_sp_1 ,
    \to_east_rx\.packet[routeinfo][addr]_3_sp_1 ,
    \to_east_rx\.packet[routeinfo][addr]_2_sp_1 ,
    i_y,
    \to_east_rx\.packet[routeinfo][addr]_1_sp_1 ,
    \to_east_rx\.packet[routeinfo][addr]_0_sp_1 ,
    \to_east_rx\.packet[routeinfo][addr][0]_0 ,
    rst,
    clk);
  output i_vc_2_sp_1;
  output i_vc_0_sp_1;
  output i_vc_1_sp_1;
  output \i_vc[0]_0 ;
  output [0:0]\to_east_rx\.packet[payload][data] ;
  output [3:0]\to_east_rx\.packet[routeinfo][addr] ;
  output \gen_vc_logic[0].credits_reg[2]_0 ;
  input [2:0]\to_east_rx\.vc_credit_gnt ;
  input [2:0]i_vc;
  input \to_east_rx\.vc_target[2] ;
  input \to_east_rx\.vc_target[0] ;
  input \to_east_rx\.vc_target[1] ;
  input [1:0]i_x;
  input [0:0]i_data;
  input \to_east_rx\.packet[payload][data]_0_sp_1 ;
  input \to_east_rx\.packet[routeinfo][addr]_3_sp_1 ;
  input \to_east_rx\.packet[routeinfo][addr]_2_sp_1 ;
  input [1:0]i_y;
  input \to_east_rx\.packet[routeinfo][addr]_1_sp_1 ;
  input \to_east_rx\.packet[routeinfo][addr]_0_sp_1 ;
  input \to_east_rx\.packet[routeinfo][addr][0]_0 ;
  input rst;
  input clk;

  wire clk;
  wire \gen_vc_logic[0].credits ;
  wire \gen_vc_logic[0].credits[0]_i_1__0_n_6 ;
  wire \gen_vc_logic[0].credits[1]_i_1__0_n_6 ;
  wire \gen_vc_logic[0].credits[2]_i_1_n_6 ;
  wire \gen_vc_logic[0].credits[3]_i_1_n_6 ;
  wire \gen_vc_logic[0].credits[4]_i_2__0_n_6 ;
  wire [4:0]\gen_vc_logic[0].credits_reg ;
  wire \gen_vc_logic[0].credits_reg[2]_0 ;
  wire \gen_vc_logic[1].credits ;
  wire \gen_vc_logic[1].credits[0]_i_1__0_n_6 ;
  wire \gen_vc_logic[1].credits[1]_i_1__0_n_6 ;
  wire \gen_vc_logic[1].credits[2]_i_1_n_6 ;
  wire \gen_vc_logic[1].credits[3]_i_1_n_6 ;
  wire \gen_vc_logic[1].credits[4]_i_2__0_n_6 ;
  wire [4:0]\gen_vc_logic[1].credits_reg ;
  wire \gen_vc_logic[2].credits ;
  wire \gen_vc_logic[2].credits[0]_i_1__0_n_6 ;
  wire \gen_vc_logic[2].credits[1]_i_1__0_n_6 ;
  wire \gen_vc_logic[2].credits[2]_i_1_n_6 ;
  wire \gen_vc_logic[2].credits[3]_i_1_n_6 ;
  wire \gen_vc_logic[2].credits[4]_i_2__0_n_6 ;
  wire [4:0]\gen_vc_logic[2].credits_reg ;
  wire [0:0]i_data;
  wire [2:0]i_vc;
  wire \i_vc[0]_0 ;
  wire i_vc_0_sn_1;
  wire i_vc_1_sn_1;
  wire i_vc_2_sn_1;
  wire [1:0]i_x;
  wire [1:0]i_y;
  wire rst;
  wire [0:0]\to_east_rx\.packet[payload][data] ;
  wire \to_east_rx\.packet[payload][data]_0_sn_1 ;
  wire [3:0]\to_east_rx\.packet[routeinfo][addr] ;
  wire \to_east_rx\.packet[routeinfo][addr][0]_0 ;
  wire \to_east_rx\.packet[routeinfo][addr]_0_sn_1 ;
  wire \to_east_rx\.packet[routeinfo][addr]_1_sn_1 ;
  wire \to_east_rx\.packet[routeinfo][addr]_2_sn_1 ;
  wire \to_east_rx\.packet[routeinfo][addr]_3_sn_1 ;
  wire [2:0]\to_east_rx\.vc_credit_gnt ;
  wire \to_east_rx\.vc_target[0] ;
  wire \to_east_rx\.vc_target[0]_INST_0_i_1_n_6 ;
  wire \to_east_rx\.vc_target[0]_INST_0_i_2_n_6 ;
  wire \to_east_rx\.vc_target[0]_INST_0_i_3_n_6 ;
  wire \to_east_rx\.vc_target[1] ;
  wire \to_east_rx\.vc_target[1]_INST_0_i_1_n_6 ;
  wire \to_east_rx\.vc_target[1]_INST_0_i_2_n_6 ;
  wire \to_east_rx\.vc_target[2] ;
  wire \to_east_rx\.vc_target[2]_INST_0_i_1_n_6 ;
  wire \to_east_rx\.vc_target[2]_INST_0_i_2_n_6 ;
  wire \to_east_rx\.vc_target[2]_INST_0_i_3_n_6 ;
  wire \to_east_rx\.vc_target[2]_INST_0_i_4_n_6 ;

  assign i_vc_0_sp_1 = i_vc_0_sn_1;
  assign i_vc_1_sp_1 = i_vc_1_sn_1;
  assign i_vc_2_sp_1 = i_vc_2_sn_1;
  assign \to_east_rx\.packet[payload][data]_0_sn_1  = \to_east_rx\.packet[payload][data]_0_sp_1 ;
  assign \to_east_rx\.packet[routeinfo][addr]_0_sn_1  = \to_east_rx\.packet[routeinfo][addr]_0_sp_1 ;
  assign \to_east_rx\.packet[routeinfo][addr]_1_sn_1  = \to_east_rx\.packet[routeinfo][addr]_1_sp_1 ;
  assign \to_east_rx\.packet[routeinfo][addr]_2_sn_1  = \to_east_rx\.packet[routeinfo][addr]_2_sp_1 ;
  assign \to_east_rx\.packet[routeinfo][addr]_3_sn_1  = \to_east_rx\.packet[routeinfo][addr]_3_sp_1 ;
  LUT1 #(
    .INIT(2'h1)) 
    \gen_vc_logic[0].credits[0]_i_1__0 
       (.I0(\gen_vc_logic[0].credits_reg [0]),
        .O(\gen_vc_logic[0].credits[0]_i_1__0_n_6 ));
  LUT3 #(
    .INIT(8'h96)) 
    \gen_vc_logic[0].credits[1]_i_1__0 
       (.I0(\gen_vc_logic[0].credits_reg [0]),
        .I1(i_vc_0_sn_1),
        .I2(\gen_vc_logic[0].credits_reg [1]),
        .O(\gen_vc_logic[0].credits[1]_i_1__0_n_6 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hA69A)) 
    \gen_vc_logic[0].credits[2]_i_1 
       (.I0(\gen_vc_logic[0].credits_reg [2]),
        .I1(\gen_vc_logic[0].credits_reg [0]),
        .I2(i_vc_0_sn_1),
        .I3(\gen_vc_logic[0].credits_reg [1]),
        .O(\gen_vc_logic[0].credits[2]_i_1_n_6 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h9AAAAAA6)) 
    \gen_vc_logic[0].credits[3]_i_1 
       (.I0(\gen_vc_logic[0].credits_reg [3]),
        .I1(i_vc_0_sn_1),
        .I2(\gen_vc_logic[0].credits_reg [2]),
        .I3(\gen_vc_logic[0].credits_reg [0]),
        .I4(\gen_vc_logic[0].credits_reg [1]),
        .O(\gen_vc_logic[0].credits[3]_i_1_n_6 ));
  LUT2 #(
    .INIT(4'h6)) 
    \gen_vc_logic[0].credits[4]_i_1__0 
       (.I0(\to_east_rx\.vc_credit_gnt [0]),
        .I1(i_vc_0_sn_1),
        .O(\gen_vc_logic[0].credits ));
  LUT6 #(
    .INIT(64'hAAAA6AAAAAA9AAAA)) 
    \gen_vc_logic[0].credits[4]_i_2__0 
       (.I0(\gen_vc_logic[0].credits_reg [4]),
        .I1(\gen_vc_logic[0].credits_reg [1]),
        .I2(\gen_vc_logic[0].credits_reg [0]),
        .I3(\gen_vc_logic[0].credits_reg [2]),
        .I4(i_vc_0_sn_1),
        .I5(\gen_vc_logic[0].credits_reg [3]),
        .O(\gen_vc_logic[0].credits[4]_i_2__0_n_6 ));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[0] 
       (.C(clk),
        .CE(\gen_vc_logic[0].credits ),
        .D(\gen_vc_logic[0].credits[0]_i_1__0_n_6 ),
        .Q(\gen_vc_logic[0].credits_reg [0]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[1] 
       (.C(clk),
        .CE(\gen_vc_logic[0].credits ),
        .D(\gen_vc_logic[0].credits[1]_i_1__0_n_6 ),
        .Q(\gen_vc_logic[0].credits_reg [1]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[2] 
       (.C(clk),
        .CE(\gen_vc_logic[0].credits ),
        .D(\gen_vc_logic[0].credits[2]_i_1_n_6 ),
        .Q(\gen_vc_logic[0].credits_reg [2]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[3] 
       (.C(clk),
        .CE(\gen_vc_logic[0].credits ),
        .D(\gen_vc_logic[0].credits[3]_i_1_n_6 ),
        .Q(\gen_vc_logic[0].credits_reg [3]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[4] 
       (.C(clk),
        .CE(\gen_vc_logic[0].credits ),
        .D(\gen_vc_logic[0].credits[4]_i_2__0_n_6 ),
        .Q(\gen_vc_logic[0].credits_reg [4]),
        .S(rst));
  LUT1 #(
    .INIT(2'h1)) 
    \gen_vc_logic[1].credits[0]_i_1__0 
       (.I0(\gen_vc_logic[1].credits_reg [0]),
        .O(\gen_vc_logic[1].credits[0]_i_1__0_n_6 ));
  LUT3 #(
    .INIT(8'h96)) 
    \gen_vc_logic[1].credits[1]_i_1__0 
       (.I0(\gen_vc_logic[1].credits_reg [0]),
        .I1(i_vc_1_sn_1),
        .I2(\gen_vc_logic[1].credits_reg [1]),
        .O(\gen_vc_logic[1].credits[1]_i_1__0_n_6 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hA69A)) 
    \gen_vc_logic[1].credits[2]_i_1 
       (.I0(\gen_vc_logic[1].credits_reg [2]),
        .I1(\gen_vc_logic[1].credits_reg [0]),
        .I2(i_vc_1_sn_1),
        .I3(\gen_vc_logic[1].credits_reg [1]),
        .O(\gen_vc_logic[1].credits[2]_i_1_n_6 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h9AAAAAA6)) 
    \gen_vc_logic[1].credits[3]_i_1 
       (.I0(\gen_vc_logic[1].credits_reg [3]),
        .I1(i_vc_1_sn_1),
        .I2(\gen_vc_logic[1].credits_reg [2]),
        .I3(\gen_vc_logic[1].credits_reg [0]),
        .I4(\gen_vc_logic[1].credits_reg [1]),
        .O(\gen_vc_logic[1].credits[3]_i_1_n_6 ));
  LUT2 #(
    .INIT(4'h6)) 
    \gen_vc_logic[1].credits[4]_i_1__0 
       (.I0(\to_east_rx\.vc_credit_gnt [1]),
        .I1(i_vc_1_sn_1),
        .O(\gen_vc_logic[1].credits ));
  LUT6 #(
    .INIT(64'hBFFFFFFD40000002)) 
    \gen_vc_logic[1].credits[4]_i_2__0 
       (.I0(i_vc_1_sn_1),
        .I1(\gen_vc_logic[1].credits_reg [2]),
        .I2(\gen_vc_logic[1].credits_reg [0]),
        .I3(\gen_vc_logic[1].credits_reg [1]),
        .I4(\gen_vc_logic[1].credits_reg [3]),
        .I5(\gen_vc_logic[1].credits_reg [4]),
        .O(\gen_vc_logic[1].credits[4]_i_2__0_n_6 ));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[0] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits ),
        .D(\gen_vc_logic[1].credits[0]_i_1__0_n_6 ),
        .Q(\gen_vc_logic[1].credits_reg [0]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[1] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits ),
        .D(\gen_vc_logic[1].credits[1]_i_1__0_n_6 ),
        .Q(\gen_vc_logic[1].credits_reg [1]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[2] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits ),
        .D(\gen_vc_logic[1].credits[2]_i_1_n_6 ),
        .Q(\gen_vc_logic[1].credits_reg [2]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[3] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits ),
        .D(\gen_vc_logic[1].credits[3]_i_1_n_6 ),
        .Q(\gen_vc_logic[1].credits_reg [3]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[4] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits ),
        .D(\gen_vc_logic[1].credits[4]_i_2__0_n_6 ),
        .Q(\gen_vc_logic[1].credits_reg [4]),
        .S(rst));
  LUT1 #(
    .INIT(2'h1)) 
    \gen_vc_logic[2].credits[0]_i_1__0 
       (.I0(\gen_vc_logic[2].credits_reg [0]),
        .O(\gen_vc_logic[2].credits[0]_i_1__0_n_6 ));
  LUT3 #(
    .INIT(8'h96)) 
    \gen_vc_logic[2].credits[1]_i_1__0 
       (.I0(\gen_vc_logic[2].credits_reg [0]),
        .I1(i_vc_2_sn_1),
        .I2(\gen_vc_logic[2].credits_reg [1]),
        .O(\gen_vc_logic[2].credits[1]_i_1__0_n_6 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hA69A)) 
    \gen_vc_logic[2].credits[2]_i_1 
       (.I0(\gen_vc_logic[2].credits_reg [2]),
        .I1(\gen_vc_logic[2].credits_reg [0]),
        .I2(i_vc_2_sn_1),
        .I3(\gen_vc_logic[2].credits_reg [1]),
        .O(\gen_vc_logic[2].credits[2]_i_1_n_6 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h9AAAAAA6)) 
    \gen_vc_logic[2].credits[3]_i_1 
       (.I0(\gen_vc_logic[2].credits_reg [3]),
        .I1(i_vc_2_sn_1),
        .I2(\gen_vc_logic[2].credits_reg [2]),
        .I3(\gen_vc_logic[2].credits_reg [0]),
        .I4(\gen_vc_logic[2].credits_reg [1]),
        .O(\gen_vc_logic[2].credits[3]_i_1_n_6 ));
  LUT2 #(
    .INIT(4'h6)) 
    \gen_vc_logic[2].credits[4]_i_1__0 
       (.I0(\to_east_rx\.vc_credit_gnt [2]),
        .I1(i_vc_2_sn_1),
        .O(\gen_vc_logic[2].credits ));
  LUT6 #(
    .INIT(64'hBFFFFFFD40000002)) 
    \gen_vc_logic[2].credits[4]_i_2__0 
       (.I0(i_vc_2_sn_1),
        .I1(\gen_vc_logic[2].credits_reg [2]),
        .I2(\gen_vc_logic[2].credits_reg [0]),
        .I3(\gen_vc_logic[2].credits_reg [1]),
        .I4(\gen_vc_logic[2].credits_reg [3]),
        .I5(\gen_vc_logic[2].credits_reg [4]),
        .O(\gen_vc_logic[2].credits[4]_i_2__0_n_6 ));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[0] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits ),
        .D(\gen_vc_logic[2].credits[0]_i_1__0_n_6 ),
        .Q(\gen_vc_logic[2].credits_reg [0]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[1] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits ),
        .D(\gen_vc_logic[2].credits[1]_i_1__0_n_6 ),
        .Q(\gen_vc_logic[2].credits_reg [1]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[2] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits ),
        .D(\gen_vc_logic[2].credits[2]_i_1_n_6 ),
        .Q(\gen_vc_logic[2].credits_reg [2]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[3] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits ),
        .D(\gen_vc_logic[2].credits[3]_i_1_n_6 ),
        .Q(\gen_vc_logic[2].credits_reg [3]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[4] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits ),
        .D(\gen_vc_logic[2].credits[4]_i_2__0_n_6 ),
        .Q(\gen_vc_logic[2].credits_reg [4]),
        .S(rst));
  LUT6 #(
    .INIT(64'hBABAFFBAFFFFFFFF)) 
    i_ack_INST_0_i_1
       (.I0(\to_east_rx\.vc_target[0]_INST_0_i_1_n_6 ),
        .I1(\to_east_rx\.vc_target[0]_INST_0_i_2_n_6 ),
        .I2(i_vc[0]),
        .I3(i_x[1]),
        .I4(i_x[0]),
        .I5(\to_east_rx\.vc_target[2]_INST_0_i_4_n_6 ),
        .O(\i_vc[0]_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \to_east_rx\.packet[payload][data][0]_INST_0 
       (.I0(i_data),
        .I1(\to_east_rx\.vc_target[2]_INST_0_i_4_n_6 ),
        .I2(\to_east_rx\.packet[payload][data]_0_sn_1 ),
        .O(\to_east_rx\.packet[payload][data] ));
  LUT3 #(
    .INIT(8'hB8)) 
    \to_east_rx\.packet[routeinfo][addr][0]_INST_0 
       (.I0(i_y[0]),
        .I1(\to_east_rx\.vc_target[2]_INST_0_i_4_n_6 ),
        .I2(\to_east_rx\.packet[routeinfo][addr]_0_sn_1 ),
        .O(\to_east_rx\.packet[routeinfo][addr] [0]));
  LUT3 #(
    .INIT(8'h8B)) 
    \to_east_rx\.packet[routeinfo][addr][1]_INST_0 
       (.I0(i_y[1]),
        .I1(\to_east_rx\.vc_target[2]_INST_0_i_4_n_6 ),
        .I2(\to_east_rx\.packet[routeinfo][addr]_1_sn_1 ),
        .O(\to_east_rx\.packet[routeinfo][addr] [1]));
  LUT3 #(
    .INIT(8'hB8)) 
    \to_east_rx\.packet[routeinfo][addr][2]_INST_0 
       (.I0(i_x[0]),
        .I1(\to_east_rx\.vc_target[2]_INST_0_i_4_n_6 ),
        .I2(\to_east_rx\.packet[routeinfo][addr]_2_sn_1 ),
        .O(\to_east_rx\.packet[routeinfo][addr] [2]));
  LUT4 #(
    .INIT(16'hE0EE)) 
    \to_east_rx\.packet[routeinfo][addr][3]_INST_0 
       (.I0(\gen_vc_logic[0].credits_reg[2]_0 ),
        .I1(\to_east_rx\.packet[routeinfo][addr]_3_sn_1 ),
        .I2(i_x[1]),
        .I3(\to_east_rx\.vc_target[2]_INST_0_i_4_n_6 ),
        .O(\to_east_rx\.packet[routeinfo][addr] [3]));
  LUT6 #(
    .INIT(64'h11F111F111F1FFFF)) 
    \to_east_rx\.packet[routeinfo][addr][3]_INST_0_i_1 
       (.I0(\to_east_rx\.vc_target[0]_INST_0_i_2_n_6 ),
        .I1(\to_east_rx\.vc_target[0] ),
        .I2(\to_east_rx\.vc_target[2] ),
        .I3(\to_east_rx\.vc_target[2]_INST_0_i_2_n_6 ),
        .I4(\to_east_rx\.vc_target[1] ),
        .I5(\to_east_rx\.vc_target[1]_INST_0_i_1_n_6 ),
        .O(\gen_vc_logic[0].credits_reg[2]_0 ));
  LUT6 #(
    .INIT(64'h400000004000FFFF)) 
    \to_east_rx\.vc_target[0]_INST_0 
       (.I0(\to_east_rx\.vc_target[0]_INST_0_i_1_n_6 ),
        .I1(\to_east_rx\.vc_target[0]_INST_0_i_2_n_6 ),
        .I2(i_vc[0]),
        .I3(\to_east_rx\.vc_target[0]_INST_0_i_3_n_6 ),
        .I4(\to_east_rx\.vc_target[2]_INST_0_i_4_n_6 ),
        .I5(\to_east_rx\.vc_target[0] ),
        .O(i_vc_0_sn_1));
  LUT4 #(
    .INIT(16'h4F44)) 
    \to_east_rx\.vc_target[0]_INST_0_i_1 
       (.I0(\to_east_rx\.vc_target[1]_INST_0_i_1_n_6 ),
        .I1(i_vc[1]),
        .I2(\to_east_rx\.vc_target[2]_INST_0_i_2_n_6 ),
        .I3(i_vc[2]),
        .O(\to_east_rx\.vc_target[0]_INST_0_i_1_n_6 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \to_east_rx\.vc_target[0]_INST_0_i_2 
       (.I0(\gen_vc_logic[0].credits_reg [2]),
        .I1(\gen_vc_logic[0].credits_reg [0]),
        .I2(\gen_vc_logic[0].credits_reg [1]),
        .I3(\gen_vc_logic[0].credits_reg [3]),
        .I4(\gen_vc_logic[0].credits_reg [4]),
        .O(\to_east_rx\.vc_target[0]_INST_0_i_2_n_6 ));
  LUT2 #(
    .INIT(4'hB)) 
    \to_east_rx\.vc_target[0]_INST_0_i_3 
       (.I0(i_x[0]),
        .I1(i_x[1]),
        .O(\to_east_rx\.vc_target[0]_INST_0_i_3_n_6 ));
  LUT6 #(
    .INIT(64'h000800000008FFFF)) 
    \to_east_rx\.vc_target[1]_INST_0 
       (.I0(\to_east_rx\.vc_target[1]_INST_0_i_1_n_6 ),
        .I1(i_vc[1]),
        .I2(\to_east_rx\.vc_target[1]_INST_0_i_2_n_6 ),
        .I3(\to_east_rx\.vc_target[2]_INST_0_i_3_n_6 ),
        .I4(\to_east_rx\.vc_target[2]_INST_0_i_4_n_6 ),
        .I5(\to_east_rx\.vc_target[1] ),
        .O(i_vc_1_sn_1));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \to_east_rx\.vc_target[1]_INST_0_i_1 
       (.I0(\gen_vc_logic[1].credits_reg [3]),
        .I1(\gen_vc_logic[1].credits_reg [4]),
        .I2(\gen_vc_logic[1].credits_reg [2]),
        .I3(\gen_vc_logic[1].credits_reg [0]),
        .I4(\gen_vc_logic[1].credits_reg [1]),
        .O(\to_east_rx\.vc_target[1]_INST_0_i_1_n_6 ));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    \to_east_rx\.vc_target[1]_INST_0_i_2 
       (.I0(i_vc[2]),
        .I1(\gen_vc_logic[2].credits_reg [1]),
        .I2(\gen_vc_logic[2].credits_reg [0]),
        .I3(\gen_vc_logic[2].credits_reg [2]),
        .I4(\gen_vc_logic[2].credits_reg [4]),
        .I5(\gen_vc_logic[2].credits_reg [3]),
        .O(\to_east_rx\.vc_target[1]_INST_0_i_2_n_6 ));
  LUT6 #(
    .INIT(64'h0040FFFF00400000)) 
    \to_east_rx\.vc_target[2]_INST_0 
       (.I0(\to_east_rx\.vc_target[2]_INST_0_i_1_n_6 ),
        .I1(\to_east_rx\.vc_target[2]_INST_0_i_2_n_6 ),
        .I2(i_vc[2]),
        .I3(\to_east_rx\.vc_target[2]_INST_0_i_3_n_6 ),
        .I4(\to_east_rx\.vc_target[2]_INST_0_i_4_n_6 ),
        .I5(\to_east_rx\.vc_target[2] ),
        .O(i_vc_2_sn_1));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    \to_east_rx\.vc_target[2]_INST_0_i_1 
       (.I0(i_vc[1]),
        .I1(\gen_vc_logic[1].credits_reg [1]),
        .I2(\gen_vc_logic[1].credits_reg [0]),
        .I3(\gen_vc_logic[1].credits_reg [2]),
        .I4(\gen_vc_logic[1].credits_reg [4]),
        .I5(\gen_vc_logic[1].credits_reg [3]),
        .O(\to_east_rx\.vc_target[2]_INST_0_i_1_n_6 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \to_east_rx\.vc_target[2]_INST_0_i_2 
       (.I0(\gen_vc_logic[2].credits_reg [3]),
        .I1(\gen_vc_logic[2].credits_reg [4]),
        .I2(\gen_vc_logic[2].credits_reg [2]),
        .I3(\gen_vc_logic[2].credits_reg [0]),
        .I4(\gen_vc_logic[2].credits_reg [1]),
        .O(\to_east_rx\.vc_target[2]_INST_0_i_2_n_6 ));
  LUT4 #(
    .INIT(16'h44F4)) 
    \to_east_rx\.vc_target[2]_INST_0_i_3 
       (.I0(\to_east_rx\.vc_target[0]_INST_0_i_2_n_6 ),
        .I1(i_vc[0]),
        .I2(i_x[1]),
        .I3(i_x[0]),
        .O(\to_east_rx\.vc_target[2]_INST_0_i_3_n_6 ));
  LUT2 #(
    .INIT(4'hE)) 
    \to_east_rx\.vc_target[2]_INST_0_i_4 
       (.I0(\gen_vc_logic[0].credits_reg[2]_0 ),
        .I1(\to_east_rx\.packet[routeinfo][addr][0]_0 ),
        .O(\to_east_rx\.vc_target[2]_INST_0_i_4_n_6 ));
endmodule

(* ORIG_REF_NAME = "credit_bp_tx" *) 
module credit_bp_tx_0
   (\gen_vc_logic[0].credits_reg[1]_0 ,
    \gen_vc_logic[1].credits_reg[1]_0 ,
    \gen_vc_logic[2].credits_reg[3]_0 ,
    i_vc_0_sp_1,
    \gen_vc_logic[2].credits_reg[3]_1 ,
    \gen_vc_logic[0].credits_reg[1]_1 ,
    i_b_0_sp_1,
    i_b_1_sp_1,
    i_b_2_sp_1,
    \gen_vc_logic[0].credits_reg[4]_0 ,
    \gen_vc_logic[0].credits_reg[4]_1 ,
    \gen_vc_logic[0].credits_reg[3]_0 ,
    i_vc,
    \gen_vc_logic[0].credits_reg[3]_1 ,
    \gen_vc_logic[1].credits_reg[4]_0 ,
    \gen_vc_logic[1].credits_reg[4]_1 ,
    \gen_vc_logic[1].credits_reg[3]_0 ,
    \gen_vc_logic[2].credits_reg[4]_0 ,
    \gen_vc_logic[2].credits_reg[4]_1 ,
    \gen_vc_logic[2].credits_reg[3]_2 ,
    \gen_vc_logic[0].credits_reg[2]_0 ,
    \gen_vc_logic[0].credits_reg[2]_1 ,
    \gen_vc_logic[0].credits_reg[2]_2 ,
    \to_south_rx\.vc_target[2]_INST_0_i_6 ,
    \to_south_rx\.vc_target[2]_INST_0_i_6_0 ,
    \to_south_rx\.vc_target[2]_INST_0_i_6_1 ,
    \gen_vc_logic[0].credits[4]_i_7 ,
    \gen_vc_logic[0].credits[4]_i_7_0 ,
    \gen_vc_logic[0].credits[4]_i_7_1 ,
    i_y,
    i_x,
    i_b,
    rst,
    E,
    clk,
    \gen_vc_logic[1].credits_reg[4]_2 ,
    \gen_vc_logic[2].credits_reg[4]_2 ,
    \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias );
  output \gen_vc_logic[0].credits_reg[1]_0 ;
  output \gen_vc_logic[1].credits_reg[1]_0 ;
  output \gen_vc_logic[2].credits_reg[3]_0 ;
  output i_vc_0_sp_1;
  output \gen_vc_logic[2].credits_reg[3]_1 ;
  output \gen_vc_logic[0].credits_reg[1]_1 ;
  output i_b_0_sp_1;
  output i_b_1_sp_1;
  output i_b_2_sp_1;
  input \gen_vc_logic[0].credits_reg[4]_0 ;
  input \gen_vc_logic[0].credits_reg[4]_1 ;
  input \gen_vc_logic[0].credits_reg[3]_0 ;
  input [2:0]i_vc;
  input \gen_vc_logic[0].credits_reg[3]_1 ;
  input \gen_vc_logic[1].credits_reg[4]_0 ;
  input \gen_vc_logic[1].credits_reg[4]_1 ;
  input \gen_vc_logic[1].credits_reg[3]_0 ;
  input \gen_vc_logic[2].credits_reg[4]_0 ;
  input \gen_vc_logic[2].credits_reg[4]_1 ;
  input \gen_vc_logic[2].credits_reg[3]_2 ;
  input \gen_vc_logic[0].credits_reg[2]_0 ;
  input \gen_vc_logic[0].credits_reg[2]_1 ;
  input \gen_vc_logic[0].credits_reg[2]_2 ;
  input \to_south_rx\.vc_target[2]_INST_0_i_6 ;
  input \to_south_rx\.vc_target[2]_INST_0_i_6_0 ;
  input \to_south_rx\.vc_target[2]_INST_0_i_6_1 ;
  input \gen_vc_logic[0].credits[4]_i_7 ;
  input \gen_vc_logic[0].credits[4]_i_7_0 ;
  input \gen_vc_logic[0].credits[4]_i_7_1 ;
  input [1:0]i_y;
  input [1:0]i_x;
  input [2:0]i_b;
  input rst;
  input [0:0]E;
  input clk;
  input [0:0]\gen_vc_logic[1].credits_reg[4]_2 ;
  input [0:0]\gen_vc_logic[2].credits_reg[4]_2 ;
  input \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ;

  wire [0:0]E;
  wire clk;
  wire \gen_vc_logic[0].credits[0]_i_1_n_6 ;
  wire \gen_vc_logic[0].credits[1]_i_1_n_6 ;
  wire \gen_vc_logic[0].credits[2]_i_1__0_n_6 ;
  wire \gen_vc_logic[0].credits[3]_i_1__0_n_6 ;
  wire \gen_vc_logic[0].credits[3]_i_2_n_6 ;
  wire \gen_vc_logic[0].credits[4]_i_2_n_6 ;
  wire \gen_vc_logic[0].credits[4]_i_3_n_6 ;
  wire \gen_vc_logic[0].credits[4]_i_6_n_6 ;
  wire \gen_vc_logic[0].credits[4]_i_7 ;
  wire \gen_vc_logic[0].credits[4]_i_7_0 ;
  wire \gen_vc_logic[0].credits[4]_i_7_1 ;
  wire [4:0]\gen_vc_logic[0].credits_reg ;
  wire \gen_vc_logic[0].credits_reg[1]_0 ;
  wire \gen_vc_logic[0].credits_reg[1]_1 ;
  wire \gen_vc_logic[0].credits_reg[2]_0 ;
  wire \gen_vc_logic[0].credits_reg[2]_1 ;
  wire \gen_vc_logic[0].credits_reg[2]_2 ;
  wire \gen_vc_logic[0].credits_reg[3]_0 ;
  wire \gen_vc_logic[0].credits_reg[3]_1 ;
  wire \gen_vc_logic[0].credits_reg[4]_0 ;
  wire \gen_vc_logic[0].credits_reg[4]_1 ;
  wire \gen_vc_logic[1].credits[0]_i_1_n_6 ;
  wire \gen_vc_logic[1].credits[1]_i_1_n_6 ;
  wire \gen_vc_logic[1].credits[2]_i_1__0_n_6 ;
  wire \gen_vc_logic[1].credits[3]_i_1__0_n_6 ;
  wire \gen_vc_logic[1].credits[3]_i_2_n_6 ;
  wire \gen_vc_logic[1].credits[4]_i_2_n_6 ;
  wire \gen_vc_logic[1].credits[4]_i_3_n_6 ;
  wire \gen_vc_logic[1].credits[4]_i_6_n_6 ;
  wire [4:0]\gen_vc_logic[1].credits_reg ;
  wire \gen_vc_logic[1].credits_reg[1]_0 ;
  wire \gen_vc_logic[1].credits_reg[3]_0 ;
  wire \gen_vc_logic[1].credits_reg[4]_0 ;
  wire \gen_vc_logic[1].credits_reg[4]_1 ;
  wire [0:0]\gen_vc_logic[1].credits_reg[4]_2 ;
  wire \gen_vc_logic[2].credits[0]_i_1_n_6 ;
  wire \gen_vc_logic[2].credits[1]_i_1_n_6 ;
  wire \gen_vc_logic[2].credits[2]_i_1__0_n_6 ;
  wire \gen_vc_logic[2].credits[3]_i_1__0_n_6 ;
  wire \gen_vc_logic[2].credits[3]_i_2_n_6 ;
  wire \gen_vc_logic[2].credits[4]_i_2_n_6 ;
  wire \gen_vc_logic[2].credits[4]_i_3_n_6 ;
  wire \gen_vc_logic[2].credits[4]_i_6_n_6 ;
  wire [4:0]\gen_vc_logic[2].credits_reg ;
  wire \gen_vc_logic[2].credits_reg[3]_0 ;
  wire \gen_vc_logic[2].credits_reg[3]_1 ;
  wire \gen_vc_logic[2].credits_reg[3]_2 ;
  wire \gen_vc_logic[2].credits_reg[4]_0 ;
  wire \gen_vc_logic[2].credits_reg[4]_1 ;
  wire [0:0]\gen_vc_logic[2].credits_reg[4]_2 ;
  wire [2:0]i_b;
  wire i_b_0_sn_1;
  wire i_b_1_sn_1;
  wire i_b_2_sn_1;
  wire [2:0]i_vc;
  wire i_vc_0_sn_1;
  wire [1:0]i_x;
  wire [1:0]i_y;
  wire rst;
  wire \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_11_n_6 ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_6 ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_6_0 ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_6_1 ;

  assign i_b_0_sp_1 = i_b_0_sn_1;
  assign i_b_1_sp_1 = i_b_1_sn_1;
  assign i_b_2_sp_1 = i_b_2_sn_1;
  assign i_vc_0_sp_1 = i_vc_0_sn_1;
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 
       (.I0(\gen_vc_logic[0].credits_reg[1]_0 ),
        .I1(\gen_vc_logic[0].credits[4]_i_7 ),
        .I2(\gen_vc_logic[0].credits[4]_i_7_0 ),
        .I3(\gen_vc_logic[1].credits_reg[1]_0 ),
        .I4(\gen_vc_logic[0].credits[4]_i_7_1 ),
        .I5(\gen_vc_logic[2].credits_reg[3]_0 ),
        .O(\gen_vc_logic[0].credits_reg[1]_1 ));
  LUT2 #(
    .INIT(4'h8)) 
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_8 
       (.I0(i_b[2]),
        .I1(i_vc[2]),
        .O(i_b_2_sn_1));
  LUT1 #(
    .INIT(2'h1)) 
    \gen_vc_logic[0].credits[0]_i_1 
       (.I0(\gen_vc_logic[0].credits_reg [0]),
        .O(\gen_vc_logic[0].credits[0]_i_1_n_6 ));
  LUT6 #(
    .INIT(64'hA82057DF57DFA820)) 
    \gen_vc_logic[0].credits[1]_i_1 
       (.I0(\gen_vc_logic[0].credits_reg[1]_0 ),
        .I1(\gen_vc_logic[0].credits_reg[3]_0 ),
        .I2(i_vc[0]),
        .I3(\gen_vc_logic[0].credits_reg[3]_1 ),
        .I4(\gen_vc_logic[0].credits_reg [0]),
        .I5(\gen_vc_logic[0].credits_reg [1]),
        .O(\gen_vc_logic[0].credits[1]_i_1_n_6 ));
  LUT6 #(
    .INIT(64'h6AA96A6A6AA96AA9)) 
    \gen_vc_logic[0].credits[2]_i_1__0 
       (.I0(\gen_vc_logic[0].credits_reg [2]),
        .I1(\gen_vc_logic[0].credits_reg [0]),
        .I2(\gen_vc_logic[0].credits_reg [1]),
        .I3(\gen_vc_logic[0].credits[3]_i_2_n_6 ),
        .I4(\gen_vc_logic[0].credits_reg[3]_1 ),
        .I5(\gen_vc_logic[0].credits_reg[3]_0 ),
        .O(\gen_vc_logic[0].credits[2]_i_1__0_n_6 ));
  LUT6 #(
    .INIT(64'hAAAA9A9965665555)) 
    \gen_vc_logic[0].credits[3]_i_1__0 
       (.I0(\gen_vc_logic[0].credits_reg [3]),
        .I1(\gen_vc_logic[0].credits[3]_i_2_n_6 ),
        .I2(\gen_vc_logic[0].credits_reg[3]_1 ),
        .I3(\gen_vc_logic[0].credits_reg[3]_0 ),
        .I4(\gen_vc_logic[0].credits[4]_i_6_n_6 ),
        .I5(\gen_vc_logic[0].credits[4]_i_3_n_6 ),
        .O(\gen_vc_logic[0].credits[3]_i_1__0_n_6 ));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'h5555555555575555)) 
    \gen_vc_logic[0].credits[3]_i_2 
       (.I0(\gen_vc_logic[0].credits_reg[1]_0 ),
        .I1(i_vc_0_sn_1),
        .I2(\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ),
        .I3(\gen_vc_logic[0].credits_reg[2]_1 ),
        .I4(\gen_vc_logic[0].credits_reg[2]_2 ),
        .I5(i_vc[0]),
        .O(\gen_vc_logic[0].credits[3]_i_2_n_6 ));
  LUT6 #(
    .INIT(64'hEAEA1515FF3F0000)) 
    \gen_vc_logic[0].credits[4]_i_2 
       (.I0(\gen_vc_logic[0].credits[4]_i_3_n_6 ),
        .I1(\gen_vc_logic[0].credits_reg[4]_0 ),
        .I2(\gen_vc_logic[0].credits_reg[4]_1 ),
        .I3(\gen_vc_logic[0].credits[4]_i_6_n_6 ),
        .I4(\gen_vc_logic[0].credits_reg [4]),
        .I5(\gen_vc_logic[0].credits_reg [3]),
        .O(\gen_vc_logic[0].credits[4]_i_2_n_6 ));
  LUT3 #(
    .INIT(8'h7F)) 
    \gen_vc_logic[0].credits[4]_i_3 
       (.I0(\gen_vc_logic[0].credits_reg [0]),
        .I1(\gen_vc_logic[0].credits_reg [1]),
        .I2(\gen_vc_logic[0].credits_reg [2]),
        .O(\gen_vc_logic[0].credits[4]_i_3_n_6 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \gen_vc_logic[0].credits[4]_i_6 
       (.I0(\gen_vc_logic[0].credits_reg [2]),
        .I1(\gen_vc_logic[0].credits_reg [0]),
        .I2(\gen_vc_logic[0].credits_reg [1]),
        .O(\gen_vc_logic[0].credits[4]_i_6_n_6 ));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[0] 
       (.C(clk),
        .CE(E),
        .D(\gen_vc_logic[0].credits[0]_i_1_n_6 ),
        .Q(\gen_vc_logic[0].credits_reg [0]),
        .S(rst));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[1] 
       (.C(clk),
        .CE(E),
        .D(\gen_vc_logic[0].credits[1]_i_1_n_6 ),
        .Q(\gen_vc_logic[0].credits_reg [1]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[2] 
       (.C(clk),
        .CE(E),
        .D(\gen_vc_logic[0].credits[2]_i_1__0_n_6 ),
        .Q(\gen_vc_logic[0].credits_reg [2]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[3] 
       (.C(clk),
        .CE(E),
        .D(\gen_vc_logic[0].credits[3]_i_1__0_n_6 ),
        .Q(\gen_vc_logic[0].credits_reg [3]),
        .S(rst));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[4] 
       (.C(clk),
        .CE(E),
        .D(\gen_vc_logic[0].credits[4]_i_2_n_6 ),
        .Q(\gen_vc_logic[0].credits_reg [4]),
        .S(rst));
  LUT1 #(
    .INIT(2'h1)) 
    \gen_vc_logic[1].credits[0]_i_1 
       (.I0(\gen_vc_logic[1].credits_reg [0]),
        .O(\gen_vc_logic[1].credits[0]_i_1_n_6 ));
  LUT6 #(
    .INIT(64'hA82057DF57DFA820)) 
    \gen_vc_logic[1].credits[1]_i_1 
       (.I0(\gen_vc_logic[1].credits_reg[1]_0 ),
        .I1(\gen_vc_logic[0].credits_reg[3]_0 ),
        .I2(i_vc[1]),
        .I3(\gen_vc_logic[1].credits_reg[3]_0 ),
        .I4(\gen_vc_logic[1].credits_reg [0]),
        .I5(\gen_vc_logic[1].credits_reg [1]),
        .O(\gen_vc_logic[1].credits[1]_i_1_n_6 ));
  LUT6 #(
    .INIT(64'h6AA96A6A6AA96AA9)) 
    \gen_vc_logic[1].credits[2]_i_1__0 
       (.I0(\gen_vc_logic[1].credits_reg [2]),
        .I1(\gen_vc_logic[1].credits_reg [0]),
        .I2(\gen_vc_logic[1].credits_reg [1]),
        .I3(\gen_vc_logic[1].credits[3]_i_2_n_6 ),
        .I4(\gen_vc_logic[1].credits_reg[3]_0 ),
        .I5(\gen_vc_logic[0].credits_reg[3]_0 ),
        .O(\gen_vc_logic[1].credits[2]_i_1__0_n_6 ));
  LUT6 #(
    .INIT(64'hAAAA9A9965665555)) 
    \gen_vc_logic[1].credits[3]_i_1__0 
       (.I0(\gen_vc_logic[1].credits_reg [3]),
        .I1(\gen_vc_logic[1].credits[3]_i_2_n_6 ),
        .I2(\gen_vc_logic[1].credits_reg[3]_0 ),
        .I3(\gen_vc_logic[0].credits_reg[3]_0 ),
        .I4(\gen_vc_logic[1].credits[4]_i_3_n_6 ),
        .I5(\gen_vc_logic[1].credits[4]_i_6_n_6 ),
        .O(\gen_vc_logic[1].credits[3]_i_1__0_n_6 ));
  LUT6 #(
    .INIT(64'h5555555555575555)) 
    \gen_vc_logic[1].credits[3]_i_2 
       (.I0(\gen_vc_logic[1].credits_reg[1]_0 ),
        .I1(i_vc_0_sn_1),
        .I2(\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ),
        .I3(\gen_vc_logic[0].credits_reg[2]_1 ),
        .I4(\gen_vc_logic[0].credits_reg[2]_2 ),
        .I5(i_vc[1]),
        .O(\gen_vc_logic[1].credits[3]_i_2_n_6 ));
  LUT6 #(
    .INIT(64'hFFBF0000C0BF3F00)) 
    \gen_vc_logic[1].credits[4]_i_2 
       (.I0(\gen_vc_logic[1].credits[4]_i_3_n_6 ),
        .I1(\gen_vc_logic[1].credits_reg[4]_0 ),
        .I2(\gen_vc_logic[1].credits_reg[4]_1 ),
        .I3(\gen_vc_logic[1].credits_reg [3]),
        .I4(\gen_vc_logic[1].credits_reg [4]),
        .I5(\gen_vc_logic[1].credits[4]_i_6_n_6 ),
        .O(\gen_vc_logic[1].credits[4]_i_2_n_6 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \gen_vc_logic[1].credits[4]_i_3 
       (.I0(\gen_vc_logic[1].credits_reg [2]),
        .I1(\gen_vc_logic[1].credits_reg [0]),
        .I2(\gen_vc_logic[1].credits_reg [1]),
        .O(\gen_vc_logic[1].credits[4]_i_3_n_6 ));
  LUT3 #(
    .INIT(8'h7F)) 
    \gen_vc_logic[1].credits[4]_i_6 
       (.I0(\gen_vc_logic[1].credits_reg [0]),
        .I1(\gen_vc_logic[1].credits_reg [1]),
        .I2(\gen_vc_logic[1].credits_reg [2]),
        .O(\gen_vc_logic[1].credits[4]_i_6_n_6 ));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[0] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits_reg[4]_2 ),
        .D(\gen_vc_logic[1].credits[0]_i_1_n_6 ),
        .Q(\gen_vc_logic[1].credits_reg [0]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[1] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits_reg[4]_2 ),
        .D(\gen_vc_logic[1].credits[1]_i_1_n_6 ),
        .Q(\gen_vc_logic[1].credits_reg [1]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[2] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits_reg[4]_2 ),
        .D(\gen_vc_logic[1].credits[2]_i_1__0_n_6 ),
        .Q(\gen_vc_logic[1].credits_reg [2]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[3] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits_reg[4]_2 ),
        .D(\gen_vc_logic[1].credits[3]_i_1__0_n_6 ),
        .Q(\gen_vc_logic[1].credits_reg [3]),
        .S(rst));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[4] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits_reg[4]_2 ),
        .D(\gen_vc_logic[1].credits[4]_i_2_n_6 ),
        .Q(\gen_vc_logic[1].credits_reg [4]),
        .S(rst));
  LUT1 #(
    .INIT(2'h1)) 
    \gen_vc_logic[2].credits[0]_i_1 
       (.I0(\gen_vc_logic[2].credits_reg [0]),
        .O(\gen_vc_logic[2].credits[0]_i_1_n_6 ));
  LUT6 #(
    .INIT(64'hA82057DF57DFA820)) 
    \gen_vc_logic[2].credits[1]_i_1 
       (.I0(\gen_vc_logic[2].credits_reg[3]_0 ),
        .I1(\gen_vc_logic[0].credits_reg[3]_0 ),
        .I2(i_vc[2]),
        .I3(\gen_vc_logic[2].credits_reg[3]_2 ),
        .I4(\gen_vc_logic[2].credits_reg [0]),
        .I5(\gen_vc_logic[2].credits_reg [1]),
        .O(\gen_vc_logic[2].credits[1]_i_1_n_6 ));
  LUT6 #(
    .INIT(64'h6AA96A6A6AA96AA9)) 
    \gen_vc_logic[2].credits[2]_i_1__0 
       (.I0(\gen_vc_logic[2].credits_reg [2]),
        .I1(\gen_vc_logic[2].credits_reg [0]),
        .I2(\gen_vc_logic[2].credits_reg [1]),
        .I3(\gen_vc_logic[2].credits[3]_i_2_n_6 ),
        .I4(\gen_vc_logic[2].credits_reg[3]_2 ),
        .I5(\gen_vc_logic[0].credits_reg[3]_0 ),
        .O(\gen_vc_logic[2].credits[2]_i_1__0_n_6 ));
  LUT6 #(
    .INIT(64'hA6AAA6A656555656)) 
    \gen_vc_logic[2].credits[3]_i_1__0 
       (.I0(\gen_vc_logic[2].credits_reg [3]),
        .I1(\gen_vc_logic[2].credits[4]_i_6_n_6 ),
        .I2(\gen_vc_logic[2].credits[3]_i_2_n_6 ),
        .I3(\gen_vc_logic[2].credits_reg[3]_2 ),
        .I4(\gen_vc_logic[0].credits_reg[3]_0 ),
        .I5(\gen_vc_logic[2].credits[4]_i_3_n_6 ),
        .O(\gen_vc_logic[2].credits[3]_i_1__0_n_6 ));
  LUT6 #(
    .INIT(64'h5555555555575555)) 
    \gen_vc_logic[2].credits[3]_i_2 
       (.I0(\gen_vc_logic[2].credits_reg[3]_0 ),
        .I1(i_vc_0_sn_1),
        .I2(\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ),
        .I3(\gen_vc_logic[0].credits_reg[2]_1 ),
        .I4(\gen_vc_logic[0].credits_reg[2]_2 ),
        .I5(i_vc[2]),
        .O(\gen_vc_logic[2].credits[3]_i_2_n_6 ));
  LUT6 #(
    .INIT(64'hEA15EA153F00FF00)) 
    \gen_vc_logic[2].credits[4]_i_2 
       (.I0(\gen_vc_logic[2].credits[4]_i_3_n_6 ),
        .I1(\gen_vc_logic[2].credits_reg[4]_0 ),
        .I2(\gen_vc_logic[2].credits_reg[4]_1 ),
        .I3(\gen_vc_logic[2].credits_reg [4]),
        .I4(\gen_vc_logic[2].credits[4]_i_6_n_6 ),
        .I5(\gen_vc_logic[2].credits_reg [3]),
        .O(\gen_vc_logic[2].credits[4]_i_2_n_6 ));
  LUT3 #(
    .INIT(8'h7F)) 
    \gen_vc_logic[2].credits[4]_i_3 
       (.I0(\gen_vc_logic[2].credits_reg [0]),
        .I1(\gen_vc_logic[2].credits_reg [1]),
        .I2(\gen_vc_logic[2].credits_reg [2]),
        .O(\gen_vc_logic[2].credits[4]_i_3_n_6 ));
  LUT3 #(
    .INIT(8'h01)) 
    \gen_vc_logic[2].credits[4]_i_6 
       (.I0(\gen_vc_logic[2].credits_reg [2]),
        .I1(\gen_vc_logic[2].credits_reg [0]),
        .I2(\gen_vc_logic[2].credits_reg [1]),
        .O(\gen_vc_logic[2].credits[4]_i_6_n_6 ));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[0] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits_reg[4]_2 ),
        .D(\gen_vc_logic[2].credits[0]_i_1_n_6 ),
        .Q(\gen_vc_logic[2].credits_reg [0]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[1] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits_reg[4]_2 ),
        .D(\gen_vc_logic[2].credits[1]_i_1_n_6 ),
        .Q(\gen_vc_logic[2].credits_reg [1]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[2] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits_reg[4]_2 ),
        .D(\gen_vc_logic[2].credits[2]_i_1__0_n_6 ),
        .Q(\gen_vc_logic[2].credits_reg [2]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[3] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits_reg[4]_2 ),
        .D(\gen_vc_logic[2].credits[3]_i_1__0_n_6 ),
        .Q(\gen_vc_logic[2].credits_reg [3]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[4] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits_reg[4]_2 ),
        .D(\gen_vc_logic[2].credits[4]_i_2_n_6 ),
        .Q(\gen_vc_logic[2].credits_reg [4]),
        .S(rst));
  LUT2 #(
    .INIT(4'h8)) 
    o_v_INST_0_i_7
       (.I0(i_b[0]),
        .I1(i_vc[0]),
        .O(i_b_0_sn_1));
  LUT2 #(
    .INIT(4'h8)) 
    o_v_INST_0_i_9
       (.I0(i_b[1]),
        .I1(i_vc[1]),
        .O(i_b_1_sn_1));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \to_south_rx\.vc_target[0]_INST_0_i_2 
       (.I0(\gen_vc_logic[0].credits_reg [1]),
        .I1(\gen_vc_logic[0].credits_reg [0]),
        .I2(\gen_vc_logic[0].credits_reg [2]),
        .I3(\gen_vc_logic[0].credits_reg [3]),
        .I4(\gen_vc_logic[0].credits_reg [4]),
        .O(\gen_vc_logic[0].credits_reg[1]_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \to_south_rx\.vc_target[1]_INST_0_i_2 
       (.I0(\gen_vc_logic[1].credits_reg [1]),
        .I1(\gen_vc_logic[1].credits_reg [0]),
        .I2(\gen_vc_logic[1].credits_reg [2]),
        .I3(\gen_vc_logic[1].credits_reg [3]),
        .I4(\gen_vc_logic[1].credits_reg [4]),
        .O(\gen_vc_logic[1].credits_reg[1]_0 ));
  LUT6 #(
    .INIT(64'h444F444F444FFFFF)) 
    \to_south_rx\.vc_target[2]_INST_0_i_10 
       (.I0(\gen_vc_logic[2].credits_reg[3]_0 ),
        .I1(\to_south_rx\.vc_target[2]_INST_0_i_6 ),
        .I2(\to_south_rx\.vc_target[2]_INST_0_i_6_0 ),
        .I3(\gen_vc_logic[1].credits_reg[1]_0 ),
        .I4(\to_south_rx\.vc_target[2]_INST_0_i_6_1 ),
        .I5(\gen_vc_logic[0].credits_reg[1]_0 ),
        .O(\gen_vc_logic[2].credits_reg[3]_1 ));
  LUT6 #(
    .INIT(64'hF2FFFFFFF2FFF2FF)) 
    \to_south_rx\.vc_target[2]_INST_0_i_11 
       (.I0(i_y[1]),
        .I1(i_y[0]),
        .I2(i_x[0]),
        .I3(i_x[1]),
        .I4(\gen_vc_logic[2].credits_reg[3]_0 ),
        .I5(i_vc[2]),
        .O(\to_south_rx\.vc_target[2]_INST_0_i_11_n_6 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \to_south_rx\.vc_target[2]_INST_0_i_3 
       (.I0(\gen_vc_logic[2].credits_reg [3]),
        .I1(\gen_vc_logic[2].credits_reg [4]),
        .I2(\gen_vc_logic[2].credits_reg [1]),
        .I3(\gen_vc_logic[2].credits_reg [0]),
        .I4(\gen_vc_logic[2].credits_reg [2]),
        .O(\gen_vc_logic[2].credits_reg[3]_0 ));
  LUT5 #(
    .INIT(32'hAEAEFFAE)) 
    \to_south_rx\.vc_target[2]_INST_0_i_7 
       (.I0(\to_south_rx\.vc_target[2]_INST_0_i_11_n_6 ),
        .I1(i_vc[0]),
        .I2(\gen_vc_logic[0].credits_reg[1]_0 ),
        .I3(i_vc[1]),
        .I4(\gen_vc_logic[1].credits_reg[1]_0 ),
        .O(i_vc_0_sn_1));
endmodule

module fifo32
   (\rdata_e[0]_0 ,
    o_empty_reg_0,
    o_empty_reg_1,
    clk,
    \from_west_tx\.vc_target ,
    \from_west_tx\.packet[payload][data] ,
    rst,
    \fifo_tail_reg[0]_0 ,
    Q);
  output [4:0]\rdata_e[0]_0 ;
  output o_empty_reg_0;
  output o_empty_reg_1;
  input clk;
  input [0:0]\from_west_tx\.vc_target ;
  input [4:0]\from_west_tx\.packet[payload][data] ;
  input rst;
  input \fifo_tail_reg[0]_0 ;
  input [0:0]Q;

  wire [0:0]Q;
  wire clk;
  wire \fifo_head[0]_i_1__1_n_6 ;
  wire \fifo_head[1]_i_1__1_n_6 ;
  wire \fifo_head[2]_i_1__1_n_6 ;
  wire \fifo_head[3]_i_1__1_n_6 ;
  wire \fifo_head[4]_i_1__1_n_6 ;
  wire \fifo_head_reg_n_6_[0] ;
  wire \fifo_head_reg_n_6_[1] ;
  wire \fifo_head_reg_n_6_[2] ;
  wire \fifo_head_reg_n_6_[3] ;
  wire \fifo_head_reg_n_6_[4] ;
  wire [4:0]fifo_tail;
  wire \fifo_tail_reg[0]_0 ;
  wire [4:0]\from_west_tx\.packet[payload][data] ;
  wire [0:0]\from_west_tx\.vc_target ;
  wire [4:0]next_fifo_tail;
  wire o_empty_i_10_n_6;
  wire o_empty_i_1__2_n_6;
  wire o_empty_i_3__1_n_6;
  wire o_empty_i_4__1_n_6;
  wire o_empty_i_5__1_n_6;
  wire o_empty_i_6__1_n_6;
  wire o_empty_i_7__0_n_6;
  wire o_empty_i_8__1_n_6;
  wire o_empty_i_9_n_6;
  wire o_empty_reg_0;
  wire o_empty_reg_1;
  wire o_empty_reg_i_2_n_6;
  wire [4:0]\rdata_e[0]_0 ;
  wire rst;
  wire [1:1]NLW_fifo_data_reg_0_31_0_4_DOC_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_0_4_DOD_UNCONNECTED;

  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "160" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[0].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "4" *) 
  RAM32M_HD8 fifo_data_reg_0_31_0_4
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({\fifo_head_reg_n_6_[4] ,\fifo_head_reg_n_6_[3] ,\fifo_head_reg_n_6_[2] ,\fifo_head_reg_n_6_[1] ,\fifo_head_reg_n_6_[0] }),
        .DIA(\from_west_tx\.packet[payload][data] [1:0]),
        .DIB(\from_west_tx\.packet[payload][data] [3:2]),
        .DIC({1'b0,\from_west_tx\.packet[payload][data] [4]}),
        .DID({1'b0,1'b0}),
        .DOA(\rdata_e[0]_0 [1:0]),
        .DOB(\rdata_e[0]_0 [3:2]),
        .DOC({NLW_fifo_data_reg_0_31_0_4_DOC_UNCONNECTED[1],\rdata_e[0]_0 [4]}),
        .DOD(NLW_fifo_data_reg_0_31_0_4_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_head[0]_i_1__1 
       (.I0(\fifo_head_reg_n_6_[0] ),
        .O(\fifo_head[0]_i_1__1_n_6 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_head[1]_i_1__1 
       (.I0(\fifo_head_reg_n_6_[1] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .O(\fifo_head[1]_i_1__1_n_6 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_head[2]_i_1__1 
       (.I0(\fifo_head_reg_n_6_[2] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .I2(\fifo_head_reg_n_6_[1] ),
        .O(\fifo_head[2]_i_1__1_n_6 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_head[3]_i_1__1 
       (.I0(\fifo_head_reg_n_6_[3] ),
        .I1(\fifo_head_reg_n_6_[1] ),
        .I2(\fifo_head_reg_n_6_[0] ),
        .I3(\fifo_head_reg_n_6_[2] ),
        .O(\fifo_head[3]_i_1__1_n_6 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \fifo_head[4]_i_1__1 
       (.I0(\fifo_head_reg_n_6_[4] ),
        .I1(\fifo_head_reg_n_6_[2] ),
        .I2(\fifo_head_reg_n_6_[0] ),
        .I3(\fifo_head_reg_n_6_[1] ),
        .I4(\fifo_head_reg_n_6_[3] ),
        .O(\fifo_head[4]_i_1__1_n_6 ));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[0] 
       (.C(clk),
        .CE(\from_west_tx\.vc_target ),
        .D(\fifo_head[0]_i_1__1_n_6 ),
        .Q(\fifo_head_reg_n_6_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[1] 
       (.C(clk),
        .CE(\from_west_tx\.vc_target ),
        .D(\fifo_head[1]_i_1__1_n_6 ),
        .Q(\fifo_head_reg_n_6_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[2] 
       (.C(clk),
        .CE(\from_west_tx\.vc_target ),
        .D(\fifo_head[2]_i_1__1_n_6 ),
        .Q(\fifo_head_reg_n_6_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[3] 
       (.C(clk),
        .CE(\from_west_tx\.vc_target ),
        .D(\fifo_head[3]_i_1__1_n_6 ),
        .Q(\fifo_head_reg_n_6_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[4] 
       (.C(clk),
        .CE(\from_west_tx\.vc_target ),
        .D(\fifo_head[4]_i_1__1_n_6 ),
        .Q(\fifo_head_reg_n_6_[4] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_tail[0]_i_1__1 
       (.I0(fifo_tail[0]),
        .O(next_fifo_tail[0]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_tail[1]_i_1__1 
       (.I0(fifo_tail[1]),
        .I1(fifo_tail[0]),
        .O(next_fifo_tail[1]));
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_tail[2]_i_1__1 
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .O(next_fifo_tail[2]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_tail[3]_i_1__1 
       (.I0(fifo_tail[3]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[0]),
        .I3(fifo_tail[2]),
        .O(next_fifo_tail[3]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \fifo_tail[4]_i_1__1 
       (.I0(fifo_tail[4]),
        .I1(fifo_tail[2]),
        .I2(fifo_tail[0]),
        .I3(fifo_tail[1]),
        .I4(fifo_tail[3]),
        .O(next_fifo_tail[4]));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[0] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[0]),
        .Q(fifo_tail[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[1] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[1]),
        .Q(fifo_tail[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[2] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[2]),
        .Q(fifo_tail[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[3] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[3]),
        .Q(fifo_tail[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[4] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[4]),
        .Q(fifo_tail[4]),
        .R(rst));
  LUT6 #(
    .INIT(64'h0480012010084002)) 
    o_empty_i_10
       (.I0(fifo_tail[0]),
        .I1(fifo_tail[2]),
        .I2(\fifo_head_reg_n_6_[1] ),
        .I3(\fifo_head_reg_n_6_[0] ),
        .I4(\fifo_head_reg_n_6_[2] ),
        .I5(fifo_tail[1]),
        .O(o_empty_i_10_n_6));
  LUT6 #(
    .INIT(64'h0CAAAAFF0CAAAA00)) 
    o_empty_i_1__2
       (.I0(o_empty_reg_i_2_n_6),
        .I1(o_empty_i_3__1_n_6),
        .I2(o_empty_i_4__1_n_6),
        .I3(\from_west_tx\.vc_target ),
        .I4(\fifo_tail_reg[0]_0 ),
        .I5(o_empty_reg_0),
        .O(o_empty_i_1__2_n_6));
  LUT6 #(
    .INIT(64'h8040201008040201)) 
    o_empty_i_3__1
       (.I0(\fifo_head_reg_n_6_[2] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .I2(\fifo_head_reg_n_6_[1] ),
        .I3(fifo_tail[2]),
        .I4(fifo_tail[0]),
        .I5(fifo_tail[1]),
        .O(o_empty_i_3__1_n_6));
  LUT6 #(
    .INIT(64'h7EBDD7EBD7EBBD7E)) 
    o_empty_i_4__1
       (.I0(\fifo_head_reg_n_6_[4] ),
        .I1(o_empty_i_7__0_n_6),
        .I2(\fifo_head_reg_n_6_[3] ),
        .I3(fifo_tail[4]),
        .I4(o_empty_i_8__1_n_6),
        .I5(fifo_tail[3]),
        .O(o_empty_i_4__1_n_6));
  LUT6 #(
    .INIT(64'h0090900060000090)) 
    o_empty_i_5__1
       (.I0(\fifo_head_reg_n_6_[4] ),
        .I1(fifo_tail[4]),
        .I2(o_empty_i_9_n_6),
        .I3(fifo_tail[3]),
        .I4(o_empty_i_8__1_n_6),
        .I5(\fifo_head_reg_n_6_[3] ),
        .O(o_empty_i_5__1_n_6));
  LUT6 #(
    .INIT(64'h0090900060000090)) 
    o_empty_i_6__1
       (.I0(fifo_tail[4]),
        .I1(\fifo_head_reg_n_6_[4] ),
        .I2(o_empty_i_10_n_6),
        .I3(\fifo_head_reg_n_6_[3] ),
        .I4(o_empty_i_7__0_n_6),
        .I5(fifo_tail[3]),
        .O(o_empty_i_6__1_n_6));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_7__0
       (.I0(\fifo_head_reg_n_6_[2] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .I2(\fifo_head_reg_n_6_[1] ),
        .O(o_empty_i_7__0_n_6));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_8__1
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .O(o_empty_i_8__1_n_6));
  LUT6 #(
    .INIT(64'h2042040004002042)) 
    o_empty_i_9
       (.I0(\fifo_head_reg_n_6_[0] ),
        .I1(fifo_tail[0]),
        .I2(\fifo_head_reg_n_6_[1] ),
        .I3(fifo_tail[1]),
        .I4(\fifo_head_reg_n_6_[2] ),
        .I5(fifo_tail[2]),
        .O(o_empty_i_9_n_6));
  FDSE #(
    .INIT(1'b1)) 
    o_empty_reg
       (.C(clk),
        .CE(1'b1),
        .D(o_empty_i_1__2_n_6),
        .Q(o_empty_reg_0),
        .S(rst));
  MUXF7 o_empty_reg_i_2
       (.I0(o_empty_i_5__1_n_6),
        .I1(o_empty_i_6__1_n_6),
        .O(o_empty_reg_i_2_n_6),
        .S(\from_west_tx\.vc_target ));
  LUT2 #(
    .INIT(4'hB)) 
    \to_east_rx\.vc_target[0]_INST_0_i_4 
       (.I0(o_empty_reg_0),
        .I1(Q),
        .O(o_empty_reg_1));
endmodule

(* ORIG_REF_NAME = "fifo32" *) 
module fifo32_2
   (\rdata_e[1]_1 ,
    o_empty_reg_0,
    i_b_1_sp_1,
    o_empty_reg_1,
    clk,
    \from_west_tx\.vc_target ,
    \from_west_tx\.packet[payload][data] ,
    rst,
    \fifo_tail_reg[4]_0 ,
    i_b,
    i_vc,
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_4 ,
    Q);
  output [4:0]\rdata_e[1]_1 ;
  output o_empty_reg_0;
  output i_b_1_sp_1;
  output o_empty_reg_1;
  input clk;
  input [0:0]\from_west_tx\.vc_target ;
  input [4:0]\from_west_tx\.packet[payload][data] ;
  input rst;
  input \fifo_tail_reg[4]_0 ;
  input [1:0]i_b;
  input [1:0]i_vc;
  input \from_west_tx\.vc_credit_gnt[2]_INST_0_i_4 ;
  input [0:0]Q;

  wire [0:0]Q;
  wire clk;
  wire \fifo_head[0]_i_1__0_n_6 ;
  wire \fifo_head[1]_i_1__0_n_6 ;
  wire \fifo_head[2]_i_1__0_n_6 ;
  wire \fifo_head[3]_i_1__0_n_6 ;
  wire \fifo_head[4]_i_1__0_n_6 ;
  wire \fifo_head_reg_n_6_[0] ;
  wire \fifo_head_reg_n_6_[1] ;
  wire \fifo_head_reg_n_6_[2] ;
  wire \fifo_head_reg_n_6_[3] ;
  wire \fifo_head_reg_n_6_[4] ;
  wire [4:0]fifo_tail;
  wire \fifo_tail[1]_repN ;
  wire \fifo_tail_reg[4]_0 ;
  wire [4:0]\from_west_tx\.packet[payload][data] ;
  wire \from_west_tx\.vc_credit_gnt[2]_INST_0_i_4 ;
  wire [0:0]\from_west_tx\.vc_target ;
  wire [1:0]i_b;
  wire i_b_1_sn_1;
  wire [1:0]i_vc;
  wire [4:0]next_fifo_tail;
  wire o_empty_i_1__3_n_6;
  wire o_empty_i_2_n_6;
  wire o_empty_i_3__0_n_6;
  wire o_empty_i_4__0_n_6;
  wire o_empty_i_5__0_n_6;
  wire o_empty_i_6__0_n_6;
  wire o_empty_i_7_n_6;
  wire o_empty_i_8__0_n_6;
  wire o_empty_i_9__3_n_6;
  wire o_empty_reg_0;
  wire o_empty_reg_1;
  wire [4:0]\rdata_e[1]_1 ;
  wire rst;
  wire [1:1]NLW_fifo_data_reg_0_31_0_4_DOC_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_0_4_DOD_UNCONNECTED;

  assign i_b_1_sp_1 = i_b_1_sn_1;
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "160" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[1].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "4" *) 
  RAM32M_HD9 fifo_data_reg_0_31_0_4
       (.ADDRA({fifo_tail[4:2],\fifo_tail[1]_repN ,fifo_tail[0]}),
        .ADDRB({fifo_tail[4:2],\fifo_tail[1]_repN ,fifo_tail[0]}),
        .ADDRC({fifo_tail[4:2],\fifo_tail[1]_repN ,fifo_tail[0]}),
        .ADDRD({\fifo_head_reg_n_6_[4] ,\fifo_head_reg_n_6_[3] ,\fifo_head_reg_n_6_[2] ,\fifo_head_reg_n_6_[1] ,\fifo_head_reg_n_6_[0] }),
        .DIA(\from_west_tx\.packet[payload][data] [1:0]),
        .DIB(\from_west_tx\.packet[payload][data] [3:2]),
        .DIC({1'b0,\from_west_tx\.packet[payload][data] [4]}),
        .DID({1'b0,1'b0}),
        .DOA(\rdata_e[1]_1 [1:0]),
        .DOB(\rdata_e[1]_1 [3:2]),
        .DOC({NLW_fifo_data_reg_0_31_0_4_DOC_UNCONNECTED[1],\rdata_e[1]_1 [4]}),
        .DOD(NLW_fifo_data_reg_0_31_0_4_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_head[0]_i_1__0 
       (.I0(\fifo_head_reg_n_6_[0] ),
        .O(\fifo_head[0]_i_1__0_n_6 ));
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_head[1]_i_1__0 
       (.I0(\fifo_head_reg_n_6_[1] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .O(\fifo_head[1]_i_1__0_n_6 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_head[2]_i_1__0 
       (.I0(\fifo_head_reg_n_6_[2] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .I2(\fifo_head_reg_n_6_[1] ),
        .O(\fifo_head[2]_i_1__0_n_6 ));
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_head[3]_i_1__0 
       (.I0(\fifo_head_reg_n_6_[3] ),
        .I1(\fifo_head_reg_n_6_[1] ),
        .I2(\fifo_head_reg_n_6_[0] ),
        .I3(\fifo_head_reg_n_6_[2] ),
        .O(\fifo_head[3]_i_1__0_n_6 ));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \fifo_head[4]_i_1__0 
       (.I0(\fifo_head_reg_n_6_[4] ),
        .I1(\fifo_head_reg_n_6_[2] ),
        .I2(\fifo_head_reg_n_6_[0] ),
        .I3(\fifo_head_reg_n_6_[1] ),
        .I4(\fifo_head_reg_n_6_[3] ),
        .O(\fifo_head[4]_i_1__0_n_6 ));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[0] 
       (.C(clk),
        .CE(\from_west_tx\.vc_target ),
        .D(\fifo_head[0]_i_1__0_n_6 ),
        .Q(\fifo_head_reg_n_6_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[1] 
       (.C(clk),
        .CE(\from_west_tx\.vc_target ),
        .D(\fifo_head[1]_i_1__0_n_6 ),
        .Q(\fifo_head_reg_n_6_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[2] 
       (.C(clk),
        .CE(\from_west_tx\.vc_target ),
        .D(\fifo_head[2]_i_1__0_n_6 ),
        .Q(\fifo_head_reg_n_6_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[3] 
       (.C(clk),
        .CE(\from_west_tx\.vc_target ),
        .D(\fifo_head[3]_i_1__0_n_6 ),
        .Q(\fifo_head_reg_n_6_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[4] 
       (.C(clk),
        .CE(\from_west_tx\.vc_target ),
        .D(\fifo_head[4]_i_1__0_n_6 ),
        .Q(\fifo_head_reg_n_6_[4] ),
        .R(rst));
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_tail[0]_i_1__0 
       (.I0(fifo_tail[0]),
        .O(next_fifo_tail[0]));
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_tail[1]_i_1__0 
       (.I0(fifo_tail[1]),
        .I1(fifo_tail[0]),
        .O(next_fifo_tail[1]));
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_tail[2]_i_1__0 
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .O(next_fifo_tail[2]));
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_tail[3]_i_1__0 
       (.I0(fifo_tail[3]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[0]),
        .I3(fifo_tail[2]),
        .O(next_fifo_tail[3]));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \fifo_tail[4]_i_1__0 
       (.I0(fifo_tail[4]),
        .I1(fifo_tail[2]),
        .I2(fifo_tail[0]),
        .I3(fifo_tail[1]),
        .I4(fifo_tail[3]),
        .O(next_fifo_tail[4]));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[0] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[0]),
        .Q(fifo_tail[0]),
        .R(rst));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[1] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[1]),
        .Q(fifo_tail[1]),
        .R(rst));
  (* ORIG_CELL_NAME = "fifo_tail_reg[1]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[1]_replica 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[1]),
        .Q(\fifo_tail[1]_repN ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[2] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[2]),
        .Q(fifo_tail[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[3] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[3]),
        .Q(fifo_tail[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[4] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[4]),
        .Q(fifo_tail[4]),
        .R(rst));
  LUT6 #(
    .INIT(64'h40FF404040404040)) 
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_7 
       (.I0(o_empty_reg_1),
        .I1(i_b[1]),
        .I2(i_vc[1]),
        .I3(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_4 ),
        .I4(i_b[0]),
        .I5(i_vc[0]),
        .O(i_b_1_sn_1));
  LUT6 #(
    .INIT(64'hAA0C0FFFAA0C0F00)) 
    o_empty_i_1__3
       (.I0(o_empty_i_2_n_6),
        .I1(o_empty_i_3__0_n_6),
        .I2(o_empty_i_4__0_n_6),
        .I3(\from_west_tx\.vc_target ),
        .I4(\fifo_tail_reg[4]_0 ),
        .I5(o_empty_reg_0),
        .O(o_empty_i_1__3_n_6));
  LUT5 #(
    .INIT(32'h41000041)) 
    o_empty_i_2
       (.I0(o_empty_i_5__0_n_6),
        .I1(next_fifo_tail[4]),
        .I2(\fifo_head[4]_i_1__0_n_6 ),
        .I3(\fifo_head[2]_i_1__0_n_6 ),
        .I4(next_fifo_tail[2]),
        .O(o_empty_i_2_n_6));
  LUT6 #(
    .INIT(64'h0140401010040401)) 
    o_empty_i_3__0
       (.I0(o_empty_i_6__0_n_6),
        .I1(\fifo_head_reg_n_6_[3] ),
        .I2(fifo_tail[4]),
        .I3(o_empty_i_7_n_6),
        .I4(fifo_tail[3]),
        .I5(\fifo_head_reg_n_6_[4] ),
        .O(o_empty_i_3__0_n_6));
  LUT6 #(
    .INIT(64'h99F9F9F9F9F999F9)) 
    o_empty_i_4__0
       (.I0(\fifo_head_reg_n_6_[0] ),
        .I1(fifo_tail[0]),
        .I2(\from_west_tx\.vc_target ),
        .I3(o_empty_i_8__0_n_6),
        .I4(\fifo_head[4]_i_1__0_n_6 ),
        .I5(fifo_tail[4]),
        .O(o_empty_i_4__0_n_6));
  LUT6 #(
    .INIT(64'h6FF6FFFFFFFF6FF6)) 
    o_empty_i_5__0
       (.I0(fifo_tail[1]),
        .I1(\fifo_head_reg_n_6_[1] ),
        .I2(fifo_tail[0]),
        .I3(\fifo_head_reg_n_6_[0] ),
        .I4(\fifo_head[3]_i_1__0_n_6 ),
        .I5(next_fifo_tail[3]),
        .O(o_empty_i_5__0_n_6));
  LUT5 #(
    .INIT(32'hF69F6FF6)) 
    o_empty_i_6__0
       (.I0(fifo_tail[2]),
        .I1(\fifo_head_reg_n_6_[2] ),
        .I2(fifo_tail[1]),
        .I3(\fifo_head_reg_n_6_[1] ),
        .I4(fifo_tail[0]),
        .O(o_empty_i_6__0_n_6));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_7
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .O(o_empty_i_7_n_6));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    o_empty_i_8__0
       (.I0(\fifo_head[3]_i_1__0_n_6 ),
        .I1(fifo_tail[3]),
        .I2(\fifo_head_reg_n_6_[0] ),
        .I3(o_empty_i_9__3_n_6),
        .I4(fifo_tail[2]),
        .I5(\fifo_head[2]_i_1__0_n_6 ),
        .O(o_empty_i_8__0_n_6));
  LUT2 #(
    .INIT(4'h6)) 
    o_empty_i_9__3
       (.I0(fifo_tail[1]),
        .I1(\fifo_head_reg_n_6_[1] ),
        .O(o_empty_i_9__3_n_6));
  FDSE #(
    .INIT(1'b1)) 
    o_empty_reg
       (.C(clk),
        .CE(1'b1),
        .D(o_empty_i_1__3_n_6),
        .Q(o_empty_reg_0),
        .S(rst));
  LUT2 #(
    .INIT(4'hB)) 
    \to_east_rx\.vc_target[1]_INST_0_i_3 
       (.I0(o_empty_reg_0),
        .I1(Q),
        .O(o_empty_reg_1));
endmodule

(* ORIG_REF_NAME = "fifo32" *) 
module fifo32_3
   (\rdata_e[2]_2 ,
    o_empty_reg_0,
    \i_vc[2] ,
    D,
    o_empty_reg_1,
    clk,
    \from_west_tx\.vc_target ,
    \from_west_tx\.packet[payload][data] ,
    rst,
    \fifo_tail_reg[0]_0 ,
    o_v,
    o_v_0,
    o_v_1,
    o_v_2,
    o_v_3,
    i_vc,
    i_b,
    p_2_in1_in,
    \grant_reg[0] ,
    \grant_reg[0]_0 ,
    o_v_INST_0_i_4_n_6_alias,
    \grant_reg[2]_7_alias ,
    \grant_reg[2]_3_repN_alias );
  output [4:0]\rdata_e[2]_2 ;
  output o_empty_reg_0;
  output \i_vc[2] ;
  output [1:0]D;
  output o_empty_reg_1;
  input clk;
  input [0:0]\from_west_tx\.vc_target ;
  input [4:0]\from_west_tx\.packet[payload][data] ;
  input rst;
  input \fifo_tail_reg[0]_0 ;
  input o_v;
  input o_v_0;
  input o_v_1;
  input o_v_2;
  input o_v_3;
  input [0:0]i_vc;
  input [0:0]i_b;
  input p_2_in1_in;
  input \grant_reg[0] ;
  input \grant_reg[0]_0 ;
  output o_v_INST_0_i_4_n_6_alias;
  input \grant_reg[2]_7_alias ;
  input \grant_reg[2]_3_repN_alias ;

  wire [1:0]D;
  wire clk;
  wire \fifo_head[0]_i_1_n_6 ;
  wire \fifo_head[1]_i_1_n_6 ;
  wire \fifo_head[2]_i_1_n_6 ;
  wire \fifo_head[3]_i_1_n_6 ;
  wire \fifo_head[4]_i_1_n_6 ;
  wire \fifo_head_reg_n_6_[0] ;
  wire \fifo_head_reg_n_6_[1] ;
  wire \fifo_head_reg_n_6_[2] ;
  wire \fifo_head_reg_n_6_[3] ;
  wire \fifo_head_reg_n_6_[4] ;
  wire [4:0]fifo_tail;
  wire \fifo_tail[0]_repN ;
  wire \fifo_tail[1]_repN ;
  wire \fifo_tail_reg[0]_0 ;
  wire [4:0]\from_west_tx\.packet[payload][data] ;
  wire [0:0]\from_west_tx\.vc_target ;
  wire \grant_reg[0] ;
  wire \grant_reg[0]_0 ;
  wire \grant_reg[2]_3_repN_alias ;
  wire \grant_reg[2]_7_alias ;
  wire [0:0]i_b;
  wire [0:0]i_vc;
  wire \i_vc[2] ;
  wire [4:0]next_fifo_tail;
  wire o_empty_i_10__3_n_6;
  wire o_empty_i_11_n_6;
  wire o_empty_i_1__4_n_6;
  wire o_empty_i_2__2_n_6;
  wire o_empty_i_3_n_6;
  wire o_empty_i_4_n_6;
  wire o_empty_i_5_n_6;
  wire o_empty_i_6_n_6;
  wire o_empty_i_7__4_n_6;
  wire o_empty_i_8_n_6;
  wire o_empty_i_9__4_n_6;
  wire o_empty_reg_0;
  wire o_empty_reg_1;
  wire o_v;
  wire o_v_0;
  wire o_v_1;
  wire o_v_2;
  wire o_v_3;
  wire o_v_INST_0_i_4_n_6;
  wire p_2_in1_in;
  wire [4:0]\rdata_e[2]_2 ;
  wire rst;
  wire [1:1]NLW_fifo_data_reg_0_31_0_4_DOC_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_0_4_DOD_UNCONNECTED;

  assign o_v_INST_0_i_4_n_6_alias = o_v_INST_0_i_4_n_6;
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "160" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[2].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "4" *) 
  RAM32M_HD10 fifo_data_reg_0_31_0_4
       (.ADDRA({fifo_tail[4:2],\fifo_tail[1]_repN ,\fifo_tail[0]_repN }),
        .ADDRB({fifo_tail[4:2],\fifo_tail[1]_repN ,\fifo_tail[0]_repN }),
        .ADDRC({fifo_tail[4:2],\fifo_tail[1]_repN ,\fifo_tail[0]_repN }),
        .ADDRD({\fifo_head_reg_n_6_[4] ,\fifo_head_reg_n_6_[3] ,\fifo_head_reg_n_6_[2] ,\fifo_head_reg_n_6_[1] ,\fifo_head_reg_n_6_[0] }),
        .DIA(\from_west_tx\.packet[payload][data] [1:0]),
        .DIB(\from_west_tx\.packet[payload][data] [3:2]),
        .DIC({1'b0,\from_west_tx\.packet[payload][data] [4]}),
        .DID({1'b0,1'b0}),
        .DOA(\rdata_e[2]_2 [1:0]),
        .DOB(\rdata_e[2]_2 [3:2]),
        .DOC({NLW_fifo_data_reg_0_31_0_4_DOC_UNCONNECTED[1],\rdata_e[2]_2 [4]}),
        .DOD(NLW_fifo_data_reg_0_31_0_4_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_head[0]_i_1 
       (.I0(\fifo_head_reg_n_6_[0] ),
        .O(\fifo_head[0]_i_1_n_6 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_head[1]_i_1 
       (.I0(\fifo_head_reg_n_6_[1] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .O(\fifo_head[1]_i_1_n_6 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_head[2]_i_1 
       (.I0(\fifo_head_reg_n_6_[2] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .I2(\fifo_head_reg_n_6_[1] ),
        .O(\fifo_head[2]_i_1_n_6 ));
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_head[3]_i_1 
       (.I0(\fifo_head_reg_n_6_[3] ),
        .I1(\fifo_head_reg_n_6_[1] ),
        .I2(\fifo_head_reg_n_6_[0] ),
        .I3(\fifo_head_reg_n_6_[2] ),
        .O(\fifo_head[3]_i_1_n_6 ));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \fifo_head[4]_i_1 
       (.I0(\fifo_head_reg_n_6_[4] ),
        .I1(\fifo_head_reg_n_6_[2] ),
        .I2(\fifo_head_reg_n_6_[0] ),
        .I3(\fifo_head_reg_n_6_[1] ),
        .I4(\fifo_head_reg_n_6_[3] ),
        .O(\fifo_head[4]_i_1_n_6 ));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[0] 
       (.C(clk),
        .CE(\from_west_tx\.vc_target ),
        .D(\fifo_head[0]_i_1_n_6 ),
        .Q(\fifo_head_reg_n_6_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[1] 
       (.C(clk),
        .CE(\from_west_tx\.vc_target ),
        .D(\fifo_head[1]_i_1_n_6 ),
        .Q(\fifo_head_reg_n_6_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[2] 
       (.C(clk),
        .CE(\from_west_tx\.vc_target ),
        .D(\fifo_head[2]_i_1_n_6 ),
        .Q(\fifo_head_reg_n_6_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[3] 
       (.C(clk),
        .CE(\from_west_tx\.vc_target ),
        .D(\fifo_head[3]_i_1_n_6 ),
        .Q(\fifo_head_reg_n_6_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[4] 
       (.C(clk),
        .CE(\from_west_tx\.vc_target ),
        .D(\fifo_head[4]_i_1_n_6 ),
        .Q(\fifo_head_reg_n_6_[4] ),
        .R(rst));
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_tail[0]_i_1 
       (.I0(fifo_tail[0]),
        .O(next_fifo_tail[0]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_tail[1]_i_1 
       (.I0(fifo_tail[1]),
        .I1(fifo_tail[0]),
        .O(next_fifo_tail[1]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_tail[2]_i_1 
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .O(next_fifo_tail[2]));
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_tail[3]_i_1 
       (.I0(fifo_tail[3]),
        .I1(fifo_tail[2]),
        .I2(fifo_tail[1]),
        .I3(fifo_tail[0]),
        .O(next_fifo_tail[3]));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \fifo_tail[4]_i_1 
       (.I0(fifo_tail[3]),
        .I1(fifo_tail[2]),
        .I2(fifo_tail[1]),
        .I3(fifo_tail[0]),
        .I4(fifo_tail[4]),
        .O(next_fifo_tail[4]));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[0] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[0]),
        .Q(fifo_tail[0]),
        .R(rst));
  (* ORIG_CELL_NAME = "fifo_tail_reg[0]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[0]_replica 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[0]),
        .Q(\fifo_tail[0]_repN ),
        .R(rst));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[1] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[1]),
        .Q(fifo_tail[1]),
        .R(rst));
  (* ORIG_CELL_NAME = "fifo_tail_reg[1]" *) 
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[1]_replica 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[1]),
        .Q(\fifo_tail[1]_repN ),
        .R(rst));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[2] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[2]),
        .Q(fifo_tail[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[3] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[3]),
        .Q(fifo_tail[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[4] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[4]),
        .Q(fifo_tail[4]),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT4 #(
    .INIT(16'h0040)) 
    \grant[0]_i_1__0 
       (.I0(rst),
        .I1(o_empty_reg_0),
        .I2(\grant_reg[0] ),
        .I3(\grant_reg[0]_0 ),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \grant[1]_i_1__0 
       (.I0(rst),
        .I1(o_empty_reg_0),
        .I2(\grant_reg[0] ),
        .O(D[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \grant[2]_i_1__0 
       (.I0(o_empty_reg_0),
        .O(o_empty_reg_1));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_10__3
       (.I0(fifo_tail[0]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[2]),
        .O(o_empty_i_10__3_n_6));
  LUT6 #(
    .INIT(64'hFFFFFFFFF96F6FF6)) 
    o_empty_i_11
       (.I0(fifo_tail[2]),
        .I1(\fifo_head_reg_n_6_[2] ),
        .I2(\fifo_head_reg_n_6_[1] ),
        .I3(fifo_tail[0]),
        .I4(fifo_tail[1]),
        .I5(\from_west_tx\.vc_target ),
        .O(o_empty_i_11_n_6));
  LUT6 #(
    .INIT(64'hF02222FFF0222200)) 
    o_empty_i_1__4
       (.I0(o_empty_i_2__2_n_6),
        .I1(o_empty_i_3_n_6),
        .I2(o_empty_i_4_n_6),
        .I3(\from_west_tx\.vc_target ),
        .I4(\fifo_tail_reg[0]_0 ),
        .I5(o_empty_reg_0),
        .O(o_empty_i_1__4_n_6));
  LUT2 #(
    .INIT(4'h6)) 
    o_empty_i_2__2
       (.I0(fifo_tail[0]),
        .I1(\fifo_head_reg_n_6_[0] ),
        .O(o_empty_i_2__2_n_6));
  LUT6 #(
    .INIT(64'h00000000F6FFFFF6)) 
    o_empty_i_3
       (.I0(\fifo_head[3]_i_1_n_6 ),
        .I1(fifo_tail[3]),
        .I2(o_empty_i_5_n_6),
        .I3(fifo_tail[4]),
        .I4(\fifo_head[4]_i_1_n_6 ),
        .I5(o_empty_i_6_n_6),
        .O(o_empty_i_3_n_6));
  LUT6 #(
    .INIT(64'h00006A006A000000)) 
    o_empty_i_4
       (.I0(o_empty_i_7__4_n_6),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[0]),
        .I3(o_empty_i_8_n_6),
        .I4(o_empty_i_9__4_n_6),
        .I5(\fifo_head[4]_i_1_n_6 ),
        .O(o_empty_i_4_n_6));
  LUT6 #(
    .INIT(64'hF66F9FF6FFFFFFFF)) 
    o_empty_i_5
       (.I0(\fifo_head_reg_n_6_[2] ),
        .I1(fifo_tail[2]),
        .I2(\fifo_head_reg_n_6_[0] ),
        .I3(\fifo_head_reg_n_6_[1] ),
        .I4(fifo_tail[1]),
        .I5(\from_west_tx\.vc_target ),
        .O(o_empty_i_5_n_6));
  LUT6 #(
    .INIT(64'h0000000006909009)) 
    o_empty_i_6
       (.I0(fifo_tail[4]),
        .I1(\fifo_head_reg_n_6_[4] ),
        .I2(\fifo_head_reg_n_6_[3] ),
        .I3(o_empty_i_10__3_n_6),
        .I4(fifo_tail[3]),
        .I5(o_empty_i_11_n_6),
        .O(o_empty_i_6_n_6));
  LUT4 #(
    .INIT(16'h6A95)) 
    o_empty_i_7__4
       (.I0(fifo_tail[2]),
        .I1(\fifo_head_reg_n_6_[1] ),
        .I2(\fifo_head_reg_n_6_[0] ),
        .I3(\fifo_head_reg_n_6_[2] ),
        .O(o_empty_i_7__4_n_6));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    o_empty_i_8
       (.I0(\fifo_head[3]_i_1_n_6 ),
        .I1(next_fifo_tail[3]),
        .I2(fifo_tail[1]),
        .I3(\fifo_head_reg_n_6_[1] ),
        .I4(fifo_tail[0]),
        .I5(\fifo_head_reg_n_6_[0] ),
        .O(o_empty_i_8_n_6));
  LUT5 #(
    .INIT(32'h95555555)) 
    o_empty_i_9__4
       (.I0(fifo_tail[4]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .I3(fifo_tail[2]),
        .I4(fifo_tail[3]),
        .O(o_empty_i_9__4_n_6));
  FDSE #(
    .INIT(1'b1)) 
    o_empty_reg
       (.C(clk),
        .CE(1'b1),
        .D(o_empty_i_1__4_n_6),
        .Q(o_empty_reg_0),
        .S(rst));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT6 #(
    .INIT(64'h2230000000000000)) 
    o_v_INST_0_i_1_comp
       (.I0(o_v_0),
        .I1(o_v),
        .I2(o_v_2),
        .I3(o_v_1),
        .I4(\grant_reg[2]_7_alias ),
        .I5(\grant_reg[2]_3_repN_alias ),
        .O(\i_vc[2] ));
  LUT4 #(
    .INIT(16'h0800)) 
    o_v_INST_0_i_4
       (.I0(i_vc),
        .I1(i_b),
        .I2(o_empty_reg_0),
        .I3(p_2_in1_in),
        .O(o_v_INST_0_i_4_n_6));
endmodule

(* ORIG_REF_NAME = "fifo32" *) 
module fifo32_4
   (\rdata_e[0]_0 ,
    o_empty,
    clk,
    \from_north_tx\.vc_target ,
    \from_north_tx\.packet[payload][data] ,
    rst,
    \fifo_tail_reg[4]_0 );
  output [4:0]\rdata_e[0]_0 ;
  output o_empty;
  input clk;
  input [0:0]\from_north_tx\.vc_target ;
  input [4:0]\from_north_tx\.packet[payload][data] ;
  input rst;
  input \fifo_tail_reg[4]_0 ;

  wire clk;
  wire [4:0]fifo_head_reg;
  wire [4:0]fifo_tail;
  wire \fifo_tail_reg[4]_0 ;
  wire [4:0]\from_north_tx\.packet[payload][data] ;
  wire [0:0]\from_north_tx\.vc_target ;
  wire [4:0]next_fifo_head;
  wire [4:0]next_fifo_tail;
  wire o_empty;
  wire o_empty_i_10__2_n_6;
  wire o_empty_i_1_n_6;
  wire o_empty_i_2__1_n_6;
  wire o_empty_i_3__4_n_6;
  wire o_empty_i_4__4_n_6;
  wire o_empty_i_5__4_n_6;
  wire o_empty_i_6__4_n_6;
  wire o_empty_i_7__3_n_6;
  wire o_empty_i_8__4_n_6;
  wire o_empty_i_9__2_n_6;
  wire [4:0]\rdata_e[0]_0 ;
  wire rst;
  wire [1:1]NLW_fifo_data_reg_0_31_0_4_DOC_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_0_4_DOD_UNCONNECTED;

  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "160" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[0].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "4" *) 
  RAM32M_UNIQ_BASE_ fifo_data_reg_0_31_0_4
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD(fifo_head_reg),
        .DIA(\from_north_tx\.packet[payload][data] [1:0]),
        .DIB(\from_north_tx\.packet[payload][data] [3:2]),
        .DIC({1'b0,\from_north_tx\.packet[payload][data] [4]}),
        .DID({1'b0,1'b0}),
        .DOA(\rdata_e[0]_0 [1:0]),
        .DOB(\rdata_e[0]_0 [3:2]),
        .DOC({NLW_fifo_data_reg_0_31_0_4_DOC_UNCONNECTED[1],\rdata_e[0]_0 [4]}),
        .DOD(NLW_fifo_data_reg_0_31_0_4_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_head[0]_i_1__4 
       (.I0(fifo_head_reg[0]),
        .O(next_fifo_head[0]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_head[1]_i_1__4 
       (.I0(fifo_head_reg[1]),
        .I1(fifo_head_reg[0]),
        .O(next_fifo_head[1]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_head[2]_i_1__4 
       (.I0(fifo_head_reg[2]),
        .I1(fifo_head_reg[0]),
        .I2(fifo_head_reg[1]),
        .O(next_fifo_head[2]));
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_head[3]_i_1__4 
       (.I0(fifo_head_reg[3]),
        .I1(fifo_head_reg[1]),
        .I2(fifo_head_reg[0]),
        .I3(fifo_head_reg[2]),
        .O(next_fifo_head[3]));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \fifo_head[4]_i_1__4 
       (.I0(fifo_head_reg[1]),
        .I1(fifo_head_reg[0]),
        .I2(fifo_head_reg[2]),
        .I3(fifo_head_reg[3]),
        .I4(fifo_head_reg[4]),
        .O(next_fifo_head[4]));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[0] 
       (.C(clk),
        .CE(\from_north_tx\.vc_target ),
        .D(next_fifo_head[0]),
        .Q(fifo_head_reg[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[1] 
       (.C(clk),
        .CE(\from_north_tx\.vc_target ),
        .D(next_fifo_head[1]),
        .Q(fifo_head_reg[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[2] 
       (.C(clk),
        .CE(\from_north_tx\.vc_target ),
        .D(next_fifo_head[2]),
        .Q(fifo_head_reg[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[3] 
       (.C(clk),
        .CE(\from_north_tx\.vc_target ),
        .D(next_fifo_head[3]),
        .Q(fifo_head_reg[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[4] 
       (.C(clk),
        .CE(\from_north_tx\.vc_target ),
        .D(next_fifo_head[4]),
        .Q(fifo_head_reg[4]),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_tail[0]_i_1__4 
       (.I0(fifo_tail[0]),
        .O(next_fifo_tail[0]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_tail[1]_i_1__4 
       (.I0(fifo_tail[1]),
        .I1(fifo_tail[0]),
        .O(next_fifo_tail[1]));
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_tail[2]_i_1__4 
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .O(next_fifo_tail[2]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_tail[3]_i_1__4 
       (.I0(fifo_tail[3]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[0]),
        .I3(fifo_tail[2]),
        .O(next_fifo_tail[3]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \fifo_tail[4]_i_1__4 
       (.I0(fifo_tail[1]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[2]),
        .I3(fifo_tail[3]),
        .I4(fifo_tail[4]),
        .O(next_fifo_tail[4]));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[0] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[0]),
        .Q(fifo_tail[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[1] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[1]),
        .Q(fifo_tail[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[2] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[2]),
        .Q(fifo_tail[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[3] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[3]),
        .Q(fifo_tail[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[4] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[4]),
        .Q(fifo_tail[4]),
        .R(rst));
  LUT6 #(
    .INIT(64'hAAF0CCFFAAF0CC00)) 
    o_empty_i_1
       (.I0(o_empty_i_2__1_n_6),
        .I1(o_empty_i_3__4_n_6),
        .I2(o_empty_i_4__4_n_6),
        .I3(\from_north_tx\.vc_target ),
        .I4(\fifo_tail_reg[4]_0 ),
        .I5(o_empty),
        .O(o_empty_i_1_n_6));
  LUT6 #(
    .INIT(64'hF7BDEFFFEFFFF7BD)) 
    o_empty_i_10__2
       (.I0(fifo_head_reg[0]),
        .I1(fifo_head_reg[1]),
        .I2(fifo_tail[0]),
        .I3(fifo_tail[1]),
        .I4(fifo_head_reg[2]),
        .I5(fifo_tail[2]),
        .O(o_empty_i_10__2_n_6));
  LUT6 #(
    .INIT(64'h1001022002200110)) 
    o_empty_i_2__1
       (.I0(next_fifo_head[3]),
        .I1(o_empty_i_5__4_n_6),
        .I2(o_empty_i_6__4_n_6),
        .I3(fifo_tail[4]),
        .I4(fifo_tail[3]),
        .I5(o_empty_i_7__3_n_6),
        .O(o_empty_i_2__1_n_6));
  LUT6 #(
    .INIT(64'h0120201010020201)) 
    o_empty_i_3__4
       (.I0(fifo_tail[3]),
        .I1(o_empty_i_8__4_n_6),
        .I2(fifo_tail[4]),
        .I3(o_empty_i_9__2_n_6),
        .I4(fifo_head_reg[3]),
        .I5(fifo_head_reg[4]),
        .O(o_empty_i_3__4_n_6));
  LUT6 #(
    .INIT(64'h0120201010020201)) 
    o_empty_i_4__4
       (.I0(fifo_head_reg[3]),
        .I1(o_empty_i_10__2_n_6),
        .I2(fifo_head_reg[4]),
        .I3(o_empty_i_7__3_n_6),
        .I4(fifo_tail[3]),
        .I5(fifo_tail[4]),
        .O(o_empty_i_4__4_n_6));
  LUT6 #(
    .INIT(64'h6FF6FFFFFFFF6FF6)) 
    o_empty_i_5__4
       (.I0(fifo_head_reg[2]),
        .I1(fifo_tail[2]),
        .I2(fifo_tail[0]),
        .I3(fifo_head_reg[0]),
        .I4(fifo_tail[1]),
        .I5(fifo_head_reg[1]),
        .O(o_empty_i_5__4_n_6));
  LUT5 #(
    .INIT(32'h95555555)) 
    o_empty_i_6__4
       (.I0(fifo_head_reg[4]),
        .I1(fifo_head_reg[3]),
        .I2(fifo_head_reg[2]),
        .I3(fifo_head_reg[0]),
        .I4(fifo_head_reg[1]),
        .O(o_empty_i_6__4_n_6));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_7__3
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .O(o_empty_i_7__3_n_6));
  LUT6 #(
    .INIT(64'hDBFDFFBFFFBFDBFD)) 
    o_empty_i_8__4
       (.I0(fifo_tail[0]),
        .I1(fifo_head_reg[0]),
        .I2(fifo_head_reg[1]),
        .I3(fifo_tail[1]),
        .I4(fifo_tail[2]),
        .I5(fifo_head_reg[2]),
        .O(o_empty_i_8__4_n_6));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_9__2
       (.I0(fifo_head_reg[2]),
        .I1(fifo_head_reg[0]),
        .I2(fifo_head_reg[1]),
        .O(o_empty_i_9__2_n_6));
  FDSE #(
    .INIT(1'b1)) 
    o_empty_reg
       (.C(clk),
        .CE(1'b1),
        .D(o_empty_i_1_n_6),
        .Q(o_empty),
        .S(rst));
endmodule

(* ORIG_REF_NAME = "fifo32" *) 
module fifo32_5
   (\rdata_e[1]_1 ,
    o_empty_reg_0,
    clk,
    \from_north_tx\.vc_target ,
    \from_north_tx\.packet[payload][data] ,
    rst,
    \fifo_tail_reg[4]_0 );
  output [4:0]\rdata_e[1]_1 ;
  output o_empty_reg_0;
  input clk;
  input [0:0]\from_north_tx\.vc_target ;
  input [4:0]\from_north_tx\.packet[payload][data] ;
  input rst;
  input \fifo_tail_reg[4]_0 ;

  wire clk;
  wire \fifo_head[0]_i_1__3_n_6 ;
  wire \fifo_head[1]_i_1__3_n_6 ;
  wire \fifo_head[2]_i_1__3_n_6 ;
  wire \fifo_head[3]_i_1__3_n_6 ;
  wire \fifo_head[4]_i_1__3_n_6 ;
  wire \fifo_head_reg_n_6_[0] ;
  wire \fifo_head_reg_n_6_[1] ;
  wire \fifo_head_reg_n_6_[2] ;
  wire \fifo_head_reg_n_6_[3] ;
  wire \fifo_head_reg_n_6_[4] ;
  wire [4:0]fifo_tail;
  wire \fifo_tail_reg[4]_0 ;
  wire [4:0]\from_north_tx\.packet[payload][data] ;
  wire [0:0]\from_north_tx\.vc_target ;
  wire [4:0]next_fifo_tail;
  wire o_empty_i_10__1_n_6;
  wire o_empty_i_1__0_n_6;
  wire o_empty_i_2__0_n_6;
  wire o_empty_i_3__3_n_6;
  wire o_empty_i_4__3_n_6;
  wire o_empty_i_5__3_n_6;
  wire o_empty_i_6__3_n_6;
  wire o_empty_i_7__2_n_6;
  wire o_empty_i_8__3_n_6;
  wire o_empty_i_9__1_n_6;
  wire o_empty_reg_0;
  wire [4:0]\rdata_e[1]_1 ;
  wire rst;
  wire [1:1]NLW_fifo_data_reg_0_31_0_4_DOC_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_0_4_DOD_UNCONNECTED;

  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "160" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[1].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "4" *) 
  RAM32M_HD6 fifo_data_reg_0_31_0_4
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({\fifo_head_reg_n_6_[4] ,\fifo_head_reg_n_6_[3] ,\fifo_head_reg_n_6_[2] ,\fifo_head_reg_n_6_[1] ,\fifo_head_reg_n_6_[0] }),
        .DIA(\from_north_tx\.packet[payload][data] [1:0]),
        .DIB(\from_north_tx\.packet[payload][data] [3:2]),
        .DIC({1'b0,\from_north_tx\.packet[payload][data] [4]}),
        .DID({1'b0,1'b0}),
        .DOA(\rdata_e[1]_1 [1:0]),
        .DOB(\rdata_e[1]_1 [3:2]),
        .DOC({NLW_fifo_data_reg_0_31_0_4_DOC_UNCONNECTED[1],\rdata_e[1]_1 [4]}),
        .DOD(NLW_fifo_data_reg_0_31_0_4_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_head[0]_i_1__3 
       (.I0(\fifo_head_reg_n_6_[0] ),
        .O(\fifo_head[0]_i_1__3_n_6 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_head[1]_i_1__3 
       (.I0(\fifo_head_reg_n_6_[1] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .O(\fifo_head[1]_i_1__3_n_6 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_head[2]_i_1__3 
       (.I0(\fifo_head_reg_n_6_[2] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .I2(\fifo_head_reg_n_6_[1] ),
        .O(\fifo_head[2]_i_1__3_n_6 ));
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_head[3]_i_1__3 
       (.I0(\fifo_head_reg_n_6_[3] ),
        .I1(\fifo_head_reg_n_6_[1] ),
        .I2(\fifo_head_reg_n_6_[0] ),
        .I3(\fifo_head_reg_n_6_[2] ),
        .O(\fifo_head[3]_i_1__3_n_6 ));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \fifo_head[4]_i_1__3 
       (.I0(\fifo_head_reg_n_6_[4] ),
        .I1(\fifo_head_reg_n_6_[2] ),
        .I2(\fifo_head_reg_n_6_[0] ),
        .I3(\fifo_head_reg_n_6_[1] ),
        .I4(\fifo_head_reg_n_6_[3] ),
        .O(\fifo_head[4]_i_1__3_n_6 ));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[0] 
       (.C(clk),
        .CE(\from_north_tx\.vc_target ),
        .D(\fifo_head[0]_i_1__3_n_6 ),
        .Q(\fifo_head_reg_n_6_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[1] 
       (.C(clk),
        .CE(\from_north_tx\.vc_target ),
        .D(\fifo_head[1]_i_1__3_n_6 ),
        .Q(\fifo_head_reg_n_6_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[2] 
       (.C(clk),
        .CE(\from_north_tx\.vc_target ),
        .D(\fifo_head[2]_i_1__3_n_6 ),
        .Q(\fifo_head_reg_n_6_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[3] 
       (.C(clk),
        .CE(\from_north_tx\.vc_target ),
        .D(\fifo_head[3]_i_1__3_n_6 ),
        .Q(\fifo_head_reg_n_6_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[4] 
       (.C(clk),
        .CE(\from_north_tx\.vc_target ),
        .D(\fifo_head[4]_i_1__3_n_6 ),
        .Q(\fifo_head_reg_n_6_[4] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_tail[0]_i_1__3 
       (.I0(fifo_tail[0]),
        .O(next_fifo_tail[0]));
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_tail[1]_i_1__3 
       (.I0(fifo_tail[1]),
        .I1(fifo_tail[0]),
        .O(next_fifo_tail[1]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_tail[2]_i_1__3 
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .O(next_fifo_tail[2]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_tail[3]_i_1__3 
       (.I0(fifo_tail[3]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[0]),
        .I3(fifo_tail[2]),
        .O(next_fifo_tail[3]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \fifo_tail[4]_i_1__3 
       (.I0(fifo_tail[3]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[0]),
        .I3(fifo_tail[2]),
        .I4(fifo_tail[4]),
        .O(next_fifo_tail[4]));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[0] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[0]),
        .Q(fifo_tail[0]),
        .R(rst));
  (* PHYS_OPT_MODIFIED = "CRITICAL_CELL_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[1] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[1]),
        .Q(fifo_tail[1]),
        .R(rst));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[2] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[2]),
        .Q(fifo_tail[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[3] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[3]),
        .Q(fifo_tail[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[4] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[4]),
        .Q(fifo_tail[4]),
        .R(rst));
  LUT5 #(
    .INIT(32'hFEDFEFFD)) 
    o_empty_i_10__1
       (.I0(\fifo_head_reg_n_6_[0] ),
        .I1(\from_north_tx\.vc_target ),
        .I2(fifo_tail[1]),
        .I3(fifo_tail[0]),
        .I4(\fifo_head_reg_n_6_[1] ),
        .O(o_empty_i_10__1_n_6));
  LUT6 #(
    .INIT(64'hBBAAAFFFBBAAAF00)) 
    o_empty_i_1__0
       (.I0(o_empty_i_2__0_n_6),
        .I1(o_empty_i_3__3_n_6),
        .I2(o_empty_i_4__3_n_6),
        .I3(\from_north_tx\.vc_target ),
        .I4(\fifo_tail_reg[4]_0 ),
        .I5(o_empty_reg_0),
        .O(o_empty_i_1__0_n_6));
  LUT6 #(
    .INIT(64'h0006090009000009)) 
    o_empty_i_2__0
       (.I0(fifo_tail[4]),
        .I1(\fifo_head_reg_n_6_[4] ),
        .I2(o_empty_i_5__3_n_6),
        .I3(\fifo_head_reg_n_6_[3] ),
        .I4(o_empty_i_6__3_n_6),
        .I5(fifo_tail[3]),
        .O(o_empty_i_2__0_n_6));
  LUT6 #(
    .INIT(64'h9FF9E77EFFFFFFFF)) 
    o_empty_i_3__3
       (.I0(fifo_tail[3]),
        .I1(o_empty_i_6__3_n_6),
        .I2(fifo_tail[4]),
        .I3(\fifo_head[4]_i_1__3_n_6 ),
        .I4(\fifo_head[3]_i_1__3_n_6 ),
        .I5(o_empty_i_7__2_n_6),
        .O(o_empty_i_3__3_n_6));
  LUT6 #(
    .INIT(64'hFFF9F6FFF6FFFFF6)) 
    o_empty_i_4__3
       (.I0(\fifo_head_reg_n_6_[4] ),
        .I1(fifo_tail[4]),
        .I2(o_empty_i_8__3_n_6),
        .I3(fifo_tail[3]),
        .I4(o_empty_i_9__1_n_6),
        .I5(\fifo_head_reg_n_6_[3] ),
        .O(o_empty_i_4__3_n_6));
  LUT5 #(
    .INIT(32'hFFFF956A)) 
    o_empty_i_5__3
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .I3(\fifo_head_reg_n_6_[2] ),
        .I4(o_empty_i_10__1_n_6),
        .O(o_empty_i_5__3_n_6));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_6__3
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .O(o_empty_i_6__3_n_6));
  LUT6 #(
    .INIT(64'h8040201008040201)) 
    o_empty_i_7__2
       (.I0(\fifo_head_reg_n_6_[2] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .I2(\fifo_head_reg_n_6_[1] ),
        .I3(fifo_tail[2]),
        .I4(fifo_tail[0]),
        .I5(fifo_tail[1]),
        .O(o_empty_i_7__2_n_6));
  LUT6 #(
    .INIT(64'hFB7FFEDFEFF7BFFD)) 
    o_empty_i_8__3
       (.I0(fifo_tail[0]),
        .I1(fifo_tail[2]),
        .I2(\fifo_head_reg_n_6_[1] ),
        .I3(\fifo_head_reg_n_6_[0] ),
        .I4(\fifo_head_reg_n_6_[2] ),
        .I5(fifo_tail[1]),
        .O(o_empty_i_8__3_n_6));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_9__1
       (.I0(\fifo_head_reg_n_6_[2] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .I2(\fifo_head_reg_n_6_[1] ),
        .O(o_empty_i_9__1_n_6));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  FDSE #(
    .INIT(1'b1)) 
    o_empty_reg
       (.C(clk),
        .CE(1'b1),
        .D(o_empty_i_1__0_n_6),
        .Q(o_empty_reg_0),
        .S(rst));
endmodule

(* ORIG_REF_NAME = "fifo32" *) 
module fifo32_6
   (\rdata_e[2]_2 ,
    o_empty_reg_0,
    D,
    o_empty_reg_1,
    clk,
    \from_north_tx\.vc_target ,
    \from_north_tx\.packet[payload][data] ,
    rst,
    \fifo_tail_reg[4]_0 ,
    \grant_reg[0] ,
    o_empty);
  output [4:0]\rdata_e[2]_2 ;
  output o_empty_reg_0;
  output [1:0]D;
  output o_empty_reg_1;
  input clk;
  input [0:0]\from_north_tx\.vc_target ;
  input [4:0]\from_north_tx\.packet[payload][data] ;
  input rst;
  input \fifo_tail_reg[4]_0 ;
  input \grant_reg[0] ;
  input o_empty;

  wire [1:0]D;
  wire clk;
  wire \fifo_head[0]_i_1__2_n_6 ;
  wire \fifo_head[1]_i_1__2_n_6 ;
  wire \fifo_head[2]_i_1__2_n_6 ;
  wire \fifo_head[3]_i_1__2_n_6 ;
  wire \fifo_head[4]_i_1__2_n_6 ;
  wire \fifo_head_reg_n_6_[0] ;
  wire \fifo_head_reg_n_6_[1] ;
  wire \fifo_head_reg_n_6_[2] ;
  wire \fifo_head_reg_n_6_[3] ;
  wire \fifo_head_reg_n_6_[4] ;
  wire [4:0]fifo_tail;
  wire \fifo_tail_reg[4]_0 ;
  wire [4:0]\from_north_tx\.packet[payload][data] ;
  wire [0:0]\from_north_tx\.vc_target ;
  wire \grant_reg[0] ;
  wire [4:0]next_fifo_tail;
  wire o_empty;
  wire o_empty_i_10__0_n_6;
  wire o_empty_i_1__1_n_6;
  wire o_empty_i_3__2_n_6;
  wire o_empty_i_4__2_n_6;
  wire o_empty_i_5__2_n_6;
  wire o_empty_i_6__2_n_6;
  wire o_empty_i_7__1_n_6;
  wire o_empty_i_8__2_n_6;
  wire o_empty_i_9__0_n_6;
  wire o_empty_reg_0;
  wire o_empty_reg_1;
  wire o_empty_reg_i_2__0_n_6;
  wire [4:0]\rdata_e[2]_2 ;
  wire rst;
  wire [1:1]NLW_fifo_data_reg_0_31_0_4_DOC_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_0_4_DOD_UNCONNECTED;

  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "160" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[2].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "4" *) 
  RAM32M_HD7 fifo_data_reg_0_31_0_4
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({\fifo_head_reg_n_6_[4] ,\fifo_head_reg_n_6_[3] ,\fifo_head_reg_n_6_[2] ,\fifo_head_reg_n_6_[1] ,\fifo_head_reg_n_6_[0] }),
        .DIA(\from_north_tx\.packet[payload][data] [1:0]),
        .DIB(\from_north_tx\.packet[payload][data] [3:2]),
        .DIC({1'b0,\from_north_tx\.packet[payload][data] [4]}),
        .DID({1'b0,1'b0}),
        .DOA(\rdata_e[2]_2 [1:0]),
        .DOB(\rdata_e[2]_2 [3:2]),
        .DOC({NLW_fifo_data_reg_0_31_0_4_DOC_UNCONNECTED[1],\rdata_e[2]_2 [4]}),
        .DOD(NLW_fifo_data_reg_0_31_0_4_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_head[0]_i_1__2 
       (.I0(\fifo_head_reg_n_6_[0] ),
        .O(\fifo_head[0]_i_1__2_n_6 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_head[1]_i_1__2 
       (.I0(\fifo_head_reg_n_6_[1] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .O(\fifo_head[1]_i_1__2_n_6 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_head[2]_i_1__2 
       (.I0(\fifo_head_reg_n_6_[2] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .I2(\fifo_head_reg_n_6_[1] ),
        .O(\fifo_head[2]_i_1__2_n_6 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_head[3]_i_1__2 
       (.I0(\fifo_head_reg_n_6_[3] ),
        .I1(\fifo_head_reg_n_6_[1] ),
        .I2(\fifo_head_reg_n_6_[0] ),
        .I3(\fifo_head_reg_n_6_[2] ),
        .O(\fifo_head[3]_i_1__2_n_6 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \fifo_head[4]_i_1__2 
       (.I0(\fifo_head_reg_n_6_[4] ),
        .I1(\fifo_head_reg_n_6_[2] ),
        .I2(\fifo_head_reg_n_6_[0] ),
        .I3(\fifo_head_reg_n_6_[1] ),
        .I4(\fifo_head_reg_n_6_[3] ),
        .O(\fifo_head[4]_i_1__2_n_6 ));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[0] 
       (.C(clk),
        .CE(\from_north_tx\.vc_target ),
        .D(\fifo_head[0]_i_1__2_n_6 ),
        .Q(\fifo_head_reg_n_6_[0] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[1] 
       (.C(clk),
        .CE(\from_north_tx\.vc_target ),
        .D(\fifo_head[1]_i_1__2_n_6 ),
        .Q(\fifo_head_reg_n_6_[1] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[2] 
       (.C(clk),
        .CE(\from_north_tx\.vc_target ),
        .D(\fifo_head[2]_i_1__2_n_6 ),
        .Q(\fifo_head_reg_n_6_[2] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[3] 
       (.C(clk),
        .CE(\from_north_tx\.vc_target ),
        .D(\fifo_head[3]_i_1__2_n_6 ),
        .Q(\fifo_head_reg_n_6_[3] ),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_head_reg[4] 
       (.C(clk),
        .CE(\from_north_tx\.vc_target ),
        .D(\fifo_head[4]_i_1__2_n_6 ),
        .Q(\fifo_head_reg_n_6_[4] ),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_tail[0]_i_1__2 
       (.I0(fifo_tail[0]),
        .O(next_fifo_tail[0]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_tail[1]_i_1__2 
       (.I0(fifo_tail[1]),
        .I1(fifo_tail[0]),
        .O(next_fifo_tail[1]));
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_tail[2]_i_1__2 
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .O(next_fifo_tail[2]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_tail[3]_i_1__2 
       (.I0(fifo_tail[3]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[0]),
        .I3(fifo_tail[2]),
        .O(next_fifo_tail[3]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \fifo_tail[4]_i_1__2 
       (.I0(fifo_tail[4]),
        .I1(fifo_tail[2]),
        .I2(fifo_tail[0]),
        .I3(fifo_tail[1]),
        .I4(fifo_tail[3]),
        .O(next_fifo_tail[4]));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[0] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[0]),
        .Q(fifo_tail[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[1] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[1]),
        .Q(fifo_tail[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[2] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[2]),
        .Q(fifo_tail[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[3] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[3]),
        .Q(fifo_tail[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[4] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[4]),
        .Q(fifo_tail[4]),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'h0040)) 
    \grant[0]_i_1 
       (.I0(rst),
        .I1(o_empty_reg_0),
        .I2(\grant_reg[0] ),
        .I3(o_empty),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \grant[1]_i_1 
       (.I0(rst),
        .I1(o_empty_reg_0),
        .I2(\grant_reg[0] ),
        .O(D[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \grant[2]_i_1 
       (.I0(o_empty_reg_0),
        .O(o_empty_reg_1));
  LUT6 #(
    .INIT(64'hFFFF6FF6BDDBFFFF)) 
    o_empty_i_10__0
       (.I0(\fifo_head_reg_n_6_[1] ),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[2]),
        .I3(\fifo_head_reg_n_6_[2] ),
        .I4(\fifo_head_reg_n_6_[0] ),
        .I5(fifo_tail[0]),
        .O(o_empty_i_10__0_n_6));
  LUT6 #(
    .INIT(64'h0CAAAAFF0CAAAA00)) 
    o_empty_i_1__1
       (.I0(o_empty_reg_i_2__0_n_6),
        .I1(o_empty_i_3__2_n_6),
        .I2(o_empty_i_4__2_n_6),
        .I3(\from_north_tx\.vc_target ),
        .I4(\fifo_tail_reg[4]_0 ),
        .I5(o_empty_reg_0),
        .O(o_empty_i_1__1_n_6));
  LUT6 #(
    .INIT(64'h8040201008040201)) 
    o_empty_i_3__2
       (.I0(\fifo_head_reg_n_6_[2] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .I2(\fifo_head_reg_n_6_[1] ),
        .I3(fifo_tail[2]),
        .I4(fifo_tail[0]),
        .I5(fifo_tail[1]),
        .O(o_empty_i_3__2_n_6));
  LUT6 #(
    .INIT(64'h6FF9F66FF66F9FF6)) 
    o_empty_i_4__2
       (.I0(\fifo_head_reg_n_6_[4] ),
        .I1(fifo_tail[4]),
        .I2(\fifo_head_reg_n_6_[3] ),
        .I3(o_empty_i_7__1_n_6),
        .I4(fifo_tail[3]),
        .I5(o_empty_i_8__2_n_6),
        .O(o_empty_i_4__2_n_6));
  LUT6 #(
    .INIT(64'h0090900060000090)) 
    o_empty_i_5__2
       (.I0(\fifo_head_reg_n_6_[4] ),
        .I1(fifo_tail[4]),
        .I2(o_empty_i_9__0_n_6),
        .I3(fifo_tail[3]),
        .I4(o_empty_i_8__2_n_6),
        .I5(\fifo_head_reg_n_6_[3] ),
        .O(o_empty_i_5__2_n_6));
  LUT6 #(
    .INIT(64'h0120201010020201)) 
    o_empty_i_6__2
       (.I0(fifo_tail[3]),
        .I1(o_empty_i_10__0_n_6),
        .I2(fifo_tail[4]),
        .I3(\fifo_head_reg_n_6_[3] ),
        .I4(o_empty_i_7__1_n_6),
        .I5(\fifo_head_reg_n_6_[4] ),
        .O(o_empty_i_6__2_n_6));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_7__1
       (.I0(\fifo_head_reg_n_6_[2] ),
        .I1(\fifo_head_reg_n_6_[0] ),
        .I2(\fifo_head_reg_n_6_[1] ),
        .O(o_empty_i_7__1_n_6));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_8__2
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .O(o_empty_i_8__2_n_6));
  LUT6 #(
    .INIT(64'h0842100010000842)) 
    o_empty_i_9__0
       (.I0(\fifo_head_reg_n_6_[0] ),
        .I1(\fifo_head_reg_n_6_[1] ),
        .I2(fifo_tail[0]),
        .I3(fifo_tail[1]),
        .I4(\fifo_head_reg_n_6_[2] ),
        .I5(fifo_tail[2]),
        .O(o_empty_i_9__0_n_6));
  FDSE #(
    .INIT(1'b1)) 
    o_empty_reg
       (.C(clk),
        .CE(1'b1),
        .D(o_empty_i_1__1_n_6),
        .Q(o_empty_reg_0),
        .S(rst));
  MUXF7 o_empty_reg_i_2__0
       (.I0(o_empty_i_5__2_n_6),
        .I1(o_empty_i_6__2_n_6),
        .O(o_empty_reg_i_2__0_n_6),
        .S(\from_north_tx\.vc_target ));
endmodule

module matrix_arbiter
   (\to_south_rx\.packet[routeinfo][addr] ,
    \grant_reg[2]_0 ,
    \i_b[1] ,
    \to_south_rx\.packet[payload][data] ,
    \grant_reg[2]_1 ,
    \grant_reg[1]_0 ,
    i_vc_0_sp_1,
    \grant_reg[2]_2 ,
    \grant_reg[2]_3 ,
    i_vc_1_sp_1,
    i_vc_2_sp_1,
    \grant_reg[2]_4 ,
    \from_west_tx\.vc_credit_gnt ,
    \grant_reg[2]_5 ,
    Q,
    p_2_in1_in,
    \grant_reg[1]_1 ,
    \grant_reg[2]_6 ,
    \grant_reg[2]_7 ,
    o_empty_reg,
    o_empty_reg_0,
    \grant_reg[1]_2 ,
    i_y,
    \to_south_rx\.packet[routeinfo][addr]_1_sp_1 ,
    \to_south_rx\.packet[routeinfo][addr]_0_sp_1 ,
    i_data,
    \to_south_rx\.packet[payload][data]_0_sp_1 ,
    \to_south_rx\.packet[routeinfo][addr][1]_0 ,
    i_vc,
    \to_south_rx\.packet[routeinfo][addr][1]_1 ,
    \gen_vc_logic[2].credits_reg[4] ,
    \to_south_rx\.packet[routeinfo][addr][1]_2 ,
    \to_south_rx\.packet[routeinfo][addr][1]_3 ,
    \fifo_tail_reg[4] ,
    \fifo_tail_reg[4]_0 ,
    \fifo_tail_reg[4]_1 ,
    \fifo_tail_reg[4]_2 ,
    \fifo_tail_reg[4]_3 ,
    \fifo_tail_reg[4]_4 ,
    \fifo_tail_reg[4]_5 ,
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_0 ,
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_1 ,
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_2 ,
    \gen_vc_logic[1].credits[4]_i_4 ,
    \fifo_tail_reg[0] ,
    i_b,
    \rdata_e[2]_2 ,
    \rdata_e[1]_1 ,
    \rdata_e[0]_0 ,
    \fifo_tail_reg[0]_0 ,
    D,
    clk,
    rst,
    \grant_reg[2]_8 ,
    \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ,
    o_v_INST_0_i_4_n_6_alias,
    \grant_reg[2]_3_repN_alias );
  output [1:0]\to_south_rx\.packet[routeinfo][addr] ;
  output \grant_reg[2]_0 ;
  output \i_b[1] ;
  output [0:0]\to_south_rx\.packet[payload][data] ;
  output \grant_reg[2]_1 ;
  output \grant_reg[1]_0 ;
  output i_vc_0_sp_1;
  output \grant_reg[2]_2 ;
  output \grant_reg[2]_3 ;
  output i_vc_1_sp_1;
  output i_vc_2_sp_1;
  output \grant_reg[2]_4 ;
  output [1:0]\from_west_tx\.vc_credit_gnt ;
  output \grant_reg[2]_5 ;
  output [1:0]Q;
  output p_2_in1_in;
  output \grant_reg[1]_1 ;
  output \grant_reg[2]_6 ;
  output \grant_reg[2]_7 ;
  output o_empty_reg;
  output o_empty_reg_0;
  output \grant_reg[1]_2 ;
  input [1:0]i_y;
  input \to_south_rx\.packet[routeinfo][addr]_1_sp_1 ;
  input \to_south_rx\.packet[routeinfo][addr]_0_sp_1 ;
  input [0:0]i_data;
  input \to_south_rx\.packet[payload][data]_0_sp_1 ;
  input \to_south_rx\.packet[routeinfo][addr][1]_0 ;
  input [2:0]i_vc;
  input \to_south_rx\.packet[routeinfo][addr][1]_1 ;
  input \gen_vc_logic[2].credits_reg[4] ;
  input \to_south_rx\.packet[routeinfo][addr][1]_2 ;
  input \to_south_rx\.packet[routeinfo][addr][1]_3 ;
  input \fifo_tail_reg[4] ;
  input \fifo_tail_reg[4]_0 ;
  input \fifo_tail_reg[4]_1 ;
  input \fifo_tail_reg[4]_2 ;
  input \fifo_tail_reg[4]_3 ;
  input \fifo_tail_reg[4]_4 ;
  input \fifo_tail_reg[4]_5 ;
  input \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_0 ;
  input \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_1 ;
  input \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_2 ;
  input \gen_vc_logic[1].credits[4]_i_4 ;
  input \fifo_tail_reg[0] ;
  input [0:0]i_b;
  input [4:0]\rdata_e[2]_2 ;
  input [4:0]\rdata_e[1]_1 ;
  input [4:0]\rdata_e[0]_0 ;
  input \fifo_tail_reg[0]_0 ;
  input [1:0]D;
  input clk;
  input rst;
  input \grant_reg[2]_8 ;
  input \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ;
  input o_v_INST_0_i_4_n_6_alias;
  output \grant_reg[2]_3_repN_alias ;

  wire [1:0]D;
  wire [1:0]Q;
  wire clk;
  wire \fifo_tail_reg[0] ;
  wire \fifo_tail_reg[0]_0 ;
  wire \fifo_tail_reg[4] ;
  wire \fifo_tail_reg[4]_0 ;
  wire \fifo_tail_reg[4]_1 ;
  wire \fifo_tail_reg[4]_2 ;
  wire \fifo_tail_reg[4]_3 ;
  wire \fifo_tail_reg[4]_4 ;
  wire \fifo_tail_reg[4]_5 ;
  wire [1:0]\from_west_tx\.vc_credit_gnt ;
  wire \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_0 ;
  wire \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_1 ;
  wire \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_2 ;
  wire \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_n_6 ;
  wire \from_west_tx\.vc_credit_gnt[2]_INST_0_i_2_n_6 ;
  wire \from_west_tx\.vc_credit_gnt[2]_INST_0_i_5_n_6 ;
  wire \gen_vc_logic[1].credits[4]_i_4 ;
  wire \gen_vc_logic[2].credits_reg[4] ;
  wire \grant_reg[1]_0 ;
  wire \grant_reg[1]_1 ;
  wire \grant_reg[1]_2 ;
  wire \grant_reg[2]_0 ;
  wire \grant_reg[2]_1 ;
  wire \grant_reg[2]_2 ;
  wire \grant_reg[2]_3 ;
  wire \grant_reg[2]_3_repN ;
  wire \grant_reg[2]_4 ;
  wire \grant_reg[2]_5 ;
  wire \grant_reg[2]_6 ;
  wire \grant_reg[2]_7 ;
  wire \grant_reg[2]_8 ;
  wire [0:0]i_b;
  wire \i_b[1] ;
  wire [0:0]i_data;
  wire [2:0]i_vc;
  wire i_vc_0_sn_1;
  wire i_vc_1_sn_1;
  wire i_vc_2_sn_1;
  wire [1:0]i_y;
  wire o_empty_reg;
  wire o_empty_reg_0;
  wire o_v_INST_0_i_4_n_6_alias;
  wire p_2_in1_in;
  wire [4:0]\rdata_e[0]_0 ;
  wire [4:0]\rdata_e[1]_1 ;
  wire [4:0]\rdata_e[2]_2 ;
  wire rst;
  wire [0:0]\to_south_rx\.packet[payload][data] ;
  wire \to_south_rx\.packet[payload][data]_0_sn_1 ;
  wire [1:0]\to_south_rx\.packet[routeinfo][addr] ;
  wire \to_south_rx\.packet[routeinfo][addr][1]_0 ;
  wire \to_south_rx\.packet[routeinfo][addr][1]_1 ;
  wire \to_south_rx\.packet[routeinfo][addr][1]_2 ;
  wire \to_south_rx\.packet[routeinfo][addr][1]_3 ;
  wire \to_south_rx\.packet[routeinfo][addr]_0_sn_1 ;
  wire \to_south_rx\.packet[routeinfo][addr]_1_sn_1 ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ;

  assign \grant_reg[2]_3_repN_alias  = \grant_reg[2]_3_repN ;
  assign i_vc_0_sp_1 = i_vc_0_sn_1;
  assign i_vc_1_sp_1 = i_vc_1_sn_1;
  assign i_vc_2_sp_1 = i_vc_2_sn_1;
  assign \to_south_rx\.packet[payload][data]_0_sn_1  = \to_south_rx\.packet[payload][data]_0_sp_1 ;
  assign \to_south_rx\.packet[routeinfo][addr]_0_sn_1  = \to_south_rx\.packet[routeinfo][addr]_0_sp_1 ;
  assign \to_south_rx\.packet[routeinfo][addr]_1_sn_1  = \to_south_rx\.packet[routeinfo][addr]_1_sp_1 ;
  LUT6 #(
    .INIT(64'h0555111105001111)) 
    \from_west_tx\.vc_credit_gnt[0]_INST_0 
       (.I0(\fifo_tail_reg[0]_0 ),
        .I1(\fifo_tail_reg[4]_0 ),
        .I2(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_n_6 ),
        .I3(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_2_n_6 ),
        .I4(\grant_reg[2]_5 ),
        .I5(\fifo_tail_reg[4]_1 ),
        .O(o_empty_reg));
  LUT6 #(
    .INIT(64'h0555111105001111)) 
    \from_west_tx\.vc_credit_gnt[1]_INST_0 
       (.I0(\fifo_tail_reg[4] ),
        .I1(\fifo_tail_reg[4]_0 ),
        .I2(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_n_6 ),
        .I3(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_2_n_6 ),
        .I4(\grant_reg[2]_5 ),
        .I5(\fifo_tail_reg[4]_1 ),
        .O(\from_west_tx\.vc_credit_gnt [0]));
  LUT6 #(
    .INIT(64'h0AAA22220A002222)) 
    \from_west_tx\.vc_credit_gnt[2]_INST_0 
       (.I0(\grant_reg[2]_4 ),
        .I1(\fifo_tail_reg[4]_0 ),
        .I2(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_n_6 ),
        .I3(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_2_n_6 ),
        .I4(\grant_reg[2]_5 ),
        .I5(\fifo_tail_reg[4]_1 ),
        .O(\from_west_tx\.vc_credit_gnt [1]));
  LUT6 #(
    .INIT(64'hAEAEAEFFFFFFAEFF)) 
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1 
       (.I0(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_5_n_6 ),
        .I1(\grant_reg[2]_4 ),
        .I2(\fifo_tail_reg[4]_2 ),
        .I3(\fifo_tail_reg[4]_3 ),
        .I4(\fifo_tail_reg[4]_4 ),
        .I5(\fifo_tail_reg[4]_5 ),
        .O(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_n_6 ));
  LUT2 #(
    .INIT(4'hE)) 
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_2 
       (.I0(\grant_reg[2]_0 ),
        .I1(\grant_reg[1]_0 ),
        .O(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_2_n_6 ));
  LUT2 #(
    .INIT(4'h2)) 
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_3 
       (.I0(\grant_reg[2]_7 ),
        .I1(\grant_reg[2]_6 ),
        .O(\grant_reg[2]_5 ));
  LUT6 #(
    .INIT(64'h101010FF10101010)) 
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_5 
       (.I0(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_0 ),
        .I1(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_1 ),
        .I2(Q[0]),
        .I3(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_2 ),
        .I4(\gen_vc_logic[1].credits[4]_i_4 ),
        .I5(Q[1]),
        .O(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_5_n_6 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFBFAF)) 
    \gen_vc_logic[0].credits[4]_i_5 
       (.I0(i_vc[0]),
        .I1(\grant_reg[2]_2 ),
        .I2(\to_south_rx\.packet[routeinfo][addr]_1_sn_1 ),
        .I3(\grant_reg[2]_3 ),
        .I4(\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ),
        .I5(\gen_vc_logic[2].credits_reg[4] ),
        .O(i_vc_0_sn_1));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFBFAF)) 
    \gen_vc_logic[1].credits[4]_i_5 
       (.I0(i_vc[1]),
        .I1(\grant_reg[2]_2 ),
        .I2(\to_south_rx\.packet[routeinfo][addr]_1_sn_1 ),
        .I3(\grant_reg[2]_3 ),
        .I4(\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ),
        .I5(\gen_vc_logic[2].credits_reg[4] ),
        .O(i_vc_1_sn_1));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT3 #(
    .INIT(8'hFD)) 
    \gen_vc_logic[1].credits[4]_i_7 
       (.I0(Q[1]),
        .I1(\gen_vc_logic[1].credits[4]_i_4 ),
        .I2(\grant_reg[2]_3 ),
        .O(\grant_reg[1]_1 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFBFAF)) 
    \gen_vc_logic[2].credits[4]_i_5 
       (.I0(i_vc[2]),
        .I1(\grant_reg[2]_2 ),
        .I2(\to_south_rx\.packet[routeinfo][addr]_1_sn_1 ),
        .I3(\grant_reg[2]_3 ),
        .I4(\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ),
        .I5(\gen_vc_logic[2].credits_reg[4] ),
        .O(i_vc_2_sn_1));
  LUT3 #(
    .INIT(8'hEF)) 
    \gen_vc_logic[2].credits[4]_i_7 
       (.I0(\grant_reg[2]_3 ),
        .I1(\fifo_tail_reg[0] ),
        .I2(p_2_in1_in),
        .O(o_empty_reg_0));
  FDRE #(
    .INIT(1'b0)) 
    \grant_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(D[0]),
        .Q(Q[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \grant_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(D[1]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \grant_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\grant_reg[2]_8 ),
        .Q(p_2_in1_in),
        .R(rst));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[0]_INST_0 
       (.I0(\grant_reg[2]_1 ),
        .I1(\i_b[1] ),
        .I2(i_data),
        .I3(\to_south_rx\.packet[routeinfo][addr]_1_sn_1 ),
        .I4(\to_south_rx\.packet[payload][data]_0_sn_1 ),
        .O(\to_south_rx\.packet[payload][data] ));
  LUT6 #(
    .INIT(64'hAAAAAAEAAAEAAAEA)) 
    \o_out_data[0]_INST_0_i_1 
       (.I0(\to_south_rx\.packet[routeinfo][addr][1]_1 ),
        .I1(\grant_reg[2]_3 ),
        .I2(\to_south_rx\.packet[routeinfo][addr]_1_sn_1 ),
        .I3(\to_south_rx\.packet[routeinfo][addr][1]_2 ),
        .I4(\to_south_rx\.packet[routeinfo][addr][1]_3 ),
        .I5(\grant_reg[2]_4 ),
        .O(\i_b[1] ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_y[0]_INST_0 
       (.I0(\grant_reg[2]_0 ),
        .I1(\i_b[1] ),
        .I2(i_y[0]),
        .I3(\to_south_rx\.packet[routeinfo][addr]_1_sn_1 ),
        .I4(\to_south_rx\.packet[routeinfo][addr]_0_sn_1 ),
        .O(\to_south_rx\.packet[routeinfo][addr] [0]));
  LUT5 #(
    .INIT(32'h74FF7400)) 
    \o_out_y[1]_INST_0 
       (.I0(\grant_reg[1]_0 ),
        .I1(\i_b[1] ),
        .I2(i_y[1]),
        .I3(\to_south_rx\.packet[routeinfo][addr]_1_sn_1 ),
        .I4(\to_south_rx\.packet[routeinfo][addr][1]_0 ),
        .O(\to_south_rx\.packet[routeinfo][addr] [1]));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][0]_INST_0_i_1 
       (.I0(\rdata_e[2]_2 [0]),
        .I1(p_2_in1_in),
        .I2(\rdata_e[1]_1 [0]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\rdata_e[0]_0 [0]),
        .O(\grant_reg[2]_1 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[routeinfo][addr][0]_INST_0_i_1 
       (.I0(\rdata_e[2]_2 [1]),
        .I1(p_2_in1_in),
        .I2(\rdata_e[1]_1 [1]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\rdata_e[0]_0 [1]),
        .O(\grant_reg[2]_0 ));
  LUT6 #(
    .INIT(64'h55555555303F3F3F)) 
    \to_east_rx\.packet[routeinfo][addr][1]_INST_0_i_1 
       (.I0(\rdata_e[2]_2 [2]),
        .I1(\rdata_e[1]_1 [2]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(\rdata_e[0]_0 [2]),
        .I5(p_2_in1_in),
        .O(\grant_reg[1]_0 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[routeinfo][addr][2]_INST_0_i_1 
       (.I0(\rdata_e[2]_2 [3]),
        .I1(p_2_in1_in),
        .I2(\rdata_e[1]_1 [3]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\rdata_e[0]_0 [3]),
        .O(\grant_reg[2]_6 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[routeinfo][addr][3]_INST_0_i_2 
       (.I0(\rdata_e[2]_2 [4]),
        .I1(p_2_in1_in),
        .I2(\rdata_e[1]_1 [4]),
        .I3(Q[1]),
        .I4(\rdata_e[0]_0 [4]),
        .I5(Q[0]),
        .O(\grant_reg[2]_7 ));
  LUT2 #(
    .INIT(4'h2)) 
    \to_east_rx\.vc_target[2]_INST_0_i_5 
       (.I0(p_2_in1_in),
        .I1(\fifo_tail_reg[0] ),
        .O(\grant_reg[2]_4 ));
  LUT4 #(
    .INIT(16'h0004)) 
    \to_south_rx\.vc_target[2]_INST_0_i_5 
       (.I0(\grant_reg[2]_6 ),
        .I1(\grant_reg[2]_7 ),
        .I2(\grant_reg[1]_0 ),
        .I3(\grant_reg[2]_0 ),
        .O(\grant_reg[2]_3 ));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    \to_south_rx\.vc_target[2]_INST_0_i_5_comp 
       (.I0(o_v_INST_0_i_4_n_6_alias),
        .I1(\grant_reg[2]_0 ),
        .I2(\grant_reg[2]_6 ),
        .I3(\grant_reg[1]_0 ),
        .O(\grant_reg[2]_3_repN ));
  LUT5 #(
    .INIT(32'hFFFF2000)) 
    \to_south_rx\.vc_target[2]_INST_0_i_8 
       (.I0(p_2_in1_in),
        .I1(\fifo_tail_reg[0] ),
        .I2(i_b),
        .I3(i_vc[2]),
        .I4(\to_south_rx\.packet[routeinfo][addr][1]_2 ),
        .O(\grant_reg[2]_2 ));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT" *) 
  LUT4 #(
    .INIT(16'h0E00)) 
    \to_south_rx\.vc_target[2]_INST_0_i_9 
       (.I0(\grant_reg[1]_0 ),
        .I1(\grant_reg[2]_0 ),
        .I2(\grant_reg[2]_6 ),
        .I3(\grant_reg[2]_7 ),
        .O(\grant_reg[1]_2 ));
endmodule

(* ORIG_REF_NAME = "matrix_arbiter" *) 
module matrix_arbiter_7
   (o_v,
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ,
    \grant_reg[2]_0 ,
    \grant_reg[2]_1 ,
    E,
    i_vc_0_sp_1,
    o_empty_reg,
    \to_south_rx\.vc_target ,
    o_empty_reg_0,
    \to_south_rx\.vc_target[2]_INST_0_i_10 ,
    \to_south_rx\.vc_credit_gnt[1] ,
    \grant_reg[1]_0 ,
    \grant_reg[1]_1 ,
    \to_south_rx\.vc_credit_gnt[2] ,
    \grant_reg[2]_2 ,
    o_empty_reg_1,
    \to_south_rx\.packet[routeinfo][addr] ,
    i_ack,
    i_b_1_sp_1,
    \from_north_tx\.vc_credit_gnt ,
    \grant_reg[2]_3 ,
    \grant_reg[2]_4 ,
    \grant_reg[2]_5 ,
    \grant_reg[0]_0 ,
    \grant_reg[1]_2 ,
    \grant_reg[2]_6 ,
    i_ack_0,
    o_v_0,
    \to_south_rx\.vc_credit_gnt ,
    \to_south_rx\.vc_target_0_sp_1 ,
    i_vc,
    \gen_vc_logic[0].credits_reg[4] ,
    i_ack_1,
    \to_south_rx\.vc_target[0]_0 ,
    Q,
    o_empty,
    \fifo_tail_reg[4] ,
    \to_south_rx\.vc_target_1_sp_1 ,
    \gen_vc_logic[1].credits_reg[4] ,
    \fifo_tail_reg[4]_0 ,
    \to_south_rx\.vc_target[1]_0 ,
    i_ack_2,
    \to_south_rx\.vc_target_2_sp_1 ,
    \gen_vc_logic[2].credits_reg[4] ,
    \fifo_tail_reg[4]_1 ,
    \fifo_tail_reg[4]_2 ,
    i_x,
    i_ack_3,
    i_ack_4,
    \fifo_tail_reg[4]_3 ,
    o_v_1,
    \gen_vc_logic[2].credits[3]_i_2 ,
    \gen_vc_logic[2].credits[3]_i_2_0 ,
    \rdata_e[2]_2 ,
    \rdata_e[1]_1 ,
    \rdata_e[0]_0 ,
    o_v_2,
    o_v_3,
    i_b,
    i_y,
    D,
    clk,
    rst,
    \grant_reg[2]_7 ,
    \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias );
  output o_v;
  output \from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ;
  output \grant_reg[2]_0 ;
  output \grant_reg[2]_1 ;
  output [0:0]E;
  output i_vc_0_sp_1;
  output o_empty_reg;
  output [2:0]\to_south_rx\.vc_target ;
  output o_empty_reg_0;
  output \to_south_rx\.vc_target[2]_INST_0_i_10 ;
  output [0:0]\to_south_rx\.vc_credit_gnt[1] ;
  output \grant_reg[1]_0 ;
  output \grant_reg[1]_1 ;
  output [0:0]\to_south_rx\.vc_credit_gnt[2] ;
  output \grant_reg[2]_2 ;
  output o_empty_reg_1;
  output [1:0]\to_south_rx\.packet[routeinfo][addr] ;
  output i_ack;
  output i_b_1_sp_1;
  output [2:0]\from_north_tx\.vc_credit_gnt ;
  output \grant_reg[2]_3 ;
  output \grant_reg[2]_4 ;
  output \grant_reg[2]_5 ;
  output \grant_reg[0]_0 ;
  output \grant_reg[1]_2 ;
  output \grant_reg[2]_6 ;
  input i_ack_0;
  input o_v_0;
  input [2:0]\to_south_rx\.vc_credit_gnt ;
  input \to_south_rx\.vc_target_0_sp_1 ;
  input [2:0]i_vc;
  input \gen_vc_logic[0].credits_reg[4] ;
  input i_ack_1;
  input \to_south_rx\.vc_target[0]_0 ;
  input [0:0]Q;
  input o_empty;
  input \fifo_tail_reg[4] ;
  input \to_south_rx\.vc_target_1_sp_1 ;
  input \gen_vc_logic[1].credits_reg[4] ;
  input \fifo_tail_reg[4]_0 ;
  input \to_south_rx\.vc_target[1]_0 ;
  input i_ack_2;
  input \to_south_rx\.vc_target_2_sp_1 ;
  input \gen_vc_logic[2].credits_reg[4] ;
  input \fifo_tail_reg[4]_1 ;
  input \fifo_tail_reg[4]_2 ;
  input [1:0]i_x;
  input i_ack_3;
  input i_ack_4;
  input \fifo_tail_reg[4]_3 ;
  input o_v_1;
  input \gen_vc_logic[2].credits[3]_i_2 ;
  input \gen_vc_logic[2].credits[3]_i_2_0 ;
  input [4:0]\rdata_e[2]_2 ;
  input [4:0]\rdata_e[1]_1 ;
  input [4:0]\rdata_e[0]_0 ;
  input o_v_2;
  input o_v_3;
  input [2:0]i_b;
  input [1:0]i_y;
  input [1:0]D;
  input clk;
  input rst;
  input \grant_reg[2]_7 ;
  output \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ;

  wire [1:0]D;
  wire [0:0]E;
  wire [0:0]Q;
  wire clk;
  wire \fifo_tail_reg[4] ;
  wire \fifo_tail_reg[4]_0 ;
  wire \fifo_tail_reg[4]_1 ;
  wire \fifo_tail_reg[4]_2 ;
  wire \fifo_tail_reg[4]_3 ;
  wire [2:0]\from_north_tx\.vc_credit_gnt ;
  wire \from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ;
  wire \gen_vc_logic[0].credits[4]_i_7_n_6 ;
  wire \gen_vc_logic[0].credits_reg[4] ;
  wire \gen_vc_logic[1].credits[4]_i_8_n_6 ;
  wire \gen_vc_logic[1].credits_reg[4] ;
  wire \gen_vc_logic[2].credits[3]_i_2 ;
  wire \gen_vc_logic[2].credits[3]_i_2_0 ;
  wire \gen_vc_logic[2].credits[4]_i_8_n_6 ;
  wire \gen_vc_logic[2].credits_reg[4] ;
  wire \grant_reg[0]_0 ;
  wire \grant_reg[1]_0 ;
  wire \grant_reg[1]_1 ;
  wire \grant_reg[1]_2 ;
  wire \grant_reg[2]_0 ;
  wire \grant_reg[2]_1 ;
  wire \grant_reg[2]_2 ;
  wire \grant_reg[2]_3 ;
  wire \grant_reg[2]_4 ;
  wire \grant_reg[2]_5 ;
  wire \grant_reg[2]_6 ;
  wire \grant_reg[2]_7 ;
  wire i_ack;
  wire i_ack_0;
  wire i_ack_1;
  wire i_ack_2;
  wire i_ack_3;
  wire i_ack_4;
  wire i_ack_INST_0_i_2_n_6;
  wire i_ack_INST_0_i_3_n_6;
  wire [2:0]i_b;
  wire i_b_1_sn_1;
  wire [2:0]i_vc;
  wire i_vc_0_sn_1;
  wire i_vc_0_sn_1_repN;
  wire [1:0]i_x;
  wire [1:0]i_y;
  wire o_empty;
  wire o_empty_reg;
  wire o_empty_reg_0;
  wire o_empty_reg_1;
  wire \o_out_x[0]_INST_0_i_1_n_6 ;
  wire \o_out_x[1]_INST_0_i_1_n_6 ;
  wire o_v;
  wire o_v_0;
  wire o_v_1;
  wire o_v_2;
  wire o_v_3;
  wire p_1_in0_in;
  wire p_2_in;
  wire p_2_in1_in;
  wire [4:0]\rdata_e[0]_0 ;
  wire [4:0]\rdata_e[1]_1 ;
  wire [4:0]\rdata_e[2]_2 ;
  wire rst;
  wire [1:0]\to_south_rx\.packet[routeinfo][addr] ;
  wire [2:0]\to_south_rx\.vc_credit_gnt ;
  wire [0:0]\to_south_rx\.vc_credit_gnt[1] ;
  wire [0:0]\to_south_rx\.vc_credit_gnt[2] ;
  wire [2:0]\to_south_rx\.vc_target ;
  wire \to_south_rx\.vc_target[0]_0 ;
  wire \to_south_rx\.vc_target[1]_0 ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_10 ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_10_repN ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_4_n_6 ;
  wire \to_south_rx\.vc_target_0_sn_1 ;
  wire \to_south_rx\.vc_target_1_sn_1 ;
  wire \to_south_rx\.vc_target_2_sn_1 ;

  assign i_b_1_sp_1 = i_b_1_sn_1;
  assign i_vc_0_sp_1 = i_vc_0_sn_1;
  assign \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias  = \to_south_rx\.vc_target[2]_INST_0_i_10_repN ;
  assign \to_south_rx\.vc_target_0_sn_1  = \to_south_rx\.vc_target_0_sp_1 ;
  assign \to_south_rx\.vc_target_1_sn_1  = \to_south_rx\.vc_target_1_sp_1 ;
  assign \to_south_rx\.vc_target_2_sn_1  = \to_south_rx\.vc_target_2_sp_1 ;
  LUT3 #(
    .INIT(8'h04)) 
    \from_north_tx\.vc_credit_gnt[0]_INST_0 
       (.I0(o_empty),
        .I1(p_2_in),
        .I2(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ),
        .O(\from_north_tx\.vc_credit_gnt [0]));
  LUT3 #(
    .INIT(8'h04)) 
    \from_north_tx\.vc_credit_gnt[1]_INST_0 
       (.I0(\fifo_tail_reg[4]_0 ),
        .I1(p_1_in0_in),
        .I2(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ),
        .O(\from_north_tx\.vc_credit_gnt [1]));
  LUT3 #(
    .INIT(8'h04)) 
    \from_north_tx\.vc_credit_gnt[2]_INST_0 
       (.I0(\fifo_tail_reg[4]_1 ),
        .I1(p_2_in1_in),
        .I2(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ),
        .O(\from_north_tx\.vc_credit_gnt [2]));
  LUT6 #(
    .INIT(64'h000000E200E200E2)) 
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_4 
       (.I0(\fifo_tail_reg[4] ),
        .I1(\grant_reg[2]_0 ),
        .I2(\grant_reg[2]_1 ),
        .I3(\fifo_tail_reg[4]_3 ),
        .I4(o_v_1),
        .I5(\fifo_tail_reg[4]_2 ),
        .O(i_b_1_sn_1));
  LUT5 #(
    .INIT(32'h666AA6AA)) 
    \gen_vc_logic[0].credits[4]_i_1 
       (.I0(\to_south_rx\.vc_credit_gnt [0]),
        .I1(\to_south_rx\.vc_target_0_sn_1 ),
        .I2(i_vc_0_sn_1),
        .I3(i_vc[0]),
        .I4(o_empty_reg),
        .O(E));
  LUT6 #(
    .INIT(64'hBBBBAAAABBBBAAFA)) 
    \gen_vc_logic[0].credits[4]_i_4 
       (.I0(\gen_vc_logic[0].credits[4]_i_7_n_6 ),
        .I1(\gen_vc_logic[0].credits_reg[4] ),
        .I2(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ),
        .I3(o_v_0),
        .I4(\to_south_rx\.vc_target[2]_INST_0_i_10_repN ),
        .I5(i_ack_1),
        .O(o_empty_reg_0));
  (* PHYS_OPT_MODIFIED = "PLACEMENT_OPT" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \gen_vc_logic[0].credits[4]_i_7 
       (.I0(o_empty),
        .I1(p_2_in),
        .I2(\fifo_tail_reg[4] ),
        .I3(\grant_reg[2]_0 ),
        .O(\gen_vc_logic[0].credits[4]_i_7_n_6 ));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT5 #(
    .INIT(32'h666AA6AA)) 
    \gen_vc_logic[1].credits[4]_i_1 
       (.I0(\to_south_rx\.vc_credit_gnt [1]),
        .I1(\to_south_rx\.vc_target_1_sn_1 ),
        .I2(i_vc_0_sn_1),
        .I3(i_vc[1]),
        .I4(\grant_reg[1]_0 ),
        .O(\to_south_rx\.vc_credit_gnt[1] ));
  (* PHYS_OPT_MODIFIED = "PIN_SWAP" *) 
  LUT6 #(
    .INIT(64'hDDDDCCCCDDDDCCFC)) 
    \gen_vc_logic[1].credits[4]_i_4 
       (.I0(\gen_vc_logic[1].credits_reg[4] ),
        .I1(\gen_vc_logic[1].credits[4]_i_8_n_6 ),
        .I2(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ),
        .I3(o_v_0),
        .I4(\to_south_rx\.vc_target[2]_INST_0_i_10_repN ),
        .I5(i_ack_1),
        .O(\grant_reg[1]_1 ));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT5 #(
    .INIT(32'h0008000A)) 
    \gen_vc_logic[1].credits[4]_i_8_comp 
       (.I0(p_1_in0_in),
        .I1(\grant_reg[2]_4 ),
        .I2(\fifo_tail_reg[4]_0 ),
        .I3(\fifo_tail_reg[4] ),
        .I4(\grant_reg[2]_3 ),
        .O(\gen_vc_logic[1].credits[4]_i_8_n_6 ));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT" *) 
  LUT6 #(
    .INIT(64'h5AAA5AAA5AAA6A6A)) 
    \gen_vc_logic[2].credits[4]_i_1_comp 
       (.I0(\to_south_rx\.vc_credit_gnt [2]),
        .I1(i_vc[2]),
        .I2(\to_south_rx\.vc_target_2_sn_1 ),
        .I3(\grant_reg[2]_2 ),
        .I4(\to_south_rx\.vc_target[2]_INST_0_i_10 ),
        .I5(i_vc_0_sn_1_repN),
        .O(\to_south_rx\.vc_credit_gnt[2] ));
  LUT6 #(
    .INIT(64'hDDDDCCCCDDDDCCFC)) 
    \gen_vc_logic[2].credits[4]_i_4 
       (.I0(\gen_vc_logic[2].credits_reg[4] ),
        .I1(\gen_vc_logic[2].credits[4]_i_8_n_6 ),
        .I2(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ),
        .I3(o_v_0),
        .I4(\to_south_rx\.vc_target[2]_INST_0_i_10 ),
        .I5(i_ack_1),
        .O(o_empty_reg_1));
  LUT4 #(
    .INIT(16'h0004)) 
    \gen_vc_logic[2].credits[4]_i_8 
       (.I0(\fifo_tail_reg[4]_1 ),
        .I1(p_2_in1_in),
        .I2(\fifo_tail_reg[4] ),
        .I3(\grant_reg[2]_0 ),
        .O(\gen_vc_logic[2].credits[4]_i_8_n_6 ));
  FDRE #(
    .INIT(1'b0)) 
    \grant_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(D[0]),
        .Q(p_2_in),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \grant_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(D[1]),
        .Q(p_1_in0_in),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \grant_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\grant_reg[2]_7 ),
        .Q(p_2_in1_in),
        .R(rst));
  LUT5 #(
    .INIT(32'h5575FFFF)) 
    i_ack_INST_0
       (.I0(i_ack_3),
        .I1(i_ack_0),
        .I2(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ),
        .I3(i_ack_INST_0_i_2_n_6),
        .I4(i_vc_0_sn_1),
        .O(i_ack));
  LUT5 #(
    .INIT(32'hFFFFF888)) 
    i_ack_INST_0_i_2
       (.I0(i_b[0]),
        .I1(i_vc[0]),
        .I2(i_b[1]),
        .I3(i_vc[1]),
        .I4(i_ack_INST_0_i_3_n_6),
        .O(i_ack_INST_0_i_2_n_6));
  LUT6 #(
    .INIT(64'hFFFFFF8FFFFFFFFF)) 
    i_ack_INST_0_i_3
       (.I0(i_vc[2]),
        .I1(i_b[2]),
        .I2(i_y[1]),
        .I3(i_y[0]),
        .I4(i_x[0]),
        .I5(i_x[1]),
        .O(i_ack_INST_0_i_3_n_6));
  LUT3 #(
    .INIT(8'hB8)) 
    \o_out_data[0]_INST_0_i_2 
       (.I0(\grant_reg[2]_1 ),
        .I1(\grant_reg[2]_0 ),
        .I2(\fifo_tail_reg[4] ),
        .O(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[0]_INST_0_i_3 
       (.I0(\rdata_e[2]_2 [0]),
        .I1(p_2_in1_in),
        .I2(\rdata_e[1]_1 [0]),
        .I3(p_1_in0_in),
        .I4(p_2_in),
        .I5(\rdata_e[0]_0 [0]),
        .O(\grant_reg[2]_6 ));
  LUT4 #(
    .INIT(16'h2F20)) 
    \o_out_x[0]_INST_0 
       (.I0(i_x[0]),
        .I1(i_ack_0),
        .I2(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ),
        .I3(\o_out_x[0]_INST_0_i_1_n_6 ),
        .O(\to_south_rx\.packet[routeinfo][addr] [0]));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_x[0]_INST_0_i_1 
       (.I0(\rdata_e[2]_2 [3]),
        .I1(p_2_in1_in),
        .I2(\rdata_e[1]_1 [3]),
        .I3(p_1_in0_in),
        .I4(p_2_in),
        .I5(\rdata_e[0]_0 [3]),
        .O(\o_out_x[0]_INST_0_i_1_n_6 ));
  LUT4 #(
    .INIT(16'hEFE0)) 
    \o_out_x[1]_INST_0 
       (.I0(i_x[1]),
        .I1(i_ack_0),
        .I2(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ),
        .I3(\o_out_x[1]_INST_0_i_1_n_6 ),
        .O(\to_south_rx\.packet[routeinfo][addr] [1]));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_x[1]_INST_0_i_1 
       (.I0(\rdata_e[2]_2 [4]),
        .I1(p_2_in1_in),
        .I2(\rdata_e[1]_1 [4]),
        .I3(p_1_in0_in),
        .I4(p_2_in),
        .I5(\rdata_e[0]_0 [4]),
        .O(\o_out_x[1]_INST_0_i_1_n_6 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_y[0]_INST_0_i_1 
       (.I0(\rdata_e[2]_2 [1]),
        .I1(p_2_in1_in),
        .I2(\rdata_e[1]_1 [1]),
        .I3(p_1_in0_in),
        .I4(p_2_in),
        .I5(\rdata_e[0]_0 [1]),
        .O(\grant_reg[2]_4 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_y[1]_INST_0_i_1 
       (.I0(\rdata_e[2]_2 [2]),
        .I1(p_2_in1_in),
        .I2(\rdata_e[1]_1 [2]),
        .I3(p_1_in0_in),
        .I4(\rdata_e[0]_0 [2]),
        .I5(p_2_in),
        .O(\grant_reg[2]_3 ));
  LUT6 #(
    .INIT(64'hFF04FF04FFFFFF04)) 
    o_v_INST_0
       (.I0(i_ack_INST_0_i_2_n_6),
        .I1(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ),
        .I2(i_ack_0),
        .I3(o_v_0),
        .I4(\grant_reg[2]_0 ),
        .I5(\grant_reg[2]_1 ),
        .O(o_v));
  LUT2 #(
    .INIT(4'h2)) 
    o_v_INST_0_i_2
       (.I0(\grant_reg[2]_3 ),
        .I1(\grant_reg[2]_4 ),
        .O(\grant_reg[2]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    o_v_INST_0_i_3
       (.I0(\grant_reg[2]_5 ),
        .I1(o_v_1),
        .I2(\grant_reg[0]_0 ),
        .I3(o_v_2),
        .I4(\grant_reg[1]_2 ),
        .I5(o_v_3),
        .O(\grant_reg[2]_1 ));
  LUT2 #(
    .INIT(4'h2)) 
    o_v_INST_0_i_5
       (.I0(p_2_in1_in),
        .I1(\fifo_tail_reg[4]_1 ),
        .O(\grant_reg[2]_5 ));
  LUT2 #(
    .INIT(4'h2)) 
    o_v_INST_0_i_6
       (.I0(p_2_in),
        .I1(o_empty),
        .O(\grant_reg[0]_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    o_v_INST_0_i_8
       (.I0(p_1_in0_in),
        .I1(\fifo_tail_reg[4]_0 ),
        .O(\grant_reg[1]_2 ));
  LUT4 #(
    .INIT(16'hAC00)) 
    \to_south_rx\.vc_target[0]_INST_0 
       (.I0(o_empty_reg),
        .I1(i_vc[0]),
        .I2(i_vc_0_sn_1),
        .I3(\to_south_rx\.vc_target_0_sn_1 ),
        .O(\to_south_rx\.vc_target [0]));
  LUT6 #(
    .INIT(64'h4040404040FF4040)) 
    \to_south_rx\.vc_target[0]_INST_0_i_1 
       (.I0(\to_south_rx\.vc_target[0]_0 ),
        .I1(Q),
        .I2(\to_south_rx\.vc_target[2]_INST_0_i_10_repN ),
        .I3(\to_south_rx\.vc_target[2]_INST_0_i_4_n_6 ),
        .I4(p_2_in),
        .I5(o_empty),
        .O(o_empty_reg));
  LUT4 #(
    .INIT(16'hAC00)) 
    \to_south_rx\.vc_target[1]_INST_0 
       (.I0(\grant_reg[1]_0 ),
        .I1(i_vc[1]),
        .I2(i_vc_0_sn_1),
        .I3(\to_south_rx\.vc_target_1_sn_1 ),
        .O(\to_south_rx\.vc_target [1]));
  LUT6 #(
    .INIT(64'h040404FF04040404)) 
    \to_south_rx\.vc_target[1]_INST_0_i_1 
       (.I0(\to_south_rx\.vc_target[2]_INST_0_i_4_n_6 ),
        .I1(p_1_in0_in),
        .I2(\fifo_tail_reg[4]_0 ),
        .I3(\to_south_rx\.vc_target[1]_0 ),
        .I4(i_ack_2),
        .I5(\to_south_rx\.vc_target[2]_INST_0_i_10_repN ),
        .O(\grant_reg[1]_0 ));
  LUT4 #(
    .INIT(16'hAC00)) 
    \to_south_rx\.vc_target[2]_INST_0 
       (.I0(\grant_reg[2]_2 ),
        .I1(i_vc[2]),
        .I2(i_vc_0_sn_1),
        .I3(\to_south_rx\.vc_target_2_sn_1 ),
        .O(\to_south_rx\.vc_target [2]));
  LUT6 #(
    .INIT(64'h04FF040404040404)) 
    \to_south_rx\.vc_target[2]_INST_0_i_1 
       (.I0(\to_south_rx\.vc_target[2]_INST_0_i_4_n_6 ),
        .I1(p_2_in1_in),
        .I2(\fifo_tail_reg[4]_1 ),
        .I3(i_ack_2),
        .I4(\fifo_tail_reg[4]_2 ),
        .I5(\to_south_rx\.vc_target[2]_INST_0_i_10_repN ),
        .O(\grant_reg[2]_2 ));
  (* PHYS_OPT_MODIFIED = "REWIRE CRITICAL_CELL_OPT RESTRUCT_OPT" *) 
  (* PHYS_OPT_SKIPPED = "CRITICAL_CELL_OPT" *) 
  LUT5 #(
    .INIT(32'hEEFFFEFF)) 
    \to_south_rx\.vc_target[2]_INST_0_i_2 
       (.I0(i_ack_1),
        .I1(\to_south_rx\.vc_target[2]_INST_0_i_10 ),
        .I2(i_ack_2),
        .I3(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ),
        .I4(i_ack_4),
        .O(i_vc_0_sn_1));
  (* PHYS_OPT_MODIFIED = "RESTRUCT_OPT PLACEMENT_OPT" *) 
  LUT4 #(
    .INIT(16'hBFAF)) 
    \to_south_rx\.vc_target[2]_INST_0_i_2_comp 
       (.I0(i_ack_1),
        .I1(i_ack_4),
        .I2(\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 ),
        .I3(i_ack_2),
        .O(i_vc_0_sn_1_repN));
  LUT2 #(
    .INIT(4'hE)) 
    \to_south_rx\.vc_target[2]_INST_0_i_4 
       (.I0(\grant_reg[2]_0 ),
        .I1(\fifo_tail_reg[4] ),
        .O(\to_south_rx\.vc_target[2]_INST_0_i_4_n_6 ));
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT REWIRE PIN_SWAP" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT" *) 
  LUT5 #(
    .INIT(32'h00008A80)) 
    \to_south_rx\.vc_target[2]_INST_0_i_6 
       (.I0(\gen_vc_logic[2].credits[3]_i_2 ),
        .I1(\grant_reg[2]_1 ),
        .I2(\grant_reg[2]_0 ),
        .I3(\fifo_tail_reg[4] ),
        .I4(\gen_vc_logic[2].credits[3]_i_2_0 ),
        .O(\to_south_rx\.vc_target[2]_INST_0_i_10 ));
  (* ORIG_CELL_NAME = "to_south_rx\\.vc_target[2]_INST_0_i_6" *) 
  (* PHYS_OPT_MODIFIED = "FANOUT_OPT PLACEMENT_OPT CRITICAL_CELL_OPT PIN_SWAP" *) 
  (* PHYS_OPT_SKIPPED = "FANOUT_OPT CRITICAL_CELL_OPT" *) 
  LUT5 #(
    .INIT(32'h00008A80)) 
    \to_south_rx\.vc_target[2]_INST_0_i_6_replica 
       (.I0(\gen_vc_logic[2].credits[3]_i_2 ),
        .I1(\grant_reg[2]_1 ),
        .I2(\grant_reg[2]_0 ),
        .I3(\fifo_tail_reg[4] ),
        .I4(\gen_vc_logic[2].credits[3]_i_2_0 ),
        .O(\to_south_rx\.vc_target[2]_INST_0_i_10_repN ));
endmodule

(* DEPTH = "32" *) (* D_W = "1" *) (* ECO_CHECKSUM = "70455e39" *) 
(* VC_W = "3" *) (* X = "2" *) (* X_MAX = "4" *) 
(* X_W = "2" *) (* Y = "2" *) (* Y_MAX = "4" *) 
(* Y_W = "2" *) 
(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module torus_switch_credit
   (\to_east_rx\.vc_target ,
    \to_east_rx\.packet[payload][data] ,
    \to_east_rx\.packet[routeinfo][addr] ,
    \to_east_rx\.vc_credit_gnt ,
    \from_west_tx\.vc_target ,
    \from_west_tx\.packet[payload][data] ,
    \from_west_tx\.packet[routeinfo][addr] ,
    \from_west_tx\.vc_credit_gnt ,
    \to_south_rx\.vc_target ,
    \to_south_rx\.packet[payload][data] ,
    \to_south_rx\.packet[routeinfo][addr] ,
    \to_south_rx\.vc_credit_gnt ,
    \from_north_tx\.vc_target ,
    \from_north_tx\.packet[payload][data] ,
    \from_north_tx\.packet[routeinfo][addr] ,
    \from_north_tx\.vc_credit_gnt ,
    clk,
    rst,
    i_v,
    i_x,
    i_y,
    i_data,
    i_vc,
    i_b,
    i_ack,
    o_v,
    o_out_x,
    o_out_y,
    o_out_data);
  output [2:0]\to_east_rx\.vc_target ;
  output [31:0]\to_east_rx\.packet[payload][data] ;
  output [3:0]\to_east_rx\.packet[routeinfo][addr] ;
  input [2:0]\to_east_rx\.vc_credit_gnt ;
  input [2:0]\from_west_tx\.vc_target ;
  input [31:0]\from_west_tx\.packet[payload][data] ;
  input [3:0]\from_west_tx\.packet[routeinfo][addr] ;
  output [2:0]\from_west_tx\.vc_credit_gnt ;
  output [2:0]\to_south_rx\.vc_target ;
  output [31:0]\to_south_rx\.packet[payload][data] ;
  output [3:0]\to_south_rx\.packet[routeinfo][addr] ;
  input [2:0]\to_south_rx\.vc_credit_gnt ;
  input [2:0]\from_north_tx\.vc_target ;
  input [31:0]\from_north_tx\.packet[payload][data] ;
  input [3:0]\from_north_tx\.packet[routeinfo][addr] ;
  output [2:0]\from_north_tx\.vc_credit_gnt ;
  input clk;
  input rst;
  input i_v;
  input [1:0]i_x;
  input [1:0]i_y;
  input [0:0]i_data;
  input [2:0]i_vc;
  input [2:0]i_b;
  output i_ack;
  output o_v;
  output [1:0]o_out_x;
  output [1:0]o_out_y;
  output [0:0]o_out_data;

  wire \<const0> ;
  wire clk;
  wire east_conn_tx_n_15;
  wire east_conn_tx_n_9;
  wire [31:0]\from_north_tx\.packet[payload][data] ;
  wire [2:0]\from_north_tx\.vc_credit_gnt ;
  wire [2:0]\from_north_tx\.vc_target ;
  wire [31:0]\from_west_tx\.packet[payload][data] ;
  wire [2:0]\from_west_tx\.vc_credit_gnt ;
  wire [2:0]\from_west_tx\.vc_target ;
  wire \gen_vc_logic[0].credits ;
  wire \gen_vc_logic[1].credits ;
  wire \gen_vc_logic[2].credits ;
  wire i_ack;
  wire [2:0]i_b;
  wire [0:0]i_data;
  wire [2:0]i_vc;
  wire [1:0]i_x;
  wire [1:0]i_y;
  wire north_conn_rx_n_10;
  wire north_conn_rx_n_11;
  wire north_conn_rx_n_12;
  wire north_conn_rx_n_14;
  wire north_conn_rx_n_15;
  wire north_conn_rx_n_19;
  wire north_conn_rx_n_20;
  wire north_conn_rx_n_22;
  wire north_conn_rx_n_23;
  wire north_conn_rx_n_25;
  wire north_conn_rx_n_26;
  wire north_conn_rx_n_30;
  wire north_conn_rx_n_31;
  wire north_conn_rx_n_32;
  wire north_conn_rx_n_33;
  wire north_conn_rx_n_34;
  wire north_conn_rx_n_35;
  wire north_conn_rx_n_36;
  wire o_v;
  wire p_2_in;
  wire rst;
  wire south_conn_tx_n_10;
  wire south_conn_tx_n_11;
  wire south_conn_tx_n_12;
  wire south_conn_tx_n_13;
  wire south_conn_tx_n_14;
  wire south_conn_tx_n_6;
  wire south_conn_tx_n_7;
  wire south_conn_tx_n_8;
  wire south_conn_tx_n_9;
  wire [0:0]\^to_east_rx\.packet[payload][data] ;
  wire [3:0]\to_east_rx\.packet[routeinfo][addr] ;
  wire [2:0]\to_east_rx\.vc_credit_gnt ;
  wire [2:0]\to_east_rx\.vc_target ;
  wire [0:0]\^to_south_rx\.packet[payload][data] ;
  wire [3:0]\to_south_rx\.packet[routeinfo][addr] ;
  wire [2:0]\to_south_rx\.vc_credit_gnt ;
  wire [2:0]\to_south_rx\.vc_target ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ;
  wire west_conn_rx_n_12;
  wire west_conn_rx_n_13;
  wire west_conn_rx_n_15;
  wire west_conn_rx_n_16;
  wire west_conn_rx_n_17;
  wire west_conn_rx_n_18;
  wire west_conn_rx_n_19;
  wire west_conn_rx_n_20;
  wire west_conn_rx_n_21;
  wire west_conn_rx_n_22;
  wire west_conn_rx_n_23;
  wire west_conn_rx_n_24;
  wire west_conn_rx_n_25;
  wire west_conn_rx_n_26;
  wire west_conn_rx_n_28;
  wire west_conn_rx_n_29;
  wire west_conn_rx_n_30;
  wire west_conn_rx_n_31;
  wire west_conn_rx_n_32;
  wire west_conn_rx_n_33;
  wire west_conn_rx_n_9;

initial begin
 $sdf_annotate("fpga-post-par.sdf",,,,"tool_control");
end
  assign o_out_data[0] = \^to_south_rx\.packet[payload][data] [0];
  assign o_out_x[1:0] = \to_south_rx\.packet[routeinfo][addr] [3:2];
  assign o_out_y[1:0] = \to_south_rx\.packet[routeinfo][addr] [1:0];
  assign \to_east_rx\.packet[payload][data] [31] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [30] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [29] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [28] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [27] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [26] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [25] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [24] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [23] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [22] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [21] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [20] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [19] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [18] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [17] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [16] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [15] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [14] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [13] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [12] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [11] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [10] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [9] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [8] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [7] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [6] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [5] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [4] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [3] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [2] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [1] = \<const0> ;
  assign \to_east_rx\.packet[payload][data] [0] = \^to_east_rx\.packet[payload][data] [0];
  assign \to_south_rx\.packet[payload][data] [31] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [30] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [29] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [28] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [27] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [26] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [25] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [24] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [23] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [22] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [21] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [20] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [19] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [18] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [17] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [16] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [15] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [14] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [13] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [12] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [11] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [10] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [9] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [8] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [7] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [6] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [5] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [4] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [3] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [2] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [1] = \<const0> ;
  assign \to_south_rx\.packet[payload][data] [0] = \^to_south_rx\.packet[payload][data] [0];
  GND GND
       (.G(\<const0> ));
  credit_bp_tx east_conn_tx
       (.clk(clk),
        .\gen_vc_logic[0].credits_reg[2]_0 (east_conn_tx_n_15),
        .i_data(i_data),
        .i_vc(i_vc),
        .\i_vc[0]_0 (east_conn_tx_n_9),
        .i_vc_0_sp_1(\to_east_rx\.vc_target [0]),
        .i_vc_1_sp_1(\to_east_rx\.vc_target [1]),
        .i_vc_2_sp_1(\to_east_rx\.vc_target [2]),
        .i_x(i_x),
        .i_y(i_y),
        .rst(rst),
        .\to_east_rx\.packet[payload][data] (\^to_east_rx\.packet[payload][data] ),
        .\to_east_rx\.packet[payload][data]_0_sp_1 (west_conn_rx_n_15),
        .\to_east_rx\.packet[routeinfo][addr] (\to_east_rx\.packet[routeinfo][addr] ),
        .\to_east_rx\.packet[routeinfo][addr][0]_0 (west_conn_rx_n_26),
        .\to_east_rx\.packet[routeinfo][addr]_0_sp_1 (west_conn_rx_n_12),
        .\to_east_rx\.packet[routeinfo][addr]_1_sp_1 (west_conn_rx_n_16),
        .\to_east_rx\.packet[routeinfo][addr]_2_sp_1 (west_conn_rx_n_30),
        .\to_east_rx\.packet[routeinfo][addr]_3_sp_1 (west_conn_rx_n_31),
        .\to_east_rx\.vc_credit_gnt (\to_east_rx\.vc_credit_gnt ),
        .\to_east_rx\.vc_target[0] (west_conn_rx_n_28),
        .\to_east_rx\.vc_target[1] (west_conn_rx_n_25),
        .\to_east_rx\.vc_target[2] (west_conn_rx_n_23));
  credit_bp_rx north_conn_rx
       (.E(\gen_vc_logic[0].credits ),
        .Q(p_2_in),
        .clk(clk),
        .\fifo_tail_reg[4] (south_conn_tx_n_11),
        .\fifo_tail_reg[4]_0 (west_conn_rx_n_23),
        .\fifo_tail_reg[4]_1 (west_conn_rx_n_22),
        .\from_north_tx\.packet[payload][data] (\from_north_tx\.packet[payload][data] [4:0]),
        .\from_north_tx\.vc_credit_gnt (\from_north_tx\.vc_credit_gnt ),
        .\from_north_tx\.vc_target (\from_north_tx\.vc_target ),
        .\from_west_tx\.vc_credit_gnt[2]_INST_0_i_6 (north_conn_rx_n_10),
        .\gen_vc_logic[0].credits_reg[4] (west_conn_rx_n_28),
        .\gen_vc_logic[1].credits_reg[4] (west_conn_rx_n_29),
        .\gen_vc_logic[2].credits[3]_i_2 (west_conn_rx_n_33),
        .\gen_vc_logic[2].credits[3]_i_2_0 (south_conn_tx_n_10),
        .\gen_vc_logic[2].credits_reg[4] (west_conn_rx_n_32),
        .\grant_reg[0] (north_conn_rx_n_34),
        .\grant_reg[1] (north_conn_rx_n_22),
        .\grant_reg[1]_0 (north_conn_rx_n_23),
        .\grant_reg[1]_1 (north_conn_rx_n_35),
        .\grant_reg[2] (north_conn_rx_n_11),
        .\grant_reg[2]_0 (north_conn_rx_n_12),
        .\grant_reg[2]_1 (north_conn_rx_n_25),
        .\grant_reg[2]_2 (north_conn_rx_n_31),
        .\grant_reg[2]_3 (north_conn_rx_n_32),
        .\grant_reg[2]_4 (north_conn_rx_n_33),
        .\grant_reg[2]_5 (north_conn_rx_n_36),
        .i_ack(i_ack),
        .i_ack_0(west_conn_rx_n_13),
        .i_ack_1(south_conn_tx_n_9),
        .i_ack_2(west_conn_rx_n_19),
        .i_ack_3(east_conn_tx_n_9),
        .i_ack_4(west_conn_rx_n_18),
        .i_b(i_b),
        .i_b_1_sp_1(north_conn_rx_n_30),
        .i_vc(i_vc),
        .i_vc_0_sp_1(north_conn_rx_n_14),
        .i_x(i_x),
        .i_y(i_y),
        .o_empty_reg(north_conn_rx_n_15),
        .o_empty_reg_0(north_conn_rx_n_19),
        .o_empty_reg_1(north_conn_rx_n_26),
        .o_v(o_v),
        .o_v_0(west_conn_rx_n_24),
        .o_v_1(south_conn_tx_n_14),
        .o_v_2(south_conn_tx_n_12),
        .o_v_3(south_conn_tx_n_13),
        .rst(rst),
        .\to_south_rx\.packet[routeinfo][addr] (\to_south_rx\.packet[routeinfo][addr] [3:2]),
        .\to_south_rx\.vc_credit_gnt (\to_south_rx\.vc_credit_gnt ),
        .\to_south_rx\.vc_credit_gnt[1] (\gen_vc_logic[1].credits ),
        .\to_south_rx\.vc_credit_gnt[2] (\gen_vc_logic[2].credits ),
        .\to_south_rx\.vc_target (\to_south_rx\.vc_target ),
        .\to_south_rx\.vc_target[0]_0 (west_conn_rx_n_9),
        .\to_south_rx\.vc_target[1]_0 (west_conn_rx_n_25),
        .\to_south_rx\.vc_target[2]_INST_0_i_10 (north_conn_rx_n_20),
        .\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias (\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ),
        .\to_south_rx\.vc_target_0_sp_1 (south_conn_tx_n_6),
        .\to_south_rx\.vc_target_1_sp_1 (south_conn_tx_n_7),
        .\to_south_rx\.vc_target_2_sp_1 (south_conn_tx_n_8));
  credit_bp_tx_0 south_conn_tx
       (.E(\gen_vc_logic[0].credits ),
        .clk(clk),
        .\gen_vc_logic[0].credits[4]_i_7 (north_conn_rx_n_34),
        .\gen_vc_logic[0].credits[4]_i_7_0 (north_conn_rx_n_35),
        .\gen_vc_logic[0].credits[4]_i_7_1 (north_conn_rx_n_33),
        .\gen_vc_logic[0].credits_reg[1]_0 (south_conn_tx_n_6),
        .\gen_vc_logic[0].credits_reg[1]_1 (south_conn_tx_n_11),
        .\gen_vc_logic[0].credits_reg[2]_0 (north_conn_rx_n_20),
        .\gen_vc_logic[0].credits_reg[2]_1 (west_conn_rx_n_24),
        .\gen_vc_logic[0].credits_reg[2]_2 (north_conn_rx_n_10),
        .\gen_vc_logic[0].credits_reg[3]_0 (north_conn_rx_n_14),
        .\gen_vc_logic[0].credits_reg[3]_1 (north_conn_rx_n_15),
        .\gen_vc_logic[0].credits_reg[4]_0 (north_conn_rx_n_19),
        .\gen_vc_logic[0].credits_reg[4]_1 (west_conn_rx_n_17),
        .\gen_vc_logic[1].credits_reg[1]_0 (south_conn_tx_n_7),
        .\gen_vc_logic[1].credits_reg[3]_0 (north_conn_rx_n_22),
        .\gen_vc_logic[1].credits_reg[4]_0 (north_conn_rx_n_23),
        .\gen_vc_logic[1].credits_reg[4]_1 (west_conn_rx_n_20),
        .\gen_vc_logic[1].credits_reg[4]_2 (\gen_vc_logic[1].credits ),
        .\gen_vc_logic[2].credits_reg[3]_0 (south_conn_tx_n_8),
        .\gen_vc_logic[2].credits_reg[3]_1 (south_conn_tx_n_10),
        .\gen_vc_logic[2].credits_reg[3]_2 (north_conn_rx_n_25),
        .\gen_vc_logic[2].credits_reg[4]_0 (north_conn_rx_n_26),
        .\gen_vc_logic[2].credits_reg[4]_1 (west_conn_rx_n_21),
        .\gen_vc_logic[2].credits_reg[4]_2 (\gen_vc_logic[2].credits ),
        .i_b(i_b),
        .i_b_0_sp_1(south_conn_tx_n_12),
        .i_b_1_sp_1(south_conn_tx_n_13),
        .i_b_2_sp_1(south_conn_tx_n_14),
        .i_vc(i_vc),
        .i_vc_0_sp_1(south_conn_tx_n_9),
        .i_x(i_x),
        .i_y(i_y),
        .rst(rst),
        .\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias (\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ),
        .\to_south_rx\.vc_target[2]_INST_0_i_6 (west_conn_rx_n_23),
        .\to_south_rx\.vc_target[2]_INST_0_i_6_0 (west_conn_rx_n_25),
        .\to_south_rx\.vc_target[2]_INST_0_i_6_1 (west_conn_rx_n_28));
  credit_bp_rx_1 west_conn_rx
       (.Q(p_2_in),
        .clk(clk),
        .\fifo_tail_reg[4] (north_conn_rx_n_12),
        .\fifo_tail_reg[4]_0 (north_conn_rx_n_11),
        .\fifo_tail_reg[4]_1 (south_conn_tx_n_11),
        .\fifo_tail_reg[4]_2 (east_conn_tx_n_15),
        .\fifo_tail_reg[4]_3 (north_conn_rx_n_30),
        .\fifo_tail_reg[4]_4 (south_conn_tx_n_8),
        .\from_west_tx\.packet[payload][data] (\from_west_tx\.packet[payload][data] [4:0]),
        .\from_west_tx\.vc_credit_gnt (\from_west_tx\.vc_credit_gnt [2:1]),
        .\from_west_tx\.vc_credit_gnt[2]_INST_0_i_1 (south_conn_tx_n_6),
        .\from_west_tx\.vc_credit_gnt[2]_INST_0_i_1_0 (south_conn_tx_n_7),
        .\from_west_tx\.vc_target (\from_west_tx\.vc_target ),
        .\gen_vc_logic[2].credits_reg[4] (south_conn_tx_n_9),
        .\grant_reg[1] (west_conn_rx_n_16),
        .\grant_reg[1]_0 (west_conn_rx_n_29),
        .\grant_reg[1]_1 (west_conn_rx_n_33),
        .\grant_reg[2] (west_conn_rx_n_12),
        .\grant_reg[2]_0 (west_conn_rx_n_15),
        .\grant_reg[2]_1 (west_conn_rx_n_18),
        .\grant_reg[2]_2 (west_conn_rx_n_19),
        .\grant_reg[2]_3 (west_conn_rx_n_23),
        .\grant_reg[2]_4 (west_conn_rx_n_26),
        .\grant_reg[2]_5 (west_conn_rx_n_30),
        .\grant_reg[2]_6 (west_conn_rx_n_31),
        .i_b(i_b),
        .\i_b[1]_0 (west_conn_rx_n_22),
        .i_b_1_sp_1(west_conn_rx_n_13),
        .i_data(i_data),
        .i_vc(i_vc),
        .\i_vc[2]_0 (west_conn_rx_n_24),
        .i_vc_0_sp_1(west_conn_rx_n_17),
        .i_vc_1_sp_1(west_conn_rx_n_20),
        .i_vc_2_sp_1(west_conn_rx_n_21),
        .i_y(i_y),
        .o_empty_reg(\from_west_tx\.vc_credit_gnt [0]),
        .o_empty_reg_0(west_conn_rx_n_9),
        .o_empty_reg_1(west_conn_rx_n_25),
        .o_empty_reg_2(west_conn_rx_n_28),
        .o_empty_reg_3(west_conn_rx_n_32),
        .rst(rst),
        .\to_south_rx\.packet[payload][data] (\^to_south_rx\.packet[payload][data] ),
        .\to_south_rx\.packet[payload][data]_0_sp_1 (north_conn_rx_n_36),
        .\to_south_rx\.packet[routeinfo][addr] (\to_south_rx\.packet[routeinfo][addr] [1:0]),
        .\to_south_rx\.packet[routeinfo][addr][1]_0 (north_conn_rx_n_31),
        .\to_south_rx\.packet[routeinfo][addr][1]_1 (north_conn_rx_n_20),
        .\to_south_rx\.packet[routeinfo][addr][1]_2 (south_conn_tx_n_14),
        .\to_south_rx\.packet[routeinfo][addr]_0_sp_1 (north_conn_rx_n_32),
        .\to_south_rx\.packet[routeinfo][addr]_1_sp_1 (north_conn_rx_n_10),
        .\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias (\to_south_rx\.vc_target[2]_INST_0_i_10_repN_alias ));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif

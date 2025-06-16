`timescale 1ns/1ps

module torus_switch #(
    parameter X_W	= 2,	// X address width
    parameter Y_W	= 2,	// Y address width
    parameter D_W	= 32,	// data width
    parameter X = 2,
    parameter Y = 2
) (
	input  wire clk,		// clock
	input  wire rst,		// reset

	input  wire n_in_v,	        // north in valid
	input  wire [X_W-1:0] n_in_x,	// north in x
	input  wire [Y_W-1:0] n_in_y,	// north in y
	input  wire [D_W-1:0] n_in_data,	// north in data

	input  wire w_in_v,	        // west in valid
	input  wire [X_W-1:0] w_in_x,	// west in x
	input  wire [Y_W-1:0] w_in_y,	// west in y
	input  wire [D_W-1:0] w_in_data,	// west in data

	input  wire i_v,	        // in valid
	input  wire [X_W-1:0] i_x,	    // in x
	input  wire [Y_W-1:0] i_y,	    // in y
	input  wire [D_W-1:0] i_data,	// in data

	output wire i_ack,		// input accepted this cycle
	output wire o_v,		// s_out is valid output message for this node

  output wire s_out_v,
  output wire [X_W-1:0] s_out_x,	// north in x
	output wire [Y_W-1:0] s_out_y,	// north in y
	output wire [D_W-1:0] s_out_data,	// north in data

	output  wire      e_out_v,
	output  [X_W-1:0] e_out_x,
	output  [Y_W-1:0] e_out_y,
	output  [D_W-1:0] e_out_data
);

`define v		[X_W+Y_W+D_W]
`define xv	[X_W+Y_W+D_W-1 : 0]
`define x		[X_W+Y_W+D_W-1 : Y_W+D_W]
`define y		[    Y_W+D_W-1 :     D_W]
`define d		[        D_W-1 :       0]
`define msg_w   (X_W+Y_W+D_W+1)

// pipeline inputs (except PE)

// instantiate DOR

// Replaced lab1 multiplexer msg_w number of times. control signals come from
// DOR.
	
// pipeline outputs

endmodule

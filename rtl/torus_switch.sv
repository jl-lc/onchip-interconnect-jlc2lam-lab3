`timescale 1ns/1ps

module torus_switch #(
    parameter X_W	= 2,	// X address width
    parameter Y_W	= 2,	// Y address width
    parameter D_W	= 32,	// data width
    parameter X = 2,
    parameter Y = 2
) (
	input  logic clk,		// clock
	input  logic rst,		// reset

	input  logic n_in_v,	        // north in valid
	input  logic [X_W-1:0] n_in_x,	// north in x
	input  logic [Y_W-1:0] n_in_y,	// north in y
	input  logic [D_W-1:0] n_in_data,	// north in data

	input  logic w_in_v,	        // west in valid
	input  logic [X_W-1:0] w_in_x,	// west in x
	input  logic [Y_W-1:0] w_in_y,	// west in y
	input  logic [D_W-1:0] w_in_data,	// west in data

	input  logic i_v,	        // in valid
	input  logic [X_W-1:0] i_x,	    // in x
	input  logic [Y_W-1:0] i_y,	    // in y
	input  logic [D_W-1:0] i_data,	// in data

	output logic i_ack,		// input accepted this cycle
	output logic o_v,		// s_out is valid output message for this node

  output logic s_out_v,
  output logic [X_W-1:0] s_out_x,	// north in x
	output logic [Y_W-1:0] s_out_y,	// north in y
	output logic [D_W-1:0] s_out_data,	// north in data

	output  logic      e_out_v,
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

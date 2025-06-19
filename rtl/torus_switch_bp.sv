`timescale 1ns/1ps

module torus_switch_bp #(
	parameter X_W	= 2,	            // X address width
	parameter Y_W	= 2,	            // Y address width
	parameter D_W	= 32,	    // data width parameter X_MAX	= 1<<X_W,
	parameter X	= 2,	                // X address of this node
	parameter Y	= 2		                // Y address of this node
) (
	input  logic clk,		            // clock
	input  logic rst,		            // reset

	input  logic n_in_v,	                // north in valid
	input  logic [X_W-1:0] n_in_x,	    // north in x
	input  logic [Y_W-1:0] n_in_y,	    // north in y
	input  logic [D_W-1:0] n_in_data,	// north in data

	input  logic w_in_v,	                // west in valid
	input  logic [X_W-1:0] w_in_x,	    // west in x
	input  logic [Y_W-1:0] w_in_y,	    // west in y
	input  logic [D_W-1:0] w_in_data,	// west in data

	input  logic i_v,	                // in valid
	input  logic [X_W-1:0] i_x,	        // in x
	input  logic [Y_W-1:0] i_y,	        // in y
	input  logic [D_W-1:0] i_data,	    // in data

  input  logic e_b,                    // east backpressure in
  output logic w_b,                    // generated west backpressure

	output logic i_ack,		            // input accepted this cycle
	output logic o_v,		            // s_out is valid output message for this node

  output logic s_out_v,
  output logic [X_W-1:0] s_out_x,	    // north in x
	output logic [Y_W-1:0] s_out_y,	    // north in y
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
`define Msg_W   (X_W+Y_W+D_W+1)

  // instantiate shadow registers for W input only
	shadow_reg_combi #(.D_W(`Msg_W-1)) s0 (.clk(clk), .rst(rst),
		.i_v(w_in_v), .i_d({w_in_x, w_in_y, w_in_data}), .i_b(w_b),
		.o_v(w_v_c), .o_d(w_d_c), .o_b(w_b_c));

  // instantiate dor_bp


  // Replace lab1 multiplexer msg_w number of times. control signals come from
  // DOR.

  // pipeline outputs

endmodule

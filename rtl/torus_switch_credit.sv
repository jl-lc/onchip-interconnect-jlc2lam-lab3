`timescale 1ns/1ps

//pure hoplite_bp with no fifo from W->S

module torus_switch_credit #(
    parameter VC_W  = 3,                // Virtual Channel Width
    parameter X_W	= 2,	            // X address width
    parameter Y_W	= 2,	            // Y address width
    parameter D_W	= 32,	    // data width
    parameter X_MAX	= 1<<X_W,
    parameter Y_MAX	= 1<<Y_W,
    parameter X	= 2,	                // X address of this node
    parameter Y	= 2,		                // Y address of this node
    parameter DEPTH = 32
) (
	input  logic clk,		            // clock
	input  logic rst,		            // reset

	input  logic i_v,	                // in valid
	input  logic [X_W-1:0] i_x,	        // in x
	input  logic [Y_W-1:0] i_y,	        // in y
	input  logic [D_W-1:0] i_data,	    // in data
	input  logic [VC_W-1:0] i_vc,        // one hot vc encoding
    	input  logic [VC_W-1:0] i_b,         // client backpressure

	output logic i_ack,		            // input accepted this cycle
	output logic o_v,		            // o_v is valid output message for this node
    	output logic [X_W-1:0] o_out_x,
    	output logic [Y_W-1:0] o_out_y,
    	output logic [D_W-1:0] o_out_data,

  	// SystemVerilog interface for credits.
  	noc_if.transmitter to_east_rx,
  	noc_if.receiver from_west_tx,
	noc_if.transmitter to_south_rx,
    	noc_if.receiver from_north_tx

);

`define last    [X_W+Y_W+D_W]
`define x		[X_W+Y_W+D_W-1 : Y_W+D_W]
`define y		[    Y_W+D_W-1 :     D_W]
`define d		[        D_W-1 :       0]
`define addr    [X_W+Y_W+D_W-1 :     D_W]
`define Msg_W   (X_W+Y_W+D_W+1)

// wiring up credit interfaces
credit_bp_tx #(.VC_W(VC_W), .D_W(D_W), .X_W(X_W), .Y_W(Y_W), .A_W(X_W+Y_W), .DEPTH(DEPTH))
    east_conn_tx(.clk(clk), .rst(rst), .to_rx(to_east_rx), .i_v(e_v), .i_x(e_out_c`x), .i_y(e_out_c`y), .i_d(e_out_c`d), .o_b(e_b));
credit_bp_rx #(.VC_W(VC_W), .D_W(D_W), .X_W(X_W), .Y_W(Y_W), .A_W(X_W+Y_W), .DEPTH(DEPTH))
    west_conn_rx(.clk(clk), .rst(rst), .from_tx(from_west_tx), .o_v(w_in_v), .o_x(w_in_x), .o_y(w_in_y), .o_d(w_in_data), .i_b(w_b));
credit_bp_tx #(.VC_W(VC_W), .D_W(D_W), .X_W(X_W), .Y_W(Y_W), .A_W(X_W+Y_W), .DEPTH(DEPTH))
    south_conn_tx(.clk(clk), .rst(rst), .to_rx(to_south_rx), .i_v(s_v), .i_x(s_out_c`x), .i_y(s_out_c`y), .i_d(s_out_c`d), .o_b(s_b));
credit_bp_rx #(.VC_W(VC_W), .D_W(D_W), .X_W(X_W), .Y_W(Y_W), .A_W(X_W+Y_W), .DEPTH(DEPTH))
    north_conn_rx(.clk(clk), .rst(rst), .from_tx(from_north_tx), .o_v(n_in_v), .o_x(n_in_x), .o_y(n_in_y), .o_d(n_in_data), .i_b(n_b));



    // instantiate dor_credit logic

    // pipeline outputs (only really N->S)

endmodule

`timescale 1ns/1ps

module dor #(
    parameter X_W	= 2,	// X address width
    parameter Y_W	= 2,	// Y address width
    parameter X = 0,
    parameter Y = 0
) (
    input  wire [X_W-1:0] n_x,
    input  wire [Y_W-1:0] n_y,
    input  wire n_v,

    input  wire [X_W-1:0] w_x,
    input  wire [Y_W-1:0] w_y,
    input  wire w_v,

    input  wire [X_W-1:0] i_x,
    input  wire [Y_W-1:0] i_y,
    input  wire i_v,

    output reg e_v,
    output reg s_v,
    output reg o_v,
    output reg n2s,
    output reg w2s,
    output reg w2e,
    output reg i_ack
);


// your code here

endmodule

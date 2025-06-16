`timescale 1ns/1ps

// simple exact same thing as dor_bp but with 
// multiple virtual channels, w_b acts as ack
// i_vc and w_vc are source vc for i input and w input respectively

module DOR_CREDIT #(
    parameter VC_W  = 3,
    parameter X_W	= 2,	// X address width
    parameter Y_W	= 2,	// Y address width
    parameter D_W	= 32,
    parameter X = 0,
    parameter Y = 0
) (
    input  wire [X_W-1:0] n_x,
    input  wire [Y_W-1:0] n_y,
    input  wire n_v,

    input  wire [X_W-1:0] w_x,
    input  wire [Y_W-1:0] w_y,
    input  wire [VC_W-1:0]  w_v,

    input  wire [X_W-1:0] i_x,
    input  wire [Y_W-1:0] i_y,
    input  wire i_v,
    input  wire [VC_W-1:0] i_vc,

    input  wire [VC_W-1:0] e_b,        // backpressure is essential credit>0
    output reg [VC_W-1:0] e_v,
    output reg w_b,

    output reg s_v,
    output reg o_v,

    output reg n2s,
    output reg w2s,
    output reg w2e,
    output reg i_ack
);

endmodule

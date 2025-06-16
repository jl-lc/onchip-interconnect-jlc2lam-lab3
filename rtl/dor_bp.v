`timescale 1ns/1ps

// DOR routing but for BP
// Routing decision and backpressure based off the following rules:
// No backpressure signal along North to South -> NS priority
//      if there is a north input that wants to go south, it goes south 
// If west wants to turn south, but north to south is used, then bp on west
// If PE wants to go south but N->S or W->S used, no ack
// If PE wants to go east but BP, no ack
// If West wants to go East but BP, propagate BP

module DOR_BP #(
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

    input  wire e_b,        // backpressure signals
    output reg w_b,         // backpressure signals

    output reg e_v,
    output reg s_v,
    output reg o_v,

    output reg n2s,
    output reg w2s,
    output reg w2e,
    output reg i_ack
);

endmodule


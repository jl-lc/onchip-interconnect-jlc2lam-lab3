`timescale 1ns/1ps

module bp_client #(
    parameter X_W = 2,
    parameter Y_W = 2,
    parameter D_W = 32,
    parameter X = 2,
    parameter Y = 2,
    parameter FIFO_SIZE = 128
)
(
    input wire clk,
    input wire rst,

    input wire bp_outof_switch,
    input wire bp_outof_switch_n,
    input wire i_ack,
    input wire o_v,
    input wire s_v,
    input wire [X_W-1:0] s_x,
    input wire [Y_W-1:0] s_y,
    input wire [D_W-1:0] s_data,

    input wire e_out_v,
    input wire [D_W-1:0] e_out_data,
    input wire [X_W-1:0] e_out_x,
    input wire [Y_W-1:0] e_out_y,

    output reg i_v,
    output reg [X_W-1:0] i_x,
    output reg [Y_W-1:0] i_y,
    output reg [D_W-1:0] i_data,

    output reg w_in_v,
    output reg [X_W-1:0] w_in_x,
    output reg [Y_W-1:0] w_in_y,
    output reg [D_W-1:0] w_in_data,

    output reg           n_in_v,
    output reg [X_W-1:0] n_in_x,
    output reg [Y_W-1:0] n_in_y,
    output reg [D_W-1:0] n_in_data,

    output reg  bp_into_switch,
    output reg  bp_into_switch_s
);

// duplicate to all channels for "credit client"
wire [2:0] w_b = {bp_outof_switch, bp_outof_switch, bp_outof_switch};
wire [2:0] n_b = {bp_outof_switch_n, bp_outof_switch_n, bp_outof_switch_n};
wire [2:0] ___i_vc; //do not use

// west in valid is or of w_in_v_credit;
wire [2:0] w_in_v_credit;
assign w_in_v = |w_in_v_credit;

wire [2:0] n_in_v_credit;
assign n_in_v = |n_in_v_credit;

// read 
wire bp_from_credit_client;
wire ready = !bp_from_credit_client; //credit client bp is !ready
assign bp_into_switch = fifo_full;

logic push;
logic [X_W+Y_W+D_W-1:0]   wdata;
logic fifo_full;

logic pop;
logic [X_W+Y_W+D_W-1:0]   rdata;
logic empty;

logic            fifo_out_v;
logic  [X_W-1:0] fifo_out_x;
logic  [Y_W-1:0] fifo_out_y;
logic  [D_W-1:0] fifo_out_data;

fifo32 #(
    .DEPTH32(FIFO_SIZE / 32),
    .WIDTH(X_W + Y_W + D_W),
    .RLATENCY(0) //FWFT
) vc_fifo (
    .clk(clk),
    .rst(rst),

    .i_push(push),
    .o_full(fifo_full),
    .i_wdata(wdata),
    .i_pop(pop),
    .o_empty(empty),
    .o_rdata(rdata)
);

always_comb begin
    push            = e_out_v & !fifo_full;
    wdata           = {e_out_x, e_out_y, e_out_data};
    fifo_out_x      = rdata[X_W+Y_W+D_W-1:Y_W+D_W];
    fifo_out_y      = rdata[Y_W+D_W-1:D_W];
    fifo_out_data   = rdata[D_W-1:0];
    pop             = ready & !empty;
    fifo_out_v      = !empty;
end

credit_client #(.VC_W(3), .D_W(D_W), .X_W(X_W), .Y_W(Y_W), .X(X), .Y(Y))
    cli (
        .clk(clk),
        .rst(rst),
        
        .bp_outof_switch(w_b),
        .bp_outof_switch_n(n_b),
        .i_ack(i_ack),
        .o_v(o_v),
        .o_x(s_x),
        .o_y(s_y),
        .o_data(s_data),
        .s_v({2'b0,s_v}),
        .s_x(s_x),
        .s_y(s_y),
        .s_data(s_data),

        //receive on vc0 for simplicity
        .e_out_v({2'b0,fifo_out_v}),
        .e_out_data(fifo_out_data),
        .e_out_x(fifo_out_x),
        .e_out_y(fifo_out_y),

        .i_v(i_v),
        .i_x(i_x),
        .i_y(i_y),
        .i_data(i_data),
        .i_vc_target(___i_vc),

        .w_in_v(w_in_v_credit),
        .w_in_x(w_in_x),
        .w_in_y(w_in_y),
        .w_in_data(w_in_data),

        .n_in_v(n_in_v_credit),
        .n_in_x(n_in_x),
        .n_in_y(n_in_y),
        .n_in_data(n_in_data),

        .bp_into_switch(bp_from_credit_client),
        .bp_into_switch_s(bp_into_switch_s)
    );

endmodule

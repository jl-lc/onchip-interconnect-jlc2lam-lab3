`include "test_torus_switch_credit_define.h"

module top #(
    parameter X_W = 2,
    parameter Y_W = 2,
    parameter D_W = 32,
    parameter X = 2,
    parameter Y = 2,
    parameter LATENCY = 0,
    parameter VC_W = 3,
    parameter VC_FIFO_DEPTH = 32,
    parameter PIPELINE_STAGES = 3
)
(
    input wire clk,
    input wire rst
);

    wire s_v, o_v, i_ack;
    wire [X_W-1:0] s_x;
    wire [Y_W-1:0] s_y;
    wire [D_W-1:0] s_data;

    wire i_v;
    wire [X_W-1:0] i_x;
    wire [Y_W-1:0] i_y;
    wire [D_W-1:0] i_data;
    wire [VC_W-1:0] i_vc_target;

    wire [VC_W-1:0] w_in_v;
    wire [X_W-1:0] w_in_x;
    wire [Y_W-1:0] w_in_y;
    wire [D_W-1:0] w_in_data;

    wire           n_in_v;
    wire [X_W-1:0] n_in_x;
    wire [Y_W-1:0] n_in_y;
    wire [D_W-1:0] n_in_data;

    wire bp_into_switch;

    noc_if #(.D_W(D_W), .X_W(X_W), .Y_W(Y_W), .VC_W(VC_W)) nocif_rx_switch(.clk(clk), .rst(rst));
    noc_if #(.D_W(D_W), .X_W(X_W), .Y_W(Y_W), .VC_W(VC_W)) nocif_tx_switch(.clk(clk), .rst(rst));
    noc_if #(.D_W(D_W), .X_W(X_W), .Y_W(Y_W), .VC_W(VC_W)) nocif_rx_tb(.clk(clk), .rst(rst));
    noc_if #(.D_W(D_W), .X_W(X_W), .Y_W(Y_W), .VC_W(VC_W)) nocif_tx_tb(.clk(clk), .rst(rst));

    credit_client #(.VC_W(VC_W), .D_W(D_W), .X_W(X_W), .Y_W(Y_W), .X(X), .Y(Y))
        cli (
            .clk(clk),
            .rst(rst),
            
            .bp_outof_switch(w_b),
            .i_ack(i_ack),
            .o_v(o_v),
            .s_v(s_v),
            .s_x(s_x),
            .s_y(s_y),
            .s_data(s_data),

            .e_out_v(e_out_v),
            .e_out_data(e_out_data),
            .e_out_x(e_out_x),
            .e_out_y(e_out_y),

            .i_v(i_v),
            .i_x(i_x),
            .i_y(i_y),
            .i_data(i_data),
            .i_vc_target(i_vc_target),

            .w_in_v(w_in_v),
            .w_in_x(w_in_x),
            .w_in_y(w_in_y),
            .w_in_data(w_in_data),

            .n_in_v(n_in_v),
            .n_in_x(n_in_x),
            .n_in_y(n_in_y),
            .n_in_data(n_in_data),

            .bp_into_switch(bp_into_switch)
        );

    credit_bp_tx #(.VC_W(VC_W), .D_W(D_W), .A_W(X_W+Y_W), .DEPTH(VC_FIFO_DEPTH))
        to_switch (
            .clk(clk), 
            .rst(rst), 
            .to_rx(nocif_tx_tb.transmitter),
            .i_v(w_in_v),
            .i_x(w_in_x),
            .i_y(w_in_y),
            .i_d(w_in_data),
            .o_b(w_b)
        );

    credit_bp_rx #(.VC_W(VC_W), .D_W(D_W), .A_W(X_W+Y_W), .DEPTH(VC_FIFO_DEPTH))
        from_switch (
            .clk(clk), 
            .rst(rst), 
            .from_tx(nocif_rx_tb.receiver), 
            .o_v(e_out_v), 
            .o_d(e_out_data), 
            .o_x(e_out_x), 
            .o_y(e_out_y), 
            .i_b(bp_into_switch)
        );

    noc_pipe #(.D_W(D_W), .X_W(X_W), .Y_W(Y_W), .VC_W(VC_W), .LATENCY(PIPELINE_STAGES)) 
        in_pipe(.clk(clk), .rst(rst), .from_tx(nocif_tx_tb.transmitter), .to_rx(nocif_rx_switch.receiver));
    noc_pipe #(.D_W(D_W), .X_W(X_W), .Y_W(Y_W), .VC_W(VC_W), .LATENCY(PIPELINE_STAGES)) 
        out_pipe(.clk(clk), .rst(rst), .from_tx(nocif_tx_switch.transmitter), .to_rx(nocif_rx_tb.receiver));

    wire [D_W-1:0] e_out_data;
    wire [X_W-1:0] e_out_x;
    wire [Y_W-1:0] e_out_y;
    wire [VC_W-1:0] e_out_v;
    wire [VC_W-1:0] w_b;

    torus_switch_credit #(.D_W(D_W), .X_W(X_W), .Y_W(Y_W), .X(X), .Y(Y), .DEPTH(VC_FIFO_DEPTH)) dut(
        .clk(clk),
        .rst(rst),

        .i_v(i_v),
        .i_x(i_x),
        .i_y(i_y),
        .i_data(i_data),
        .i_vc(i_vc_target),

        .n_in_v(n_in_v),
        .n_in_x(n_in_x),
        .n_in_y(n_in_y),
        .n_in_data(n_in_data),

        .to_east_rx(nocif_tx_switch.transmitter),
        .from_west_tx(nocif_rx_switch.receiver),

        .i_ack(i_ack),
        .o_v(o_v),

        .s_out_v(s_v),
        .s_out_x(s_x),
        .s_out_y(s_y),
        .s_out_data(s_data)
    );

    `ifdef VCD
    initial begin
        $dumpfile(`VCD_FILE);
        $dumpvars;
    end
    `endif

endmodule





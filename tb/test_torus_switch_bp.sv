`include "test_torus_switch_bp_define.h"

module top #(
    parameter X_W = 2,
    parameter Y_W = 2,
    parameter D_W = 32,
    parameter X = 2,
    parameter Y = 2,
    parameter CLIENT_FIFO_SIZE = 32,
    parameter VC_FIFO_DEPTH = 32,
    parameter PIPELINE_STAGES = 0,
    parameter IN_PIPELINE_STAGES = 0
)
(
    input wire clk,
    input wire rst
);

    
    wire e_v, s_v, o_v, i_ack;
    wire [X_W-1:0] e_x;
    wire [X_W-1:0] s_x;

    wire [Y_W-1:0] e_y;
    wire [Y_W-1:0] s_y;

    wire [D_W-1:0] e_data;
    wire [D_W-1:0] s_data;
    wire w_b;
    wire s_b;

    wire e_b;
    wire i_v;
    wire [X_W-1:0] i_x;
    wire [Y_W-1:0] i_y;
    wire [D_W-1:0] i_data;
    wire n_b;
    wire n_in_v;
    wire [X_W-1:0] n_in_x;
    wire [Y_W-1:0] n_in_y;
    wire [D_W-1:0] n_in_data;
    wire w_in_v;
    wire [X_W-1:0] w_in_x;
    wire [Y_W-1:0] w_in_y;
    wire [D_W-1:0] w_in_data;

    wire bp_into_switch;
    wire bp_into_switch_s;

    bp_client #(.D_W(D_W), .X_W(X_W), .Y_W(Y_W), .X(X), .Y(Y), .FIFO_SIZE(CLIENT_FIFO_SIZE))
        cli (
            .clk(clk),
            .rst(rst),
            
            .bp_outof_switch(w_b),
            .bp_outof_switch_n(n_b),
            .i_ack(i_ack),
            .o_v(o_v),
            .s_v(s_v),
            .s_x(s_x),
            .s_y(s_y),
            .s_data(s_data),

            .e_out_v(e_v),
            .e_out_data(e_data),
            .e_out_x(e_x),
            .e_out_y(e_y),

            .i_v(i_v),
            .i_x(i_x),
            .i_y(i_y),
            .i_data(i_data),

            .w_in_v(w_in_v),
            .w_in_x(w_in_x),
            .w_in_y(w_in_y),
            .w_in_data(w_in_data),

            .n_in_v(n_in_v),
            .n_in_x(n_in_x),
            .n_in_y(n_in_y),
            .n_in_data(n_in_data),

            .bp_into_switch(bp_into_switch),
            .bp_into_switch_s(bp_into_switch_s)
        );

    wire e_v_p;
    wire [X_W-1:0] e_x_p;
    wire [Y_W-1:0] e_y_p;
    wire [D_W-1:0] e_data_p;

    wire w_in_v_p;
    wire [X_W-1:0] w_in_x_p;
    wire [Y_W-1:0] w_in_y_p;
    wire [D_W-1:0] w_in_data_p;

    wire bp_outof_switch;
    wire bp_outof_switch_n;

    simple_pipe #(.D_W(X_W+Y_W+D_W+1), .DEPTH(PIPELINE_STAGES))
        e_pipe(.clk(clk), .rst(rst), .in({e_v_p, e_x_p, e_y_p, e_data_p}), .out({e_v,e_x,e_y,e_data}));

    simple_pipe #(.D_W(1), .DEPTH(PIPELINE_STAGES))
        bp_pipe_cli_to_switch (.clk(clk), .rst(rst), .in(bp_into_switch), .out(e_b));

    simple_pipe #(.D_W(1), .DEPTH(PIPELINE_STAGES))
        bp_pipe_cli_to_switch_s (.clk(clk), .rst(rst), .in(bp_into_switch_s), .out(s_b));

    simple_pipe #(.D_W(X_W+Y_W+D_W+1), .DEPTH(IN_PIPELINE_STAGES))
        w_pipe(.clk(clk), .rst(rst), .in({w_in_v, w_in_x, w_in_y, w_in_data}), .out({w_in_v_p, w_in_x_p, w_in_y_p, w_in_data_p}));

    simple_pipe #(.D_W(1), .DEPTH(IN_PIPELINE_STAGES))
        bp_pipe_switch_to_west(.clk(clk), .rst(rst), .in(bp_outof_switch), .out(w_b));

    simple_pipe #(.D_W(1), .DEPTH(IN_PIPELINE_STAGES))
        bp_pipe_switch_to_north(.clk(clk), .rst(rst), .in(bp_outof_switch_n), .out(n_b));

    torus_switch_bp #(.D_W(D_W), .X_W(X_W), .Y_W(Y_W), .X(X), .Y(Y)) dut(
        .clk(clk),
        .rst(rst),

        .i_v(i_v),
        .i_x(i_x),
        .i_y(i_y),
        .i_data(i_data),

        .n_in_v(n_in_v),
        .n_in_x(n_in_x),
        .n_in_y(n_in_y),
        .n_in_data(n_in_data),

        .w_in_v(w_in_v_p),
        .w_in_x(w_in_x_p),
        .w_in_y(w_in_y_p),
        .w_in_data(w_in_data),

        .e_b(e_b),
        .w_b(bp_outof_switch),
        .n_b(bp_outof_switch_n),
        .s_b(s_b),
        .client_b(0),

        .i_ack(i_ack),
        .o_v(o_v),

        .e_out_v(e_v_p),
        .e_out_x(e_x_p),
        .e_out_y(e_y_p),
        .e_out_data(e_data_p),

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



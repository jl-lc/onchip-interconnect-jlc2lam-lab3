`include "test_torus_switch_define.h"

module top #(
    parameter X_W = 2,
    parameter Y_W = 2,
    parameter D_W = 32,
    parameter X = 2,
    parameter Y = 2,
    parameter VC_FIFO_DEPTH = 32,
    parameter PIPELINE_STAGES = 3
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

    wire i_v;
    wire [X_W-1:0] i_x;
    wire [Y_W-1:0] i_y;
    wire [D_W-1:0] i_data;

    wire n_in_v;
    wire [X_W-1:0] n_in_x;
    wire [Y_W-1:0] n_in_y;
    wire [D_W-1:0] n_in_data;

    wire w_in_v;
    wire [X_W-1:0] w_in_x;
    wire [Y_W-1:0] w_in_y;
    wire [D_W-1:0] w_in_data;

    wire e_v_p;
    wire [X_W-1:0] e_x_p;
    wire [Y_W-1:0] e_y_p;
    wire [D_W-1:0] e_data_p;

    simple_client #(.X_W(X_W), .Y_W(Y_W), .D_W(D_W), .X(X), .Y(Y))
        cli (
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

        .w_in_v(w_in_v),
        .w_in_x(w_in_x),
        .w_in_y(w_in_y),
        .w_in_data(w_in_data),

        .i_ack(i_ack),
        .o_v(o_v),

        .e_out_v(e_v_p),
        .e_out_x(e_x_p),
        .e_out_y(e_y_p),
        .e_out_data(e_data_p),

        .s_v(s_v),
        .s_x(s_x),
        .s_y(s_y),
        .s_data(s_data)
    );

    wire w_in_v_p;
    wire [X_W-1:0] w_in_x_p;
    wire [Y_W-1:0] w_in_y_p;
    wire [D_W-1:0] w_in_data_p;

    simple_pipe #(.DEPTH(PIPELINE_STAGES), .D_W(X_W+Y_W+D_W+1))
        w_pipe( .clk(clk), .rst(rst), 
                .in({w_in_v, w_in_x, w_in_y, w_in_data}), 
                .out({w_in_v_p, w_in_x_p, w_in_y_p, w_in_data_p}));

    simple_pipe #(.DEPTH(PIPELINE_STAGES), .D_W(X_W+Y_W+D_W+1))
        e_pipe( .clk(clk), .rst(rst), 
                .in({e_v, e_x, e_y, e_data}), 
                .out({e_v_p, e_x_p, e_y_p, e_data_p}));

    torus_switch #(.D_W(D_W), .X_W(X_W), .Y_W(Y_W), .X(X), .Y(Y)) dut(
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
        .w_in_data(w_in_data_p),

        .i_ack(i_ack),
        .o_v(o_v),

        .e_out_v(e_v),
        .e_out_x(e_x),
        .e_out_y(e_y),
        .e_out_data(e_data),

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




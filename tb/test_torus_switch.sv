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

    reg [127:0] tests [`MAX_TEST_DEPTH];
    reg [127:0] cur_test;

    //This could also technically just be fopen?
    initial begin
        $readmemh(`DATA_PATH, tests);
    end

    integer test_num = 0;
    always @(posedge clk) begin
        if(rst) begin
            test_num <= 0;
        end else begin
            if(test_num == `MAX_TEST_DEPTH - 1) begin
                $finish;
            end

            cur_test <= tests[test_num];
            test_num <= test_num + 1;


            if (cur_test`DUT_SIG_N_IN_V == 1 && cur_test`DUT_SIG_N_IN_X != X_W'(X)) begin
                $display("%d %d", cur_test`DUT_SIG_N_IN_X, X_W'(X));
                $error("Bad X input...");
            end 
        end
    end

    wire e_v, s_v, o_v, i_ack;
    wire [X_W-1:0] e_x;
    wire [X_W-1:0] s_x;

    wire [Y_W-1:0] e_y;
    wire [Y_W-1:0] s_y;

    wire [D_W-1:0] e_data;
    wire [D_W-1:0] s_data;

    torus_switch #(.D_W(D_W), .X_W(X_W), .Y_W(Y_W), .X(X), .Y(Y)) dut(
        .clk(clk),
        .rst(rst),

        .i_v(cur_test`DUT_SIG_I_IN_V),
        .i_x(cur_test`DUT_SIG_I_IN_X),
        .i_y(cur_test`DUT_SIG_I_IN_Y),
        .i_data(cur_test`DUT_SIG_I_IN_DATA),

        .n_in_v(cur_test`DUT_SIG_N_IN_V),
        .n_in_x(cur_test`DUT_SIG_N_IN_X),
        .n_in_y(cur_test`DUT_SIG_N_IN_Y),
        .n_in_data(cur_test`DUT_SIG_N_IN_DATA),

        .w_in_v(cur_test`DUT_SIG_W_IN_V),
        .w_in_x(cur_test`DUT_SIG_W_IN_X),
        .w_in_y(cur_test`DUT_SIG_W_IN_Y),
        .w_in_data(cur_test`DUT_SIG_W_IN_DATA),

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

    integer __TEST_trace_fd;
    initial begin
      __TEST_trace_fd = $fopen(`TRACE_FILE, "w");
      $fwrite(__TEST_trace_fd, "i_ack,o_v,e_out_v,e_out_x,e_out_y,e_out_data,s_out_v,s_out_x,s_out_y,s_out_data\n");
    end

    always @(negedge clk) begin
        if(~rst) begin
            $fwrite(__TEST_trace_fd, "%b,%b,%b,%x,%x,%x,%b,%x,%x,%x\n", i_ack, o_v, e_v, e_x, e_y, e_data, s_v, s_x, s_y, s_data);
        end
    end

    `ifdef VCD
    initial begin
        $dumpfile(`VCD_FILE);
        $dumpvars;
    end
    `endif

endmodule



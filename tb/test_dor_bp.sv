`include "test_dor_bp_define.h"

module top #(
    parameter X_W = 2,
    parameter Y_W = 2,
    parameter X = 2,
    parameter Y = 2,
    parameter VC_FIFO_DEPTH = 32,
    parameter PIPELINE_STAGES = 0
)
(
    input wire clk,
    input wire rst
);

    reg [63:0] tests [`MAX_TEST_DEPTH];
    reg [63:0] cur_test;

    //This could also technically just be fopen?
    initial begin
        $readmemh(`DATA_PATH, tests);
    end

    integer test_num = 0;
    always @(posedge clk) begin
        if(rst) begin
            test_num = 0;
        end else begin
            if(test_num == `MAX_TEST_DEPTH - 1) begin
                $finish;
            end

            cur_test = tests[test_num];
            test_num = test_num + 1;

            if (cur_test`DUT_SIG_N_V == 1 && cur_test`DUT_SIG_N_X != X_W'(X)) begin
                $display("%d %d", cur_test`DUT_SIG_N_X, X_W'(X));
                $error("Bad X input...");
            end 
        end
    end

    wire e_v, s_v, o_v, i_ack, n2s, w2s, w2e;
    wire w_b, n_b;

    DOR_BP #(.X_W(X_W), .Y_W(Y_W), .X(X), .Y(Y)) dut(
        .i_v(cur_test`DUT_SIG_I_V),
        .i_x(cur_test`DUT_SIG_I_X),
        .i_y(cur_test`DUT_SIG_I_Y),
        .n_v(cur_test`DUT_SIG_N_V),
        .n_x(cur_test`DUT_SIG_N_X),
        .n_y(cur_test`DUT_SIG_N_Y),
        .w_v(cur_test`DUT_SIG_W_V),
        .w_x(cur_test`DUT_SIG_W_X),
        .w_y(cur_test`DUT_SIG_W_Y),
        .e_b(cur_test`DUT_SIG_E_B),
        .client_b(cur_test`DUT_SIG_CLIENT_B),
        .s_b(cur_test`DUT_SIG_S_B),
        .n_b(n_b),
        .w_b(w_b),
        .e_v(e_v),
        .s_v(s_v),
        .o_v(o_v),
        .w2s(w2s),
        .w2e(w2e),
        .n2s(n2s),
        .i_ack(i_ack)
    );

    integer __TEST_trace_fd;
    initial begin
      __TEST_trace_fd = $fopen(`TRACE_FILE, "w");
      $fwrite(__TEST_trace_fd, "e_v,s_v,o_v,w_b,n_b,n2s,w2s,w2e,i_ack\n");
    end

    always @(negedge clk) begin
        if(~rst) begin
            $fwrite(__TEST_trace_fd, "%b,%b,%b,%b,%b,%b,%b,%b,%b\n", e_v, s_v, o_v, w_b, n_b, n2s, w2s, w2e, i_ack);
        end
    end

    `ifdef VCD
    initial begin
        $dumpfile(`VCD_FILE);
        $dumpvars;
    end
    `endif

endmodule



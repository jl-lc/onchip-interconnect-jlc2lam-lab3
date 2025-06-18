`include "test_matrix_arb_define.h"

module top #( parameter REQUEST_LINES = 3 )
(
    input wire clk,
    input wire rst
);

    reg [63:0] tests [`MAX_TEST_DEPTH];
    reg [63:0] cur_test;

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
        end
    end

    reg [2:0] grant;

    matrix_arbiter #(.REQUEST_LINES(3)) dut( 
        .rst(rst),
        .clk(clk),
        .en(cur_test`DUT_SIG_EN),
        .req(cur_test`DUT_SIG_REQ),
        .grant(grant)
    );

    integer __TEST_trace_fd;
    initial begin
      __TEST_trace_fd = $fopen(`TRACE_FILE, "w");
      $fwrite(__TEST_trace_fd, "grant\n");
    end

    always @(negedge clk) begin
        if(~rst) begin
            $fwrite(__TEST_trace_fd, "%b\n", grant);
        end
    end

    `ifdef VCD
    initial begin
        $dumpfile(`VCD_FILE);
        $dumpvars;
    end
    `endif

endmodule



`timescale 1ns/1ps

/* ------------------------------------------------------------------------------------------------
 * Module Definition
 * --------------------------------------------------------------------------------------------- */

module simple_pipe
#(
    //Number of pipeline stages (can be 0 for none at all)
    parameter int D_W = 3,
    parameter int DEPTH = 3
) (
    //Clock and reset
    input logic         clk,
    input logic         rst,

    input logic [D_W-1:0] in,
    output logic [D_W-1:0] out
);

/* ------------------------------------------------------------------------------------------------
 * Pipeline
 * --------------------------------------------------------------------------------------------- */

generate
    if (DEPTH == 0) begin : gen_comb_pipe
        assign out = in;
    end : gen_comb_pipe
    else if(DEPTH == 1) begin : gen_simple;
        logic [D_W-1:0] pipe_reg;

        always_ff @(posedge clk) begin
            if(rst) begin
                pipe_reg <= 0;
            end else begin
                pipe_reg <= in;
            end
        end

        assign out = pipe_reg;
    end
    else begin : gen_ff_pipe//Actual flops
        logic [DEPTH-1:0][D_W-1:0] pipe_contents;

        always_ff @(posedge clk) begin
            if (rst) begin
                pipe_contents[DEPTH-1:0]  <= '0;
            end else begin
                pipe_contents <= {pipe_contents[DEPTH-2:0], in};
            end
        end

        assign out = pipe_contents[DEPTH-1];
    end : gen_ff_pipe
endgenerate

endmodule

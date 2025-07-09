`timescale 1ns/1ps

/* ------------------------------------------------------------------------------------------------
 * Module Definition
 * --------------------------------------------------------------------------------------------- */

module matrix_arbiter #(
    parameter REQUEST_LINES = 4
) (
    input logic rst,
    input logic clk,
    input logic en,                           // should a request be processed
    input logic [REQUEST_LINES-1:0]     req,  // 1 to make requests
    output logic [REQUEST_LINES-1:0]    grant // asserts 1 to grant
);

// default priority should be higher VC higher prio (eg VC3 > VC2 > VC1 > VC0)... 

/*
localparam NUM_BITS = (REQUEST_LINES * REQUEST_LINES - REQUEST_LINES)/2; // triangular matrix

logic [NUM_BITS-1:0] tm_wire;
logic [NUM_BITS-1:0] tm_reg;
logic [REQUEST_LINES-1:0] grant_r;

// triangular age matrix
always_ff @(posedge clk) begin
  if (rst) begin
    tm_reg <= 0;
  end
  else begin
    tm_reg <= tm_wire;
  end
end

// update triangular age matrix
for (genvar col=0; col < REQUEST_LINES; col++) begin
  for (genvar row=col+1; row < REQUEST_LINES; row++) begin : g_wr_tri
    localparam int IDX = (col * REQUEST_LINES - (col * (col + 1)) / 2) + (row - col - 1); // pair2idx

    always_comb begin
      if (en & req[col] & grant[col])
        tm_wire[IDX] = 1;
      else if (en & req[row] & grant[row])
        tm_wire[IDX] = 0;
      else
        tm_wire[IDX] = tm_reg[IDX];
    end
  end
end

// find lru 
for (genvar way=0; way < REQUEST_LINES; way++) begin : g_lru_check
  logic [REQUEST_LINES-2:0] lru_check; // REQUEST_LINES-1 elements to check

  for (genvar col=0; col < REQUEST_LINES; col++) begin
    for (genvar row=col+1; row < REQUEST_LINES; row++) begin : g_rd_tri
      localparam int IDX = (col * REQUEST_LINES - (col * (col + 1)) / 2) + (row - col - 1); // pair2idx

      if (col == way) begin
        assign lru_check[row-1] = tm_reg[IDX] == 0;
      end
      else if (row == way) begin // excl. diag.
        assign lru_check[col] = tm_reg[IDX] == 1;
      end
    end
  end

  assign grant_r[way] = &lru_check & req[way];
end

logic [REQUEST_LINES-1:0] high_bit;

always_comb begin
  high_bit = '0;
  for (int ii = REQUEST_LINES-1; ii >= 0; ii--) begin
    if (grant_r[ii]) begin
      high_bit[ii] = 1'b1;
      break;
    end
  end
end

assign grant = high_bit;
*/

logic [REQUEST_LINES-1:0] high_bit;

always_comb begin
  high_bit = '0;
  for (int ii = REQUEST_LINES-1; ii >= 0; ii--) begin
    if (en & req[ii]) begin
      high_bit[ii] = 1'b1;
      break;
    end
  end
end

always_ff @(posedge clk) begin
  grant <= rst ? '0 : high_bit;
end

endmodule : matrix_arbiter

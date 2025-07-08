`timescale 1ns/1ps

module torus_xbar_1b
(
	input logic wtoe,
	input logic wtos,
	input logic ntos,
	input logic ni,
	input logic wi,
	input logic pi,
	output logic so,
	output logic eo
);

// Copy your lab1 Verilog here!
assign eo = wtoe ? wi : pi;
assign so = ntos ? ni : wtos ? wi : pi;

endmodule

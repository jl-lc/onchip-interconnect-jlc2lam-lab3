`timescale 1ns/1ps

module torus_switch_bp #(
	parameter X_W	= 2,	            // X address width
	parameter Y_W	= 2,	            // Y address width
	parameter D_W	= 1,	    // data width parameter X_MAX	= 1<<X_W,
	parameter X	= 2,	                // X address of this node
	parameter Y	= 2		                // Y address of this node
) (
	input  logic clk,		            // clock
	input  logic rst,		            // reset

	input  logic n_in_v,	                // north in valid
	input  logic [X_W-1:0] n_in_x,	    // north in x
	input  logic [Y_W-1:0] n_in_y,	    // north in y
	input  logic [D_W-1:0] n_in_data,	// north in data

	input  logic w_in_v,	                // west in valid
	input  logic [X_W-1:0] w_in_x,	    // west in x
	input  logic [Y_W-1:0] w_in_y,	    // west in y
	input  logic [D_W-1:0] w_in_data,	// west in data

	input  logic i_v,	                // in valid
	input  logic [X_W-1:0] i_x,	        // in x
	input  logic [Y_W-1:0] i_y,	        // in y
	input  logic [D_W-1:0] i_data,	    // in data

  input  logic e_b,                    // east backpressure in
  input  logic s_b,
  input  logic client_b,
  output logic w_b,                    // generated west backpressure
  output logic n_b,

	output logic i_ack,		            // input accepted this cycle
	output logic o_v,		            // s_out is valid output message for this node

  output logic s_out_v,
  output logic [X_W-1:0] s_out_x,	    // north in x
	output logic [Y_W-1:0] s_out_y,	    // north in y
	output logic [D_W-1:0] s_out_data,	// north in data

	output  logic      e_out_v,
	output  logic [X_W-1:0] e_out_x,
	output  logic [Y_W-1:0] e_out_y,
	output  logic [D_W-1:0] e_out_data
);

`define v		[X_W+Y_W+D_W]
`define xv	[X_W+Y_W+D_W-1 : 0]
`define x		[X_W+Y_W+D_W-1 : Y_W+D_W]
`define y		[    Y_W+D_W-1 :     D_W]
`define d		[        D_W-1 :       0]
`define Msg_W   (X_W+Y_W+D_W+1)

// fpga
// 𓅬 gold_lut=52, synth_lut=49
// 𓅬 gold_ff=28, synth_ff=29
// 𓅬 diff_lut=-5, diff_ff=3
// 𓅮 timing_met=1, slack=

// asic
// 𓅬 gold_area=472.320, par_area=492.840
// 𓅬 diff_area=4.3445121951219479
// 𓅮 timing_met=1, slack=5.174

// internal signals
logic [`Msg_W-1:0] n;
logic [`Msg_W-1:0] w;
logic [`Msg_W-1:0] i;

logic [`Msg_W-1:0] n_c;
logic              n_b_c;

logic [`Msg_W-1:0] w_c;
logic              w_b_c;

logic o_v_c;

logic [`Msg_W-1:0] e_c;
logic              e_b_c;
logic [`Msg_W-1:0] s_c;
logic              s_b_c;

logic n2s;
logic w2s;
logic w2e;

assign n = {n_in_v, n_in_x, n_in_y, n_in_data};
assign w = {w_in_v, w_in_x, w_in_y, w_in_data};
assign i = {i_v,    i_x,    i_y,    i_data};

// instantiate shadow registers for N and W inputs
shadow_reg_combi #(
  .D_W  (`Msg_W-1 )
)
s_n (
  .clk  (clk      ),
  .rst  (rst      ),
  .i_v  (n`v      ),
  .i_d  (n`xv     ),
  .i_b  (n_b      ),
  .o_v  (n_c`v    ),
  .o_d  (n_c`xv   ),
  .o_b  (n_b_c    )
);

shadow_reg_combi #(
  .D_W  (`Msg_W-1 )
)
s_w (
  .clk  (clk      ),
  .rst  (rst      ),
  .i_v  (w`v      ),
  .i_d  (w`xv     ),
  .i_b  (w_b      ),
  .o_v  (w_c`v    ),
  .o_d  (w_c`xv   ),
  .o_b  (w_b_c    )
);

// instantiate dor_bp
DOR_BP #(
  .X_W      (X_W      ),
  .Y_W      (Y_W      ),
  .X        (X        ),
  .Y        (Y        )
) 
u_DOR_BP (
  .n_x      (n_c`x    ),
  .n_y      (n_c`y    ),
  .n_v      (n_c`v    ),
  .w_x      (w_c`x    ),
  .w_y      (w_c`y    ),
  .w_v      (w_c`v    ),
  .i_x      (i`x      ),
  .i_y      (i`y      ),
  .i_v      (i`v      ),
  .e_b      (e_b_c    ),        
  .s_b      (s_b_c    ),        
  .client_b (client_b ),   
  .w_b      (w_b_c    ),        
  .n_b      (n_b_c    ),        
  .e_v      (e_c`v    ),
  .s_v      (s_c`v    ),
  .o_v      (o_v_c    ),
  .n2s      (n2s      ),
  .w2s      (w2s      ),
  .w2e      (w2e      ),
  .i_ack    (i_ack    )  
);

// Replace lab1 multiplexer msg_w number of times. control signals come from
// DOR.
for (genvar ii = 0; ii < `Msg_W-1; ii++) begin
  localparam [$clog2(`Msg_W-1)-1:0] I = ii[$clog2(`Msg_W-1)-1:0];

  torus_xbar_1b u_torus_xbar_1b (
    .wtoe (w2e     ),
    .wtos (w2s     ),
    .ntos (n2s     ),
    .ni   (n_c[I]  ),
    .wi   (w_c[I]  ),
    .pi   (i[I]    ),
    .so   (s_c[I]  ),
    .eo   (e_c[I]  )
  );
end

// pipeline outputs
shadow_reg_combi #(
  .D_W  (`Msg_W   )
)
s_s (
  .clk  (clk      ),
  .rst  (rst      ),
  .i_v  (o_v_c    ),
  .i_d  ({s_c`v, 
          s_c`xv} ),
  .i_b  (s_b_c    ),
  .o_v  (o_v      ),
  .o_d  ({s_out_v, 
          s_out_x, 
          s_out_y, 
          s_out_data}),
  .o_b  (s_b      )
);

shadow_reg_combi #(
  .D_W  (`Msg_W-1 )
)
s_e (
  .clk  (clk      ),
  .rst  (rst      ),
  .i_v  (e_c`v    ),
  .i_d  (e_c`xv   ),
  .i_b  (e_b_c    ),
  .o_v  (e_out_v  ),
  .o_d  ({e_out_x, 
          e_out_y, 
          e_out_data}),
  .o_b  (e_b      )
);

endmodule

`timescale 1ns/1ps

module credit_client #(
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
    input wire rst,

    input wire [VC_W-1:0] bp_outof_switch,
    input wire [VC_W-1:0] bp_outof_switch_n,
    input wire i_ack,
    input wire o_v,
    input wire [X_W-1:0] o_x,
    input wire [Y_W-1:0] o_y,
    input wire [D_W-1:0] o_data,

    input wire [VC_W-1:0] s_v,
    input wire [X_W-1:0] s_x,
    input wire [Y_W-1:0] s_y,
    input wire [D_W-1:0] s_data,

    input wire [VC_W-1:0] e_out_v,
    input wire [D_W-1:0] e_out_data,
    input wire [X_W-1:0] e_out_x,
    input wire [Y_W-1:0] e_out_y,

    output reg i_v,
    output reg [X_W-1:0] i_x,
    output reg [Y_W-1:0] i_y,
    output reg [D_W-1:0] i_data,
    output reg [VC_W-1:0] i_vc_target,

    output reg [VC_W-1:0] w_in_v,
    output reg [X_W-1:0] w_in_x,
    output reg [Y_W-1:0] w_in_y,
    output reg [D_W-1:0] w_in_data,

    output reg [VC_W-1:0] n_in_v,
    output reg [X_W-1:0] n_in_x,
    output reg [Y_W-1:0] n_in_y,
    output reg [D_W-1:0] n_in_data,

    output reg  bp_into_switch,
    output reg  bp_into_switch_s
);

    integer n_pack_count;
    integer w_pack_count;
    integer pe_pack_count;
    integer now;
    
    reg [VC_W+Y_W+X_W-1:0] pe_targets [1024];
    reg [VC_W+Y_W+X_W-1:0] w_targets [1024];
    reg [VC_W+Y_W-1:0]     n_targets [1024];
    reg                    random_numbers [8092];
    reg [VC_W-1:0]         bp_values[8092];
    reg [VC_W-1:0]         bp_s_values[8092];

    initial begin
        n_pack_count = 0;
        w_pack_count = 0;
        pe_pack_count = 0;
        $readmemh("../data/credit_pe_packets.dat", pe_targets);
        $readmemh("../data/credit_w_packets.dat", w_targets);
        $readmemh("../data/credit_n_packets.dat", n_targets);
        $readmemb("../data/credit_bp_sporadic.dat", bp_values);
        $readmemb("../data/credit_bp_s_sporadic.dat", bp_s_values);

        //just for safety...
        $readmemb("../data/credit_rand_numbers.dat", random_numbers); 
    end

    integer __TEST_trace_fd;
    initial begin
      __TEST_trace_fd = $fopen(`TRACE_FILE, "w");
    end

    integer timestamp;
    always @(posedge clk) begin
        if(rst) begin
            bp_into_switch <= 1'b1;
            bp_into_switch_s <= 1'b1;
            timestamp <= 0;
        end
        else begin
            bp_into_switch <= bp_values[timestamp][0];
            bp_into_switch_s <= bp_s_values[timestamp][0];
            timestamp <= timestamp + 1;
        end

        if(|e_out_v & !bp_into_switch & !rst) begin
            $fwrite(__TEST_trace_fd, "RVC,%0d,%x,%d,%d,%0d\n",timestamp,e_out_data, e_out_x, e_out_y, e_out_v);
        end

        if (|s_v & !bp_into_switch_s & !rst) begin
            $fwrite(__TEST_trace_fd, "RS,%0d,%x,%d,%d,0\n",now,s_data,s_x,s_y);
        end
    end


    reg [X_W-1:0] next_i_x;
    reg [Y_W-1:0] next_i_y;
    reg [VC_W-1:0] next_i_vc;

    reg [X_W-1:0] next_w_in_x;
    reg [Y_W-1:0] next_w_in_y;

    reg [Y_W-1:0] next_n_in_y;

    // bp_outof_switch & w_in_v -> mask backpressured inputs
    // |(^....) -> check if any set
    wire w_accepted = (!(|(bp_outof_switch & w_in_v))) & (|(w_in_v));
    wire n_accepted = (!(|(bp_outof_switch_n & n_in_v))) & (|(n_in_v));
    wire i_accepted = i_ack;

    always @(posedge clk) begin
        if (rst) begin
            now <= 0;
            i_v <= 0;
            i_x <= 0;
            i_y <= 0;
            i_data <= 0;
            i_vc_target <= 0;
            w_in_v <= 0;
            w_in_x <= 0;
            w_in_y <= 0;
            w_in_data <= 0;
            n_in_v <= 0;
            n_in_x <= 0;
            n_in_y <= 0;
            n_in_data <= 0;
        end 
        else begin
            now <= now + 1;
        end

        if(~rst & now > 0) begin
            //receiving on south link
			if (o_v) begin
				$fwrite(__TEST_trace_fd, "RO,%0d,%x,%d,%d,0\n",now,o_data,o_x,o_y);
			end
            // send input successful
			if(i_accepted) begin
				$fwrite(__TEST_trace_fd, "S,%0d,%x,%d,%d,%d\n",now,i_data,i_x,i_y,i_vc_target);
                i_v <= 0;
                i_vc_target <= 0;
			end

            // send west successful
            if(w_accepted) begin
				$fwrite(__TEST_trace_fd, "S,%0d,%x,%d,%d,%d\n",now,w_in_data,w_in_x,w_in_y,w_in_v);
                w_in_v <= 0;
            end

            // n successful
            if(n_accepted) begin
				$fwrite(__TEST_trace_fd, "S,%0d,%x,%d,%d,0\n",now,n_in_data,n_in_x,n_in_y);
                n_in_v <= 0;
            end

            //should i try to send
            if(random_numbers[now] && pe_pack_count < 1023 && (!i_v | i_accepted)) begin
				$fwrite(__TEST_trace_fd, "AP,%0d,%x,%d,%d,%d\n",now+1,32'hB0BA0000+pe_pack_count,next_i_x,next_i_y,next_i_vc);
                pe_pack_count <= pe_pack_count + 1;
                i_v <= 1;
                i_x <= next_i_x;
                i_y <= next_i_y;
                i_vc_target <= next_i_vc;
                i_data <= 32'hB0BA0000 + pe_pack_count;
            end

            //should n send
            if(random_numbers[now+4096] && n_pack_count < 1023 && ((!(|n_in_v)) | n_accepted)) begin
				$fwrite(__TEST_trace_fd, "AN,%0d,%x,%0d,%d,%d\n",now+1,32'hF00D0000 + n_pack_count,X,next_n_in_y,n_targets[n_pack_count][VC_W-1:0]);
                n_pack_count <= n_pack_count + 1;
                n_in_v <= n_targets[n_pack_count][VC_W-1:0];
                n_in_x <= X_W'(X);
                n_in_y <= next_n_in_y;
                n_in_data <= 32'hF00D0000 + n_pack_count;
            end

            //should west try to send
            if(random_numbers[now+4096] && w_pack_count < 1023 && ((!(|w_in_v)) | w_accepted)) begin
				$fwrite(__TEST_trace_fd, "AW,%0d,%x,%d,%d,%d\n",now+1,32'hCAFE0000 + w_pack_count,next_w_in_x,next_w_in_y,w_targets[w_pack_count][VC_W-1:0]);
                w_pack_count <= w_pack_count+ 1;
                w_in_v <= w_targets[w_pack_count][VC_W-1:0];
                w_in_x <= next_w_in_x;
                w_in_y <= next_w_in_y;
                w_in_data <= 32'hCAFE0000 + w_pack_count;
            end
        end
    end

    always @(posedge clk) begin
        if(rst) begin
            next_i_x <= 0;
            next_i_y <= 0;
            next_i_vc <= 0;
            next_w_in_x <= 0;
            next_w_in_y <= 0;
            next_n_in_y <= 0;
        end
        else begin
            next_i_x <= pe_targets[pe_pack_count][X_W+Y_W+VC_W-1:Y_W+VC_W];
            next_i_y <= pe_targets[pe_pack_count][Y_W+VC_W-1:VC_W];
            next_i_vc <= pe_targets[pe_pack_count][VC_W-1:0];

            next_n_in_y <= n_targets[n_pack_count][Y_W+VC_W-1:VC_W];

            next_w_in_x <= w_targets[w_pack_count][X_W+Y_W+VC_W-1:Y_W+VC_W];
            next_w_in_y <= w_targets[w_pack_count][Y_W+VC_W-1:VC_W];
        end
    end
endmodule

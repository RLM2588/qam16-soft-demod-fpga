`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.12.2026 01:15:20
// Design Name: 
// Module Name: top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module top (
	input  logic            clk  ,
	input  logic [8  - 1:0] din_x,
	input  logic [8  - 1:0] din_y,
	output logic [16 - 1:0] llr [0:$clog2(16) - 1]
);
    logic [8 - 1:0] din_x_q;
    logic [8 - 1:0] din_y_q;
    
    always_ff @(posedge clk) begin : ff_for_STA
        din_x_q <= din_x;
        din_y_q <= din_y;
    end
    
    qam_soft_decisions_ip u_qam_soft_decisions_ip (
        .clk  (clk    ),
        .din_x(din_x_q),
        .din_y(din_y_q),
        .llr  (llr    )
    );
endmodule


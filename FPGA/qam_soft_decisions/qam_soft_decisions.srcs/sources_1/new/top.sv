`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.12.2026 03:12:35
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


module top #(
	parameter int    WIDTH_I = 8 ,
	parameter int    WIDTH_O = 16,
	parameter int    QAM_M   = 16,
	parameter string FILE_NAME = "C:/Users/Radiy/FPGA_projects/QAM_soft_demod/MATLAB/rom_llr_M16_in8_out16.mem"
)(
	input  logic                 clk  ,
	input  logic [WIDTH_I - 1:0] din_x,
	input  logic [WIDTH_I - 1:0] din_y,
	output logic [WIDTH_O - 1:0] llr [0:$clog2(QAM_M) - 1]
);
    logic [WIDTH_I - 1:0] din_x_q;
    logic [WIDTH_I - 1:0] din_y_q;
    
    always_ff @(posedge clk) begin : ff_for_STA
        din_x_q <= din_x;
        din_y_q <= din_y;
    end
    
    qam_soft_decisions #(
        .WIDTH_I  (WIDTH_I  ),
        .WIDTH_O  (WIDTH_O  ),
        .QAM_M    (QAM_M    ),
        .FILE_NAME(FILE_NAME)
    ) u_qam_soft_decisions (
        .clk  (clk    ),
        .din_x(din_x_q),
        .din_y(din_y_q),
        .llr  (llr    )
    );
endmodule

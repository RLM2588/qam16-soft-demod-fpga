`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: SPbPU
// Engineer: Radiy Aseev
// 
// Create Date: 19.12.2026 00:39:27
// Design Name: qam_soft_decisions
// Module Name: qam_soft_decisions
// Project Name: qam_soft_decisions
// Target Devices: Kintex UltraScale xcku025-ffva1156-2-e
// Tool Versions: 
// Description: A parameterizable QAM demodulator with soft decisions, 
// based on a two ROM, storing values for one axis for a fixed value of N0.
// 
// Dependencies: rom_llr_M16_in8_out16.mem
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module qam_soft_decisions #(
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
	localparam int LOG2M      = $clog2(QAM_M);
	localparam int WIDTH_AXIS = LOG2M / 2;
	localparam int ROM_DEPTH  = 2 << (WIDTH_I - 1);
	localparam int ONE_AXIS   = WIDTH_O * WIDTH_AXIS;
	
	(* ram_style = "block" *) logic [ONE_AXIS - 1:0] rom [0:ROM_DEPTH - 1];
//    logic [ONE_AXIS - 1:0] rom [0:ROM_DEPTH - 1];
	logic [ONE_AXIS - 1:0] llr_x;
	logic [ONE_AXIS - 1:0] llr_y;
	
	initial begin
		$readmemb(FILE_NAME, rom, 0, ROM_DEPTH-1);
	end
	
	always_ff @(posedge clk) begin : ff_rom_x
		llr_x <= rom[din_x];
	end
	
	always_ff @(posedge clk) begin : ff_rom_y
		llr_y <= rom[din_y];
	end
	
	generate
        for (genvar i = 0; i < LOG2M; i++) begin
            if (i < WIDTH_AXIS) begin : gen_msb_llr_x
                assign llr[i] = llr_x[WIDTH_O * (    WIDTH_AXIS - i) - 1:WIDTH_O * (    WIDTH_AXIS - 1 - i)];
            end else begin : gen_lsb_llr_y
                assign llr[i] = llr_y[WIDTH_O * (2 * WIDTH_AXIS - i) - 1:WIDTH_O * (2 * WIDTH_AXIS - 1 - i)];
            end
        end
	endgenerate
endmodule
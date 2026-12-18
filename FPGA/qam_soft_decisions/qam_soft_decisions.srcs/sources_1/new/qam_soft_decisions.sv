`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: SPbPU
// Engineer: Radiy Aseev
// 
// Create Date: 19.12.2026 00:39:27
// Design Name: qam_soft_decisions
// Module Name: qam_soft_decisions
// Project Name: qam_soft_decisions
// Target Devices: 
// Tool Versions: 
// Description: Inputs is Q and I of signal with noise, out is llr. 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module qam_soft_decisions #(
	parameter int WIDTH_I = 8 ,
	parameter int WIDTH_O = 16,
	parameter int QAM_M   = 16,
	parameter string FILE_NAME = "rom_llr_M16_in8_out16.mem"
)(
	input  logic clk                  ,
	input  logic [0:WIDTH_I - 1] din_x,
	input  logic [0:WIDTH_I - 1] din_y,
	output logic [0:WIDTH_O - 1] llr [$clog2(QAM_M):0]
);
	localparam LOG2M      = $clog2(QAM_M);
	localparam WIDTH_AXIS = LOG2M / 2;
	localparam ROM_DEPTH  = 2 << (WIDTH_I - 1);
	localparam ONE_AXIS   = WIDTH_O * WIDTH_AXIS;
	
	logic [WIDTH_O * 2 - 1:0] rom [0:ROM_DEPTH - 1];
	logic [0:WIDTH_O * 2 - 1] llr_x;
	logic [0:WIDTH_O * 2 - 1] llr_y;
	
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
            if (i < WIDTH_AXIS) begin : gen_first_llr
                assign llr[i] = llr_x[WIDTH_O * i:WIDTH_O * (i + 1) - 1];
            end else begin : gen_second_llr
                assign llr[i] = llr_y[WIDTH_O * (i - WIDTH_AXIS):WIDTH_O * (i + 1 - WIDTH_AXIS) - 1];
            end
        end
	endgenerate
endmodule
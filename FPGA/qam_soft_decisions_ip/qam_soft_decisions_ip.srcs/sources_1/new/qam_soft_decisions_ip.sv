`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: SPbPU
// Engineer: Radiy Aseev
// 
// Create Date: 24.12.2026 23:32:45
// Design Name: qam_soft_decisions_ip
// Module Name: qam_soft_decisions_ip
// Project Name: qam_soft_decisions_ip
// Target Devices: Kintex UltraScale xcku025-ffva1156-2-e
// Tool Versions: 
// Description: A parameterizable QAM demodulator with soft decisions, 
// based on a dual-port ROM from IP catalog, storing values for one axis for a fixed value of N0.
// 
// Dependencies: rom_llr_M16_in8_out16.coe
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module qam_soft_decisions_ip (
	input  logic            clk  ,
	input  logic [8  - 1:0] din_x,
	input  logic [8  - 1:0] din_y,
	output logic [16 - 1:0] llr [0:$clog2(16) - 1]
);
    
    localparam int WIDTH_I = 8 ;
    localparam int WIDTH_O = 16;
    localparam int QAM_M   = 16;
	localparam int LOG2M      = $clog2(QAM_M);
	localparam int WIDTH_AXIS = LOG2M / 2;
	localparam int ROM_DEPTH  = 2 << (WIDTH_I - 1);
	localparam int ONE_AXIS   = WIDTH_O * WIDTH_AXIS;
	
	logic [ONE_AXIS - 1:0] llr_x;
	logic [ONE_AXIS - 1:0] llr_y;
	
	
	qam16_llr_rom your_instance_name (
      .clka  (clk  ),    // input wire clka
      .addra (din_x),    // input wire [7 : 0] addra
      .douta (llr_x),    // output wire [31 : 0] douta
      .clkb  (clk  ),    // input wire clkb
      .addrb (din_y),    // input wire [7 : 0] addrb
      .doutb (llr_y)     // output wire [31 : 0] doutb
    );
	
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

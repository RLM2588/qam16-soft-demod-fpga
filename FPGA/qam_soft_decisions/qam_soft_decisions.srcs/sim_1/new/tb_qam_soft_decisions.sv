`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.12.2026 03:58:33
// Design Name: 
// Module Name: tb_qam_soft_decisions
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


module tb_qam_soft_decisions();
    localparam real   CLK_PER = 2.5;
    localparam int    WIDTH_I = 8 ;                          
    localparam int    WIDTH_O = 16;                          
    localparam int    QAM_M   = 16;                          
    localparam string FILE_NAME = "rom_llr_M16_in8_out16.mem";
    
    
    logic                 clk   = 1'b0;                   
    logic [WIDTH_I - 1:0] din_x = '0;               
    logic [WIDTH_I - 1:0] din_y = '0;            
    logic [WIDTH_O - 1:0] llr [0:$clog2(QAM_M) - 1];
    
    always #(CLK_PER/2) clk = ~clk;
    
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
    
    WriteFile_full #(
        .numOfBits (WIDTH_O),
        .file_name ("MSB_LLR.dat")
    ) u_write_msb (
        .clk    (clk   ),
        .dv     (1'b1  ),
        .sign   (1'b1  ),
        .DataIn (llr[0])
    );
    
    WriteFile_full #(
        .numOfBits (WIDTH_O),
        .file_name ("LSB_LLR.dat")
    ) u_write_lsb (
        .clk    (clk   ),
        .dv     (1'b1  ),
        .sign   (1'b1  ),
        .DataIn (llr[1])
    );
    
    always_ff @(posedge clk) begin : ff_inp_x
        din_x <= din_x + 1;
    end
    
    initial begin
//        din_x = '0;
        repeat (2 << (WIDTH_I - 1)) begin
            @(posedge clk);
        end
        $stop;
    end
endmodule

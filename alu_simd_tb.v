`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.06.2026 10:23:08
// Design Name: 
// Module Name: alu_simd_tb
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


`timescale 1ns / 1ps

module alu_simd_tb;

reg [31:0] src1;
reg [31:0] src2;
reg [5:0] alu_control;

wire [31:0] result;

alu DUT(
    .src1(src1),
    .src2(src2),
    .alu_control(alu_control),
    .imm_val_r(32'd0),
    .shamt(4'd0),
    .result(result)
);

initial
begin

    alu_control = 6'b100010;

    src1 = 32'h0004_0003;
    src2 = 32'h0006_0005;
    #20;

    src1 = 32'h0002_0002;
    src2 = 32'h0003_0003;
    #20;

    src1 = 32'h000A_0005;
    src2 = 32'h0002_0004;
    #20;

    $finish;
end

endmodule

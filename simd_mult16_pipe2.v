`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.06.2026 09:47:09
// Design Name: 
// Module Name: simd_mult16_pipe2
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


module simd_mult16_pipe2 (
    input  wire        clk,
    input  wire [15:0] a,
    input  wire [15:0] b,
    output reg  [31:0] p
);

    // Stage 1 registers
    reg [15:0] a_reg;
    reg [15:0] b_reg;

    // Stage 2 register
    reg [31:0] mult_reg;

    always @(posedge clk) begin

        // Stage 1
        a_reg <= a;
        b_reg <= b;

        // Stage 2
        mult_reg <= a_reg * b_reg;

        // Output
        p <= mult_reg;

    end

endmodule

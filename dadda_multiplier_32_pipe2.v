`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.06.2026 18:46:45
// Design Name: 
// Module Name: dadda_multiplier_32_pipe2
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



module dadda_multiplier_32_pipe2(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    output reg [63:0] product
);

wire [31:0] p0;
wire [31:0] p1;
wire [31:0] p2;
wire [31:0] p3;

reg [31:0] p0_reg;
reg [31:0] p1_reg;
reg [31:0] p2_reg;
reg [31:0] p3_reg;

dadda_multiplier_16 M0(
    .a(a[15:0]),
    .b(b[15:0]),
    .product(p0)
);

dadda_multiplier_16 M1(
    .a(a[15:0]),
    .b(b[31:16]),
    .product(p1)
);

dadda_multiplier_16 M2(
    .a(a[31:16]),
    .b(b[15:0]),
    .product(p2)
);

dadda_multiplier_16 M3(
    .a(a[31:16]),
    .b(b[31:16]),
    .product(p3)
);

always @(posedge clk)
begin

    if(rst)
    begin
        p0_reg <= 0;
        p1_reg <= 0;
        p2_reg <= 0;
        p3_reg <= 0;
        product <= 0;
    end

    else
    begin

        // Stage 1
        p0_reg <= p0;
        p1_reg <= p1;
        p2_reg <= p2;
        p3_reg <= p3;

        // Stage 2
        product <=
              {32'b0,p0_reg}
            + ({32'b0,p1_reg} << 16)
            + ({32'b0,p2_reg} << 16)
            + ({32'b0,p3_reg} << 32);

    end

end

endmodule

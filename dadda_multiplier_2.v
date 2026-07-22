`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.06.2026 16:49:32
// Design Name: 
// Module Name: dadda_multiplier_2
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


module dadda_multiplier_2(
    input [1:0] a,
    input [1:0] b,
    output [3:0] product
);

wire p0,p1,p2,p3;

assign p0 = a[0] & b[0];
assign p1 = a[0] & b[1];
assign p2 = a[1] & b[0];
assign p3 = a[1] & b[1];

assign product[0] = p0;

assign product[1] = p1 ^ p2;

wire c1;

assign c1 = p1 & p2;

assign product[2] = p3 ^ c1;

assign product[3] = p3 & c1;

endmodule

`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.06.2026 10:29:02
// Design Name: 
// Module Name: dadda_multiplier_32_tb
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

module dadda_multiplier_32_tb;

reg [31:0] a;
reg [31:0] b;

wire [63:0] product;

dadda_multiplier_32 DUT(
    .a(a),
    .b(b),
    .product(product)
);

initial
begin

    // Test 1
    a = 32'd5;
    b = 32'd3;
    #20;

    // Expected = 15

    // Test 2
    a = 32'd12;
    b = 32'd13;
    #20;

    // Expected = 156

    // Test 3
    a = 32'd25;
    b = 32'd14;
    #20;

    // Expected = 350

    // Test 4
    a = 32'd100;
    b = 32'd100;
    #20;

    // Expected = 10000

    // Test 5
    a = 32'd255;
    b = 32'd255;
    #20;

    // Expected = 65025

    // Test 6
    a = 32'd1024;
    b = 32'd256;
    #20;

    // Expected = 262144

    $finish;

end

initial
begin
    $monitor(
        "Time=%0t a=%d b=%d product=%d",
        $time,
        a,
        b,
        product
    );
end

endmodule

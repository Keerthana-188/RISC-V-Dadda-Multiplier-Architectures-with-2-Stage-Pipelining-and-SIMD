`timescale 1ns / 1ps

module alu(
    input [31:0] src1,
    input [31:0] src2,
    input [5:0] alu_control,
    input [31:0] imm_val_r,
    input [3:0] shamt,
    output reg [31:0] result
);
wire [63:0] dadda_product;
wire [31:0] simd_low;
wire [31:0] simd_high;
dadda_multiplier_32 DADDA_MUL(
    .a(src1),
    .b(src2),
    .product(dadda_product)
);
dadda_multiplier_16 SIMD_LOW
(
    .a(src1[15:0]),
    .b(src2[15:0]),
    .product(simd_low)
);

dadda_multiplier_16 SIMD_HIGH
(
    .a(src1[31:16]),
    .b(src2[31:16]),
    .product(simd_high)
);
always @(*)
begin
    case(alu_control)

    // R-TYPE
    6'b000001: result = src1 + src2;                      // ADD
    6'b000010: result = src1 - src2;                      // SUB
    6'b000011: result = src1 << src2;                     // SLL
    6'b000100: result = (src1 < src2) ? 1 : 0;            // SLT
    6'b000101: result = ($unsigned(src1) < $unsigned(src2)) ? 1 : 0; // SLTU
    6'b000110: result = src1 ^ src2;                      // XOR
    6'b000111: result = src1 >> src2;                     // SRL
    6'b001000: result = src1 >>> src2;                    // SRA
    6'b001001: result = src1 | src2;                      // OR
    6'b001010: result = src1 & src2;                      // AND
    6'b100001: result = dadda_product[31:0];
    6'b100010: result = {simd_high[15:0], simd_low[15:0]};
    // I-TYPE
    6'b001011: result = src1 + imm_val_r;                 // ADDI
    6'b001100: result = src1 << shamt;                    // SLLI
    6'b001101: result = (src1 < imm_val_r) ? 1 : 0;       // SLTI
    6'b001111: result = src1 ^ imm_val_r;                 // XORI
    6'b010000: result = src1 >> imm_val_r;                // SRLI
    6'b010001: result = src1 | imm_val_r;                 // ORI
    6'b010010: result = src1 & imm_val_r;                 // ANDI
    
    // BRANCH
    6'b011011: result = (src1 == src2) ? 1 : 0;           // BEQ
    6'b011100: result = (src1 != src2) ? 1 : 0;           // BNE
    6'b011111: result = ($signed(src2) >= $signed(src1)) ? 1 : 0; // BGE
    6'b100000: result = ($signed(src1) < $signed(src2)) ? 1 : 0;  // BLT

    default: result = 0;

    endcase
end

endmodule
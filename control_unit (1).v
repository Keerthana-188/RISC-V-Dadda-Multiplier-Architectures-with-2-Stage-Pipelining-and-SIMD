`timescale 1ns / 1ps

module control_unit(
    input reset,
    input [6:0] funct7,
    input [2:0] funct3,
    input [6:0] opcode,

    output reg [5:0] alu_control,
    output reg lb,
    output reg mem_to_reg,
    output reg bneq_control,
    output reg beq_control,
    output reg bgeq_control,
    output reg blt_control,
    output reg jump,
    output reg sw,
    output reg lui_control
);

always @(*)
begin

// Default signals
lb = 0;
mem_to_reg = 0;
bneq_control = 0;
beq_control = 0;
bgeq_control = 0;
blt_control = 0;
jump = 0;
sw = 0;
lui_control = 0;

if(reset)
    alu_control = 0;

//////////////////////////////////////////////////
// R TYPE
//////////////////////////////////////////////////

else if(opcode == 7'b0110011)
begin

case(funct3)

3'b000:
    begin

        if(funct7 == 0)
            alu_control = 6'b000001; // ADD

        else if(funct7 == 64)
            alu_control = 6'b000010; // SUB

        else if(funct7 == 1)
            alu_control = 6'b100001; // MUL
            
        else if(funct7 == 2)
            alu_control = 6'b100010; //SIMD
    end

3'b001:
    alu_control = 6'b000011; // SLL

3'b010:
    alu_control = 6'b000100; // SLT

3'b011:
    alu_control = 6'b000101; // SLTU

3'b100:
    alu_control = 6'b000110; // XOR

3'b101:
    begin
        if(funct7 == 0)
            alu_control = 6'b000111; // SRL
        else
            alu_control = 6'b001000; // SRA
    end

3'b110:
    alu_control = 6'b001001; // OR

3'b111:
    alu_control = 6'b001010; // AND

endcase
end

//////////////////////////////////////////////////
// I TYPE
//////////////////////////////////////////////////

else if(opcode == 7'b0010011)
begin

case(funct3)

3'b000: alu_control = 6'b001011; // ADDI
3'b001: alu_control = 6'b001100; // SLLI
3'b010: alu_control = 6'b001101; // SLTI
3'b100: alu_control = 6'b001111; // XORI
3'b101: alu_control = 6'b010000; // SRLI
3'b110: alu_control = 6'b010001; // ORI
3'b111: alu_control = 6'b010010; // ANDI

endcase
end

//////////////////////////////////////////////////
// LOAD
//////////////////////////////////////////////////

else if(opcode == 7'b0000011)
begin
lb = 1;
mem_to_reg = 1;
alu_control = 6'b001011;
end

//////////////////////////////////////////////////
// STORE
//////////////////////////////////////////////////

else if(opcode == 7'b0100011)
begin
sw = 1;
alu_control = 6'b001011;
end

//////////////////////////////////////////////////
// BRANCH
//////////////////////////////////////////////////

else if(opcode == 7'b1100011)
begin

case(funct3)

3'b000:
begin
alu_control = 6'b011011;
beq_control = 1;
end

3'b001:
begin
alu_control = 6'b011100;
bneq_control = 1;
end

3'b100:
begin
alu_control = 6'b100000;
blt_control = 1;
end

3'b101:
begin
alu_control = 6'b011111;
bgeq_control = 1;
end

endcase
end

//////////////////////////////////////////////////
// LUI
//////////////////////////////////////////////////

else if(opcode == 7'b0110111)
begin
lui_control = 1;
end

//////////////////////////////////////////////////
// JAL
//////////////////////////////////////////////////

else if(opcode == 7'b1101111)
begin
jump = 1;
end

end

endmodule
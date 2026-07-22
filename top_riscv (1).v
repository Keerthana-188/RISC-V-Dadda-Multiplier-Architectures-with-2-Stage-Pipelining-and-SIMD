`timescale 1ns / 1ps

module top_riscv(
    input clk,
    input reset,

    output [31:0] debug_x1
);

wire [31:0] imm_val_top;
wire [31:0] pc;
wire [31:0] instruction_out;

wire [5:0] alu_control;

wire mem_to_reg;
wire bneq_control;
wire beq_control;
wire jump;

wire [31:0] read_data_addr_dm;
wire [31:0] imm_val;

wire lb;
wire sw;

wire [31:0] imm_val_branch_top;

wire beq,bneq;

wire bgeq_control;
wire blt_control;

wire bge;
wire blt;

wire lui_control;
wire [31:0] imm_val_lui;

wire [31:0] imm_val_jump;

wire [31:0] current_pc;

// debug wires
wire [31:0] x1,x2,x3,x4,x5;

instruction_fetch_unit ifu(
    clk,
    reset,
    imm_val_branch_top,
    imm_val_jump,
    beq,
    bneq,
    bge,
    blt,
    jump,
    pc,
    current_pc
);

instruction_memory imu(
    clk,
    pc,
    reset,
    instruction_out
);

control_unit cu(
    reset,
    instruction_out[31:25],
    instruction_out[14:12],
    instruction_out[6:0],
    alu_control,
    lb,
    mem_to_reg,
    bneq_control,
    beq_control,
    bgeq_control,
    blt_control,
    jump,
    sw,
    lui_control
);

data_path dpu(
    clk,reset,
    instruction_out[19:15],
    instruction_out[24:20],
    instruction_out[11:7],
    alu_control,
    jump,
    beq_control,
    bneq_control,
    imm_val,
    imm_val[3:0],
    lb,
    sw,
    bgeq_control,
    blt_control,
    lui_control,
    imm_val_lui,

    read_data_addr_dm,
    beq,
    bneq,
    bge,
    blt,

    x1,x2,x3,x4,x5
);

assign imm_val_top =
{{20{instruction_out[31]}},instruction_out[31:21]};

assign imm_val_branch_top =
{{19{instruction_out[31]}},
instruction_out[31],
instruction_out[7],
instruction_out[30:25],
instruction_out[11:8],
1'b0};

assign imm_val_lui = {10'b0,instruction_out[31:12]};

assign imm_val_jump =
{{10{instruction_out[31]}},instruction_out[31:12]};

assign imm_val = imm_val_top;
assign debug_x1 = x1;

endmodule
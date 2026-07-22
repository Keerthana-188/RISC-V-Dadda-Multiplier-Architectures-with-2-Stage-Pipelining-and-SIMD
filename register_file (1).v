`timescale 1ns / 1ps

module register_file(
    input clk,rst,
    input [4:0] read_reg_num1,
    input [4:0] read_reg_num2,
    input [4:0] write_reg_num1,
    input [31:0] write_data_dm,
    input [31:0] alu_result,
    input lb,
    input lui_control,
    input [31:0] lui_imm_val,
    input jump,

    output [31:0] read_data1,
    output [31:0] read_data2,
    output [4:0] read_data_addr_dm,
    output reg [31:0] data_out_2_dm,

    input sw,

    // debug outputs
    output [31:0] x1,
    output [31:0] x2,
    output [31:0] x3,
    output [31:0] x4,
    output [31:0] x5
);

reg [31:0] reg_mem [31:0];
wire [31:0] write_reg_dm;

assign read_data_addr_dm = write_reg_num1;
assign write_reg_dm = write_reg_num1;

integer i;

always@(posedge clk)
begin
    if(rst)
    begin
        for(i = 0;i<32;i=i+1)
            reg_mem[i] <= i;
        reg_mem[2] <= 32'h0004_0003;
        reg_mem[3] <= 32'h0006_0005;
        reg_mem[4] <= 4;
        reg_mem[5] <= 5;
        data_out_2_dm <= 0;
    end

    else
    begin
        if(lb)
            reg_mem[write_reg_num1] <= write_data_dm;

        else if(sw)
            data_out_2_dm <= reg_mem[read_reg_num1];

        else if(lui_control)
            reg_mem[write_reg_num1] <= lui_imm_val;

        else
            reg_mem[write_reg_num1] <= alu_result;
    end
end

assign read_data1 = reg_mem[read_reg_num1];
assign read_data2 = reg_mem[read_reg_num2];

assign x1 = reg_mem[1];
assign x2 = reg_mem[2];
assign x3 = reg_mem[3];
assign x4 = reg_mem[4];
assign x5 = reg_mem[5];

endmodule
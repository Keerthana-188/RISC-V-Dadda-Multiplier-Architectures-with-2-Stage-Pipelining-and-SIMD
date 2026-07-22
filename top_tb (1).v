`timescale 1ns / 1ps

module top_tb;

reg clk;
reg reset;

top_riscv dut(
    .clk(clk),
    .reset(reset)
);

//////////////////////////////////////////////////
// CLOCK GENERATION
//////////////////////////////////////////////////

initial
begin
    clk = 0;
end

always #10 clk = ~clk;

//////////////////////////////////////////////////
// RESET
//////////////////////////////////////////////////

initial
begin
    reset = 1;

    #100;

    reset = 0;

    #1000;

    $finish;
end
initial
begin
    #120;

    dut.dpu.rfu.reg_mem[2] = 32'h00040003;
    dut.dpu.rfu.reg_mem[3] = 32'h00060005;
end

//////////////////////////////////////////////////
// MONITOR
//////////////////////////////////////////////////

initial
begin

$display("---------------------------------------------------------------");
$display("TIME\tPC\t\tINSTR\t\tALU_CTRL\tX2\t\tX3");
$display("---------------------------------------------------------------");

$monitor("%0t\t%h\t%h\t%b\t%h\t%h",

        $time,
        dut.pc,
        dut.instruction_out,
        dut.alu_control,
        dut.x2,
        dut.x3
);

end


endmodule
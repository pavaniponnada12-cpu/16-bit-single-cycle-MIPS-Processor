`timescale 1ns/1ps
module MIPS_top_tb;

    reg clk;
    reg reset;
    // Top module internal signals exposed for waveform
    wire [15:0] pc_current, pc_next, instruction;
    wire [15:0] read_data1, read_data2, alu_input2;
    wire [15:0] alu_out;

    // Instantiate the top module with named ports to expose internal signals
    MIPS_top dut (
        .clk(clk),
        .reset(reset),
        .pc_current(pc_current),
        .pc_next(pc_next),
        .instruction(instruction),
        .read_data1(read_data1),
        .read_data2(read_data2),
        .alu_input2(alu_input2),
        .alu_out(alu_out)
    );
    initial begin
       
       clk = 1;
       forever #6 clk = ~clk; // 10ns clock period
    end
   
    initial begin
    // Dump signals for waveform viewing
       $dumpfile("mips_full.vcd");
       $dumpvars(0, MIPS_top_tb);
   
       // Initialize reset
       reset = 1;
       #20;
       reset = 0;
   
       // Run simulation for sufficient cycles
       repeat (20) @(posedge clk);
   
       $finish;
    end
endmodule



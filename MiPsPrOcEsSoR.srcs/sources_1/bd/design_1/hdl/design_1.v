//Copyright 1986-2016 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2016.2 (win64) Build 1577090 Thu Jun  2 16:32:40 MDT 2016
//Date        : Fri Oct 24 12:28:46 2025
//Host        : LAPTOP-ES6ILRID running 64-bit major release  (build 9200)
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=3,numReposBlks=3,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,synth_mode=Global}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
   (clk);
  input clk;

  wire [15:0]Net;
  wire [15:0]Net1;
  wire [15:0]Net2;
  wire [15:0]Net3;
  wire [15:0]Net4;
  wire [15:0]Net5;
  wire [15:0]Net6;
  wire clk_1;
  wire [15:0]vio_0_probe_out0;

  assign clk_1 = clk;
  design_1_MIPS_top_0_0 MIPS_top_0
       (.alu_input2(Net5),
        .alu_out(Net6),
        .clk(clk_1),
        .instruction(Net2),
        .pc_current(Net),
        .pc_next(Net1),
        .read_data1(Net3),
        .read_data2(Net4),
        .reset(vio_0_probe_out0[0]));
  design_1_ila_0_0 ila_0
       (.clk(clk_1),
        .probe0(Net),
        .probe1(Net1),
        .probe2(Net2),
        .probe3(Net3),
        .probe4(Net4),
        .probe5(Net5),
        .probe6(Net6));
  design_1_vio_0_0 vio_0
       (.clk(clk_1),
        .probe_in0(Net),
        .probe_in1(Net1),
        .probe_in2(Net2),
        .probe_in3(Net3),
        .probe_in4(Net4),
        .probe_in5(Net5),
        .probe_in6(Net6),
        .probe_out0(vio_0_probe_out0));
endmodule

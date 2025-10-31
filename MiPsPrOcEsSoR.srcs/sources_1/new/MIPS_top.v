`timescale 1ns / 1ps
module MIPS_top(
    input clk,
    input reset,
    output [15:0] pc_current,
    output [15:0] pc_next,
    output [15:0] instruction,
    output [15:0] read_data1, read_data2, alu_input2,
    output [15:0] alu_out
);
    wire [3:0] opcode;
    wire [3:0] alu_sel;
    wire [2:0] rs, rt, rd, func, write_reg, imm_ext, mem_data, branch_addr;
    wire [5:0] imm;
    wire zero;
    wire reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch;
    
    pc PC_inst(clk, reset, pc_next, pc_current);
    instruction_memory IM(pc_current, instruction);
    instruction_decoder ID(instruction, opcode, rs, rt, rd, func, imm);
    control_unit CU(opcode, reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch);
    register_file RF(clk, reg_write, rs, rt, write_reg, mem_to_reg ? mem_data : alu_out, read_data1, read_data2);
    sign_extend SE(imm, imm_ext);
    
    assign alu_input2 = alu_src ? imm_ext : read_data2;
    
    alu_control ALUC(opcode, func, alu_sel);
    alu ALU(read_data1, alu_input2, alu_sel, alu_out, zero);
    data_memory DM(clk, mem_read, mem_write, alu_out, read_data2, mem_data);
    branch_adder BA(pc_current, imm_ext, branch_addr);
        
    assign write_reg = reg_dst ? rd : rt;
    assign pc_next = (branch & zero) ? branch_addr : (pc_current + 16'h0002);
endmodule
    
//-------------------------------------program counter--------------------------------------------
module pc (
    input  clk,
    input  reset,
    input [15:0] pc_next,
    output reg  [15:0] pc_current
);
    always @(posedge clk) begin
        if (reset)
            pc_current <= 16'h0000;
        else if (pc_next >= 16'h0028)
            pc_current <= 16'h0000;
        else
            pc_current <= pc_next;
    end
endmodule

//-----------------------------------------instruction memory---------------------------------------
module instruction_memory(
    input [15:0] address,
    output reg [15:0] instruction
);
    reg [15:0] memory [0:19];
    initial begin
        $readmemb("C:/Users/ponnada mani/MiPsPrOcEsSoR/instructions.txt", memory);
    end
    always @(*) begin
        instruction = memory[address >> 1];
    end
endmodule

//---------------------------------instruction decoder------------------------------------------------
module instruction_decoder(
    input [15:0] instruction,
    output [3:0] opcode,
    output [2:0] rs, rt, rd, func,
    output [5:0] imm
);
    assign opcode = instruction[15:12];
    assign rs = instruction[11:9];
    assign rt = instruction[8:6];
    assign rd = instruction[5:3];
    assign func = instruction[2:0];
    assign imm = instruction[5:0];
endmodule

//---------------------------------------register file------------------------------------------------
module register_file(
    input clk, reg_write,
    input [2:0] read_reg1, read_reg2, write_reg,
    input [15:0] write_data,
    output [15:0] read_data1, read_data2
);
    reg [15:0] reg_mem [0:7];
    initial begin
        $readmemb("C:/Users/ponnada mani/MiPsPrOcEsSoR/registers.txt", reg_mem);
    end
    assign read_data1 = reg_mem[read_reg1];
    assign read_data2 = reg_mem[read_reg2];
    always @(posedge clk) begin
        if (reg_write) reg_mem[write_reg] <= write_data;
        $writememb("C:/Users/ponnada mani/MiPsPrOcEsSoR/registers.txt", reg_mem);
    end
endmodule

//----------------------------------------------ALU---------------------------------------------------
module alu(
    input [15:0] a, b,
    input [3:0] alu_sel,
    output reg [15:0] alu_out,
    output zero
);
    always @(*) begin
        case(alu_sel)
            4'b0000: alu_out = a + b;
            4'b0001: alu_out = a - b;
            4'b0010: alu_out = a & b;
            4'b0011: alu_out = a | b;
            4'b0100: alu_out = a ^ b;
            default: alu_out = 16'd0;
        endcase
    end
    assign zero = (alu_out == 16'd0);
endmodule

//---------------------------------------------alu control--------------------------------------------
module alu_control(
    input [3:0] opcode,
    input [2:0] func,
    output reg [3:0] alu_sel
);
    always @(*) begin
        case(opcode)
            4'b0000: case(func)
                3'b000: alu_sel=4'b0000;
                3'b001: alu_sel=4'b0001;
                3'b010: alu_sel=4'b0010;
                3'b011: alu_sel=4'b0011;
                3'b100: alu_sel=4'b0100;
                default: alu_sel=4'b1111;
            endcase
            default: alu_sel=4'b0000;
        endcase
    end
endmodule

//-----------------------------------------------sign extension---------------------------------------
module sign_extend(
    input [5:0] imm_in,
    output [15:0] imm_out
);
    assign imm_out = {{10{imm_in[5]}}, imm_in};
endmodule


//------------------------------------------------data memory------------------------------------------
module data_memory(
    input clk, mem_read, mem_write,
    input [15:0] address, write_data,
    output reg [15:0] read_data
);
    reg [15:0] memory [0:255];
    initial begin
        $readmemb("C:/Users/ponnada mani/MiPsPrOcEsSoR/data_memory.txt", memory);
    end
    always @(posedge clk) begin
        if (mem_write) memory[address] <= write_data;
        if (mem_read) read_data <= memory[address];
        else read_data<=16'h0000;
        $writememb("C:/Users/ponnada mani/MiPsPrOcEsSoR/data_memory.txt", memory);
    end
endmodule

//----------------------------------------------control unit--------------------------------------------
module control_unit(
    input [3:0] opcode,
    output reg reg_dst, alu_src, mem_to_reg, reg_write, mem_read, mem_write, branch
);
    always @(*) begin
        case(opcode)
            4'b0000: begin reg_dst=1; alu_src=0; mem_to_reg=0; reg_write=1; mem_read=0; mem_write=0; branch=0; end
            4'b1000: begin reg_dst=0; alu_src=1; mem_to_reg=1; reg_write=1; mem_read=1; mem_write=0; branch=0; end
            4'b1010: begin reg_dst=0; alu_src=1; mem_to_reg=0; reg_write=0; mem_read=0; mem_write=1; branch=0; end
            4'b1100: begin reg_dst=0; alu_src=0; mem_to_reg=0; reg_write=0; mem_read=0; mem_write=0; branch=1; end
            default: begin reg_dst=0; alu_src=0; mem_to_reg=0; reg_write=0; mem_read=0; mem_write=0; branch=0; end
        endcase
    end
endmodule

//----------------------------------------------------adder---------------------------------------------
module adder(a, b, out);
    input [15:0] a, b;
    output [15:0] out;
    assign out = a + b;
endmodule

//---------------------------------------------------mux------------------------------------------------
module mux2to1(a, b, sel, y);
    input [15:0] a, b;
    input sel;
    output [15:0] y;
    assign y = sel ? b : a;
endmodule
//--------------------------------------------------branch adder----------------------------------------
module branch_adder(pc_out, imm_ext, branch_addr);
    input [15:0] pc_out, imm_ext;
    output [15:0] branch_addr;
    assign branch_addr = pc_out + (imm_ext << 1);
endmodule


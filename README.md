16-bit Single-Cycle High-Performance MIPS Processor
-------------------------------------------------------------------

Introduction
-------------------------------------------------------------------

This project presents the design and implementation of a 16-bit single-cycle MIPS processor in Verilog, developed as part of an internship under the guidance of Mr. T. Vyasaraj from Cranes Varsity. The main theme this project is the processor executes instructions in a single clock cycle and supports a subset of the MIPS instruction set, including arithmetic, logical , and memory (LW, SW) operations. It features a 16-bit data path, an 8-register file, an ALU optimized with hierarchical multiplexers to minimize delays, and a control unit for instruction execution. The project was simulated and verified using Xilinx Vivado, with testbenches ensuring functional correctness. The design was synthesized and implemented on a Zynq FPGA board using Xilinx Vivado (for HDL design and FPGA synthesis) and Verilog HDL (for hardware design).

All project files, including Verilog source code, testbenches, and documentation, are hosted on Google Drive for easy access and collaboration.

Key Features of the 16-bit Single Cycle MIPS Processor
-------------------------------------------------------------------

🧩 16-bit Data Path
→ The processor handles 16-bit instructions, addresses, and data — making it compact and efficient for small embedded systems.

⚡ Single-Cycle Execution
→ Each instruction is executed in one clock cycle, improving speed and simplifying control logic.

🧠 MIPS Architecture
→ Based on Reduced Instruction Set Computer (RISC) principles — simple, fast, and easy to implement.

🔄 Instruction Types Supported
→ Supports R-type, I-type, and J-type instructions (e.g., ADD, SUB, LW, SW, BEQ, JUMP).

🗂️ Instruction Memory
→ Stores all machine code instructions and fetches them using the Program Counter (PC).

📥 Data Memory
→ Used for storing and retrieving data during execution (like for LW and SW instructions).

🧮 Arithmetic Logic Unit (ALU)
→ Performs arithmetic (add, subtract, etc.) and logic (AND, OR, NOT, etc.) operations.

🧾 Register File
→ Contains multiple 16-bit general-purpose registers for temporary data storage.

🕹️ Control Unit
→ Decodes each instruction and generates control signals for the ALU, memory, and registers.

🔄 Program Counter (PC)
→ Keeps track of the current instruction and moves to the next instruction automatically.

🧰 Simulation and Synthesis Ready
→ Designed and tested in Vivado or ModelSim for simulation and can be implemented on FPGA (Zynq board).

💾 Instruction Loading from File
→ Instructions are read from a .txt file using $readmemb — easy to modify and test different programs.

🚦 Simple Control Logic
→ The control signals are generated without microprogramming, so debugging is easier.

🔋 Low Power and Cost-Effective
→ Ideal for educational and embedded system applications requiring low resources.

🧠 Expandable Design
→ Can be easily modified into a pipelined or multi-cycle MIPS processor later.

Software
---------------------------------------------------------------------
Xilinx Vivado: Used for Verilog design, simulation, synthesis, and implementation.
Verilog Compiler: Supported by Vivado for HDL synthesis.
Simulation Tools: Vivado Simulator for running testbenches.
Operating System: Windows, Linux, and with Vivado installed.

Hardware
-----------------------------------------------------------------------
A computer with sufficient resources to run Vivado for simulation (minimum 8 GB RAM, 20 GB disk space)
Zynq FPGA board for checking the sythesis

Block Diagram
------------------------------------------------------------------------
<img width="918" height="602" alt="image" src="https://github.com/user-attachments/assets/d9c81a46-8f44-4ffd-91a9-39108487919c" />

⚙️ Pipelined Architecture
→ Convert the single-cycle design into a pipelined processor to execute multiple instructions at once and improve speed.

🧠 Multi-Cycle Operation
→ Implement each instruction in multiple smaller stages (Fetch, Decode, Execute, etc.) to reduce hardware load.

💾 Cache Memory Addition
→ Add instruction and data cache to make memory access faster and improve overall performance.

🔄 Interrupt Handling
→ Introduce an interrupt system to respond to external events in real-time.

🌐 Peripheral Interfacing
→ Connect the processor with I/O devices like LEDs, switches, and sensors for real-world FPGA applications.

Result 
-------------------------------------------------------------------------------

Successful Simulation:
The 16-bit single-cycle MIPS processor was simulated in Vivado, showing correct execution of all instructions like ADD, SUB, AND, OR, LW, SW, BEQ, and JUMP.

Program Counter Operation:
The PC correctly incremented by 2 for each instruction (e.g., 0000 → 0002 → 0004), and updated properly for branch and jump instructions.

ALU Functionality Verified:
The ALU performed arithmetic and logical operations accurately — for example, ADD (5 + 3 = 8), SUB (5 - 3 = 2), and SLT worked as expected.

Memory and Register Working:
Instruction memory fetched instructions correctly, data memory handled load/store properly, and register file updated the result registers with correct values.

FPGA Hardware Verification:
Using VIO and ILA in Vivado, the real-time signals (PC, ALU output, instruction, memory data) matched the simulation results, confirming correct hardware behavior.


























8-Bit ALU Design Using Verilog HDL
Overview
This project implements an 8-bit Arithmetic Logic Unit (ALU) using
Verilog HDL in AMD Xilinx Vivado 2018.2.

The ALU accepts two 8-bit operands (A and B) and a 3-bit opcode.
It supports eight arithmetic, bitwise-logic, and shift operations. A
zero output indicates whether the selected result is zero.

The design was synthesized and implemented for the Artix-7
XC7A100T-CSG324-1 device selected in Vivado. No physical FPGA board
was used.
ALU Operations
   Opcode  Operation     Function
   000   ADD           A + B
001   SUB           A - B
010   AND           A & B
011   OR            A \| B
100   XOR           A ^ B
101   NOT           ~A
110   Shift left    A << 1
111   Shift right   A >> 1

The output result is 8 bits wide. The zero flag is asserted when
result equals 8'b00000000.
Project Files
- alu.v --- synthesizable ALU RTL.
- test_8bit.v --- self-checking Verilog testbench.
- alu_constraints.xdc --- illustrative virtual-clock timing
  constraints used for timing analysis.
Verification
The testbench instantiates the ALU and uses a check_result task to
compare the DUT outputs against expected values. It checks both result
and zero using case equality (===), counts passes and failures, and
prints a final verification status.

The supplied testbench uses A = 5 and B = 3 and tests all eight
opcodes:

  Operation       Expected result
  ADD                           8
SUB                           2
AND                           1
OR                            7
XOR                           6
NOT               250 (8'hFA)
Shift left                   10
Shift right                   2

The captured simulation transcript reports 8 PASS, 0 FAIL and
ALU VERIFICATION SUCCESSFUL.

Note: these eight test cases all produce nonzero results. The testbench
computes and checks the zero flag for each case, but a separate test
with a zero-valued result would provide additional coverage of the
asserted-zero condition.
Synthesis and Implementation
The design was synthesized and implemented in Vivado. The synthesized
schematic shows the operation logic, opcode-controlled selection
multiplexer, and zero-detection logic.
Resource utilization
The captured Vivado utilization report shows:

  Resource     Used   Available   Utilization
  LUT            28      63,400         0.04%
I/O            28         210        13.33%

These are the resource values visible in the supplied report. The report
does not show nonzero usage for other resource categories in its
summary.
Timing Constraints and Results
The XDC file uses a virtual clock and illustrative input/output
delays:
create_clock -name virtual_clk -period 20.0

set_input_delay 2.0 -clock virtual_clk [get_ports {A[*] B[*] opcode[*]}]

set_output_delay 2.0 -clock virtual_clk [get_ports {result[*] zero}]
These constraints are for timing-analysis practice. They are not board
pin assignments or measured interface requirements. The virtual clock is
a timing reference; the ALU RTL itself has no clock input.

The captured post-implementation timing summary reports:

  Timing metric                     Result
  Worst Negative Slack (WNS)     +5.221 ns
Total Negative Slack (TNS)      0.000 ns
Worst Hold Slack (WHS)         +6.291 ns
Total Hold Slack (THS)          0.000 ns
Setup failing endpoints                0
Hold failing endpoints                 0

Vivado reports that all user-specified timing constraints are met. This
result applies to the illustrative constraints above; it should not be
interpreted as a measured maximum operating frequency or proof of
physical-board performance.
Tools
- Verilog HDL
- AMD Xilinx Vivado 2018.2
- Vivado XSim behavioral simulator
- Target device selected in Vivado: xc7a100t-csg324-1
Suggested Repository Structure
8-bit-ALU/
├── RTL/
│   └── alu.v
├── Testbench/
│   └── test_8bit.v
├── Constraints/
│   └── alu_constraints.xdc
├── Screenshots/
│   ├── RTL_Code.png
│   ├── Verification.png
│   ├── Simulation_Waveform.png
│   ├── Synthesized_Schematic.png
│   ├── Resource_Utilization.png
│   └── Timing_Summary.png
└── README.md
Learning Outcomes
This project provided practice in:
- Writing synthesizable combinational RTL in Verilog.
- Implementing arithmetic, bitwise, and shift operations.
- Creating a self-checking testbench with pass/fail reporting.
- Running behavioral simulation in Vivado.
- Inspecting a synthesized schematic.
- Reviewing FPGA resource-utilization reports.
- Applying virtual timing constraints and interpreting setup and hold
  timing reports.
Conclusion
An 8-bit ALU supporting eight operations was designed in Verilog,
simulated with a self-checking testbench, and taken through synthesis
and implementation in Vivado. The captured testbench run passed all
eight supplied operation checks, and the implementation met the
illustrative virtual-clock timing constraints.

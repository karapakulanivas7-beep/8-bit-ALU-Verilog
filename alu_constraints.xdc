# Virtual clock for timing analysis
create_clock -name virtual_clk -period 20.0

# Input delays
set_input_delay 2.0 -clock virtual_clk [get_ports {A[*] B[*] opcode[*]}]

# Output delays
set_output_delay 2.0 -clock virtual_clk [get_ports {result[*] zero}]

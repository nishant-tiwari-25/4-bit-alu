# 4-bit ALU in Verilog

Operations: ADD, SUB, AND, OR

## Tools
Verilator, Icarus Verilog, GTKWave, Yosys

## Run
    iverilog -o alu.out rtl/alu.v tb/alu_tb.v
    mkdir -p sim
    vvp alu.out# 4-bit ALU in Verilog (ADD, SUB, AND, OR)

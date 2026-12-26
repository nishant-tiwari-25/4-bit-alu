# 🔢 4-bit ALU in Verilog

My first RTL project, built with open-source tools on an ARM64 laptop.

## ⚙️ Operations
| op | Operation |
|----|-----------|
| 00 | ADD |
| 01 | SUB |
| 10 | AND |
| 11 | OR |

## 🛠️ Flow
Verilator → Icarus Verilog → GTKWave → Yosys

## ✅ Sample results
| a | b | op | y | carry |
|---|---|----|---|-------|
| 7 | 5 | ADD | 12 | 0 |
| 9 | 8 | ADD | 1 | 1 (overflow) |
| 3 | 5 | SUB | 14 | 1 (borrow) |

Synthesis: 74 generic cells

## ▶️ Run it
```
mkdir -p sim
iverilog -o sim/alu.out rtl/alu.v tb/alu_tb.v
vvp sim/alu.out
```

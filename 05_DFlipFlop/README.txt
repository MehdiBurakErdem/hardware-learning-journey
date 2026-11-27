01 - D Flip-Flop

Files:
- DFlipFlop.v: 1-bit D Flip-Flop hardware module.
- DFlipFlop_tb.v: Simulation testbench.

Run in MSYS2 UCRT64 terminal from this folder:

iverilog -g2012 -o sim.out DFlipFlop.v DFlipFlop_tb.v
vvp sim.out
gtkwave DFlipFlop.vcd

Expected behavior:
- When reset is high at a rising clock edge, Q becomes 0.
- When reset is low, Q captures D at the rising clock edge.
- Changes on D between rising clock edges do not immediately change Q.

Reset is synchronous and active-high in this example.

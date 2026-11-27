`timescale 1ns/1ps

module DFlipFlop_tb;

    reg clk;
    reg reset;
    reg D;
    wire Q;

    DFlipFlop uut (
        .clk(clk),
        .reset(reset),
        .D(D),
        .Q(Q)
    );

    // Clock period = 10 ns
    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("DFlipFlop.vcd");
        $dumpvars(0, DFlipFlop_tb);
    end

    initial begin
        reset = 1'b1;
        D = 1'b0;

        @(posedge clk); //Clock yükselen kenar
        #1;
        $display("RESET active | Q=%b (expected 0)", Q);

        @(negedge clk); //Clock düşen kenar
        reset = 1'b0;
        D = 1'b1;

        @(posedge clk);
        #1;
        $display("D=1 after rising edge | Q=%b (expected 1)", Q);

        // Change D between clock edges: Q must remain unchanged.
        @(negedge clk);
        D = 1'b0;
        #1;
        $display("Before next rising edge | Q=%b (expected still 1)", Q);

        @(posedge clk);
        #1;
        $display("After next rising edge | Q=%b (expected 0)", Q);

        @(negedge clk);
        reset = 1'b1;
        @(posedge clk);
        #1;
        $display("Reset active again | Q=%b (expected 0)", Q);

        $finish;
    end

endmodule

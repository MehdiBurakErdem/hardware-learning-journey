`timescale 1ns/1ps

module Register8Bit_tb;

    reg        clk;
    reg        reset;
    reg  [7:0] D; 
    wire [7:0] Q;
    reg enable;

    // Test edilen gerçek donanım modülü
    Register8Bit uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .D(D),
        .Q(Q)
    );

    // Simülasyon clock'u: her 5 ns'de bir terslenir (10 ns periyot)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("Register8Bit.vcd");
        $dumpvars(0, Register8Bit_tb);

        // Başlangıç değerleri
        reset = 1'b1;
        D     = 8'b10101010;
        enable = 1'b0;

        // İlk yükselen kenarda reset Q'yu sıfırlar
        @(posedge clk);
        #1;
        $display("RESET aktif | D=%b Q=%b", D, Q);

        // Yükselen kenardan uzakta girişleri değiştir
        @(negedge clk);
        reset = 1'b0;
        D     = 8'b10110100;
        #1;
        $display("Clock dusuk  | D=%b Q=%b (Q eski degerde kalmali)", D, Q);

        // Sonraki yükselen kenarda yeni veri saklanır
        @(posedge clk);
        #1;
        $display("Clock yuksek | D=%b Q=%b (Q, D'yi yakaladi)", D, Q);

        // Clock düşükken D'yi tekrar değiştir; Q değişmemeli
        @(negedge clk);
        D = 8'b01010101;
        enable = 1;
        #1;
        $display("D degisti    | D=%b Q=%b (Q degismemeli)", D, Q);

        // Sonraki yükselen kenarda yeni değer Q'ya aktarılır
        @(posedge clk);
        #1;
        $display("Yeni kenar   | D=%b Q=%b", D, Q);

        //**
        // Clock düşükken D'yi tekrar değiştirdik
        @(negedge clk);
        D = 8'b01010101;
        enable = 0;
        #1;
        $display("D degisti    | D=%b Q=%b (Q degismemeli)", D, Q);

        // Burada yeni değer Q'ya aktarılırması gerekirdi ama enable 0 bu yuzden aktarılmıyor
        @(posedge clk);
        #1;
        $display("Yeni kenar   | D=%b Q=%b  | Degişmedi cunku enable biti 0", D, Q);
        //**

        // Reset'i tekrar aktif et; sonraki yükselen kenarda Q sıfırlanır
        @(negedge clk);
        reset = 1'b1;
        #1;
        $display("Reset verildi| D=%b Q=%b (kenar bekleniyor)", D, Q);

        @(posedge clk);
        #1;
        $display("Reset kenari | D=%b Q=%b (Q sifirlandi)", D, Q);

        $finish;
    end

endmodule

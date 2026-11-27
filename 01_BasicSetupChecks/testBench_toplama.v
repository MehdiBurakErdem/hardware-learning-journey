module testBench_toplama;

    reg [7:0] A;
    reg [7:0] B;
    wire [7:0] Sonuc;

    Toplama initialInTestEnvironment (
        .A(A),
        .B(B),
        .result(Sonuc)
    );

    initial begin

        A = 8'd6;
        B = 8'd9;

        #10;

        $display("A = %d", A);
        $display("B = %d", B);
        $display("Sonuc = %d", Sonuc);

        $finish;
    end

endmodule
//test ortamının oluturdugu sinyaller reg, wire de sonucnu anlıp aktarmak için.
//FGPA yuklerken bu dosyayı kullanmıyoruz çunku b utest için.

//sim.out oluştutup erleyip yani terminal üzerinden bunu çalıştırıablirisin 1->> $ iverilog -o sim.out toplama.v testBench_toplama.v 2->> $ vvp sim.out
//vyea extension paket indirdik buradan da yapabilrisn sağda run testbench deyip ilgili file seçip derlediğinde,  .run verilg derlenmiş dosyayı atar ve otomatik çalıştırır.

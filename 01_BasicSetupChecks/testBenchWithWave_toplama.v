module testBenchWithWave_toplama;

    reg [7:0] A;
    reg [7:0] B;
    wire [7:0] Sonuc;

    Toplama initialInTestEnvironment (
        .A(A),
        .B(B),
        .result(Sonuc)
    );

    initial begin

        $dumpfile("wave.vcd"); //simülasyon sinyallerini kaydedeceğimiz dosya 
        $dumpvars(0, testBenchWithWave_toplama); // hangi alanı kayıt altına aldığını belirlemek

        A = 8'd6;
        B = 8'd9;
        #10;

        A = 8'd20;
        B = 8'd30;
        #10;

        A = 8'd255;
        B = 8'd1;
        #10;

        $finish;
    end
//Birinci initial: Giriş değerlerini değiştiriyor ve zaman yönetimi yapıyor.
    
    initial begin
        $monitor("Time=%0t | A=%d | B=%d | Sonuc=%d",
                  $time, A, B, Sonuc);  //display tek sefer yazdırır ama monitor sinyallerde/değerlerde değişiklik olduğunda tetiklenir ve yazar.
    end
//İkinci initial: Sinyallerdeki değişiklikleri izleyip ekrana yazdırıyor.
//İkisi de simülasyonun 0 zamanında başlatılır ve birbirinden bağımsız ilerler.

endmodule


//Birde dalgalara 
//Bu da hediye sona kadar gelenler için :)) ikisini de derle ve arlarında ki farkı bul bakalım İPUCU -----> PC
module main_tb;

    reg clk;
    reg reset;

    // Test edilecek ana işlemci
    main uut (
        .clk(clk),
        .reset(reset)
    );

    // Clock üretimi
    always #5 clk = ~clk;

    initial begin

        // Başlangıç değerleri
        clk   = 1'b0;
        reset = 1'b1;

        // Reset'i uygula
        #10;
        reset = 1'b0;

        // İşlemcinin çalışmasını bekle
        #100;

        // Simülasyonu bitir
        $finish;

    end

    // Sinyalleri terminalde gözlemle
    initial begin
        $monitor(
            "Time=%0t | PC=%0d | Instruction=%h",
            $time,
            uut.pc_address,
            uut.instruction
        );
    end

    // Dalga formu dosyası
    initial begin
        $dumpfile("mini_bilgisayar8.vcd");
        $dumpvars(0, main_tb);
    end

endmodule

//iverilog -g2012 -o sim.out ProgramCounter.v InstructionROM.v ControlUnit.v Register8Bit.v Decoder3to8.v Mux8to1_8bit.v RegisterFile.v ALU.v main.v main_testbrench2.v

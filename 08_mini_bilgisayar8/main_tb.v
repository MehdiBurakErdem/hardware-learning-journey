`timescale 1ns/1ps
//Hatayı bul, kendin bulursan ne ala                                            İPUCU ----> pek de hata sayılmaz ama A B nerede nedir? :)) ben buldum sen de bulursun eğer güzelce buraya kadar geldiysen.     ---------------------------------> Bulamadın mı ------------------------------------------> biraz daha bak uğraş ---------------------------------------------------> Dostum register değerli 0 başta bu yuzden evet ilgili registere gidiyor bunu gtkwave de tespit etttım control unitden gerekli adresden gerekli kodlar da geliyor topla diyor, alu da topluyor falan herşey tamam ama neyi topluyor register3(A) de ki 00 değeri ile register4(B) deki 00 değerini sonuç 0 :)) 
//Gerekli eklemeleri yap bakalım kod mantıgı anlaşılmış mı. 
module main_tb;
    reg clk;
    reg reset;
    wire [3:0] pc_address;
    wire [15:0] instruction;
    wire [7:0] alu_result;

    main uut (
        .clk(clk),
        .reset(reset),
        .pc_address(pc_address),
        .instruction(instruction),
        .alu_result(alu_result)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("mini_bilgisayar8.vcd");
        $dumpvars(0, main_tb);

        reset = 1'b1;
        #12;
        reset = 1'b0;

        repeat (8) begin
            @(posedge clk);
            #1;
            $display("PC=%h INSTRUCTION=%h ALU_RESULT=%h", pc_address, instruction, alu_result);
        end

        $finish;
    end
endmodule

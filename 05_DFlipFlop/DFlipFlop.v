// 1-bit D Flip-Flop with synchronous active-high reset
module DFlipFlop (
    input  wire clk,
    input  wire reset,
    input  wire D,
    output reg  Q
);
//Burada assign yok bağlantıyı always ile yapıyoruz ve q değerini değiştirebiliyoruz

    always @(posedge clk) begin //@ olay, belirtilen olay gerçekleşirse begin
        if (reset)
            Q <= 1'b0;
        else
            Q <= D;
    end

endmodule
//Her yükselen clock kenarında reset kontrol edilir;
 // reset aktifse Q sıfırlanır, değilse D'nin değeri Q'ya kaydedilir.
// 8-bit synchronous register
module Register8Bit (
    input  wire       clk,
    input  wire       reset,
    input  wire [7:0] D, //bize 8 bitlik bir veri yolu (bus) oluşturuyor
    output reg  [7:0] Q,
    input wire enable //**Yeni eklendi,sebep aşağıda, enable için eklenen yeni satırlara ** koyacağım :)
);

    always @(posedge clk) begin
        if (reset)
            Q <= 8'b00000000;
        else if (enable)    //** enable kontrollu yapmamız gerekir, zaten decoder da belirli bir register(8bitlikflipflop) enable 1 bit gelir artık bunun üzerinde değişim yapabilrisin demek olur. Olmadıgı senaryoyu dusunursek hangi registere birşey yazılacağını anlamayız.
            Q <= D;
    end

endmodule

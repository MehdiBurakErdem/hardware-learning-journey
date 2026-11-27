module Decoder3to8 (
    input  wire       enable,
    input  wire [2:0] select,
    output reg  [7:0] out
);
    always @(*) begin
        out = 8'b00000000;
        if (enable) begin
            out[select] = 1'b1;   //Farkettiysen registerfile de ki decoder dan farklı, bu kısa hali verilog select[101] -> select[5] diye yorumluyor bu yuzden boyle kullanıyoruz.
        end
    end
endmodule

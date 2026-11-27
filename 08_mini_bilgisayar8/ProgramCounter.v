module ProgramCounter (
    input  wire       clk,
    input  wire       reset,
    output reg  [3:0] address
);
    always @(posedge clk) begin
        if (reset)
            address <= 4'b0000;
        else
            address <= address + 1'b1;
    end
endmodule
//temel görevi adresi saklamaktır.
module Register8Bit (
    input  wire       clk,
    input  wire       reset,
    input  wire       enable,
    input  wire [7:0] D,
    output reg  [7:0] Q
);

    always @(posedge clk) begin
        if (reset) begin
            Q <= 8'b00000000;
        end
        else if (enable) begin
            Q <= D;
        end
    end

endmodule

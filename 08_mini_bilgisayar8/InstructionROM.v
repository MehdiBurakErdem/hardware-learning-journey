module InstructionROM (
    input  wire [3:0]  address,
    output reg  [15:0] instruction
);
    always @(*) begin
        case (address)
            4'h0: instruction = 16'h1650;
            4'h1: instruction = 16'h28D0;
            default: instruction = 16'h0000;
        endcase
    end
endmodule

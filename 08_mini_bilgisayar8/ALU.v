// Matches the Logisim ALU: 8-bit adder/subtractor and 4:1 MUX.
// MUX index 1 selects addition; index 2 selects subtraction.
// Indices 0 and 3 are intentionally unused and return zero.
module ALU (
    input  wire [7:0] A,
    input  wire [7:0] B,
    input  wire [1:0] ALUOp,
    output reg  [7:0] Result
);
    wire [7:0] add_result;
    wire [7:0] subtract_result;

    assign add_result      = A + B;
    assign subtract_result = A - B;

    always @(*) begin
        case (ALUOp)
            2'b01: Result = add_result;       // MUX input 1
            2'b10: Result = subtract_result;  // MUX input 2
            default: Result = 8'b00000000;    // MUX inputs 0 and 3 unused
        endcase
    end
endmodule

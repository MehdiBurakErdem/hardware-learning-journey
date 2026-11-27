module Mux8to1_8bit (
    input  wire [7:0] in0, in1, in2, in3,
    input  wire [7:0] in4, in5, in6, in7,
    input  wire [2:0] select,
    output reg  [7:0] out
);
    always @(*) begin
        case (select)
            3'd0: out = in0;
            3'd1: out = in1;
            3'd2: out = in2;
            3'd3: out = in3;
            3'd4: out = in4;
            3'd5: out = in5;
            3'd6: out = in6;
            3'd7: out = in7;
            default: out = 8'h00;
        endcase
    end
endmodule

// Logisim ROM: addr/data 4 3; contents: 0 5 6
// Bit 2 = RegWrite, bits [1:0] = ALUOp.
module ControlUnit (
    input  wire [3:0] opcode,
    output wire [1:0] ALUOp,
    output wire       RegWrite
);
    reg [2:0] control_word;

    always @(*) begin
        case (opcode) //Unutma adres romda ki adres değeri opcode..
            4'h0: control_word = 3'b000; //yazmasak da aynı sonuç gelecek 000 gelir ama bunu bilinçli boş bıraktığımızı demek için belirttik
            4'h1: control_word = 3'b101; // Devre de ROM address 1 de 5 sayısı yazıyor, bu 5 sayısı da 101 olarak 1 write 01 add olarak gidiyor opcode da ki karşılığı bu
            4'h2: control_word = 3'b110; // ROM address 2 -> decimal 6: SUB + write
            default: control_word = 3'b000;
        endcase
    end

    assign RegWrite = control_word[2];
    assign ALUOp    = control_word[1:0];
endmodule

// 8-bit mini CPU adapted from the supplied mini_bilgisayar8.circ.
// Instruction layout inferred from the Logisim splitter:
// [15:12] opcode, [11:9] destination, [8:6] source A,
// [5:3] source B, [2:0] unused/reserved.
module main (
    input wire clk,
    input wire reset,
    output wire [3:0] pc_address,
    output wire [15:0] instruction,
    output wire [7:0] alu_result
);
    wire [3:0] opcode;
    wire [2:0] write_address;
    wire [2:0] read_address1;
    wire [2:0] read_address2;
    wire [7:0] read_data1;
    wire [7:0] read_data2;
    wire [1:0] alu_op;
    wire reg_write;

    ProgramCounter pc (
        .clk(clk), .reset(reset), .address(pc_address)
    );

    InstructionROM program_rom (
        .address(pc_address), .instruction(instruction)
    );

    assign opcode       = instruction[15:12];
    assign write_address = instruction[11:9];
    assign read_address1 = instruction[8:6];
    assign read_address2 = instruction[5:3];

    ControlUnit control_unit (
        .opcode(opcode), .ALUOp(alu_op), .RegWrite(reg_write)
    );

    RegisterFile registers (
        .clk(clk),
        .reset(reset),
        .write_enable(reg_write),
        .write_address(write_address),
        .write_data(alu_result),
        .read_address1(read_address1),
        .read_address2(read_address2),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    ALU alu (
        .A(read_data1), .B(read_data2),
        .ALUOp(alu_op), .Result(alu_result)
    );
endmodule

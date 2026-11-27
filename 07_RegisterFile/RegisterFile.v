module RegisterFile (
    input  wire       clk,
    input  wire       reset,
    input  wire       write_enable,
    input  wire [2:0] write_address,
    input  wire [7:0] write_data,
    input  wire [2:0] read_address1,
    input  wire [2:0] read_address2,
    output wire [7:0] read_data1,
    output wire [7:0] read_data2
); //dışdan gelen veya giden bağlantılar burada

    wire [7:0] register_enable;

    wire [7:0] q0;
    wire [7:0] q1;
    wire [7:0] q2;
    wire [7:0] q3;
    wire [7:0] q4;
    wire [7:0] q5;
    wire [7:0] q6;
    wire [7:0] q7;

    Decoder3to8 decoder (
        .enable(write_enable),
        .select(write_address),
        .out(register_enable)
    );

    Register8Bit r0 (
        .clk(clk),
        .reset(reset),
        .enable(register_enable[0]),
        .D(write_data),
        .Q(q0)
    );

    Register8Bit r1 (
        .clk(clk),
        .reset(reset),
        .enable(register_enable[1]),
        .D(write_data),
        .Q(q1)
    );

    Register8Bit r2 (
        .clk(clk),
        .reset(reset),
        .enable(register_enable[2]),
        .D(write_data),
        .Q(q2)
    );

    Register8Bit r3 (
        .clk(clk),
        .reset(reset),
        .enable(register_enable[3]),
        .D(write_data),
        .Q(q3)
    );

    Register8Bit r4 (
        .clk(clk),
        .reset(reset),
        .enable(register_enable[4]),
        .D(write_data),
        .Q(q4)
    );

    Register8Bit r5 (
        .clk(clk),
        .reset(reset),
        .enable(register_enable[5]),
        .D(write_data),
        .Q(q5)
    );

    Register8Bit r6 (
        .clk(clk),
        .reset(reset),
        .enable(register_enable[6]),
        .D(write_data),
        .Q(q6)
    );

    Register8Bit r7 (
        .clk(clk),
        .reset(reset),
        .enable(register_enable[7]),
        .D(write_data),
        .Q(q7)
    );

    Mux8to1_8bit mux1 (
        .select(read_address1),
        .in0(q0),
        .in1(q1),
        .in2(q2),
        .in3(q3),
        .in4(q4),
        .in5(q5),
        .in6(q6),
        .in7(q7),
        .out(read_data1)
    );

    Mux8to1_8bit mux2 (
        .select(read_address2),
        .in0(q0),
        .in1(q1),
        .in2(q2),
        .in3(q3),
        .in4(q4),
        .in5(q5),
        .in6(q6),
        .in7(q7),
        .out(read_data2)
    );

endmodule

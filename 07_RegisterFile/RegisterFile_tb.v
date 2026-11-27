//KARIŞTIRMA! burada yeni bir RegisterFile tasarlamıyoruz. Önceden tasarladığımız modülü test ortamına yerleştiriyoruz.
`timescale 1ns/1ps 

module RegisterFile_tb;

    reg         clk;
    reg         reset;
    reg         write_enable;
    reg  [2:0]  write_address;
    reg  [2:0]  read_address1;
    reg  [2:0]  read_address2;
    reg  [7:0]  write_data;

    wire [7:0]  read_data1;
    wire [7:0]  read_data2;

    RegisterFile uut (
        .clk(clk),
        .reset(reset),
        .write_enable(write_enable),
        .write_address(write_address),
        .write_data(write_data),
        .read_address1(read_address1),
        .read_address2(read_address2),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    // Testbench clock: 10 ns period
    initial begin
        clk = 1'b0;
    end

    always begin
        #5 clk = ~clk;
    end

    initial begin
        $dumpfile("RegisterFile.vcd");
        $dumpvars(0, RegisterFile_tb);

        // Initial values
        reset         = 1'b1;
        write_enable  = 1'b0;
        write_address = 3'b000;
        write_data    = 8'b00000000;
        read_address1 = 3'b000;
        read_address2 = 3'b000;

        // Apply reset on a rising clock edge
        @(posedge clk);
        #1;
        $display("Reset tamamlandi.");

        // Write 10101010 to R3
        @(negedge clk);
        reset         = 1'b0;
        write_enable  = 1'b1;
        write_address = 3'b011;
        write_data    = 8'b10101010;

        @(posedge clk);
        #1;
        read_address1 = 3'b011;
        #1;
        $display("R3'e yazildi: %b", read_data1);

        // Write 01010101 to R5
        @(negedge clk);
        write_address = 3'b101;
        write_data    = 8'b01010101;

        @(posedge clk);
        #1;

        // Read R3 and R5 through two independent read ports
        @(negedge clk);
        write_enable  = 1'b0;
        read_address1 = 3'b011;
        read_address2 = 3'b101;
        #1;
        $display("Iki porttan okuma: R3=%b, R5=%b", read_data1, read_data2);

        // Swap the read addresses
        read_address1 = 3'b101;
        read_address2 = 3'b011;
        #1;
        $display("Adresler degisti: Port1=%b, Port2=%b", read_data1, read_data2);

        // Attempt a write while write_enable is low
        @(negedge clk);
        write_address = 3'b011;
        write_data    = 8'b11110000;
        write_enable  = 1'b0;

        @(posedge clk);
        #1;
        read_address1 = 3'b011;
        #1;
        $display("Yazma kapali, R3 korunuyor: %b", read_data1);

        $finish;
    end

endmodule

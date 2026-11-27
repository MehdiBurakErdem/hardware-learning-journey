module TestAndGate;
    reg A;
    reg B;
    wire result;


    AndGate initialinside(
        .A(A),  //Modülün A girişini testbench'teki A sinyaline bağlıyoruz.
        .B(B),
        .result(result)
    );

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, initialinside);

        A = 0;
        B = 0;
        #5;

        A = 0;
        B = 1;
        #5;

        A = 1;
        B = 0;
        #5;

        A = 1;
        B = 1;
        #5;
        
        //$display("A= %d", A);
        //$display("B= %d", B);
        //$display("Result= %d", result);

        $finish;
    end

    initial begin
        $monitor("Time: %0t, A & B -> %d & %d, Result-> %d", $time, A, B, result);
    end
    
endmodule
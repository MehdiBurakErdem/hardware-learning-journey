module XorRest;

    reg A;
    reg B;
    wire result;

    Xor initialinsideee(
        .A(A),
        .B(B),
        .result(result)
    );

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, initialinsideee);

        A = 0;
        B = 0;
        #10; 
        
        B = 1;
        #10; 

        A = 1;
        B = 0;
        #10; 

        B = 1;
        #10; 

        $finish;
    end

    initial begin
        $monitor("Time: %0t, A ^ B -> %d ^ %d, Result-> %d", $time, A, B, result);
    end
    
endmodule
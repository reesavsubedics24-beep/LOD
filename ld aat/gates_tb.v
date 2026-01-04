`timescale 1ns/1ps

module testbench;
    reg S, R;
    wire Q, Qbar;

    gates uut (
        .S(S),
        .R(R),
        .Q(Q),
        .Qbar(Qbar)
    );

    initial begin
        $dumpfile("rs_latch.vcd");
        $dumpvars(0, testbench);

        $monitor("T=%0t | S=%b R=%b | Q=%b Qbar=%b",
                  $time, S, R, Q, Qbar);

        S = 0; R = 0;  #20;
        S = 1; R = 0;  #20;
        S = 0; R = 0;  #20;
        S = 0; R = 1;  #20;
        S = 0; R = 0;  #20;
        S = 1; R = 1;  #20;

        $finish;
    end
endmodule

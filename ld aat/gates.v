module gates (
    input  wire S,
    input  wire R,
    output reg  Q,
    output wire Qbar
);

    always @(*) begin
        if (S && !R)
            Q <= 1'b1;      // SET
        else if (!S && R)
            Q <= 1'b0;      // RESET
        else if (S && R)
            Q <= 1'bx;      // INVALID
        // else: S=0, R=0 → HOLD (latch keeps value)
    end

    assign Qbar = ~Q;

endmodule

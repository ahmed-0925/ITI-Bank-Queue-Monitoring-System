module Edge_Detector(ph, out, clk, rset);
    input ph, clk, rset;
    wire Q;
    output out; // Changed from 'output reg' to 'output' to fix assignment syntax error

    D_ff ff0(ph, clk, Q, rset);

    assign out = Q & !(ph);

endmodule
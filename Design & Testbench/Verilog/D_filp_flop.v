module D_ff(d, clk, q, reset);
    input d, clk, reset;
    output reg q;

    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 1'b0;
        else 
            q <= d;
    end
endmodule
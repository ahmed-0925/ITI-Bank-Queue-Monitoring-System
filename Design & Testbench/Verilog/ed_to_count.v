module ed_to_count(
    input bpc,fpc,
    input clk,reset,
    output [2:0]pc
);

wire b_out,f_out;
Edge_Detector b_ed(bph,b_out,clk,reset);
Edge_Detector f_ed(fph,f_out,clk,reset);
Control_Counter cc(clk,reset,f_out,b_out,pc);
endmodule


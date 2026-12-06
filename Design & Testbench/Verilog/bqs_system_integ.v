module bqs_system(
    input clk, reset,
    input frontphotocell, backphotocell,
    input [2:0] tellers,

    output [1:0] Tc,
    output front_ed_out, back_ed_out,
    output [4:0] Adderss,
    output [3:0] data1, data0,
    output [2:0] pc,
    output fullalarm, emptyalarm,
    output fullflag, emptyflag,
    output [6:0] Sevensegmentout_count, Sevensegmentout_time0, Sevensegmentout_time1 //---three displays: one for the counter, two for the waiting time  
);

    assign Adderss = {pc, Tc}; //---adderss for the rom 
    assign Tc = tellers[2] + tellers[1] + tellers[0]; //---sum of tellers 

    Edge_Detector front_ed(frontphotocell, front_ed_out, clk, reset);

    Edge_Detector back_ed(backphotocell, back_ed_out, clk, reset);

    Control_Counter up_down_cc(clk, reset, front_ed_out, back_ed_out, pc);

    rom_for_wait_time rom(pc, reset, Tc, data0, data1);

    E_F_flags empty_full_f(reset, pc, fullflag, emptyflag);

    E_F_alarm empty_full_a(reset, back_ed_out, front_ed_out, pc, emptyalarm, fullalarm);

    BCD_Dec BCD_D_c({1'b0, pc}, Sevensegmentout_count);

    BCD_Dec BCD_D_t1(data1, Sevensegmentout_time1);

    BCD_Dec BCD_D_t0(data0, Sevensegmentout_time0);

endmodule
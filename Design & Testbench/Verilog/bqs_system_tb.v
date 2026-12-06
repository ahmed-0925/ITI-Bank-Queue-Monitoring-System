`timescale 1ns/1ps
module bqs_system_tb();
    reg clk, reset;
    reg frontphotocell, backphotocell;
    reg [2:0] tellers;

    wire [4:0] Adderss;
    wire [1:0] Tc;
    wire front_ed_out, back_ed_out;
    wire [3:0] data0, data1;
    wire [2:0] pc;
    wire fullalarm, emptyalarm;
    wire fullflag, emptyflag;
    wire [6:0] Sevensegmentout_count, Sevensegmentout_time0, Sevensegmentout_time1;

    bqs_system uut(
        .clk(clk),
        .reset(reset),
        .frontphotocell(frontphotocell),
        .backphotocell(backphotocell), 
        .tellers(tellers), 
        .Tc(Tc),
        .front_ed_out(front_ed_out),
        .back_ed_out(back_ed_out),
        .data1(data1),
        .data0(data0),
        .Adderss(Adderss),
        .pc(pc), 
        .fullflag(fullflag), 
        .emptyflag(emptyflag), 
        .fullalarm(fullalarm), 
        .emptyalarm(emptyalarm),
        .Sevensegmentout_count(Sevensegmentout_count),
        .Sevensegmentout_time0(Sevensegmentout_time0),
        .Sevensegmentout_time1(Sevensegmentout_time1)
    );
 
    always #1 clk = !clk; 
    //---clk generatation

    integer i, j;
    
    initial begin
        $display("-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------");
        $display("| time |clk|reset|frontphotocell|backphotocell|tellers| pc |fullalarm|emptyalarm|fullflag|emptyflag| Tc |front_ed_out|back_ed_out|data1data0|Address| Sevensegmentout_count | Sevensegmentout_time0 | Sevensegmentout_time1 |");
        $display("-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------");

        $monitor("| %4d | %b |  %b  |      %b       |      %b      |  %03b  | %2d |    %b    |    %b     |   %b    |    %b    | %2d |     %b      |     %b     |   %2d%2d   |  %2d   |        %07b        |        %07b        |        %07b        |",
                 $time, clk, reset, frontphotocell, backphotocell, tellers, pc, fullalarm, emptyalarm, fullflag, emptyflag, Tc, front_ed_out, back_ed_out, data1, data0, Adderss, Sevensegmentout_count, Sevensegmentout_time0, Sevensegmentout_time1);
    
        clk = 0; #0;
        
        tellers = 3'b0; #0;
        
        frontphotocell = 0; #0;
        
        backphotocell = 0; #0; 

        i = 0; j = 0; #0;	
        //---initializing	

        reset = 1; #0;
        //---reseting the system before testing 

        reset = 0; #1;
        
        while(i < 15) begin
            i = i + 1;
            tellers = tellers + 3'b001;
            backphotocell = !backphotocell; #2;
        end
        //---testing full alarm,flag  with the waiting time 

        backphotocell = 0; #2; 
           
        j = 16;

        while(j > 0) begin
            j = j - 1;
            tellers = tellers + 3'b001;
            frontphotocell = !frontphotocell; #2;
        end
        //---testing empty alarm,flag  with the waiting time 

        frontphotocell = 0; #1;
    end
endmodule
module rom_for_wait_time(
    input [2:0] Pc,
    input reset,
    input [1:0] Tc,
    output reg [3:0] data0, data1
);

    wire [4:0] Address; 
    reg [7:0] rom [0:31];
    
    initial $readmemb("wait_time_table.txt", rom);

    assign Address = {Pc, Tc};

    always @(*) begin
        if (reset) begin
            {data1, data0} = 8'b00000000;
            //---a reset for the data if necssery. 
        end else begin
            {data1, data0} = rom[Address]; 
            //---dats is displayed depending on the counter state & tellers.
        end
    end

endmodule
module E_F_flags(reset, Pc, ff, ef);
    input reset;
    input [2:0] Pc;
    output reg ff, ef;
    parameter Full = 3'b111;

    always @(*) begin
        if (reset) begin
            {ff, ef} = 2'b00; 
            //---reset for the flags in nesscary cases. 
        end else begin 
            ff = (Pc != Full) ? 0 : 1; 
            //---full flag indcates that the queue is full and won't accpect any costumer for the time being.
            
            ef = !ff; 
            //---empty flag indcates that the queue still accpect costumers for the time being.
        end
    end
endmodule
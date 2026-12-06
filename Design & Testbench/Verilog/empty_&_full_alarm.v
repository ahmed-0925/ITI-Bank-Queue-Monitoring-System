module E_F_alarm(reset, bpc, fpc, Pc, e_alarm, f_alarm);
    input [2:0] Pc;
    input bpc, fpc, reset;
    output reg e_alarm, f_alarm;

    always @(*) begin
        if (reset) begin
            {e_alarm, f_alarm} = 2'b00; 
            //---reset for the alarms in nesscary cases.
        end else begin 
            case({Pc, fpc, bpc})
                5'b00010: {e_alarm, f_alarm} = 2'b10;
                //---empty_alarm triggers in case of a person leaves to the teller and the queue becomes empty.   
                
                5'b11101: {e_alarm, f_alarm} = 2'b01;
                //---full alarm triggers in case of a person enters a full queue.
                
                default: {e_alarm, f_alarm} = 2'b00;
            endcase
        end
    end
endmodule
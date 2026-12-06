module Control_Counter(clk, rset, fpc, bpc, pc);
    input clk, rset, fpc, bpc;
    output reg [2:0] pc;
    
    parameter Back = 2'b10,
              Front = 2'b01;
            
    always @(posedge clk or posedge rset) begin
        if (rset) begin
            pc <= 3'b0;
        end else begin 
            case({bpc, fpc})
                Front: begin
                    if (pc != 3'b000)
                        pc <= pc - 3'b001;
                    else 
                        pc <= pc;
                end

                Back: begin
                    if (pc != 3'b111)
                        pc <= pc + 3'b001;
                    else
                        pc <= pc;
                end

                default: begin
                    pc <= pc;
                end
            endcase
        end
    end
endmodule
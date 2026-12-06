module BCD_Dec(BCD_in, BCD_out);
    input [3:0] BCD_in;
    output reg [6:0] BCD_out;

    always @(*) begin
        case(BCD_in)
            4'd0: BCD_out = 7'b1111110;
            4'd1: BCD_out = 7'b0110000;
            4'd2: BCD_out = 7'b1101101;
            4'd3: BCD_out = 7'b1111001;
            4'd4: BCD_out = 7'b0110011;
            4'd5: BCD_out = 7'b1011011;
            4'd6: BCD_out = 7'b1011111;
            4'd7: BCD_out = 7'b1110000;
            4'd8: BCD_out = 7'b1111111;
            4'd9: BCD_out = 7'b1111011;
            default: BCD_out = 7'b0000000;
        endcase
    end
endmodule
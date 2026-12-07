module bcd_to_7seg (
    input  logic [3:0] bcd,
    output logic [6:0] s_seg
);

    always_comb begin
        case (bcd)
            4'd0: s_seg = 7'b1000000;
            4'd1: s_seg = 7'b1111001;
            4'd2: s_seg = 7'b0100100;
            4'd3: s_seg = 7'b0110000;
            4'd4: s_seg = 7'b0011001;
            4'd5: s_seg = 7'b0010010;
            4'd6: s_seg = 7'b0000010;
            4'd7: s_seg = 7'b1111000;
            4'd8: s_seg = 7'b0000000;
            4'd9: s_seg = 7'b0010000;

            default: s_seg = 7'b1111111;
        endcase
    end

endmodule

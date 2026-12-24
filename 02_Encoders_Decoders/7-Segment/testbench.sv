module tb_bcd_to_7seg;

    logic [3:0] bcd;
  logic [6:0] s_seg;

    logic [6:0] expected;

    integer i;
    integer errors;

    bcd_to_7segment DUT (
        .bcd (bcd),
      .s_seg (s_seg)
    );

    function automatic logic [6:0] reference_model(input logic [3:0] digit);
        begin
            case (digit)
                4'd0: reference_model = 7'b1000000;
                4'd1: reference_model = 7'b1111001;
                4'd2: reference_model = 7'b0100100;
                4'd3: reference_model = 7'b0110000;
                4'd4: reference_model = 7'b0011001;
                4'd5: reference_model = 7'b0010010;
                4'd6: reference_model = 7'b0000010;
                4'd7: reference_model = 7'b1111000;
                4'd8: reference_model = 7'b0000000;
                4'd9: reference_model = 7'b0010000;

                default: reference_model = 7'b1111111;
            endcase
        end
    endfunction

    initial begin

        errors = 0;

        $display("--------------------------------------");
        $display("BCD TO SEVEN SEGMENT TEST STARTED");
        $display("--------------------------------------");

        for (i = 0; i < 16; i = i + 1) begin

            bcd = i;
            expected = reference_model(bcd);

            #10;

          if (s_seg !== expected) begin
                $display("FAIL | BCD=%0d | Expected=%b | Actual=%b",
                         bcd, expected, s_seg);
                errors = errors + 1;
            end
            else begin
                $display("PASS | BCD=%0d | SEG=%b",
                         bcd, s_seg);
            end

        end

        $display("--------------------------------------");

        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("TEST FAILED | Errors=%0d", errors);

        $display("--------------------------------------");

        $finish;

    end

endmodule

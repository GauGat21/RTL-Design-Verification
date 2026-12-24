
module tb_barrel_shifter_8bit;

    logic [7:0] din;
    logic [2:0] shift;
    logic       dir;
    logic [7:0] dout;

    logic [7:0] expected;

    integer i, j, k;
    integer test_count;

    barrel_shifter_8_bit dut (
        .din(din),
        .shift(shift),
        .dir(dir),
      .dout(dout)
    );

    initial begin

        test_count = 0;

        for (i = 0; i < 256; i = i + 1) begin
            for (j = 0; j < 8; j = j + 1) begin
                for (k = 0; k < 2; k = k + 1) begin

                    din  = i;
                    shift = j;
                    dir       = k;

                    if (dir == 1'b0)
                        expected = din >> shift;
                    else
                        expected = din << shift;

                    #1;

                    test_count = test_count + 1;

                  if (dout !== expected) begin
                        $display("FAIL!");
                        $display("Input=%b Shift=%0d Dir=%b",
                                  din, shift, dir);
                        $display("Expected=%b Actual=%b",
                                  expected, dout);
                        $fatal;
                    end

                end
            end
        end

        $display("--------------------------------");
        $display("ALL TESTS PASSED");
        $display("Total test cases = %0d", test_count);
        $display("--------------------------------");

        $finish;
    end

endmodule

module barrel_shifter_8_bit(
  input logic [7:0]din,
  input logic [2:0]shift,
  input logic dir,
  output logic [7:0]dout
);
  
  logic [7:0] stage1,stage2;
  
  //1st Stage
  always_comb begin
    if(dir)begin
      if(shift[0])
        stage1 = din << 1;
      else
        stage1 = din;
    end
    else begin
      if(shift[0])
        stage1 = din >> 1;
      else
        stage1 = din;
    end
  end
  
  //2nd Stage
  always_comb begin
    if(dir)begin
      if(shift[1])
        stage2 = stage1 << 2;
      else
        stage2 = stage1;
    end
    else begin
      if(shift[1])
        stage2 = stage1 >> 2;
      else
        stage2 = stage1;
    end
  end
    //3rd Stage
  always_comb begin
    if(dir)begin
      if(shift[2])
        dout = stage2 << 4;
      else
        dout = stage2;
    end
    else begin
      if(shift[2])
        dout = stage2 >> 4;
      else
        dout = stage2;
    end
  end
  
  
endmodule

module main;
  genvar g;
  for(g = 8; g != 1; g >>= 1) begin : q
    localparam int value = g;
  end
  p: assert property (q[4].value == 4);
endmodule

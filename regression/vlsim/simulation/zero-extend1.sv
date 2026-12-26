module top;
  reg signed [7:0] s;
  reg [15:0] u;
  initial begin
    s = -1;
    u = s + 16'd0;
    $display("-1 + 16'd0 = %d", u);
    s = -128;
    u = s + 16'd0;
    $display("-128 + 16'd0 = %d", u);
    s = 5;
    u = s + 16'd0;
    $display("5 + 16'd0 = %d", u);
  end
endmodule

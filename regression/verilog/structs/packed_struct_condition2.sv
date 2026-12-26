module main(input clk, input e, input [1:0] a);

  typedef struct packed { logic h; logic l; } st;
  typedef union packed { logic [1:0] v; st s; } un;

  st z;
  un u;
  logic [1:0][0:0] p;
  assign z = a;
  assign u = a;
  assign p = a;

  implication: assert property (@(posedge clk) (z -> e) == (a == 0 || e));
  iff_op: assert property (@(posedge clk) (z <-> e) == ((a != 0) == e));
  unknown:
    assert property (@(posedge clk) (1'bx && z) === (a == 0 ? 1'b0 : 1'bx));
  in_sequence: assert property (@(posedge clk) a != 0 |-> z);
  in_property: assert property (@(posedge clk) a == 0 or z);
  union_in_property: assert property (@(posedge clk) a == 0 or u);
  array_in_property: assert property (@(posedge clk) a == 0 or p);

endmodule

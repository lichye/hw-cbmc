module main(input [1:0] v, input a);

  // A multi-bit four-valued vector is true when it has a known 1 bit,
  // not only when bit 0 is set (1800-2017 11.4.7).
  p0: assert final ((!(1'b1 ? v : 2'b0x)) === (v == 0 ? 1'b1 : 1'b0));
  p1: assert final (((1'b1 ? v : 2'b0x) -> a) === (v == 0 || a ? 1'b1 : 1'b0));
  p2: assert final
    (((1'b1 ? v : 2'b0x) <-> a) === ((v != 0) == a ? 1'b1 : 1'b0));

  // A vector with a known 1 bit and an x bit is true.
  p3: assert final ((!2'b1x) === 1'b0);
  p4: assert final ((2'b1x <-> 1'b1) === 1'b1);
  p5: assert final ((2'b0x -> 1'b1) === 1'b1 && (1'b0 -> 2'b0x) === 1'b1);

endmodule

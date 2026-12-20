default Order dec
$include <prelude.sail>

enum E = {A, B, C, D, F, G}

register R : bits(8)

// Matches on integer, enum and bitvector literals, with guards, repeated
// literals and a default case.
val int_case : int -> bits(8)

function int_case(n) = match n {
  0 => 0x00,
  1 => R,
  2 if R == 0x01 => 0x22,
  2 => 0x02,
  3 => 0x03,
  1 => 0x11,
  4 => 0x04,
  _ => 0xFF,
}

val range_case : range(0, 31) -> bits(8)

function range_case(n) = match n {
  0 => 0x00,
  1 => 0x01,
  2 => 0x02,
  3 => 0x03,
  4 => 0x04,
  x => get_slice_int(8, x, 0),
}

val enum_case : E -> int

function enum_case(e) = match e {
  A => 1,
  B => 2,
  C if R == 0x01 => 30,
  C => 3,
  D => 4,
  F => 5,
  _ => 6,
}

val bits_case : bits(4) -> int

function bits_case(b) = match b {
  0x0 => 0,
  0x1 => 1,
  0x2 => 2,
  0x3 => 3,
  0xF => 15,
  _ => 99,
}

val main : unit -> unit

function main() = {
  R = 0x01;
  foreach (i from -1 to 6) {
    print_bits("int_case = ", int_case(i))
  };
  R = 0x00;
  print_bits("int_case(2) = ", int_case(2));
  foreach (i from 0 to 6) {
    print_bits("range_case = ", range_case(i))
  };
  print_int("enum_case(A) = ", enum_case(A));
  print_int("enum_case(C) = ", enum_case(C));
  R = 0x01;
  print_int("enum_case(C) = ", enum_case(C));
  print_int("enum_case(F) = ", enum_case(F));
  print_int("enum_case(G) = ", enum_case(G));
  print_int("bits_case(0x3) = ", bits_case(0x3));
  print_int("bits_case(0xF) = ", bits_case(0xF));
  print_int("bits_case(0x7) = ", bits_case(0x7))
}

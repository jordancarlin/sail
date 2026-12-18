default Order dec
$include <prelude.sail>

struct S = { a : bits(64), b : bits(64), c : bits(64), d : bits(64), e : bits(64), f : bits(64), g : bits(64), h : bits(64), i : bits(64) }

register R : S
register C : bool

// The return slot of a large struct is a register that the function reads.
val f : unit -> S
function f() = {
  var s : S = R;
  s.a = R.b;
  s.b = R.a;
  s
}

val f2 : unit -> S
function f2() = if C then { var s : S = R; s.a = R.b; s.b = R.a; s } else R

val main : unit -> unit
function main() = {
  C = true;
  R = struct { a = 0x0000000000000001, b = 0x0000000000000002, c = sail_zeros(64), d = sail_zeros(64), e = sail_zeros(64), f = sail_zeros(64), g = sail_zeros(64), h = sail_zeros(64), i = sail_zeros(64) };
  R = f();
  print_bits("f a=", R.a); print_bits("f b=", R.b);
  R = f2();
  print_bits("f2 a=", R.a); print_bits("f2 b=", R.b)
}

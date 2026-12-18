default Order dec
$include <prelude.sail>

struct S = { a : bits(64), b : bits(64) }

register R : S
register C : bool

// Write a register through a reference to a value that reads the register.
val h : unit -> unit
function h() = {
  let p : register(S) = ref R;
  (*p) = if C then { var s : S = R; s.a = R.b; s.b = R.a; s } else R
}

val main : unit -> unit
function main() = {
  C = true;
  R = struct { a = 0x0000000000000001, b = 0x0000000000000002 };
  h();
  print_bits("h a=", R.a); print_bits("h b=", R.b)
}

default Order dec
$include <prelude.sail>
$include <exception_basic.sail>

struct S = { a : bits(64), b : bits(64), c : bits(64), d : bits(64), e : bits(64), f : bits(64), g : bits(64), h : bits(64), i : bits(64) }

register C : bool

val fail_if : bool -> unit
function fail_if(b) = if b then throw(Exception())

// A function writes its large struct result and then throws.
val f : unit -> S
function f() = {
  var s : S = struct { a = 0x0000000000000005, b = sail_zeros(64), c = sail_zeros(64), d = sail_zeros(64), e = sail_zeros(64), f = sail_zeros(64), g = sail_zeros(64), h = sail_zeros(64), i = sail_zeros(64) };
  fail_if(C);
  s.b = 0x0000000000000006;
  s
}

val main : unit -> unit
function main() = {
  C = true;
  var x : S = struct { a = 0x0000000000000001, b = 0x0000000000000002, c = sail_zeros(64), d = sail_zeros(64), e = sail_zeros(64), f = sail_zeros(64), g = sail_zeros(64), h = sail_zeros(64), i = sail_zeros(64) };
  try { x = f() } catch { _ => print_endline("caught") };
  print_bits("x.a=", x.a)
}

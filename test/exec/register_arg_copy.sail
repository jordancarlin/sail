default Order dec

$include <prelude.sail>

// A register of a heap type, passed to a function that changes the
// register. The argument must keep the value from the time of the call.

register S : string = ""
register V : vector(2, string) = ["a", "b"]
register I : int = 0
register B : bits(128) = sail_zeros(128)

struct P = {
  name : string,
  n : int,
}

register R : P = struct { name = "", n = 0 }

val set_s : unit -> unit

function set_s() = S = "new string, longer than the old one"

val use_s : string -> unit

function use_s(s) = {
  set_s();
  print_endline(concat_str("s = ", s))
}

val use_v : vector(2, string) -> unit

function use_v(v) = {
  let copy = V;
  V[0] = "changed";
  V = ["c", "d"];
  print_endline(concat_str("v[0] = ", v[0]));
  print_endline(concat_str("copy[0] = ", copy[0]))
}

val use_i : int -> unit

function use_i(i) = {
  I = 1;
  print_int("i = ", i)
}

val set_by_ref : register(bits(128)) -> unit

function set_by_ref(r) = (*r) = 0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF

val use_b : bits(128) -> unit

function use_b(b) = {
  set_by_ref(ref B);
  print_bits("b = ", b)
}

val use_name : string -> unit

function use_name(name) = {
  R = struct { name = "other", n = 1 };
  print_endline(concat_str("name = ", name))
}

val main : unit -> unit

function main() = {
  S = concat_str("old ", "value");
  use_s(S);
  V = ["one", "two"];
  use_v(V);
  I = 2 ^ 70 + 3;
  use_i(I);
  B = 0x0123456789ABCDEF0123456789ABCDEF;
  use_b(B);
  R = struct { name = concat_str("first ", "name"), n = 2 ^ 70 };
  use_name(R.name)
}

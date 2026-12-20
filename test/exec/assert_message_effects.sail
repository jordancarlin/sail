default Order dec
$include <prelude.sail>

register COUNT : int = 0

// A message with a side effect is built even when the assertion holds.
val msg : unit -> string

function msg() = {
    COUNT = COUNT + 1;
    "message"
}

val main : unit -> unit

function main() = {
    let x : bits(8) = 0x12;
    assert(x == 0x12, concat_str("bad x ", bits_str(x)));
    assert(true, msg());
    assert(x == 0x12, msg());
    print_int("count = ", COUNT)
}

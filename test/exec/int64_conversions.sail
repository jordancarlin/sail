default Order dec
$include <prelude.sail>

// unsigned and signed of bitvectors of at most 64 bits, with a result that
// fits in a 64-bit integer. Covers fixed and run-time lengths.

val conv_signed : forall 'n, 0 < 'n <= 64. bits('n) -> unit

function conv_signed(v) = print_int("signed = ", signed(v))

val conv_unsigned : forall 'n, 0 < 'n <= 63. bits('n) -> unit

function conv_unsigned(v) = print_int("unsigned = ", unsigned(v))

val main : unit -> unit

function main() = {
    // Run-time lengths.
    conv_signed(0b0);
    conv_signed(0b1);
    conv_signed(0x7FFFFFFFFFFFFFFF[62 .. 0]);
    conv_signed(0x4000000000000000[62 .. 0]);
    conv_signed(0x8000000000000000);
    conv_signed(0xFFFFFFFFFFFFFFFE);
    conv_unsigned(0b1);
    conv_unsigned(0x7FFFFFFFFFFFFFFF[62 .. 0]);
    // Fixed lengths.
    let a : bits(1) = 0b1;
    print_int("signed a = ", signed(a));
    print_int("unsigned a = ", unsigned(a));
    let b : bits(63) = 0x4000000000000001[62 .. 0];
    print_int("signed b = ", signed(b));
    print_int("unsigned b = ", unsigned(b));
    let c : bits(64) = 0x8000000000000001;
    print_int("signed c = ", signed(c));
    let d : bits(12) = 0x801;
    print_int("signed d = ", signed(d));
    print_int("unsigned d = ", unsigned(d))
}

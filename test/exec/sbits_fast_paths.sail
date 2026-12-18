default Order dec
$include <prelude.sail>

// Operations on bitvectors of at most 64 bits with a run-time length or
// run-time bounds: zeros, slices, slice updates, one-bit updates and shifts
// by an integer.

val zeros_var : forall 'n, 0 < 'n <= 64. int('n) -> unit

function zeros_var(n) = print_bits("zeros = ", sail_zeros(n))

val slice_var : forall 'hi 'lo, 0 <= 'lo <= 'hi < 64. (int('hi), int('lo)) -> unit

function slice_var(hi, lo) = {
    let v : bits(64) = 0xFEDCBA9876543210;
    print_bits("slice = ", v[hi .. lo])
}

val shift_int : forall 'n, 0 < 'n <= 64. (bits('n), range(0, 70)) -> unit

function shift_int(v, n) = {
    print_bits("shiftl = ", sail_shiftleft(v, n));
    print_bits("shiftr = ", sail_shiftright(v, n))
}

val shift_int16 : range(0, 70) -> unit

function shift_int16(n) = {
    let v : bits(16) = 0x8001;
    print_bits("shiftl16 = ", sail_shiftleft(v, n));
    print_bits("shiftr16 = ", sail_shiftright(v, n))
}

val update_var : forall 'n 'hi 'lo, 0 <= 'lo <= 'hi < 'n <= 64. (bits('n), int('hi), int('lo), bits('hi - 'lo + 1)) -> unit

function update_var(v, hi, lo, s) = print_bits("update = ", [v with hi .. lo = s])

val update_fixed : forall 'hi 'lo, 0 <= 'lo <= 'hi < 32. (int('hi), int('lo), bits('hi - 'lo + 1)) -> unit

function update_fixed(hi, lo, s) = {
    let v : bits(32) = 0xFFFFFFFF;
    print_bits("update32 = ", [v with hi .. lo = s])
}

val update_bit : forall 'n 'i, 0 <= 'i < 'n <= 64. (bits('n), int('i), bit) -> unit

function update_bit(v, i, b) = print_bits("bit = ", [v with i = b])

val main : unit -> unit

function main() = {
    zeros_var(1);
    zeros_var(64);
    slice_var(63, 0);
    slice_var(11, 4);
    slice_var(62, 62);
    shift_int(0x8001, 1);
    shift_int(0x8001, 15);
    shift_int(0x8001, 16);
    shift_int(0xFFFFFFFFFFFFFFFF, 63);
    shift_int(0xFFFFFFFFFFFFFFFF, 64);
    shift_int(0b101, 70);
    shift_int16(3);
    shift_int16(16);
    update_var(0x0000, 11, 4, 0xAB);
    update_var(0xFFFFFFFFFFFFFFFF, 63, 0, 0x0123456789ABCDEF);
    update_var(0xFFFFFFFFFFFFFFFF, 63, 60, 0x0);
    update_fixed(7, 0, 0x00);
    update_fixed(31, 28, 0x5);
    update_bit(0x00, 7, bitone);
    update_bit(0xFF, 0, bitzero);
    update_bit(0x0000000000000000, 63, bitone)
}

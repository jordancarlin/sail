default Order dec
$include <prelude.sail>

type xlen : Int = config arch.xlen

constraint xlen in {32, 64}

$iftarget c cpp
$c_in_main sail_config_set_file("abstract_c_values.json");
$c_in_main_post sail_config_cleanup();
$else
$option --config ../exec/abstract_c_values.json
$endif

// Abstract types used in integer and bitvector operations.
val main : unit -> unit

function main() = {
    print_int("xlen - 1 = ", sizeof(xlen) - 1);
    print_int("2 * xlen = ", 2 * sizeof(xlen));
    let z : bits(xlen) = sail_zeros(sizeof(xlen));
    print_bits("zeros = ", z);
    let s : bits(xlen) = sail_sign_extend(0x8, sizeof(xlen));
    print_bits("sign_extend = ", s);
    print_bits("truncate = ", truncate(0x0123456789ABCDEF, sizeof(xlen)));
    print_endline(if sizeof(xlen) == 32 then "xlen is 32" else "xlen is 64")
}

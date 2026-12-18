default Order dec

type bits('n) = bitvector('n)

$[sv_module { stdout = true }]
val print_bits = pure "print_bits" : forall 'n. (string, bits('n)) -> unit

val sail_zeros = pure {
  lean: "BitVec.zero",
  _: "zeros" }: forall 'n, 'n >= 0. int('n) -> bits('n)

val not_vec = pure {
  lem: "not_vec",
  coq: "not_vec",
  lean: "Complement.complement",
  _: "not_bits"
} : forall 'n. bits('n) -> bits('n)

// The C backend finds sail_ones from its body, not from its name.
val sail_ones : forall 'n, 'n >= 0. int('n) -> bits('n)

function sail_ones(n) = sail_zeros(n)

val my_ones : forall 'n, 'n >= 0. int('n) -> bits('n)

function my_ones(n) = not_vec(sail_zeros(n))

val test : forall 'n, 0 <= 'n <= 64. int('n) -> unit

function test(n) = {
    print_bits("sail_ones = ", sail_ones(n));
    print_bits("my_ones = ", my_ones(n))
}

val main : unit -> unit

function main() = {
    test(8);
    test(64)
}

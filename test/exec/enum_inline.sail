default Order dec
$include <prelude.sail>

// The C backend inlines calls f(C) of a function that matches on its enum
// parameter. Check nested calls, guards, a wildcard case, a case body
// that uses a register defined after an earlier caller, and case bodies
// that use names that a caller can shadow.

enum ext = { A, B, C, D, E }

val early : unit -> bool

val enabled : ext -> bool

// Defined before the register that enabled(D) reads.
val first : unit -> bool

function first() = enabled(D)

val supported : ext -> bool

function supported(e) = match e {
    A => true,
    B => false,
    C => true,
    D => true,
    E => false,
}

register enabled_d : bool = false

function enabled(e) = match e {
    A => supported(A),
    B => supported(B) & enabled(A),
    C => supported(C) & enabled(A),
    D => supported(D) & enabled_d & enabled(C),
    E if enabled_d => true,
    _ => false,
}

val enabled_measure : ext -> int

function enabled_measure(e) = match e {
    A => 0,
    D => 2,
    _ => 1,
}

termination_measure enabled(e) = enabled_measure(e)

function early() = enabled(D)

// A case body that uses the parameter. A caller's local with the same
// name must not change the result.
val number : ext -> int

function number(e) = match e {
    A => 1,
    B => 2,
    C => 3,
    D => 4,
    E => 5,
}

val param : ext -> int

function param(e) = match e {
    A => number(e),
    B => number(e) + 10,
    _ => 0,
}

// A case body that uses a top-level let.
let k : int = 100

val toplevel : ext -> int

function toplevel(e) = match e {
    A => k,
    B => k + 1,
    _ => 0,
}

val main : unit -> unit

function main() = {
    print_endline(if enabled(A) then "A on" else "A off");
    print_endline(if enabled(B) then "B on" else "B off");
    print_endline(if enabled(C) then "C on" else "C off");
    print_endline(if enabled(D) then "D on" else "D off");
    print_endline(if early() then "early on" else "early off");
    print_endline(if first() then "first on" else "first off");
    print_endline(if enabled(E) then "E on" else "E off");
    enabled_d = true;
    print_endline(if enabled(D) then "D on" else "D off");
    print_endline(if early() then "early on" else "early off");
    print_endline(if first() then "first on" else "first off");
    print_endline(if enabled(E) then "E on" else "E off");
    let e : ext = C;
    let k : int = 5;
    print_int("param(A) = ", param(A));
    print_int("toplevel(A) = ", toplevel(A))
}

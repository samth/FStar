module RealizedType

open FStar.Attributes
module U64 = FStar.UInt64
module I32 = FStar.Int32

/// Section 142.  A *defined* type realized as a C type: the F* definition
/// is the model the proofs use (a binary64 as its bits), and the C program
/// holds a [double].  Only the two externals look inside; compiled code
/// passes values of the type around.

[@@custard_extern "double"]
noeq type cdouble = | CDouble : U64.t -> cdouble

[@@custard_extern "rt_bits"; custard_c_header "RealizedType_stubs.h"]
let bits (d: cdouble) : U64.t = match d with CDouble b -> b

[@@custard_extern "rt_of_bits"; custard_c_header "RealizedType_stubs.h"]
let of_bits (b: U64.t) : (d: cdouble { bits d == b }) = CDouble b

(* Compiled: holds a [double] in C. *)
let through (b: U64.t) : U64.t =
  let d = of_bits b in
  bits d

let main () : I32.t =
  if U64.eq (through 0x3ff0000000000000UL) 0x3ff0000000000000UL then 0l else 1l

module RealizedTypeFlag

open FStar.Attributes
module U64 = FStar.UInt64
module I32 = FStar.Int32

/// Section 142, from the command line: the Makefile passes
/// [--custard_extern_type RealizedTypeFlag.cdouble=double@RealizedType_stubs.h],
/// and the type carries no attribute.  Otherwise as RealizedType.fst: the
/// F* definition is the model, the C program holds a [double], and only the
/// two externals look inside.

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

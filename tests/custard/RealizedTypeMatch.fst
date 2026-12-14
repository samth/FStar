module RealizedTypeMatch

open FStar.Attributes
module U64 = FStar.UInt64
module I32 = FStar.Int32

/// Section 142.  A realized type has no C structure, so only externals may
/// look inside it.  Compiled code that matches on its constructor is
/// refused rather than printed as an access to a field C does not have.

[@@custard_extern "double"]
noeq type cdouble = | CDouble : U64.t -> cdouble

[@@custard_extern "rt_of_bits"; custard_c_header "RealizedType_stubs.h"]
let of_bits (b: U64.t) : cdouble = CDouble b

let peek (d: cdouble) : U64.t = match d with CDouble b -> b

let main () : I32.t =
  if U64.eq (peek (of_bits 1UL)) 1UL then 0l else 1l

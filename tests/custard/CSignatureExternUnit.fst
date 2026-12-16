module CSignatureExternUnit

open FStar.Attributes
module U64 = FStar.UInt64
module I32 = FStar.Int32

/// Section 145.  A unit parameter of an external is dropped from the C call,
/// so a C type given to it is refused like one on an erased parameter.

[@@custard_extern "cse_tick"]
assume val tick ([@@@custard_c_type "cs_ptr"] u: unit) (a: U64.t) : U64.t

let main () : I32.t = if U64.eq (tick () 1UL) 1UL then 0l else 1l

module CSignatureExternErased

open FStar.Attributes
module U64 = FStar.UInt64
module I32 = FStar.Int32

/// Section 145.  An erased parameter of an external is not a parameter of
/// the C function, so a C type given to it has nothing to apply to: refused,
/// rather than silently leaving the call at its extracted types.

[@@custard_extern "cse_pick"]
assume val pick ([@@@custard_c_type "cs_ptr"] n: Ghost.erased nat) (a: U64.t) : U64.t

let main () : I32.t = if U64.eq (pick (Ghost.hide 0) 1UL) 1UL then 0l else 1l

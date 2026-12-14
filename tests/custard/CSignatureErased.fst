module CSignatureErased

open FStar.Attributes
module U64 = FStar.UInt64
module I32 = FStar.Int32

/// Section 141.  An erased parameter does not survive to the C definition,
/// so a C type given to it has nothing to apply to: refused, rather than
/// silently leaving the signature at its extracted types.

let id ([@@@custard_c_type "cs_ptr"] n: Ghost.erased nat) (a: U64.t) : U64.t = a

let main () : I32.t = if U64.eq (id (Ghost.hide 0) 1UL) 1UL then 0l else 1l

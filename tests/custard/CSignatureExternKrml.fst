module CSignatureExternKrml

open FStar.Attributes
module U64 = FStar.UInt64
module I32 = FStar.Int32

/// Section 145.  karamel declares an external at the types it is given, so a
/// C signature of the program's own on one is refused rather than dropped.

[@@custard_extern "cse_id"; custard_c_result_type "cs_ptr"]
assume val id ([@@@custard_c_type "cs_ptr"] a: U64.t) : U64.t

let main () : I32.t = if U64.eq (id 1UL) 1UL then 0l else 1l

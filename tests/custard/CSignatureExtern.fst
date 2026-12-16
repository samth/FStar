module CSignatureExtern

open FStar.Attributes
module U64 = FStar.UInt64
module I64 = FStar.Int64
module I32 = FStar.Int32

/// Section 145.  Externals whose C signature is given rather than derived:
/// the program's own functions, taking and returning its own C types
/// ([@@@custard_c_type] on a binder, [@@custard_c_result_type] on the
/// declaration).  Each call converts its arguments to those types and the
/// result back, so no hand-written wrapper sits between the extracted code
/// and the program.  [cse_cons] and [cse_is_small] are declared by the stub
/// header; [cse_negate] has no header, so Custard declares it, at the C
/// types, and the header's own prototype must agree with that declaration.
/// [main] calls all three through the conversions, so running it checks
/// that the values survive the round trip.

[@@custard_extern "cse_cons"; custard_c_header "CSignatureExtern_stubs.h";
   custard_c_result_type "cs_ptr"]
assume val cons ([@@@custard_c_type "cs_ptr"] a: U64.t)
                ([@@@custard_c_type "cs_iptr"] n: I64.t) : U64.t

[@@custard_extern "cse_is_small"; custard_c_header "CSignatureExtern_stubs.h";
   custard_c_result_type "cs_bool"]
assume val is_small ([@@@custard_c_type "cs_ptr"] a: U64.t) : bool

(* Only the result: the parameter keeps its extracted type. *)
[@@custard_extern "cse_negate"; custard_c_result_type "cs_iptr"]
assume val negate (x: I64.t) : I64.t

let main () : I32.t =
  if is_small (cons 8UL (negate 2L)) then 0l else 1l

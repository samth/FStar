module CSignature

open FStar.Attributes
module U64 = FStar.UInt64
module I64 = FStar.Int64
module I32 = FStar.Int32

/// Section 141.  A definition whose C signature is given rather than
/// derived: parameters at C types of the program's own
/// ([@@@custard_c_type]) and the result too ([@@custard_c_result_type]).
/// The definition converts on entry and at [return]; a call from extracted
/// code converts the other way.  [main] calls both through those
/// conversions, so running it checks that the values survive the round
/// trip, and the header greps pin the prototypes.

[@@custard_extern "cs_tag"; custard_c_header "CSignature_stubs.h"]
assume val tag (x: U64.t) : U64.t

[@@custard_c_result_type "cs_ptr"]
let cons_like ([@@@custard_c_type "cs_ptr"] a: U64.t)
              ([@@@custard_c_type "cs_iptr"] n: I64.t) : U64.t =
  U64.add_mod (tag a) (FStar.Int.Cast.int64_to_uint64 n)

[@@custard_c_result_type "cs_bool"]
let is_small ([@@@custard_c_type "cs_ptr"] a: U64.t) : bool = U64.lt a 1024UL

(* Only the result: the parameter keeps its extracted type. *)
[@@custard_c_result_type "cs_iptr"]
let negate (x: I64.t{I64.v x > -1000 /\ I64.v x < 1000}) : I64.t = I64.sub 0L x

let main () : I32.t =
  if is_small (cons_like 8UL (negate 2L)) then 0l else 1l

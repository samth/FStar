module SiblingA
module U32 = FStar.UInt32

(* Section 144.  Two sibling units, neither linked against the other, whose
   interfaces both mention [Prims.bool]: a type that no unit defines in C. *)
type pair = { lo:U32.t; hi:U32.t }

let small (x:U32.t) : bool = U32.lt x 3ul

let mk (x:U32.t) : pair = { lo = x; hi = U32.add_mod x 1ul }

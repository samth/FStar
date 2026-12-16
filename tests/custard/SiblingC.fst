module SiblingC
module U32 = FStar.UInt32

(* Defines SiblingA.pair in C a second time: this unit is built without
   SiblingA's interface, so its header has its own [struct SiblingA_pair_s]. *)
let width (x:U32.t) : U32.t =
  let p = SiblingA.mk x in
  U32.sub_mod p.hi p.lo

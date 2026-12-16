module SiblingBad
module U32 = FStar.UInt32

let both (x:U32.t) : U32.t =
  if SiblingA.small x then SiblingC.width x else 0ul

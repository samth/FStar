module SiblingB
module U32 = FStar.UInt32

let big (x:U32.t) : bool = U32.gt x 3ul

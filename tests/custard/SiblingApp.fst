module SiblingApp
module I32 = FStar.Int32
open FStar.All

let main () : ML I32.t =
  if SiblingA.small 1ul && SiblingB.big 5ul && not (SiblingA.small 5ul) then 0l else 1l

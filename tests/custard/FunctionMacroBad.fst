module FunctionMacroBad

open FStar.Attributes
module U8 = FStar.UInt8

[@@ CFunctionMacro ]
let twice (x: U8.t) : U8.t = U8.add_mod x x

let main () : Int32.t =
  if U8.eq (twice 3uy) 6uy then 0l else 1l

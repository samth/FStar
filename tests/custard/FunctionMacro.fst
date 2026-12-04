module FunctionMacro

open FStar.Attributes
module U8 = FStar.UInt8

[@@ CFunctionMacro ]
let sum (left right: U8.t) : U8.t = U8.add_mod left right

[@@ CFunctionMacro ]
let below (left right: U8.t) : bool = U8.lt left right

[@@ CFunctionMacro ]
private let complement (x: U8.t) : U8.t = U8.lognot x

let main () : Int32.t =
  if below (sum 255uy 4uy) (complement 251uy) then 0l else 1l

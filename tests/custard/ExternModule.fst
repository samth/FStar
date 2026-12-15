module ExternModule

module U64 = FStar.UInt64
module I32 = FStar.Int32
module L = ExternModuleLib

/// Section 143: with [--custard_extern_module ExternModuleLib@...], uses of
/// [L.width] and [L.scale] are the header's; [twice_width] is inlined, as
/// before, and so becomes two uses of the macro.

let combined (x: U64.t) : U64.t = U64.add_mod (L.scale x) (L.twice_width ())

let main () : I32.t =
  if U64.eq (combined 1uL) 82uL && U64.eq L.width 40uL then 0l else 1l

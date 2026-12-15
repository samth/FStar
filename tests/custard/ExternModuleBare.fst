module ExternModuleBare

module U64 = FStar.UInt64
module I32 = FStar.Int32
module L = ExternModuleLib

/// Section 143: ExternModule under [--custard_extern_module ExternModuleLib@]:
/// the file that includes the unit supplies [L.width] and [L.scale], so the
/// unit neither declares them nor includes a header for them.

let combined (x: U64.t) : U64.t = U64.add_mod (L.scale x) (L.twice_width ())

let main () : I32.t =
  if U64.eq (combined 1uL) 82uL && U64.eq L.width 40uL then 0l else 1l

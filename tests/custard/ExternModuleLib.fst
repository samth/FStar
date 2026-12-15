module ExternModuleLib

module U64 = FStar.UInt64

/// Section 143: a module whose definitions the C program supplies.  The F*
/// bodies are what proofs see; ExternModule_stubs.h is what C uses, and
/// agrees with them.  [width] is a macro there, as a C header's offsetof
/// constant would be, so a copy of its definition would not even parse.

let width : U64.t = 40uL

let scale (x: U64.t) : U64.t = U64.mul_mod x 2uL

inline_for_extraction
let twice_width () : U64.t = U64.add_mod width width

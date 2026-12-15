/* Section 143: the C side of ExternModuleLib.  [width] is a macro, as an
   offsetof constant in a program's own header would be. */
#ifndef EXTERNMODULE_STUBS_H
#define EXTERNMODULE_STUBS_H
#include <stdint.h>
#define ExternModuleLib_width ((uint64_t)40)
static inline uint64_t ExternModuleLib_scale(uint64_t x) { return x * 2; }
#endif

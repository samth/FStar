/* Section 141: C types of the program's own, as a C runtime declares them
   (Chez Scheme's [ptr], [iptr] and [IBOOL] are these), and one external so
   that the generated unit includes this header. */
#ifndef CSIGNATURE_STUBS_H
#define CSIGNATURE_STUBS_H
#include <stdint.h>
typedef void *cs_ptr;
typedef long cs_iptr;
typedef int cs_bool;
static inline uint64_t cs_tag(uint64_t x) { return x; }
#endif

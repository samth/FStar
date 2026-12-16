/* Section 145: a C program's own functions at its own C types, as a C
   runtime declares them (Chez Scheme's [ptr], [iptr] and [IBOOL] are these
   types).  cse_negate is declared here at the same type Custard declares it,
   so a prototype that disagreed would not compile. */
#ifndef CSIGNATUREEXTERN_STUBS_H
#define CSIGNATUREEXTERN_STUBS_H
#include <stdint.h>
typedef void *cs_ptr;
typedef long cs_iptr;
typedef int cs_bool;
#ifdef __cplusplus
extern "C" {
#endif
static inline cs_ptr cse_cons(cs_ptr a, cs_iptr n) {
  return (cs_ptr)((uintptr_t)a + (uintptr_t)n);
}
static inline cs_bool cse_is_small(cs_ptr a) { return (uintptr_t)a < 1024 ? 2 : 0; }
cs_iptr cse_negate(int64_t x);
cs_iptr cse_negate(int64_t x) { return -x; }
#ifdef __cplusplus
}
#endif
#endif

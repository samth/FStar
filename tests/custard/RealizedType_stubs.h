/* Section 142: the C side of RealizedType.fst's binary64, a [double] the
   F* model sees as its bits. */
#ifndef REALIZEDTYPE_STUBS_H
#define REALIZEDTYPE_STUBS_H
#include <stdint.h>
#include <string.h>
static inline uint64_t rt_bits(double d) { uint64_t b; memcpy(&b, &d, sizeof b); return b; }
static inline double rt_of_bits(uint64_t b) { double d; memcpy(&d, &b, sizeof d); return d; }
#endif

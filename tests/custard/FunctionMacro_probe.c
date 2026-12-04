#ifdef TEST_KARAMEL
#include "Custard.h"
#define TEST_SUM SUM
#define TEST_BELOW BELOW
#else
#include "FunctionMacro.h"
#define TEST_SUM FUNCTIONMACRO_SUM
#define TEST_BELOW FUNCTIONMACRO_BELOW
#endif

int main(void)
{
  unsigned left = 511;
  unsigned right = 3;
  if (TEST_SUM(left++, ++right) != 3 || left != 512 || right != 4)
    return 1;

  unsigned wide = 256;
  if (!TEST_BELOW(wide, 1) ||
      2 * TEST_SUM(1 + 2, 3 + 4) != 20)
    return 2;

  return 0;
}

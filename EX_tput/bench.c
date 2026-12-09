/* EX_tput: throughput of single instructions (ex_kernel.h): MB_OP on 20 (integer) or 24 (FP/SIMD)
 * independent chains; instructions per cycle = how many units execute it. */
#include "jit_a64.h"
#include "common.h"
#include "ex_kernel.h"

int main(void) { return ex_main(1); }

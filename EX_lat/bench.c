/* EX_lat: latency of single instructions (ex_kernel.h): 48 dependent instances of MB_OP per loop
 * iteration; cycles per instance = latency. The table a simulator needs (add, mul, divides, FP, SIMD). */
#include "jit_a64.h"
#include "common.h"
#include "ex_kernel.h"

int main(void) { return ex_main(0); }

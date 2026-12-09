/* WIN_sq: store queue size. Two DRAM misses separated by N L1D-hit stores (win_kernel.h); stores
 * wait in the store queue until they retire, so the knee is the number of stores in flight. */
#include "jit_a64.h"
#include "common.h"
#include "win_kernel.h"

int main(void) { return win_main("st"); }
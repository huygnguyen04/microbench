/* WIN_lq: load queue size. Two DRAM misses separated by N independent L1D-hit loads (win_kernel.h);
 * the knee is the number of loads in flight (the two misses included). */
#include "jit_a64.h"
#include "common.h"
#include "win_kernel.h"

int main(void) { return win_main("ld"); }
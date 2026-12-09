/* WIN_rob: reorder buffer size. Two DRAM misses separated by N nops (win_kernel.h); the knee in
 * cycles per iteration against N is the number of in-flight instructions the core holds. MB_FILL=add
 * (same as WIN_prf) shows the limit when every filler also needs a physical register. */
#include "jit_a64.h"
#include "common.h"
#include "win_kernel.h"

int main(void) { return win_main("nop"); }
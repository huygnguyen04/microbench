/* WIN_prf: physical register file size. Two DRAM misses separated by N independent instructions that
 * each write a register (win_kernel.h): MB_FILL=add (default) for integer registers, fadd for FP/SIMD,
 * mov for register moves (if moves are eliminated at rename, no knee below the ROB size). The knee
 * is about the number of physical registers minus the architectural ones in use. */
#include "jit_a64.h"
#include "common.h"
#include "win_kernel.h"

int main(void) { return win_main("add"); }
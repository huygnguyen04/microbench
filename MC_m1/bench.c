// M1 version of MC (conflict misses), tuned to the M1's L1D as MC's desc.txt asks
// ("tune to your cache arch. by adding more streams"). L1D: 128 KB, 8-way, 128-byte
// lines, 128 sets, so addresses 16 KB apart share a set. Changes from MC and why:
//  1. The arrays are written (memset to 0) before ROI_BEGIN(). MC never wrote them, so
//     Linux mapped every page to the one shared zero page and the nine streams were the
//     same physical lines: no conflict at all (1 L1D miss per ROI). The loaded values
//     stay 0, as in MC.
//  2. 16 streams instead of 9 (2x the 8 ways). With real pages, MC's 9 streams over
//     8 ways gave only ~14.5% misses under Firestorm's replacement policy.
//  3. Each array is aligned to 16 KB (the way size), so all 16 map to the same sets
//     whatever order the linker places them in: each stream's 512-byte window covers
//     sets 0-3 exactly (MC relied on the .bss layout: 32 KB apart, sets 53-57).
//  4. Each stream adds into its own accumulator instead of one serial float sum. MC's
//     single chain (9 fadds x 3 cycles = 27 cycles per iteration) hid the L2 latency of
//     every miss; with 16 independent chains (3 cycles each) the loop is limited by
//     the loads, so the misses show in cycles.
//  5. The measured function is named loop (MC: loop3), so run_m1.sh disassembles it.
// The loop shape (i = 0..8191, ind = i & 127, one scalar float load per stream per
// iteration) is unchanged.
#include <stdio.h>
#include <string.h>
#include "common.h"

#define ASIZE 8192
#define STEP   128
// 16 streams arr1..arr16 (MC: arr1..arr9; MC's unused arr is dropped), each 32 KB and
// aligned to 16 KB, so every stream's window [0, 512 B) lands in sets 0-3.
#define A(k) float arr##k[ASIZE] __attribute__((aligned(16384)));
A(1) A(2) A(3) A(4) A(5) A(6) A(7) A(8) A(9) A(10) A(11) A(12) A(13) A(14) A(15) A(16)

#define ADD(k) f##k += arr##k[ind];

__attribute__ ((noinline))
float loop(int zero) {
  float f1 = 0, f2 = 0, f3 = 0, f4 = 0, f5 = 0, f6 = 0, f7 = 0, f8 = 0;
  float f9 = 0, f10 = 0, f11 = 0, f12 = 0, f13 = 0, f14 = 0, f15 = 0, f16 = 0;
  for(int i = 0; i < ASIZE; i+=1) {
    int ind=i&(STEP-1);
    ADD(1)  ADD(2)  ADD(3)  ADD(4)  ADD(5)  ADD(6)  ADD(7)  ADD(8)
    ADD(9)  ADD(10) ADD(11) ADD(12) ADD(13) ADD(14) ADD(15) ADD(16)
  }
  return f1 + f2 + f3 + f4 + f5 + f6 + f7 + f8
       + f9 + f10 + f11 + f12 + f13 + f14 + f15 + f16;
}

int main(int argc, char* argv[]) {
   argc&=10000;
   // Give every stream its own physical pages (see change 1); the values stay 0.
#define Z(k) memset(arr##k, 0, sizeof(arr##k));
   Z(1) Z(2) Z(3) Z(4) Z(5) Z(6) Z(7) Z(8) Z(9) Z(10) Z(11) Z(12) Z(13) Z(14) Z(15) Z(16)

   ROI_BEGIN();
   float f =loop(argc);
   ROI_END();
   volatile float a = f;
}

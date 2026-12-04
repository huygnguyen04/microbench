/* M1 version of MM_st (non-cache resident linked-list traversal, with stores).
 * Changed from the original MM_st, and why (the same changes as MM_m1, so the two stay a
 * matched pair that differs only in the loop body, as MM and MM_st do):
 *  - LEN 32768 -> 1048576 (1,048,577 nodes, 192 MB at the 192-byte malloc stride). The
 *    original 6 MB list fits in the M1's 12 MB L2 (and its 8 MB SLC); 192 MB is about 10x
 *    L2 + SLC, so almost every node has to come from DRAM.
 *  - main() links the nodes in a random order (seeded Fisher-Yates shuffle of the node
 *    pointers, fixed seed, so every build walks the same list), before ROI_BEGIN(). The
 *    original links them in allocation order, a constant 192-byte address stride that the
 *    M1's prefetcher follows; in random order no prefetcher can predict the next node.
 * The node struct, loop() and ITERS are unchanged. */
#include <stdio.h>
#include <stdlib.h>     /* malloc, free, rand */
#include <stdint.h>     /* uint64_t, for the shuffle's random numbers */

#include "common.h"

#define ASIZE 2048
#define STEP   128
#define ITERS    2
#define LEN  1048576    /* M1: was 32768 */

int arr[ASIZE];

//make sure struct occupies an entire cache line.
struct ll {
  int val;
  long long p1,p2,p3,p4,p5,p6,p7,p8,p9,p10;
  long long q1,q2,q3,q4,q5,q6,q7,q8,q9,q10;
  struct ll* _next;
};

__attribute__ ((noinline))
int loop(int zero,struct ll* n) {
  int t = 0,i,iter;
  for(iter=0; iter < ITERS; ++iter) {
    struct ll* cur =n;
    while(cur!=NULL) {
      //t+=cur->val;
      cur->val=7; //a tore!
      cur=cur->_next;
    }
  }
  return t;
}

/* M1: splitmix64, a fixed-seed generator for the shuffle (same list on every build). */
static uint64_t rng_state = 0x9E3779B97F4A7C15ull;
static uint64_t rng_next(void) {
  uint64_t z = (rng_state += 0x9E3779B97F4A7C15ull);
  z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9ull;
  z = (z ^ (z >> 27)) * 0x94D049BB133111EBull;
  return z ^ (z >> 31);
}

int main(int argc, char* argv[]) {
   argc&=10000;
   struct ll *n, *cur;

   int i;
   /* M1: allocate the LEN+1 nodes as the original does (one malloc each, same values),
    * but keep their addresses, shuffle them, and link them in the shuffled order. */
   struct ll **node = malloc((LEN + 1) * sizeof(struct ll*));
   for(i=0;i<=LEN;++i) {
     node[i]=malloc(sizeof(struct ll));
     node[i]->val = i<LEN ? i : 100;
   }
   for(i=LEN;i>0;--i) {              /* Fisher-Yates */
     int j = (int)(rng_next() % (uint64_t)(i + 1));
     struct ll *tmp = node[i]; node[i] = node[j]; node[j] = tmp;
   }
   n=node[0];
   for(i=0;i<LEN;++i) node[i]->_next=node[i+1];
   node[LEN]->_next=NULL;
   free(node);

   ROI_BEGIN();
   int t=loop(argc,n);
   ROI_END();

   volatile int a = t;
}

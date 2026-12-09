/* M1 version of CRm: every pass of the ROI, cold or warm, sorts the same unsorted data.
 * Changes from the original, and why:
 * 1. The original sorted randArr in place, so after one warm-up pass the counted pass sorted
 *    already-sorted data. Here randArr (the seeded input) is never written: loop() first
 *    copies its first 256 ints into work[] (memcpy, 1 KB) and then sorts work[]. So every
 *    pass sorts the same random input. The copy is inside the ROI; its cost is measured by a
 *    control built from this source with -DCOPY_ONLY (results/CRm_m1.notes.md).
 * 2. merge()'s copy-back loop ran `i <= num_elements`, one element too many, which wrote
 *    numbers[left-1] (randArr[-1] for left == 0, out of bounds). It now runs
 *    `i < num_elements`.
 * 3. work[] and temp[] are written (memset) and randArr's pages are mapped (two reads far
 *    from the first 256 ints) before ROI_BEGIN(), so the ROI takes no page fault but still
 *    reads its input cold; the ROI is a noinline loop(), so results/CRm_m1.loop.s shows the
 *    copy and the call.
 * merge(), m_sort() and mergeSort() are otherwise unchanged. */
#include <stdio.h>
#include <string.h>     /* memcpy, memset */
#include "randArr.h"
#include "common.h"

#define ASIZE 256

int temp[ASIZE];
int work[ASIZE];

void merge(int numbers[], int temp[], int left, int mid, int right)
{
  int i, left_end, num_elements, tmp_pos;

  left_end = mid - 1;
  tmp_pos = left;
  num_elements = right - left + 1;

  while ((left <= left_end) && (mid <= right))
  {
    if (numbers[left] <= numbers[mid])
    {
      temp[tmp_pos] = numbers[left];
      tmp_pos = tmp_pos + 1;
      left = left +1;
    }
    else
    {
      temp[tmp_pos] = numbers[mid];
      tmp_pos = tmp_pos + 1;
      mid = mid + 1;
    }
  }

  while (left <= left_end)
  {
    temp[tmp_pos] = numbers[left];
    left = left + 1;
    tmp_pos = tmp_pos + 1;
  }
  while (mid <= right)
  {
    temp[tmp_pos] = numbers[mid];
    mid = mid + 1;
    tmp_pos = tmp_pos + 1;
  }

  for (i=0; i < num_elements; i++)   /* M1 version: was i <= num_elements (out of bounds) */
  {
    numbers[right] = temp[right];
    right = right - 1;
  }
}


void m_sort(int numbers[], int temp[], int left, int right)
{
  int mid;

  if (right > left)
  {
    mid = (right + left) / 2;
    m_sort(numbers, temp, left, mid);
    m_sort(numbers, temp, mid+1, right);

    merge(numbers, temp, left, mid+1, right);
  }
}


__attribute__ ((noinline))
void mergeSort(int numbers[], int temp[], int array_size)
{
  m_sort(numbers, temp, 0, array_size - 1);
}

/* The ROI: copy the pristine input, then sort the copy. */
__attribute__ ((noinline))
void loop(void)
{
  memcpy(work, randArr, sizeof work);
#ifndef COPY_ONLY
  mergeSort(work, temp, ASIZE);
#endif
}

int main(int argc, char* argv[]) {
   argc&=10000;
   memset(temp, 0, sizeof temp);
   memset(work, 0, sizeof work);
   /* Map randArr's pages (16 KB, .data) before the ROI by reading two ints far from the
    * first 256, so the ROI takes no page fault but still reads its 1 KB of input cold. */
   volatile int touch = randArr[2048] + randArr[4095];
   (void)touch;
   ROI_BEGIN();
   loop();
   ROI_END();
   volatile int a = temp[argc] + work[argc];
}

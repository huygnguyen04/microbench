00000000004012c0 <loop>:
  4012c0:	adrp	x5, 4b1000 <_dl_main_map+0x80>
  4012c4:	add	x5, x5, #0x910
  4012c8:	mov	x4, #0x1                   	// #1
  4012cc:	mov	x3, #0x0                   	// #0
  4012d0:	ldp	x2, x1, [x5, #464]
  4012d4:	ldr	x16, [x5, #480]
  4012d8:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400df0 <mb_int>
bl	400df0 <mb_int>
bl	400df0 <mb_int>
bl	402620 <getenv>
bl	400df0 <mb_int>
bl	400df0 <mb_int>
bl	401240 <mb_alloc.constprop.0>
bl	401240 <mb_alloc.constprop.0>
bl	400da0 <mb_die>
bl	407900 <_IO_printf>
bl	402620 <getenv>
bl	4267c0 <strcmp>
bl	400df0 <mb_int>
bl	429ea0 <__sysconf>
bl	400df0 <mb_int>
bl	402ec0 <__getrandom>
bl	400da0 <mb_die>
bl	42b5a0 <__mmap>
bl	402620 <getenv>
bl	429ea0 <__sysconf>
bl	42b640 <__mprotect>
bl	4012e0 <__clear_cache>
bl	401d4c <_setjmp>
bl	42b540 <__ioctl>
bl	42b540 <__ioctl>
bl	4012c0 <loop>
bl	4010c8 <m1_roi_end>
bl	402f08 <strtod>
bl	400da0 <mb_die>
bl	400da0 <mb_die>
bl	400e40 <m1roi_open>
bl	417460 <_IO_new_fopen>
bl	417480 <_IO_fwrite>
bl	416de0 <_IO_new_fclose>
bl	407780 <__fprintf>
bl	400da0 <mb_die>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_CHAIN=32 MB_EVERY=3 ) ==
0000000000000000 <.data>:
   0:	d2860725 	mov	x5, #0x3039                	// #12345
   4:	f9400046 	ldr	x6, [x2]
   8:	91002042 	add	x2, x2, #0x8
   c:	9b047ca5 	mul	x5, x5, x4
  10:	9b047ca5 	mul	x5, x5, x4
  14:	9b047ca5 	mul	x5, x5, x4
  18:	9b047ca5 	mul	x5, x5, x4
  1c:	9b047ca5 	mul	x5, x5, x4
  20:	9b047ca5 	mul	x5, x5, x4
  24:	9b047ca5 	mul	x5, x5, x4
  28:	9b047ca5 	mul	x5, x5, x4
  2c:	9b047ca5 	mul	x5, x5, x4
  30:	9b047ca5 	mul	x5, x5, x4
  34:	9b047ca5 	mul	x5, x5, x4
  38:	9b047ca5 	mul	x5, x5, x4
  3c:	9b047ca5 	mul	x5, x5, x4
  40:	9b047ca5 	mul	x5, x5, x4
  44:	9b047ca5 	mul	x5, x5, x4
  48:	9b047ca5 	mul	x5, x5, x4
  4c:	9b047ca5 	mul	x5, x5, x4
  50:	9b047ca5 	mul	x5, x5, x4
  54:	9b047ca5 	mul	x5, x5, x4
  58:	9b047ca5 	mul	x5, x5, x4
  5c:	9b047ca5 	mul	x5, x5, x4
  60:	9b047ca5 	mul	x5, x5, x4
  64:	9b047ca5 	mul	x5, x5, x4
  68:	9b047ca5 	mul	x5, x5, x4
  6c:	9b047ca5 	mul	x5, x5, x4
  70:	9b047ca5 	mul	x5, x5, x4
  74:	9b047ca5 	mul	x5, x5, x4
  78:	9b047ca5 	mul	x5, x5, x4
  7c:	9b047ca5 	mul	x5, x5, x4
  80:	9b047ca5 	mul	x5, x5, x4
  84:	9b047ca5 	mul	x5, x5, x4
  88:	9b047ca5 	mul	x5, x5, x4
  8c:	8a0300a7 	and	x7, x5, x3
  90:	8b0600e7 	add	x7, x7, x6
  94:	8b0100e7 	add	x7, x7, x1
  98:	f90000e0 	str	x0, [x7]
  9c:	f9400028 	ldr	x8, [x1]
  a0:	f1000400 	subs	x0, x0, #0x1
  a4:	54fffb01 	b.ne	0x4  // b.any
  a8:	aa0803e0 	mov	x0, x8
  ac:	d65f03c0 	ret

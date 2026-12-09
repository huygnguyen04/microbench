0000000000401280 <loop>:
  401280:	adrp	x5, 4b1000 <_dl_main_map+0x90>
  401284:	add	x5, x5, #0x900
  401288:	mov	x4, #0x1                   	// #1
  40128c:	mov	x3, #0x0                   	// #0
  401290:	ldp	x2, x1, [x5, #464]
  401294:	ldr	x16, [x5, #480]
  401298:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400d60 <mb_int>
bl	400d60 <mb_int>
bl	400d60 <mb_int>
bl	400d60 <mb_int>
bl	400d60 <mb_int>
bl	401200 <mb_alloc.constprop.0>
bl	401200 <mb_alloc.constprop.0>
bl	4025e0 <getenv>
bl	422e00 <strcmp>
bl	400d60 <mb_int>
bl	426460 <__sysconf>
bl	400d60 <mb_int>
bl	402e80 <__getrandom>
bl	400da4 <mb_die>
bl	427b60 <__mmap>
bl	4025e0 <getenv>
bl	426460 <__sysconf>
bl	427c00 <__mprotect>
bl	4012a0 <__clear_cache>
bl	400e00 <m1roi_open>
bl	4002c0 <.plt+0x30>
bl	401d0c <_setjmp>
bl	427b00 <__ioctl>
bl	427b00 <__ioctl>
bl	401280 <loop>
bl	401088 <m1_roi_end>
bl	400da4 <mb_die>
bl	400da4 <mb_die>
bl	400da4 <mb_die>
bl	400e00 <m1roi_open>
bl	413ac0 <_IO_new_fopen>
bl	413ae0 <_IO_fwrite>
bl	413440 <_IO_new_fclose>
bl	403de0 <__fprintf>
bl	400da4 <mb_die>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_ITERS=16 MB_TRAIN=4096 ) ==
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
  2c:	8a0300a7 	and	x7, x5, x3
  30:	8b0600e7 	add	x7, x7, x6
  34:	8b0100e7 	add	x7, x7, x1
  38:	f90000e0 	str	x0, [x7]
  3c:	f9400028 	ldr	x8, [x1]
  40:	8a03010a 	and	x10, x8, x3
  44:	8b0a00a5 	add	x5, x5, x10
  48:	f1000400 	subs	x0, x0, #0x1
  4c:	54fffdc1 	b.ne	0x4  // b.any
  50:	aa0803e0 	mov	x0, x8
  54:	d65f03c0 	ret

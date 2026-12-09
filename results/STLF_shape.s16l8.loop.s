0000000000401300 <loop>:
  401300:	adrp	x2, 4b1000 <_dl_main_map+0x90>
  401304:	add	x2, x2, #0x900
  401308:	ldp	x1, x16, [x2, #464]
  40130c:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	402660 <getenv>
bl	400e60 <mb_int>
bl	400ea4 <mb_die>
bl	427be0 <__mmap>
bl	4002c0 <.plt+0x30>
bl	402660 <getenv>
bl	422e80 <strcmp>
bl	400e60 <mb_int>
bl	4264e0 <__sysconf>
bl	400e60 <mb_int>
bl	402f00 <__getrandom>
bl	400ea4 <mb_die>
bl	427be0 <__mmap>
bl	422e80 <strcmp>
bl	422e80 <strcmp>
bl	402660 <getenv>
bl	4264e0 <__sysconf>
bl	427c80 <__mprotect>
bl	401320 <__clear_cache>
bl	401d8c <_setjmp>
bl	427b80 <__ioctl>
bl	427b80 <__ioctl>
bl	401300 <loop>
bl	401188 <m1_roi_end>
bl	422e80 <strcmp>
bl	422e80 <strcmp>
bl	400f00 <m1roi_open>
bl	422e80 <strcmp>
bl	422e80 <strcmp>
bl	400ea4 <mb_die>
bl	400ea4 <mb_die>
bl	422e80 <strcmp>
bl	422e80 <strcmp>
bl	413b40 <_IO_new_fopen>
bl	413b60 <_IO_fwrite>
bl	4134c0 <_IO_new_fclose>
bl	403e60 <__fprintf>
bl	400ea4 <mb_die>
bl	422e80 <strcmp>
bl	422e80 <strcmp>
bl	422e80 <strcmp>
bl	422e80 <strcmp>
bl	400ea4 <mb_die>
bl	400ea4 <mb_die>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_MODE=s16l8 ) ==
0000000000000000 <.data>:
   0:	d287ff8f 	mov	x15, #0x3ffc                	// #16380
   4:	8b0101ef 	add	x15, x15, x1
   8:	d2800025 	mov	x5, #0x1                   	// #1
   c:	9e6700a5 	fmov	d5, x5
  10:	3c800025 	stur	q5, [x1]
  14:	f9400025 	ldr	x5, [x1]
  18:	9e6700a5 	fmov	d5, x5
  1c:	3c800025 	stur	q5, [x1]
  20:	f9400025 	ldr	x5, [x1]
  24:	9e6700a5 	fmov	d5, x5
  28:	3c800025 	stur	q5, [x1]
  2c:	f9400025 	ldr	x5, [x1]
  30:	9e6700a5 	fmov	d5, x5
  34:	3c800025 	stur	q5, [x1]
  38:	f9400025 	ldr	x5, [x1]
  3c:	9e6700a5 	fmov	d5, x5
  40:	3c800025 	stur	q5, [x1]
  44:	f9400025 	ldr	x5, [x1]
  48:	9e6700a5 	fmov	d5, x5
  4c:	3c800025 	stur	q5, [x1]
  50:	f9400025 	ldr	x5, [x1]
  54:	9e6700a5 	fmov	d5, x5
  58:	3c800025 	stur	q5, [x1]
  5c:	f9400025 	ldr	x5, [x1]
  60:	9e6700a5 	fmov	d5, x5
  64:	3c800025 	stur	q5, [x1]
  68:	f9400025 	ldr	x5, [x1]
  6c:	9e6700a5 	fmov	d5, x5
  70:	3c800025 	stur	q5, [x1]
  74:	f9400025 	ldr	x5, [x1]
  78:	9e6700a5 	fmov	d5, x5
  7c:	3c800025 	stur	q5, [x1]
  80:	f9400025 	ldr	x5, [x1]
  84:	9e6700a5 	fmov	d5, x5
  88:	3c800025 	stur	q5, [x1]
  8c:	f9400025 	ldr	x5, [x1]
  90:	9e6700a5 	fmov	d5, x5
  94:	3c800025 	stur	q5, [x1]
  98:	f9400025 	ldr	x5, [x1]
  9c:	9e6700a5 	fmov	d5, x5
  a0:	3c800025 	stur	q5, [x1]
  a4:	f9400025 	ldr	x5, [x1]
  a8:	9e6700a5 	fmov	d5, x5
  ac:	3c800025 	stur	q5, [x1]
  b0:	f9400025 	ldr	x5, [x1]
  b4:	9e6700a5 	fmov	d5, x5
  b8:	3c800025 	stur	q5, [x1]
  bc:	f9400025 	ldr	x5, [x1]
  c0:	9e6700a5 	fmov	d5, x5
  c4:	3c800025 	stur	q5, [x1]
  c8:	f9400025 	ldr	x5, [x1]
  cc:	f1000400 	subs	x0, x0, #0x1
  d0:	54fff9e1 	b.ne	0xc  // b.any
  d4:	aa0503e0 	mov	x0, x5
  d8:	d65f03c0 	ret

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

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_MODE=u4 ) ==
0000000000000000 <.data>:
   0:	d287ff8f 	mov	x15, #0x3ffc                	// #16380
   4:	8b0101ef 	add	x15, x15, x1
   8:	d2800025 	mov	x5, #0x1                   	// #1
   c:	f8004025 	stur	x5, [x1, #4]
  10:	f8404025 	ldur	x5, [x1, #4]
  14:	f8004025 	stur	x5, [x1, #4]
  18:	f8404025 	ldur	x5, [x1, #4]
  1c:	f8004025 	stur	x5, [x1, #4]
  20:	f8404025 	ldur	x5, [x1, #4]
  24:	f8004025 	stur	x5, [x1, #4]
  28:	f8404025 	ldur	x5, [x1, #4]
  2c:	f8004025 	stur	x5, [x1, #4]
  30:	f8404025 	ldur	x5, [x1, #4]
  34:	f8004025 	stur	x5, [x1, #4]
  38:	f8404025 	ldur	x5, [x1, #4]
  3c:	f8004025 	stur	x5, [x1, #4]
  40:	f8404025 	ldur	x5, [x1, #4]
  44:	f8004025 	stur	x5, [x1, #4]
  48:	f8404025 	ldur	x5, [x1, #4]
  4c:	f8004025 	stur	x5, [x1, #4]
  50:	f8404025 	ldur	x5, [x1, #4]
  54:	f8004025 	stur	x5, [x1, #4]
  58:	f8404025 	ldur	x5, [x1, #4]
  5c:	f8004025 	stur	x5, [x1, #4]
  60:	f8404025 	ldur	x5, [x1, #4]
  64:	f8004025 	stur	x5, [x1, #4]
  68:	f8404025 	ldur	x5, [x1, #4]
  6c:	f8004025 	stur	x5, [x1, #4]
  70:	f8404025 	ldur	x5, [x1, #4]
  74:	f8004025 	stur	x5, [x1, #4]
  78:	f8404025 	ldur	x5, [x1, #4]
  7c:	f8004025 	stur	x5, [x1, #4]
  80:	f8404025 	ldur	x5, [x1, #4]
  84:	f8004025 	stur	x5, [x1, #4]
  88:	f8404025 	ldur	x5, [x1, #4]
  8c:	f1000400 	subs	x0, x0, #0x1
  90:	54fffbe1 	b.ne	0xc  // b.any
  94:	aa0503e0 	mov	x0, x5
  98:	d65f03c0 	ret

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

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_MODE=pg ) ==
0000000000000000 <.data>:
   0:	d287ff8f 	mov	x15, #0x3ffc                	// #16380
   4:	8b0101ef 	add	x15, x15, x1
   8:	d2800025 	mov	x5, #0x1                   	// #1
   c:	f80001e5 	stur	x5, [x15]
  10:	f84001e5 	ldur	x5, [x15]
  14:	f80001e5 	stur	x5, [x15]
  18:	f84001e5 	ldur	x5, [x15]
  1c:	f80001e5 	stur	x5, [x15]
  20:	f84001e5 	ldur	x5, [x15]
  24:	f80001e5 	stur	x5, [x15]
  28:	f84001e5 	ldur	x5, [x15]
  2c:	f80001e5 	stur	x5, [x15]
  30:	f84001e5 	ldur	x5, [x15]
  34:	f80001e5 	stur	x5, [x15]
  38:	f84001e5 	ldur	x5, [x15]
  3c:	f80001e5 	stur	x5, [x15]
  40:	f84001e5 	ldur	x5, [x15]
  44:	f80001e5 	stur	x5, [x15]
  48:	f84001e5 	ldur	x5, [x15]
  4c:	f80001e5 	stur	x5, [x15]
  50:	f84001e5 	ldur	x5, [x15]
  54:	f80001e5 	stur	x5, [x15]
  58:	f84001e5 	ldur	x5, [x15]
  5c:	f80001e5 	stur	x5, [x15]
  60:	f84001e5 	ldur	x5, [x15]
  64:	f80001e5 	stur	x5, [x15]
  68:	f84001e5 	ldur	x5, [x15]
  6c:	f80001e5 	stur	x5, [x15]
  70:	f84001e5 	ldur	x5, [x15]
  74:	f80001e5 	stur	x5, [x15]
  78:	f84001e5 	ldur	x5, [x15]
  7c:	f80001e5 	stur	x5, [x15]
  80:	f84001e5 	ldur	x5, [x15]
  84:	f80001e5 	stur	x5, [x15]
  88:	f84001e5 	ldur	x5, [x15]
  8c:	f1000400 	subs	x0, x0, #0x1
  90:	54fffbe1 	b.ne	0xc  // b.any
  94:	aa0503e0 	mov	x0, x5
  98:	d65f03c0 	ret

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

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_MODE=u60 ) ==
0000000000000000 <.data>:
   0:	d287ff8f 	mov	x15, #0x3ffc                	// #16380
   4:	8b0101ef 	add	x15, x15, x1
   8:	d2800025 	mov	x5, #0x1                   	// #1
   c:	f803c025 	stur	x5, [x1, #60]
  10:	f843c025 	ldur	x5, [x1, #60]
  14:	f803c025 	stur	x5, [x1, #60]
  18:	f843c025 	ldur	x5, [x1, #60]
  1c:	f803c025 	stur	x5, [x1, #60]
  20:	f843c025 	ldur	x5, [x1, #60]
  24:	f803c025 	stur	x5, [x1, #60]
  28:	f843c025 	ldur	x5, [x1, #60]
  2c:	f803c025 	stur	x5, [x1, #60]
  30:	f843c025 	ldur	x5, [x1, #60]
  34:	f803c025 	stur	x5, [x1, #60]
  38:	f843c025 	ldur	x5, [x1, #60]
  3c:	f803c025 	stur	x5, [x1, #60]
  40:	f843c025 	ldur	x5, [x1, #60]
  44:	f803c025 	stur	x5, [x1, #60]
  48:	f843c025 	ldur	x5, [x1, #60]
  4c:	f803c025 	stur	x5, [x1, #60]
  50:	f843c025 	ldur	x5, [x1, #60]
  54:	f803c025 	stur	x5, [x1, #60]
  58:	f843c025 	ldur	x5, [x1, #60]
  5c:	f803c025 	stur	x5, [x1, #60]
  60:	f843c025 	ldur	x5, [x1, #60]
  64:	f803c025 	stur	x5, [x1, #60]
  68:	f843c025 	ldur	x5, [x1, #60]
  6c:	f803c025 	stur	x5, [x1, #60]
  70:	f843c025 	ldur	x5, [x1, #60]
  74:	f803c025 	stur	x5, [x1, #60]
  78:	f843c025 	ldur	x5, [x1, #60]
  7c:	f803c025 	stur	x5, [x1, #60]
  80:	f843c025 	ldur	x5, [x1, #60]
  84:	f803c025 	stur	x5, [x1, #60]
  88:	f843c025 	ldur	x5, [x1, #60]
  8c:	f1000400 	subs	x0, x0, #0x1
  90:	54fffbe1 	b.ne	0xc  // b.any
  94:	aa0503e0 	mov	x0, x5
  98:	d65f03c0 	ret

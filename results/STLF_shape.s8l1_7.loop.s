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

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_MODE=s8l1_7 ) ==
0000000000000000 <.data>:
   0:	d287ff8f 	mov	x15, #0x3ffc                	// #16380
   4:	8b0101ef 	add	x15, x15, x1
   8:	d2800025 	mov	x5, #0x1                   	// #1
   c:	f9000025 	str	x5, [x1]
  10:	38407025 	ldurb	w5, [x1, #7]
  14:	f9000025 	str	x5, [x1]
  18:	38407025 	ldurb	w5, [x1, #7]
  1c:	f9000025 	str	x5, [x1]
  20:	38407025 	ldurb	w5, [x1, #7]
  24:	f9000025 	str	x5, [x1]
  28:	38407025 	ldurb	w5, [x1, #7]
  2c:	f9000025 	str	x5, [x1]
  30:	38407025 	ldurb	w5, [x1, #7]
  34:	f9000025 	str	x5, [x1]
  38:	38407025 	ldurb	w5, [x1, #7]
  3c:	f9000025 	str	x5, [x1]
  40:	38407025 	ldurb	w5, [x1, #7]
  44:	f9000025 	str	x5, [x1]
  48:	38407025 	ldurb	w5, [x1, #7]
  4c:	f9000025 	str	x5, [x1]
  50:	38407025 	ldurb	w5, [x1, #7]
  54:	f9000025 	str	x5, [x1]
  58:	38407025 	ldurb	w5, [x1, #7]
  5c:	f9000025 	str	x5, [x1]
  60:	38407025 	ldurb	w5, [x1, #7]
  64:	f9000025 	str	x5, [x1]
  68:	38407025 	ldurb	w5, [x1, #7]
  6c:	f9000025 	str	x5, [x1]
  70:	38407025 	ldurb	w5, [x1, #7]
  74:	f9000025 	str	x5, [x1]
  78:	38407025 	ldurb	w5, [x1, #7]
  7c:	f9000025 	str	x5, [x1]
  80:	38407025 	ldurb	w5, [x1, #7]
  84:	f9000025 	str	x5, [x1]
  88:	38407025 	ldurb	w5, [x1, #7]
  8c:	f1000400 	subs	x0, x0, #0x1
  90:	54fffbe1 	b.ne	0xc  // b.any
  94:	aa0503e0 	mov	x0, x5
  98:	d65f03c0 	ret

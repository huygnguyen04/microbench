00000000004012c0 <loop>:
  4012c0:	adrp	x2, 4b1000 <_dl_main_map+0x90>
  4012c4:	add	x2, x2, #0x900
  4012c8:	ldp	x1, x16, [x2, #464]
  4012cc:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	402620 <getenv>
bl	400e20 <mb_int>
bl	400e64 <mb_die>
bl	427ba0 <__mmap>
bl	4002c0 <.plt+0x30>
bl	402620 <getenv>
bl	422e40 <strcmp>
bl	400e20 <mb_int>
bl	4264a0 <__sysconf>
bl	400e20 <mb_int>
bl	402ec0 <__getrandom>
bl	400e64 <mb_die>
bl	427ba0 <__mmap>
bl	402620 <getenv>
bl	4264a0 <__sysconf>
bl	427c40 <__mprotect>
bl	4012e0 <__clear_cache>
bl	401d4c <_setjmp>
bl	427b40 <__ioctl>
bl	427b40 <__ioctl>
bl	4012c0 <loop>
bl	401148 <m1_roi_end>
bl	400ec0 <m1roi_open>
bl	422e40 <strcmp>
bl	400e64 <mb_die>
bl	400e64 <mb_die>
bl	422e40 <strcmp>
bl	422e40 <strcmp>
bl	413b00 <_IO_new_fopen>
bl	413b20 <_IO_fwrite>
bl	413480 <_IO_new_fclose>
bl	403e20 <__fprintf>
bl	400e64 <mb_die>
bl	422e40 <strcmp>
bl	422e40 <strcmp>
bl	422e40 <strcmp>
bl	400e64 <mb_die>
bl	400e64 <mb_die>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_MODE=xd ) ==
0000000000000000 <.data>:
   0:	d10103ff 	sub	sp, sp, #0x40
   4:	aa0103e5 	mov	x5, x1
   8:	f9000025 	str	x5, [x1]
   c:	fc400025 	ldur	d5, [x1]
  10:	9e6600a5 	fmov	x5, d5
  14:	f9000025 	str	x5, [x1]
  18:	fc400025 	ldur	d5, [x1]
  1c:	9e6600a5 	fmov	x5, d5
  20:	f9000025 	str	x5, [x1]
  24:	fc400025 	ldur	d5, [x1]
  28:	9e6600a5 	fmov	x5, d5
  2c:	f9000025 	str	x5, [x1]
  30:	fc400025 	ldur	d5, [x1]
  34:	9e6600a5 	fmov	x5, d5
  38:	f9000025 	str	x5, [x1]
  3c:	fc400025 	ldur	d5, [x1]
  40:	9e6600a5 	fmov	x5, d5
  44:	f9000025 	str	x5, [x1]
  48:	fc400025 	ldur	d5, [x1]
  4c:	9e6600a5 	fmov	x5, d5
  50:	f9000025 	str	x5, [x1]
  54:	fc400025 	ldur	d5, [x1]
  58:	9e6600a5 	fmov	x5, d5
  5c:	f9000025 	str	x5, [x1]
  60:	fc400025 	ldur	d5, [x1]
  64:	9e6600a5 	fmov	x5, d5
  68:	f9000025 	str	x5, [x1]
  6c:	fc400025 	ldur	d5, [x1]
  70:	9e6600a5 	fmov	x5, d5
  74:	f9000025 	str	x5, [x1]
  78:	fc400025 	ldur	d5, [x1]
  7c:	9e6600a5 	fmov	x5, d5
  80:	f9000025 	str	x5, [x1]
  84:	fc400025 	ldur	d5, [x1]
  88:	9e6600a5 	fmov	x5, d5
  8c:	f9000025 	str	x5, [x1]
  90:	fc400025 	ldur	d5, [x1]
  94:	9e6600a5 	fmov	x5, d5
  98:	f9000025 	str	x5, [x1]
  9c:	fc400025 	ldur	d5, [x1]
  a0:	9e6600a5 	fmov	x5, d5
  a4:	f9000025 	str	x5, [x1]
  a8:	fc400025 	ldur	d5, [x1]
  ac:	9e6600a5 	fmov	x5, d5
  b0:	f9000025 	str	x5, [x1]
  b4:	fc400025 	ldur	d5, [x1]
  b8:	9e6600a5 	fmov	x5, d5
  bc:	f9000025 	str	x5, [x1]
  c0:	fc400025 	ldur	d5, [x1]
  c4:	9e6600a5 	fmov	x5, d5
  c8:	f1000400 	subs	x0, x0, #0x1
  cc:	54fff9e1 	b.ne	0x8  // b.any
  d0:	910103ff 	add	sp, sp, #0x40
  d4:	aa0503e0 	mov	x0, x5
  d8:	d65f03c0 	ret

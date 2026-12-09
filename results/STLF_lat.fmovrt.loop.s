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

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_MODE=fmovrt ) ==
0000000000000000 <.data>:
   0:	d10103ff 	sub	sp, sp, #0x40
   4:	aa0103e5 	mov	x5, x1
   8:	9e6700a5 	fmov	d5, x5
   c:	9e6600a5 	fmov	x5, d5
  10:	9e6700a5 	fmov	d5, x5
  14:	9e6600a5 	fmov	x5, d5
  18:	9e6700a5 	fmov	d5, x5
  1c:	9e6600a5 	fmov	x5, d5
  20:	9e6700a5 	fmov	d5, x5
  24:	9e6600a5 	fmov	x5, d5
  28:	9e6700a5 	fmov	d5, x5
  2c:	9e6600a5 	fmov	x5, d5
  30:	9e6700a5 	fmov	d5, x5
  34:	9e6600a5 	fmov	x5, d5
  38:	9e6700a5 	fmov	d5, x5
  3c:	9e6600a5 	fmov	x5, d5
  40:	9e6700a5 	fmov	d5, x5
  44:	9e6600a5 	fmov	x5, d5
  48:	9e6700a5 	fmov	d5, x5
  4c:	9e6600a5 	fmov	x5, d5
  50:	9e6700a5 	fmov	d5, x5
  54:	9e6600a5 	fmov	x5, d5
  58:	9e6700a5 	fmov	d5, x5
  5c:	9e6600a5 	fmov	x5, d5
  60:	9e6700a5 	fmov	d5, x5
  64:	9e6600a5 	fmov	x5, d5
  68:	9e6700a5 	fmov	d5, x5
  6c:	9e6600a5 	fmov	x5, d5
  70:	9e6700a5 	fmov	d5, x5
  74:	9e6600a5 	fmov	x5, d5
  78:	9e6700a5 	fmov	d5, x5
  7c:	9e6600a5 	fmov	x5, d5
  80:	9e6700a5 	fmov	d5, x5
  84:	9e6600a5 	fmov	x5, d5
  88:	f1000400 	subs	x0, x0, #0x1
  8c:	54fffbe1 	b.ne	0x8  // b.any
  90:	910103ff 	add	sp, sp, #0x40
  94:	aa0503e0 	mov	x0, x5
  98:	d65f03c0 	ret

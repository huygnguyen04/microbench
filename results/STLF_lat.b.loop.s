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

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_MODE=b ) ==
0000000000000000 <.data>:
   0:	d10103ff 	sub	sp, sp, #0x40
   4:	aa0103e5 	mov	x5, x1
   8:	38000025 	sturb	w5, [x1]
   c:	38400025 	ldurb	w5, [x1]
  10:	38000025 	sturb	w5, [x1]
  14:	38400025 	ldurb	w5, [x1]
  18:	38000025 	sturb	w5, [x1]
  1c:	38400025 	ldurb	w5, [x1]
  20:	38000025 	sturb	w5, [x1]
  24:	38400025 	ldurb	w5, [x1]
  28:	38000025 	sturb	w5, [x1]
  2c:	38400025 	ldurb	w5, [x1]
  30:	38000025 	sturb	w5, [x1]
  34:	38400025 	ldurb	w5, [x1]
  38:	38000025 	sturb	w5, [x1]
  3c:	38400025 	ldurb	w5, [x1]
  40:	38000025 	sturb	w5, [x1]
  44:	38400025 	ldurb	w5, [x1]
  48:	38000025 	sturb	w5, [x1]
  4c:	38400025 	ldurb	w5, [x1]
  50:	38000025 	sturb	w5, [x1]
  54:	38400025 	ldurb	w5, [x1]
  58:	38000025 	sturb	w5, [x1]
  5c:	38400025 	ldurb	w5, [x1]
  60:	38000025 	sturb	w5, [x1]
  64:	38400025 	ldurb	w5, [x1]
  68:	38000025 	sturb	w5, [x1]
  6c:	38400025 	ldurb	w5, [x1]
  70:	38000025 	sturb	w5, [x1]
  74:	38400025 	ldurb	w5, [x1]
  78:	38000025 	sturb	w5, [x1]
  7c:	38400025 	ldurb	w5, [x1]
  80:	38000025 	sturb	w5, [x1]
  84:	38400025 	ldurb	w5, [x1]
  88:	f1000400 	subs	x0, x0, #0x1
  8c:	54fffbe1 	b.ne	0x8  // b.any
  90:	910103ff 	add	sp, sp, #0x40
  94:	aa0503e0 	mov	x0, x5
  98:	d65f03c0 	ret

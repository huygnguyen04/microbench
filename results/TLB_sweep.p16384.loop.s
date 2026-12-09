00000000004011c0 <loop>:
  4011c0:	adrp	x2, 4b1000 <_dl_main_map+0x80>
  4011c4:	add	x2, x2, #0x910
  4011c8:	lsr	x0, x0, #4
  4011cc:	ldp	x1, x16, [x2, #464]
  4011d0:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400d20 <mb_int>
bl	400d20 <mb_int>
bl	400d64 <mb_die>
bl	427aa0 <__mmap>
bl	427a80 <__madvise>
bl	4002c0 <.plt+0x30>
bl	420db0 <__libc_malloc>
bl	402520 <getenv>
bl	422d40 <strcmp>
bl	400d20 <mb_int>
bl	4263a0 <__sysconf>
bl	400d20 <mb_int>
bl	402dc0 <__getrandom>
bl	400d64 <mb_die>
bl	427aa0 <__mmap>
bl	402520 <getenv>
bl	4263a0 <__sysconf>
bl	427b40 <__mprotect>
bl	4011e0 <__clear_cache>
bl	401c4c <_setjmp>
bl	427a40 <__ioctl>
bl	427a40 <__ioctl>
bl	4011c0 <loop>
bl	401048 <m1_roi_end>
bl	400d64 <mb_die>
bl	427aa0 <__mmap>
bl	427a80 <__madvise>
bl	4002c0 <.plt+0x30>
bl	420db0 <__libc_malloc>
bl	400d64 <mb_die>
bl	400d64 <mb_die>
bl	400dc0 <m1roi_open>
bl	413a00 <_IO_new_fopen>
bl	413a20 <_IO_fwrite>
bl	413380 <_IO_new_fclose>
bl	403d20 <__fprintf>
bl	400d64 <mb_die>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_PAGES=16384 ) ==
0000000000000000 <.data>:
   0:	aa0103e5 	mov	x5, x1
   4:	f94000a5 	ldr	x5, [x5]
   8:	f94000a5 	ldr	x5, [x5]
   c:	f94000a5 	ldr	x5, [x5]
  10:	f94000a5 	ldr	x5, [x5]
  14:	f94000a5 	ldr	x5, [x5]
  18:	f94000a5 	ldr	x5, [x5]
  1c:	f94000a5 	ldr	x5, [x5]
  20:	f94000a5 	ldr	x5, [x5]
  24:	f94000a5 	ldr	x5, [x5]
  28:	f94000a5 	ldr	x5, [x5]
  2c:	f94000a5 	ldr	x5, [x5]
  30:	f94000a5 	ldr	x5, [x5]
  34:	f94000a5 	ldr	x5, [x5]
  38:	f94000a5 	ldr	x5, [x5]
  3c:	f94000a5 	ldr	x5, [x5]
  40:	f94000a5 	ldr	x5, [x5]
  44:	f1000400 	subs	x0, x0, #0x1
  48:	54fffde1 	b.ne	0x4  // b.any
  4c:	aa0503e0 	mov	x0, x5
  50:	d65f03c0 	ret

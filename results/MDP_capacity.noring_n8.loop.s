0000000000401280 <loop>:
  401280:	adrp	x3, 4b1000 <_dl_main_map+0x90>
  401284:	add	x3, x3, #0x900
  401288:	ldp	x2, x1, [x3, #464]
  40128c:	ldr	x16, [x3, #480]
  401290:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400e30 <mb_int>
bl	400e30 <mb_int>
bl	400de0 <mb_die>
bl	427b60 <__mmap>
bl	4002c0 <.plt+0x30>
bl	4025e0 <getenv>
bl	422e00 <strcmp>
bl	400e30 <mb_int>
bl	426460 <__sysconf>
bl	400e30 <mb_int>
bl	402e80 <__getrandom>
bl	400de0 <mb_die>
bl	427b60 <__mmap>
bl	400e30 <mb_int>
bl	400d20 <e_mov64>
bl	400d20 <e_mov64>
bl	4025e0 <getenv>
bl	426460 <__sysconf>
bl	427c00 <__mprotect>
bl	4012a0 <__clear_cache>
bl	401d0c <_setjmp>
bl	427b00 <__ioctl>
bl	427b00 <__ioctl>
bl	401280 <loop>
bl	40110c <m1_roi_end>
bl	400de0 <mb_die>
bl	400de0 <mb_die>
bl	400de0 <mb_die>
bl	400e80 <m1roi_open>
bl	413ac0 <_IO_new_fopen>
bl	413ae0 <_IO_fwrite>
bl	413440 <_IO_new_fclose>
bl	403de0 <__fprintf>
bl	400de0 <mb_die>
bl	400de0 <mb_die>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_ITERS=8192 MB_PAIRS=8 MB_RING=0 ) ==
0000000000000000 <.data>:
   0:	d28007ea 	mov	x10, #0x3f                  	// #63
   4:	d2800009 	mov	x9, #0x0                   	// #0
   8:	aa0103eb 	mov	x11, x1
   c:	f9400047 	ldr	x7, [x2]
  10:	f94000e7 	ldr	x7, [x7]
  14:	8b0900e7 	add	x7, x7, x9
  18:	f90000e0 	str	x0, [x7]
  1c:	f9400168 	ldr	x8, [x11]
  20:	f9400447 	ldr	x7, [x2, #8]
  24:	f94000e7 	ldr	x7, [x7]
  28:	8b0900e7 	add	x7, x7, x9
  2c:	f90000e0 	str	x0, [x7]
  30:	f9400568 	ldr	x8, [x11, #8]
  34:	f9400847 	ldr	x7, [x2, #16]
  38:	f94000e7 	ldr	x7, [x7]
  3c:	8b0900e7 	add	x7, x7, x9
  40:	f90000e0 	str	x0, [x7]
  44:	f9400968 	ldr	x8, [x11, #16]
  48:	f9400c47 	ldr	x7, [x2, #24]
  4c:	f94000e7 	ldr	x7, [x7]
  50:	8b0900e7 	add	x7, x7, x9
  54:	f90000e0 	str	x0, [x7]
  58:	f9400d68 	ldr	x8, [x11, #24]
  5c:	f9401047 	ldr	x7, [x2, #32]
  60:	f94000e7 	ldr	x7, [x7]
  64:	8b0900e7 	add	x7, x7, x9
  68:	f90000e0 	str	x0, [x7]
  6c:	f9401168 	ldr	x8, [x11, #32]
  70:	f9401447 	ldr	x7, [x2, #40]
  74:	f94000e7 	ldr	x7, [x7]
  78:	8b0900e7 	add	x7, x7, x9
  7c:	f90000e0 	str	x0, [x7]
  80:	f9401568 	ldr	x8, [x11, #40]
  84:	f9401847 	ldr	x7, [x2, #48]
  88:	f94000e7 	ldr	x7, [x7]
  8c:	8b0900e7 	add	x7, x7, x9
  90:	f90000e0 	str	x0, [x7]
  94:	f9401968 	ldr	x8, [x11, #48]
  98:	f9401c47 	ldr	x7, [x2, #56]
  9c:	f94000e7 	ldr	x7, [x7]
  a0:	8b0900e7 	add	x7, x7, x9
  a4:	f90000e0 	str	x0, [x7]
  a8:	f9401d68 	ldr	x8, [x11, #56]
  ac:	d280080c 	mov	x12, #0x40                  	// #64
  b0:	8b0c0129 	add	x9, x9, x12
  b4:	8a0a0129 	and	x9, x9, x10
  b8:	8b09002b 	add	x11, x1, x9
  bc:	f1000400 	subs	x0, x0, #0x1
  c0:	54fffa61 	b.ne	0xc  // b.any
  c4:	aa0803e0 	mov	x0, x8
  c8:	d65f03c0 	ret

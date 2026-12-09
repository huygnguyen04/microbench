00000000004014c0 <loop>:
  4014c0:	adrp	x2, 4b1000 <_dl_main_map+0x90>
  4014c4:	add	x2, x2, #0x900
  4014c8:	add	x1, x2, #0x1d0
  4014cc:	ldr	x16, [x2, #720]
  4014d0:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400fb0 <mb_int>
bl	400fb0 <mb_int>
bl	400fb0 <mb_int>
bl	400f60 <mb_die>
bl	400fb0 <mb_int>
bl	401000 <mb_alloc>
bl	4002c0 <.plt+0x30>
bl	402820 <getenv>
bl	423040 <strcmp>
bl	400fb0 <mb_int>
bl	4266a0 <__sysconf>
bl	400fb0 <mb_int>
bl	4030c0 <__getrandom>
bl	400f60 <mb_die>
bl	427da0 <__mmap>
bl	402820 <getenv>
bl	4266a0 <__sysconf>
bl	427e40 <__mprotect>
bl	4014e0 <__clear_cache>
bl	401f4c <_setjmp>
bl	427d40 <__ioctl>
bl	427d40 <__ioctl>
bl	4014c0 <loop>
bl	401348 <m1_roi_end>
bl	400f60 <mb_die>
bl	400f60 <mb_die>
bl	4010c0 <m1roi_open>
bl	413d00 <_IO_new_fopen>
bl	413d20 <_IO_fwrite>
bl	413680 <_IO_new_fclose>
bl	404020 <__fprintf>
bl	401000 <mb_alloc>
bl	400f60 <mb_die>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_K=28 MB_SIZE_MB=4 ) ==
0000000000000000 <.data>:
   0:	a9bf53f3 	stp	x19, x20, [sp, #-16]!
   4:	a9bf5bf5 	stp	x21, x22, [sp, #-16]!
   8:	a9bf63f7 	stp	x23, x24, [sp, #-16]!
   c:	a9bf6bf9 	stp	x25, x26, [sp, #-16]!
  10:	a9bf73fb 	stp	x27, x28, [sp, #-16]!
  14:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
  18:	f9400022 	ldr	x2, [x1]
  1c:	f9400423 	ldr	x3, [x1, #8]
  20:	f9400824 	ldr	x4, [x1, #16]
  24:	f9400c25 	ldr	x5, [x1, #24]
  28:	f9401026 	ldr	x6, [x1, #32]
  2c:	f9401427 	ldr	x7, [x1, #40]
  30:	f9401828 	ldr	x8, [x1, #48]
  34:	f9401c29 	ldr	x9, [x1, #56]
  38:	f940202a 	ldr	x10, [x1, #64]
  3c:	f940242b 	ldr	x11, [x1, #72]
  40:	f940282c 	ldr	x12, [x1, #80]
  44:	f9402c2d 	ldr	x13, [x1, #88]
  48:	f940302e 	ldr	x14, [x1, #96]
  4c:	f940342f 	ldr	x15, [x1, #104]
  50:	f9403830 	ldr	x16, [x1, #112]
  54:	f9403c31 	ldr	x17, [x1, #120]
  58:	f9404033 	ldr	x19, [x1, #128]
  5c:	f9404434 	ldr	x20, [x1, #136]
  60:	f9404835 	ldr	x21, [x1, #144]
  64:	f9404c36 	ldr	x22, [x1, #152]
  68:	f9405037 	ldr	x23, [x1, #160]
  6c:	f9405438 	ldr	x24, [x1, #168]
  70:	f9405839 	ldr	x25, [x1, #176]
  74:	f9405c3a 	ldr	x26, [x1, #184]
  78:	f940603b 	ldr	x27, [x1, #192]
  7c:	f940643c 	ldr	x28, [x1, #200]
  80:	f940683d 	ldr	x29, [x1, #208]
  84:	f9406c21 	ldr	x1, [x1, #216]
  88:	f9400042 	ldr	x2, [x2]
  8c:	f9400063 	ldr	x3, [x3]
  90:	f9400084 	ldr	x4, [x4]
  94:	f94000a5 	ldr	x5, [x5]
  98:	f94000c6 	ldr	x6, [x6]
  9c:	f94000e7 	ldr	x7, [x7]
  a0:	f9400108 	ldr	x8, [x8]
  a4:	f9400129 	ldr	x9, [x9]
  a8:	f940014a 	ldr	x10, [x10]
  ac:	f940016b 	ldr	x11, [x11]
  b0:	f940018c 	ldr	x12, [x12]
  b4:	f94001ad 	ldr	x13, [x13]
  b8:	f94001ce 	ldr	x14, [x14]
  bc:	f94001ef 	ldr	x15, [x15]
  c0:	f9400210 	ldr	x16, [x16]
  c4:	f9400231 	ldr	x17, [x17]
  c8:	f9400273 	ldr	x19, [x19]
  cc:	f9400294 	ldr	x20, [x20]
  d0:	f94002b5 	ldr	x21, [x21]
  d4:	f94002d6 	ldr	x22, [x22]
  d8:	f94002f7 	ldr	x23, [x23]
  dc:	f9400318 	ldr	x24, [x24]
  e0:	f9400339 	ldr	x25, [x25]
  e4:	f940035a 	ldr	x26, [x26]
  e8:	f940037b 	ldr	x27, [x27]
  ec:	f940039c 	ldr	x28, [x28]
  f0:	f94003bd 	ldr	x29, [x29]
  f4:	f9400021 	ldr	x1, [x1]
  f8:	f1000400 	subs	x0, x0, #0x1
  fc:	54fffc61 	b.ne	0x88  // b.any
 100:	aa0203e0 	mov	x0, x2
 104:	a8c17bfd 	ldp	x29, x30, [sp], #16
 108:	a8c173fb 	ldp	x27, x28, [sp], #16
 10c:	a8c16bf9 	ldp	x25, x26, [sp], #16
 110:	a8c163f7 	ldp	x23, x24, [sp], #16
 114:	a8c15bf5 	ldp	x21, x22, [sp], #16
 118:	a8c153f3 	ldp	x19, x20, [sp], #16
 11c:	d65f03c0 	ret

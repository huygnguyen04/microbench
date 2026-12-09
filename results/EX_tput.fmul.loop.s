0000000000400bc0 <loop>:
  400bc0:	adrp	x2, 4b1000 <_dl_main_map+0x90>
  400bc4:	add	x2, x2, #0x900
  400bc8:	ldp	x1, x16, [x2, #464]
  400bcc:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400bd0 <ex_main.constprop.0.isra.0>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_OP=fmul ) ==
0000000000000000 <.data>:
   0:	a9bf53f3 	stp	x19, x20, [sp, #-16]!
   4:	a9bf5bf5 	stp	x21, x22, [sp, #-16]!
   8:	a9bf63f7 	stp	x23, x24, [sp, #-16]!
   c:	a9bf6bf9 	stp	x25, x26, [sp, #-16]!
  10:	a9bf73fb 	stp	x27, x28, [sp, #-16]!
  14:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
  18:	d2800024 	mov	x4, #0x1                   	// #1
  1c:	d2800006 	mov	x6, #0x0                   	// #0
  20:	f100009f 	cmp	x4, #0x0
  24:	d2800013 	mov	x19, #0x0                   	// #0
  28:	f2e7fe13 	movk	x19, #0x3ff0, lsl #48
  2c:	9e670261 	fmov	d1, x19
  30:	9e6700c2 	fmov	d2, x6
  34:	d2800033 	mov	x19, #0x1                   	// #1
  38:	9e670263 	fmov	d3, x19
  3c:	d2800013 	mov	x19, #0x0                   	// #0
  40:	f2e7ff13 	movk	x19, #0x3ff8, lsl #48
  44:	9e670268 	fmov	d8, x19
  48:	9e670269 	fmov	d9, x19
  4c:	9e67026a 	fmov	d10, x19
  50:	9e67026b 	fmov	d11, x19
  54:	9e67026c 	fmov	d12, x19
  58:	9e67026d 	fmov	d13, x19
  5c:	9e67026e 	fmov	d14, x19
  60:	9e67026f 	fmov	d15, x19
  64:	9e670270 	fmov	d16, x19
  68:	9e670271 	fmov	d17, x19
  6c:	9e670272 	fmov	d18, x19
  70:	9e670273 	fmov	d19, x19
  74:	9e670274 	fmov	d20, x19
  78:	9e670275 	fmov	d21, x19
  7c:	9e670276 	fmov	d22, x19
  80:	9e670277 	fmov	d23, x19
  84:	9e670278 	fmov	d24, x19
  88:	9e670279 	fmov	d25, x19
  8c:	9e67027a 	fmov	d26, x19
  90:	9e67027b 	fmov	d27, x19
  94:	9e67027c 	fmov	d28, x19
  98:	9e67027d 	fmov	d29, x19
  9c:	9e67027e 	fmov	d30, x19
  a0:	9e67027f 	fmov	d31, x19
  a4:	1e610908 	fmul	d8, d8, d1
  a8:	1e610929 	fmul	d9, d9, d1
  ac:	1e61094a 	fmul	d10, d10, d1
  b0:	1e61096b 	fmul	d11, d11, d1
  b4:	1e61098c 	fmul	d12, d12, d1
  b8:	1e6109ad 	fmul	d13, d13, d1
  bc:	1e6109ce 	fmul	d14, d14, d1
  c0:	1e6109ef 	fmul	d15, d15, d1
  c4:	1e610a10 	fmul	d16, d16, d1
  c8:	1e610a31 	fmul	d17, d17, d1
  cc:	1e610a52 	fmul	d18, d18, d1
  d0:	1e610a73 	fmul	d19, d19, d1
  d4:	1e610a94 	fmul	d20, d20, d1
  d8:	1e610ab5 	fmul	d21, d21, d1
  dc:	1e610ad6 	fmul	d22, d22, d1
  e0:	1e610af7 	fmul	d23, d23, d1
  e4:	1e610b18 	fmul	d24, d24, d1
  e8:	1e610b39 	fmul	d25, d25, d1
  ec:	1e610b5a 	fmul	d26, d26, d1
  f0:	1e610b7b 	fmul	d27, d27, d1
  f4:	1e610b9c 	fmul	d28, d28, d1
  f8:	1e610bbd 	fmul	d29, d29, d1
  fc:	1e610bde 	fmul	d30, d30, d1
 100:	1e610bff 	fmul	d31, d31, d1
 104:	1e610908 	fmul	d8, d8, d1
 108:	1e610929 	fmul	d9, d9, d1
 10c:	1e61094a 	fmul	d10, d10, d1
 110:	1e61096b 	fmul	d11, d11, d1
 114:	1e61098c 	fmul	d12, d12, d1
 118:	1e6109ad 	fmul	d13, d13, d1
 11c:	1e6109ce 	fmul	d14, d14, d1
 120:	1e6109ef 	fmul	d15, d15, d1
 124:	1e610a10 	fmul	d16, d16, d1
 128:	1e610a31 	fmul	d17, d17, d1
 12c:	1e610a52 	fmul	d18, d18, d1
 130:	1e610a73 	fmul	d19, d19, d1
 134:	1e610a94 	fmul	d20, d20, d1
 138:	1e610ab5 	fmul	d21, d21, d1
 13c:	1e610ad6 	fmul	d22, d22, d1
 140:	1e610af7 	fmul	d23, d23, d1
 144:	1e610b18 	fmul	d24, d24, d1
 148:	1e610b39 	fmul	d25, d25, d1
 14c:	1e610b5a 	fmul	d26, d26, d1
 150:	1e610b7b 	fmul	d27, d27, d1
 154:	1e610b9c 	fmul	d28, d28, d1
 158:	1e610bbd 	fmul	d29, d29, d1
 15c:	1e610bde 	fmul	d30, d30, d1
 160:	1e610bff 	fmul	d31, d31, d1
 164:	f1000400 	subs	x0, x0, #0x1
 168:	54fff9e1 	b.ne	0xa4  // b.any
 16c:	a8c17bfd 	ldp	x29, x30, [sp], #16
 170:	a8c173fb 	ldp	x27, x28, [sp], #16
 174:	a8c16bf9 	ldp	x25, x26, [sp], #16
 178:	a8c163f7 	ldp	x23, x24, [sp], #16
 17c:	a8c15bf5 	ldp	x21, x22, [sp], #16
 180:	a8c153f3 	ldp	x19, x20, [sp], #16
 184:	d65f03c0 	ret

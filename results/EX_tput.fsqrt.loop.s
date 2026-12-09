0000000000400bc0 <loop>:
  400bc0:	adrp	x2, 4b1000 <_dl_main_map+0x90>
  400bc4:	add	x2, x2, #0x900
  400bc8:	ldp	x1, x16, [x2, #464]
  400bcc:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400bd0 <ex_main.constprop.0.isra.0>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_OP=fsqrt ) ==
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
  a4:	1e61c108 	fsqrt	d8, d8
  a8:	1e61c129 	fsqrt	d9, d9
  ac:	1e61c14a 	fsqrt	d10, d10
  b0:	1e61c16b 	fsqrt	d11, d11
  b4:	1e61c18c 	fsqrt	d12, d12
  b8:	1e61c1ad 	fsqrt	d13, d13
  bc:	1e61c1ce 	fsqrt	d14, d14
  c0:	1e61c1ef 	fsqrt	d15, d15
  c4:	1e61c210 	fsqrt	d16, d16
  c8:	1e61c231 	fsqrt	d17, d17
  cc:	1e61c252 	fsqrt	d18, d18
  d0:	1e61c273 	fsqrt	d19, d19
  d4:	1e61c294 	fsqrt	d20, d20
  d8:	1e61c2b5 	fsqrt	d21, d21
  dc:	1e61c2d6 	fsqrt	d22, d22
  e0:	1e61c2f7 	fsqrt	d23, d23
  e4:	1e61c318 	fsqrt	d24, d24
  e8:	1e61c339 	fsqrt	d25, d25
  ec:	1e61c35a 	fsqrt	d26, d26
  f0:	1e61c37b 	fsqrt	d27, d27
  f4:	1e61c39c 	fsqrt	d28, d28
  f8:	1e61c3bd 	fsqrt	d29, d29
  fc:	1e61c3de 	fsqrt	d30, d30
 100:	1e61c3ff 	fsqrt	d31, d31
 104:	1e61c108 	fsqrt	d8, d8
 108:	1e61c129 	fsqrt	d9, d9
 10c:	1e61c14a 	fsqrt	d10, d10
 110:	1e61c16b 	fsqrt	d11, d11
 114:	1e61c18c 	fsqrt	d12, d12
 118:	1e61c1ad 	fsqrt	d13, d13
 11c:	1e61c1ce 	fsqrt	d14, d14
 120:	1e61c1ef 	fsqrt	d15, d15
 124:	1e61c210 	fsqrt	d16, d16
 128:	1e61c231 	fsqrt	d17, d17
 12c:	1e61c252 	fsqrt	d18, d18
 130:	1e61c273 	fsqrt	d19, d19
 134:	1e61c294 	fsqrt	d20, d20
 138:	1e61c2b5 	fsqrt	d21, d21
 13c:	1e61c2d6 	fsqrt	d22, d22
 140:	1e61c2f7 	fsqrt	d23, d23
 144:	1e61c318 	fsqrt	d24, d24
 148:	1e61c339 	fsqrt	d25, d25
 14c:	1e61c35a 	fsqrt	d26, d26
 150:	1e61c37b 	fsqrt	d27, d27
 154:	1e61c39c 	fsqrt	d28, d28
 158:	1e61c3bd 	fsqrt	d29, d29
 15c:	1e61c3de 	fsqrt	d30, d30
 160:	1e61c3ff 	fsqrt	d31, d31
 164:	f1000400 	subs	x0, x0, #0x1
 168:	54fff9e1 	b.ne	0xa4  // b.any
 16c:	a8c17bfd 	ldp	x29, x30, [sp], #16
 170:	a8c173fb 	ldp	x27, x28, [sp], #16
 174:	a8c16bf9 	ldp	x25, x26, [sp], #16
 178:	a8c163f7 	ldp	x23, x24, [sp], #16
 17c:	a8c15bf5 	ldp	x21, x22, [sp], #16
 180:	a8c153f3 	ldp	x19, x20, [sp], #16
 184:	d65f03c0 	ret

0000000000400bc0 <loop>:
  400bc0:	adrp	x2, 4b1000 <_dl_main_map+0x90>
  400bc4:	add	x2, x2, #0x900
  400bc8:	ldp	x1, x16, [x2, #464]
  400bcc:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400bd0 <ex_main.constprop.0.isra.0>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_OP=cvtrt ) ==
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
  a4:	9e78011d 	fcvtzs	x29, d8
  a8:	9e6203a8 	scvtf	d8, x29
  ac:	9e78011d 	fcvtzs	x29, d8
  b0:	9e6203a8 	scvtf	d8, x29
  b4:	9e78011d 	fcvtzs	x29, d8
  b8:	9e6203a8 	scvtf	d8, x29
  bc:	9e78011d 	fcvtzs	x29, d8
  c0:	9e6203a8 	scvtf	d8, x29
  c4:	9e78011d 	fcvtzs	x29, d8
  c8:	9e6203a8 	scvtf	d8, x29
  cc:	9e78011d 	fcvtzs	x29, d8
  d0:	9e6203a8 	scvtf	d8, x29
  d4:	9e78011d 	fcvtzs	x29, d8
  d8:	9e6203a8 	scvtf	d8, x29
  dc:	9e78011d 	fcvtzs	x29, d8
  e0:	9e6203a8 	scvtf	d8, x29
  e4:	9e78011d 	fcvtzs	x29, d8
  e8:	9e6203a8 	scvtf	d8, x29
  ec:	9e78011d 	fcvtzs	x29, d8
  f0:	9e6203a8 	scvtf	d8, x29
  f4:	9e78011d 	fcvtzs	x29, d8
  f8:	9e6203a8 	scvtf	d8, x29
  fc:	9e78011d 	fcvtzs	x29, d8
 100:	9e6203a8 	scvtf	d8, x29
 104:	9e78011d 	fcvtzs	x29, d8
 108:	9e6203a8 	scvtf	d8, x29
 10c:	9e78011d 	fcvtzs	x29, d8
 110:	9e6203a8 	scvtf	d8, x29
 114:	9e78011d 	fcvtzs	x29, d8
 118:	9e6203a8 	scvtf	d8, x29
 11c:	9e78011d 	fcvtzs	x29, d8
 120:	9e6203a8 	scvtf	d8, x29
 124:	9e78011d 	fcvtzs	x29, d8
 128:	9e6203a8 	scvtf	d8, x29
 12c:	9e78011d 	fcvtzs	x29, d8
 130:	9e6203a8 	scvtf	d8, x29
 134:	9e78011d 	fcvtzs	x29, d8
 138:	9e6203a8 	scvtf	d8, x29
 13c:	9e78011d 	fcvtzs	x29, d8
 140:	9e6203a8 	scvtf	d8, x29
 144:	9e78011d 	fcvtzs	x29, d8
 148:	9e6203a8 	scvtf	d8, x29
 14c:	9e78011d 	fcvtzs	x29, d8
 150:	9e6203a8 	scvtf	d8, x29
 154:	9e78011d 	fcvtzs	x29, d8
 158:	9e6203a8 	scvtf	d8, x29
 15c:	9e78011d 	fcvtzs	x29, d8
 160:	9e6203a8 	scvtf	d8, x29
 164:	9e78011d 	fcvtzs	x29, d8
 168:	9e6203a8 	scvtf	d8, x29
 16c:	9e78011d 	fcvtzs	x29, d8
 170:	9e6203a8 	scvtf	d8, x29
 174:	9e78011d 	fcvtzs	x29, d8
 178:	9e6203a8 	scvtf	d8, x29
 17c:	9e78011d 	fcvtzs	x29, d8
 180:	9e6203a8 	scvtf	d8, x29
 184:	9e78011d 	fcvtzs	x29, d8
 188:	9e6203a8 	scvtf	d8, x29
 18c:	9e78011d 	fcvtzs	x29, d8
 190:	9e6203a8 	scvtf	d8, x29
 194:	9e78011d 	fcvtzs	x29, d8
 198:	9e6203a8 	scvtf	d8, x29
 19c:	9e78011d 	fcvtzs	x29, d8
 1a0:	9e6203a8 	scvtf	d8, x29
 1a4:	9e78011d 	fcvtzs	x29, d8
 1a8:	9e6203a8 	scvtf	d8, x29
 1ac:	9e78011d 	fcvtzs	x29, d8
 1b0:	9e6203a8 	scvtf	d8, x29
 1b4:	9e78011d 	fcvtzs	x29, d8
 1b8:	9e6203a8 	scvtf	d8, x29
 1bc:	9e78011d 	fcvtzs	x29, d8
 1c0:	9e6203a8 	scvtf	d8, x29
 1c4:	9e78011d 	fcvtzs	x29, d8
 1c8:	9e6203a8 	scvtf	d8, x29
 1cc:	9e78011d 	fcvtzs	x29, d8
 1d0:	9e6203a8 	scvtf	d8, x29
 1d4:	9e78011d 	fcvtzs	x29, d8
 1d8:	9e6203a8 	scvtf	d8, x29
 1dc:	9e78011d 	fcvtzs	x29, d8
 1e0:	9e6203a8 	scvtf	d8, x29
 1e4:	9e78011d 	fcvtzs	x29, d8
 1e8:	9e6203a8 	scvtf	d8, x29
 1ec:	9e78011d 	fcvtzs	x29, d8
 1f0:	9e6203a8 	scvtf	d8, x29
 1f4:	9e78011d 	fcvtzs	x29, d8
 1f8:	9e6203a8 	scvtf	d8, x29
 1fc:	9e78011d 	fcvtzs	x29, d8
 200:	9e6203a8 	scvtf	d8, x29
 204:	9e78011d 	fcvtzs	x29, d8
 208:	9e6203a8 	scvtf	d8, x29
 20c:	9e78011d 	fcvtzs	x29, d8
 210:	9e6203a8 	scvtf	d8, x29
 214:	9e78011d 	fcvtzs	x29, d8
 218:	9e6203a8 	scvtf	d8, x29
 21c:	9e78011d 	fcvtzs	x29, d8
 220:	9e6203a8 	scvtf	d8, x29
 224:	f1000400 	subs	x0, x0, #0x1
 228:	54fff3e1 	b.ne	0xa4  // b.any
 22c:	a8c17bfd 	ldp	x29, x30, [sp], #16
 230:	a8c173fb 	ldp	x27, x28, [sp], #16
 234:	a8c16bf9 	ldp	x25, x26, [sp], #16
 238:	a8c163f7 	ldp	x23, x24, [sp], #16
 23c:	a8c15bf5 	ldp	x21, x22, [sp], #16
 240:	a8c153f3 	ldp	x19, x20, [sp], #16
 244:	d65f03c0 	ret

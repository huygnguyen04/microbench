0000000000400bc0 <loop>:
  400bc0:	adrp	x2, 4b1000 <_dl_main_map+0x90>
  400bc4:	add	x2, x2, #0x900
  400bc8:	ldp	x1, x16, [x2, #464]
  400bcc:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400bd0 <ex_main.constprop.0.isra.0>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_OP=csel ) ==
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
  44:	d29fffe5 	mov	x5, #0xffff                	// #65535
  48:	f2bfffe5 	movk	x5, #0xffff, lsl #16
  4c:	f2dfffe5 	movk	x5, #0xffff, lsl #32
  50:	f2e7ffe5 	movk	x5, #0x3fff, lsl #48
  54:	d29fffe7 	mov	x7, #0xffff                	// #65535
  58:	f2bfffe7 	movk	x7, #0xffff, lsl #16
  5c:	f2dfffe7 	movk	x7, #0xffff, lsl #32
  60:	f2e7ffe7 	movk	x7, #0x3fff, lsl #48
  64:	d29fffe8 	mov	x8, #0xffff                	// #65535
  68:	f2bfffe8 	movk	x8, #0xffff, lsl #16
  6c:	f2dfffe8 	movk	x8, #0xffff, lsl #32
  70:	f2e7ffe8 	movk	x8, #0x3fff, lsl #48
  74:	d29fffe9 	mov	x9, #0xffff                	// #65535
  78:	f2bfffe9 	movk	x9, #0xffff, lsl #16
  7c:	f2dfffe9 	movk	x9, #0xffff, lsl #32
  80:	f2e7ffe9 	movk	x9, #0x3fff, lsl #48
  84:	d29fffea 	mov	x10, #0xffff                	// #65535
  88:	f2bfffea 	movk	x10, #0xffff, lsl #16
  8c:	f2dfffea 	movk	x10, #0xffff, lsl #32
  90:	f2e7ffea 	movk	x10, #0x3fff, lsl #48
  94:	d29fffeb 	mov	x11, #0xffff                	// #65535
  98:	f2bfffeb 	movk	x11, #0xffff, lsl #16
  9c:	f2dfffeb 	movk	x11, #0xffff, lsl #32
  a0:	f2e7ffeb 	movk	x11, #0x3fff, lsl #48
  a4:	d29fffec 	mov	x12, #0xffff                	// #65535
  a8:	f2bfffec 	movk	x12, #0xffff, lsl #16
  ac:	f2dfffec 	movk	x12, #0xffff, lsl #32
  b0:	f2e7ffec 	movk	x12, #0x3fff, lsl #48
  b4:	d29fffed 	mov	x13, #0xffff                	// #65535
  b8:	f2bfffed 	movk	x13, #0xffff, lsl #16
  bc:	f2dfffed 	movk	x13, #0xffff, lsl #32
  c0:	f2e7ffed 	movk	x13, #0x3fff, lsl #48
  c4:	d29fffee 	mov	x14, #0xffff                	// #65535
  c8:	f2bfffee 	movk	x14, #0xffff, lsl #16
  cc:	f2dfffee 	movk	x14, #0xffff, lsl #32
  d0:	f2e7ffee 	movk	x14, #0x3fff, lsl #48
  d4:	d29fffef 	mov	x15, #0xffff                	// #65535
  d8:	f2bfffef 	movk	x15, #0xffff, lsl #16
  dc:	f2dfffef 	movk	x15, #0xffff, lsl #32
  e0:	f2e7ffef 	movk	x15, #0x3fff, lsl #48
  e4:	d29ffff0 	mov	x16, #0xffff                	// #65535
  e8:	f2bffff0 	movk	x16, #0xffff, lsl #16
  ec:	f2dffff0 	movk	x16, #0xffff, lsl #32
  f0:	f2e7fff0 	movk	x16, #0x3fff, lsl #48
  f4:	d29ffff1 	mov	x17, #0xffff                	// #65535
  f8:	f2bffff1 	movk	x17, #0xffff, lsl #16
  fc:	f2dffff1 	movk	x17, #0xffff, lsl #32
 100:	f2e7fff1 	movk	x17, #0x3fff, lsl #48
 104:	d29ffff3 	mov	x19, #0xffff                	// #65535
 108:	f2bffff3 	movk	x19, #0xffff, lsl #16
 10c:	f2dffff3 	movk	x19, #0xffff, lsl #32
 110:	f2e7fff3 	movk	x19, #0x3fff, lsl #48
 114:	d29ffff4 	mov	x20, #0xffff                	// #65535
 118:	f2bffff4 	movk	x20, #0xffff, lsl #16
 11c:	f2dffff4 	movk	x20, #0xffff, lsl #32
 120:	f2e7fff4 	movk	x20, #0x3fff, lsl #48
 124:	d29ffff5 	mov	x21, #0xffff                	// #65535
 128:	f2bffff5 	movk	x21, #0xffff, lsl #16
 12c:	f2dffff5 	movk	x21, #0xffff, lsl #32
 130:	f2e7fff5 	movk	x21, #0x3fff, lsl #48
 134:	d29ffff6 	mov	x22, #0xffff                	// #65535
 138:	f2bffff6 	movk	x22, #0xffff, lsl #16
 13c:	f2dffff6 	movk	x22, #0xffff, lsl #32
 140:	f2e7fff6 	movk	x22, #0x3fff, lsl #48
 144:	d29ffff7 	mov	x23, #0xffff                	// #65535
 148:	f2bffff7 	movk	x23, #0xffff, lsl #16
 14c:	f2dffff7 	movk	x23, #0xffff, lsl #32
 150:	f2e7fff7 	movk	x23, #0x3fff, lsl #48
 154:	d29ffff8 	mov	x24, #0xffff                	// #65535
 158:	f2bffff8 	movk	x24, #0xffff, lsl #16
 15c:	f2dffff8 	movk	x24, #0xffff, lsl #32
 160:	f2e7fff8 	movk	x24, #0x3fff, lsl #48
 164:	d29ffff9 	mov	x25, #0xffff                	// #65535
 168:	f2bffff9 	movk	x25, #0xffff, lsl #16
 16c:	f2dffff9 	movk	x25, #0xffff, lsl #32
 170:	f2e7fff9 	movk	x25, #0x3fff, lsl #48
 174:	d29ffffa 	mov	x26, #0xffff                	// #65535
 178:	f2bffffa 	movk	x26, #0xffff, lsl #16
 17c:	f2dffffa 	movk	x26, #0xffff, lsl #32
 180:	f2e7fffa 	movk	x26, #0x3fff, lsl #48
 184:	9a8610a5 	csel	x5, x5, x6, ne	// ne = any
 188:	9a8610e7 	csel	x7, x7, x6, ne	// ne = any
 18c:	9a861108 	csel	x8, x8, x6, ne	// ne = any
 190:	9a861129 	csel	x9, x9, x6, ne	// ne = any
 194:	9a86114a 	csel	x10, x10, x6, ne	// ne = any
 198:	9a86116b 	csel	x11, x11, x6, ne	// ne = any
 19c:	9a86118c 	csel	x12, x12, x6, ne	// ne = any
 1a0:	9a8611ad 	csel	x13, x13, x6, ne	// ne = any
 1a4:	9a8611ce 	csel	x14, x14, x6, ne	// ne = any
 1a8:	9a8611ef 	csel	x15, x15, x6, ne	// ne = any
 1ac:	9a861210 	csel	x16, x16, x6, ne	// ne = any
 1b0:	9a861231 	csel	x17, x17, x6, ne	// ne = any
 1b4:	9a861273 	csel	x19, x19, x6, ne	// ne = any
 1b8:	9a861294 	csel	x20, x20, x6, ne	// ne = any
 1bc:	9a8612b5 	csel	x21, x21, x6, ne	// ne = any
 1c0:	9a8612d6 	csel	x22, x22, x6, ne	// ne = any
 1c4:	9a8612f7 	csel	x23, x23, x6, ne	// ne = any
 1c8:	9a861318 	csel	x24, x24, x6, ne	// ne = any
 1cc:	9a861339 	csel	x25, x25, x6, ne	// ne = any
 1d0:	9a86135a 	csel	x26, x26, x6, ne	// ne = any
 1d4:	9a8610a5 	csel	x5, x5, x6, ne	// ne = any
 1d8:	9a8610e7 	csel	x7, x7, x6, ne	// ne = any
 1dc:	9a861108 	csel	x8, x8, x6, ne	// ne = any
 1e0:	9a861129 	csel	x9, x9, x6, ne	// ne = any
 1e4:	9a86114a 	csel	x10, x10, x6, ne	// ne = any
 1e8:	9a86116b 	csel	x11, x11, x6, ne	// ne = any
 1ec:	9a86118c 	csel	x12, x12, x6, ne	// ne = any
 1f0:	9a8611ad 	csel	x13, x13, x6, ne	// ne = any
 1f4:	9a8611ce 	csel	x14, x14, x6, ne	// ne = any
 1f8:	9a8611ef 	csel	x15, x15, x6, ne	// ne = any
 1fc:	9a861210 	csel	x16, x16, x6, ne	// ne = any
 200:	9a861231 	csel	x17, x17, x6, ne	// ne = any
 204:	9a861273 	csel	x19, x19, x6, ne	// ne = any
 208:	9a861294 	csel	x20, x20, x6, ne	// ne = any
 20c:	9a8612b5 	csel	x21, x21, x6, ne	// ne = any
 210:	9a8612d6 	csel	x22, x22, x6, ne	// ne = any
 214:	9a8612f7 	csel	x23, x23, x6, ne	// ne = any
 218:	9a861318 	csel	x24, x24, x6, ne	// ne = any
 21c:	9a861339 	csel	x25, x25, x6, ne	// ne = any
 220:	9a86135a 	csel	x26, x26, x6, ne	// ne = any
 224:	9a8610a5 	csel	x5, x5, x6, ne	// ne = any
 228:	9a8610e7 	csel	x7, x7, x6, ne	// ne = any
 22c:	9a861108 	csel	x8, x8, x6, ne	// ne = any
 230:	9a861129 	csel	x9, x9, x6, ne	// ne = any
 234:	9a86114a 	csel	x10, x10, x6, ne	// ne = any
 238:	9a86116b 	csel	x11, x11, x6, ne	// ne = any
 23c:	9a86118c 	csel	x12, x12, x6, ne	// ne = any
 240:	9a8611ad 	csel	x13, x13, x6, ne	// ne = any
 244:	f1000400 	subs	x0, x0, #0x1
 248:	54fff9e1 	b.ne	0x184  // b.any
 24c:	a8c17bfd 	ldp	x29, x30, [sp], #16
 250:	a8c173fb 	ldp	x27, x28, [sp], #16
 254:	a8c16bf9 	ldp	x25, x26, [sp], #16
 258:	a8c163f7 	ldp	x23, x24, [sp], #16
 25c:	a8c15bf5 	ldp	x21, x22, [sp], #16
 260:	a8c153f3 	ldp	x19, x20, [sp], #16
 264:	d65f03c0 	ret

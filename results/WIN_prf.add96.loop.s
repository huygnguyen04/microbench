0000000000400ec0 <loop>:
  400ec0:	adrp	x4, 4b1000 <_dl_main_map+0x90>
  400ec4:	add	x4, x4, #0x900
  400ec8:	ldp	x1, x2, [x4, #480]
  400ecc:	ldr	x3, [x4, #464]
  400ed0:	ldr	x16, [x4, #496]
  400ed4:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400ee0 <win_main.constprop.0.isra.0>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_FILL=add MB_N=96 ) ==
0000000000000000 <.data>:
   0:	a9bf53f3 	stp	x19, x20, [sp, #-16]!
   4:	a9bf5bf5 	stp	x21, x22, [sp, #-16]!
   8:	a9bf63f7 	stp	x23, x24, [sp, #-16]!
   c:	a9bf6bf9 	stp	x25, x26, [sp, #-16]!
  10:	a9bf73fb 	stp	x27, x28, [sp, #-16]!
  14:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
  18:	aa0303f4 	mov	x20, x3
  1c:	d2800013 	mov	x19, #0x0                   	// #0
  20:	f2e7fe13 	movk	x19, #0x3ff0, lsl #48
  24:	9e67027e 	fmov	d30, x19
  28:	9e67027f 	fmov	d31, x19
  2c:	f9400021 	ldr	x1, [x1]
  30:	91000684 	add	x4, x20, #0x1
  34:	91000685 	add	x5, x20, #0x1
  38:	91000686 	add	x6, x20, #0x1
  3c:	91000687 	add	x7, x20, #0x1
  40:	91000688 	add	x8, x20, #0x1
  44:	91000689 	add	x9, x20, #0x1
  48:	9100068a 	add	x10, x20, #0x1
  4c:	9100068b 	add	x11, x20, #0x1
  50:	9100068c 	add	x12, x20, #0x1
  54:	9100068d 	add	x13, x20, #0x1
  58:	9100068e 	add	x14, x20, #0x1
  5c:	9100068f 	add	x15, x20, #0x1
  60:	91000690 	add	x16, x20, #0x1
  64:	91000691 	add	x17, x20, #0x1
  68:	91000695 	add	x21, x20, #0x1
  6c:	91000696 	add	x22, x20, #0x1
  70:	91000697 	add	x23, x20, #0x1
  74:	91000698 	add	x24, x20, #0x1
  78:	91000699 	add	x25, x20, #0x1
  7c:	9100069a 	add	x26, x20, #0x1
  80:	9100069b 	add	x27, x20, #0x1
  84:	9100069c 	add	x28, x20, #0x1
  88:	91000684 	add	x4, x20, #0x1
  8c:	91000685 	add	x5, x20, #0x1
  90:	91000686 	add	x6, x20, #0x1
  94:	91000687 	add	x7, x20, #0x1
  98:	91000688 	add	x8, x20, #0x1
  9c:	91000689 	add	x9, x20, #0x1
  a0:	9100068a 	add	x10, x20, #0x1
  a4:	9100068b 	add	x11, x20, #0x1
  a8:	9100068c 	add	x12, x20, #0x1
  ac:	9100068d 	add	x13, x20, #0x1
  b0:	9100068e 	add	x14, x20, #0x1
  b4:	9100068f 	add	x15, x20, #0x1
  b8:	91000690 	add	x16, x20, #0x1
  bc:	91000691 	add	x17, x20, #0x1
  c0:	91000695 	add	x21, x20, #0x1
  c4:	91000696 	add	x22, x20, #0x1
  c8:	91000697 	add	x23, x20, #0x1
  cc:	91000698 	add	x24, x20, #0x1
  d0:	91000699 	add	x25, x20, #0x1
  d4:	9100069a 	add	x26, x20, #0x1
  d8:	9100069b 	add	x27, x20, #0x1
  dc:	9100069c 	add	x28, x20, #0x1
  e0:	91000684 	add	x4, x20, #0x1
  e4:	91000685 	add	x5, x20, #0x1
  e8:	91000686 	add	x6, x20, #0x1
  ec:	91000687 	add	x7, x20, #0x1
  f0:	91000688 	add	x8, x20, #0x1
  f4:	91000689 	add	x9, x20, #0x1
  f8:	9100068a 	add	x10, x20, #0x1
  fc:	9100068b 	add	x11, x20, #0x1
 100:	9100068c 	add	x12, x20, #0x1
 104:	9100068d 	add	x13, x20, #0x1
 108:	9100068e 	add	x14, x20, #0x1
 10c:	9100068f 	add	x15, x20, #0x1
 110:	91000690 	add	x16, x20, #0x1
 114:	91000691 	add	x17, x20, #0x1
 118:	91000695 	add	x21, x20, #0x1
 11c:	91000696 	add	x22, x20, #0x1
 120:	91000697 	add	x23, x20, #0x1
 124:	91000698 	add	x24, x20, #0x1
 128:	91000699 	add	x25, x20, #0x1
 12c:	9100069a 	add	x26, x20, #0x1
 130:	9100069b 	add	x27, x20, #0x1
 134:	9100069c 	add	x28, x20, #0x1
 138:	91000684 	add	x4, x20, #0x1
 13c:	91000685 	add	x5, x20, #0x1
 140:	91000686 	add	x6, x20, #0x1
 144:	91000687 	add	x7, x20, #0x1
 148:	91000688 	add	x8, x20, #0x1
 14c:	91000689 	add	x9, x20, #0x1
 150:	9100068a 	add	x10, x20, #0x1
 154:	9100068b 	add	x11, x20, #0x1
 158:	9100068c 	add	x12, x20, #0x1
 15c:	9100068d 	add	x13, x20, #0x1
 160:	9100068e 	add	x14, x20, #0x1
 164:	9100068f 	add	x15, x20, #0x1
 168:	91000690 	add	x16, x20, #0x1
 16c:	91000691 	add	x17, x20, #0x1
 170:	91000695 	add	x21, x20, #0x1
 174:	91000696 	add	x22, x20, #0x1
 178:	91000697 	add	x23, x20, #0x1
 17c:	91000698 	add	x24, x20, #0x1
 180:	91000699 	add	x25, x20, #0x1
 184:	9100069a 	add	x26, x20, #0x1
 188:	9100069b 	add	x27, x20, #0x1
 18c:	9100069c 	add	x28, x20, #0x1
 190:	91000684 	add	x4, x20, #0x1
 194:	91000685 	add	x5, x20, #0x1
 198:	91000686 	add	x6, x20, #0x1
 19c:	91000687 	add	x7, x20, #0x1
 1a0:	91000688 	add	x8, x20, #0x1
 1a4:	91000689 	add	x9, x20, #0x1
 1a8:	9100068a 	add	x10, x20, #0x1
 1ac:	9100068b 	add	x11, x20, #0x1
 1b0:	f9400042 	ldr	x2, [x2]
 1b4:	9100068c 	add	x12, x20, #0x1
 1b8:	9100068d 	add	x13, x20, #0x1
 1bc:	9100068e 	add	x14, x20, #0x1
 1c0:	9100068f 	add	x15, x20, #0x1
 1c4:	91000690 	add	x16, x20, #0x1
 1c8:	91000691 	add	x17, x20, #0x1
 1cc:	91000695 	add	x21, x20, #0x1
 1d0:	91000696 	add	x22, x20, #0x1
 1d4:	91000697 	add	x23, x20, #0x1
 1d8:	91000698 	add	x24, x20, #0x1
 1dc:	91000699 	add	x25, x20, #0x1
 1e0:	9100069a 	add	x26, x20, #0x1
 1e4:	9100069b 	add	x27, x20, #0x1
 1e8:	9100069c 	add	x28, x20, #0x1
 1ec:	91000684 	add	x4, x20, #0x1
 1f0:	91000685 	add	x5, x20, #0x1
 1f4:	91000686 	add	x6, x20, #0x1
 1f8:	91000687 	add	x7, x20, #0x1
 1fc:	91000688 	add	x8, x20, #0x1
 200:	91000689 	add	x9, x20, #0x1
 204:	9100068a 	add	x10, x20, #0x1
 208:	9100068b 	add	x11, x20, #0x1
 20c:	9100068c 	add	x12, x20, #0x1
 210:	9100068d 	add	x13, x20, #0x1
 214:	9100068e 	add	x14, x20, #0x1
 218:	9100068f 	add	x15, x20, #0x1
 21c:	91000690 	add	x16, x20, #0x1
 220:	91000691 	add	x17, x20, #0x1
 224:	91000695 	add	x21, x20, #0x1
 228:	91000696 	add	x22, x20, #0x1
 22c:	91000697 	add	x23, x20, #0x1
 230:	91000698 	add	x24, x20, #0x1
 234:	91000699 	add	x25, x20, #0x1
 238:	9100069a 	add	x26, x20, #0x1
 23c:	9100069b 	add	x27, x20, #0x1
 240:	9100069c 	add	x28, x20, #0x1
 244:	91000684 	add	x4, x20, #0x1
 248:	91000685 	add	x5, x20, #0x1
 24c:	91000686 	add	x6, x20, #0x1
 250:	91000687 	add	x7, x20, #0x1
 254:	91000688 	add	x8, x20, #0x1
 258:	91000689 	add	x9, x20, #0x1
 25c:	9100068a 	add	x10, x20, #0x1
 260:	9100068b 	add	x11, x20, #0x1
 264:	9100068c 	add	x12, x20, #0x1
 268:	9100068d 	add	x13, x20, #0x1
 26c:	9100068e 	add	x14, x20, #0x1
 270:	9100068f 	add	x15, x20, #0x1
 274:	91000690 	add	x16, x20, #0x1
 278:	91000691 	add	x17, x20, #0x1
 27c:	91000695 	add	x21, x20, #0x1
 280:	91000696 	add	x22, x20, #0x1
 284:	91000697 	add	x23, x20, #0x1
 288:	91000698 	add	x24, x20, #0x1
 28c:	91000699 	add	x25, x20, #0x1
 290:	9100069a 	add	x26, x20, #0x1
 294:	9100069b 	add	x27, x20, #0x1
 298:	9100069c 	add	x28, x20, #0x1
 29c:	91000684 	add	x4, x20, #0x1
 2a0:	91000685 	add	x5, x20, #0x1
 2a4:	91000686 	add	x6, x20, #0x1
 2a8:	91000687 	add	x7, x20, #0x1
 2ac:	91000688 	add	x8, x20, #0x1
 2b0:	91000689 	add	x9, x20, #0x1
 2b4:	9100068a 	add	x10, x20, #0x1
 2b8:	9100068b 	add	x11, x20, #0x1
 2bc:	9100068c 	add	x12, x20, #0x1
 2c0:	9100068d 	add	x13, x20, #0x1
 2c4:	9100068e 	add	x14, x20, #0x1
 2c8:	9100068f 	add	x15, x20, #0x1
 2cc:	91000690 	add	x16, x20, #0x1
 2d0:	91000691 	add	x17, x20, #0x1
 2d4:	91000695 	add	x21, x20, #0x1
 2d8:	91000696 	add	x22, x20, #0x1
 2dc:	91000697 	add	x23, x20, #0x1
 2e0:	91000698 	add	x24, x20, #0x1
 2e4:	91000699 	add	x25, x20, #0x1
 2e8:	9100069a 	add	x26, x20, #0x1
 2ec:	9100069b 	add	x27, x20, #0x1
 2f0:	9100069c 	add	x28, x20, #0x1
 2f4:	91000684 	add	x4, x20, #0x1
 2f8:	91000685 	add	x5, x20, #0x1
 2fc:	91000686 	add	x6, x20, #0x1
 300:	91000687 	add	x7, x20, #0x1
 304:	91000688 	add	x8, x20, #0x1
 308:	91000689 	add	x9, x20, #0x1
 30c:	9100068a 	add	x10, x20, #0x1
 310:	9100068b 	add	x11, x20, #0x1
 314:	9100068c 	add	x12, x20, #0x1
 318:	9100068d 	add	x13, x20, #0x1
 31c:	9100068e 	add	x14, x20, #0x1
 320:	9100068f 	add	x15, x20, #0x1
 324:	91000690 	add	x16, x20, #0x1
 328:	91000691 	add	x17, x20, #0x1
 32c:	91000695 	add	x21, x20, #0x1
 330:	91000696 	add	x22, x20, #0x1
 334:	f1000400 	subs	x0, x0, #0x1
 338:	54ffe7a1 	b.ne	0x2c  // b.any
 33c:	8b020020 	add	x0, x1, x2
 340:	a8c17bfd 	ldp	x29, x30, [sp], #16
 344:	a8c173fb 	ldp	x27, x28, [sp], #16
 348:	a8c16bf9 	ldp	x25, x26, [sp], #16
 34c:	a8c163f7 	ldp	x23, x24, [sp], #16
 350:	a8c15bf5 	ldp	x21, x22, [sp], #16
 354:	a8c153f3 	ldp	x19, x20, [sp], #16
 358:	d65f03c0 	ret

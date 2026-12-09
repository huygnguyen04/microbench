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

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_FILL=mov MB_N=128 ) ==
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
  30:	aa1403e4 	mov	x4, x20
  34:	aa1403e5 	mov	x5, x20
  38:	aa1403e6 	mov	x6, x20
  3c:	aa1403e7 	mov	x7, x20
  40:	aa1403e8 	mov	x8, x20
  44:	aa1403e9 	mov	x9, x20
  48:	aa1403ea 	mov	x10, x20
  4c:	aa1403eb 	mov	x11, x20
  50:	aa1403ec 	mov	x12, x20
  54:	aa1403ed 	mov	x13, x20
  58:	aa1403ee 	mov	x14, x20
  5c:	aa1403ef 	mov	x15, x20
  60:	aa1403f0 	mov	x16, x20
  64:	aa1403f1 	mov	x17, x20
  68:	aa1403f5 	mov	x21, x20
  6c:	aa1403f6 	mov	x22, x20
  70:	aa1403f7 	mov	x23, x20
  74:	aa1403f8 	mov	x24, x20
  78:	aa1403f9 	mov	x25, x20
  7c:	aa1403fa 	mov	x26, x20
  80:	aa1403fb 	mov	x27, x20
  84:	aa1403fc 	mov	x28, x20
  88:	aa1403e4 	mov	x4, x20
  8c:	aa1403e5 	mov	x5, x20
  90:	aa1403e6 	mov	x6, x20
  94:	aa1403e7 	mov	x7, x20
  98:	aa1403e8 	mov	x8, x20
  9c:	aa1403e9 	mov	x9, x20
  a0:	aa1403ea 	mov	x10, x20
  a4:	aa1403eb 	mov	x11, x20
  a8:	aa1403ec 	mov	x12, x20
  ac:	aa1403ed 	mov	x13, x20
  b0:	aa1403ee 	mov	x14, x20
  b4:	aa1403ef 	mov	x15, x20
  b8:	aa1403f0 	mov	x16, x20
  bc:	aa1403f1 	mov	x17, x20
  c0:	aa1403f5 	mov	x21, x20
  c4:	aa1403f6 	mov	x22, x20
  c8:	aa1403f7 	mov	x23, x20
  cc:	aa1403f8 	mov	x24, x20
  d0:	aa1403f9 	mov	x25, x20
  d4:	aa1403fa 	mov	x26, x20
  d8:	aa1403fb 	mov	x27, x20
  dc:	aa1403fc 	mov	x28, x20
  e0:	aa1403e4 	mov	x4, x20
  e4:	aa1403e5 	mov	x5, x20
  e8:	aa1403e6 	mov	x6, x20
  ec:	aa1403e7 	mov	x7, x20
  f0:	aa1403e8 	mov	x8, x20
  f4:	aa1403e9 	mov	x9, x20
  f8:	aa1403ea 	mov	x10, x20
  fc:	aa1403eb 	mov	x11, x20
 100:	aa1403ec 	mov	x12, x20
 104:	aa1403ed 	mov	x13, x20
 108:	aa1403ee 	mov	x14, x20
 10c:	aa1403ef 	mov	x15, x20
 110:	aa1403f0 	mov	x16, x20
 114:	aa1403f1 	mov	x17, x20
 118:	aa1403f5 	mov	x21, x20
 11c:	aa1403f6 	mov	x22, x20
 120:	aa1403f7 	mov	x23, x20
 124:	aa1403f8 	mov	x24, x20
 128:	aa1403f9 	mov	x25, x20
 12c:	aa1403fa 	mov	x26, x20
 130:	aa1403fb 	mov	x27, x20
 134:	aa1403fc 	mov	x28, x20
 138:	aa1403e4 	mov	x4, x20
 13c:	aa1403e5 	mov	x5, x20
 140:	aa1403e6 	mov	x6, x20
 144:	aa1403e7 	mov	x7, x20
 148:	aa1403e8 	mov	x8, x20
 14c:	aa1403e9 	mov	x9, x20
 150:	aa1403ea 	mov	x10, x20
 154:	aa1403eb 	mov	x11, x20
 158:	aa1403ec 	mov	x12, x20
 15c:	aa1403ed 	mov	x13, x20
 160:	aa1403ee 	mov	x14, x20
 164:	aa1403ef 	mov	x15, x20
 168:	aa1403f0 	mov	x16, x20
 16c:	aa1403f1 	mov	x17, x20
 170:	aa1403f5 	mov	x21, x20
 174:	aa1403f6 	mov	x22, x20
 178:	aa1403f7 	mov	x23, x20
 17c:	aa1403f8 	mov	x24, x20
 180:	aa1403f9 	mov	x25, x20
 184:	aa1403fa 	mov	x26, x20
 188:	aa1403fb 	mov	x27, x20
 18c:	aa1403fc 	mov	x28, x20
 190:	aa1403e4 	mov	x4, x20
 194:	aa1403e5 	mov	x5, x20
 198:	aa1403e6 	mov	x6, x20
 19c:	aa1403e7 	mov	x7, x20
 1a0:	aa1403e8 	mov	x8, x20
 1a4:	aa1403e9 	mov	x9, x20
 1a8:	aa1403ea 	mov	x10, x20
 1ac:	aa1403eb 	mov	x11, x20
 1b0:	aa1403ec 	mov	x12, x20
 1b4:	aa1403ed 	mov	x13, x20
 1b8:	aa1403ee 	mov	x14, x20
 1bc:	aa1403ef 	mov	x15, x20
 1c0:	aa1403f0 	mov	x16, x20
 1c4:	aa1403f1 	mov	x17, x20
 1c8:	aa1403f5 	mov	x21, x20
 1cc:	aa1403f6 	mov	x22, x20
 1d0:	aa1403f7 	mov	x23, x20
 1d4:	aa1403f8 	mov	x24, x20
 1d8:	aa1403f9 	mov	x25, x20
 1dc:	aa1403fa 	mov	x26, x20
 1e0:	aa1403fb 	mov	x27, x20
 1e4:	aa1403fc 	mov	x28, x20
 1e8:	aa1403e4 	mov	x4, x20
 1ec:	aa1403e5 	mov	x5, x20
 1f0:	aa1403e6 	mov	x6, x20
 1f4:	aa1403e7 	mov	x7, x20
 1f8:	aa1403e8 	mov	x8, x20
 1fc:	aa1403e9 	mov	x9, x20
 200:	aa1403ea 	mov	x10, x20
 204:	aa1403eb 	mov	x11, x20
 208:	aa1403ec 	mov	x12, x20
 20c:	aa1403ed 	mov	x13, x20
 210:	aa1403ee 	mov	x14, x20
 214:	aa1403ef 	mov	x15, x20
 218:	aa1403f0 	mov	x16, x20
 21c:	aa1403f1 	mov	x17, x20
 220:	aa1403f5 	mov	x21, x20
 224:	aa1403f6 	mov	x22, x20
 228:	aa1403f7 	mov	x23, x20
 22c:	aa1403f8 	mov	x24, x20
 230:	f9400042 	ldr	x2, [x2]
 234:	aa1403f9 	mov	x25, x20
 238:	aa1403fa 	mov	x26, x20
 23c:	aa1403fb 	mov	x27, x20
 240:	aa1403fc 	mov	x28, x20
 244:	aa1403e4 	mov	x4, x20
 248:	aa1403e5 	mov	x5, x20
 24c:	aa1403e6 	mov	x6, x20
 250:	aa1403e7 	mov	x7, x20
 254:	aa1403e8 	mov	x8, x20
 258:	aa1403e9 	mov	x9, x20
 25c:	aa1403ea 	mov	x10, x20
 260:	aa1403eb 	mov	x11, x20
 264:	aa1403ec 	mov	x12, x20
 268:	aa1403ed 	mov	x13, x20
 26c:	aa1403ee 	mov	x14, x20
 270:	aa1403ef 	mov	x15, x20
 274:	aa1403f0 	mov	x16, x20
 278:	aa1403f1 	mov	x17, x20
 27c:	aa1403f5 	mov	x21, x20
 280:	aa1403f6 	mov	x22, x20
 284:	aa1403f7 	mov	x23, x20
 288:	aa1403f8 	mov	x24, x20
 28c:	aa1403f9 	mov	x25, x20
 290:	aa1403fa 	mov	x26, x20
 294:	aa1403fb 	mov	x27, x20
 298:	aa1403fc 	mov	x28, x20
 29c:	aa1403e4 	mov	x4, x20
 2a0:	aa1403e5 	mov	x5, x20
 2a4:	aa1403e6 	mov	x6, x20
 2a8:	aa1403e7 	mov	x7, x20
 2ac:	aa1403e8 	mov	x8, x20
 2b0:	aa1403e9 	mov	x9, x20
 2b4:	aa1403ea 	mov	x10, x20
 2b8:	aa1403eb 	mov	x11, x20
 2bc:	aa1403ec 	mov	x12, x20
 2c0:	aa1403ed 	mov	x13, x20
 2c4:	aa1403ee 	mov	x14, x20
 2c8:	aa1403ef 	mov	x15, x20
 2cc:	aa1403f0 	mov	x16, x20
 2d0:	aa1403f1 	mov	x17, x20
 2d4:	aa1403f5 	mov	x21, x20
 2d8:	aa1403f6 	mov	x22, x20
 2dc:	aa1403f7 	mov	x23, x20
 2e0:	aa1403f8 	mov	x24, x20
 2e4:	aa1403f9 	mov	x25, x20
 2e8:	aa1403fa 	mov	x26, x20
 2ec:	aa1403fb 	mov	x27, x20
 2f0:	aa1403fc 	mov	x28, x20
 2f4:	aa1403e4 	mov	x4, x20
 2f8:	aa1403e5 	mov	x5, x20
 2fc:	aa1403e6 	mov	x6, x20
 300:	aa1403e7 	mov	x7, x20
 304:	aa1403e8 	mov	x8, x20
 308:	aa1403e9 	mov	x9, x20
 30c:	aa1403ea 	mov	x10, x20
 310:	aa1403eb 	mov	x11, x20
 314:	aa1403ec 	mov	x12, x20
 318:	aa1403ed 	mov	x13, x20
 31c:	aa1403ee 	mov	x14, x20
 320:	aa1403ef 	mov	x15, x20
 324:	aa1403f0 	mov	x16, x20
 328:	aa1403f1 	mov	x17, x20
 32c:	aa1403f5 	mov	x21, x20
 330:	aa1403f6 	mov	x22, x20
 334:	aa1403f7 	mov	x23, x20
 338:	aa1403f8 	mov	x24, x20
 33c:	aa1403f9 	mov	x25, x20
 340:	aa1403fa 	mov	x26, x20
 344:	aa1403fb 	mov	x27, x20
 348:	aa1403fc 	mov	x28, x20
 34c:	aa1403e4 	mov	x4, x20
 350:	aa1403e5 	mov	x5, x20
 354:	aa1403e6 	mov	x6, x20
 358:	aa1403e7 	mov	x7, x20
 35c:	aa1403e8 	mov	x8, x20
 360:	aa1403e9 	mov	x9, x20
 364:	aa1403ea 	mov	x10, x20
 368:	aa1403eb 	mov	x11, x20
 36c:	aa1403ec 	mov	x12, x20
 370:	aa1403ed 	mov	x13, x20
 374:	aa1403ee 	mov	x14, x20
 378:	aa1403ef 	mov	x15, x20
 37c:	aa1403f0 	mov	x16, x20
 380:	aa1403f1 	mov	x17, x20
 384:	aa1403f5 	mov	x21, x20
 388:	aa1403f6 	mov	x22, x20
 38c:	aa1403f7 	mov	x23, x20
 390:	aa1403f8 	mov	x24, x20
 394:	aa1403f9 	mov	x25, x20
 398:	aa1403fa 	mov	x26, x20
 39c:	aa1403fb 	mov	x27, x20
 3a0:	aa1403fc 	mov	x28, x20
 3a4:	aa1403e4 	mov	x4, x20
 3a8:	aa1403e5 	mov	x5, x20
 3ac:	aa1403e6 	mov	x6, x20
 3b0:	aa1403e7 	mov	x7, x20
 3b4:	aa1403e8 	mov	x8, x20
 3b8:	aa1403e9 	mov	x9, x20
 3bc:	aa1403ea 	mov	x10, x20
 3c0:	aa1403eb 	mov	x11, x20
 3c4:	aa1403ec 	mov	x12, x20
 3c8:	aa1403ed 	mov	x13, x20
 3cc:	aa1403ee 	mov	x14, x20
 3d0:	aa1403ef 	mov	x15, x20
 3d4:	aa1403f0 	mov	x16, x20
 3d8:	aa1403f1 	mov	x17, x20
 3dc:	aa1403f5 	mov	x21, x20
 3e0:	aa1403f6 	mov	x22, x20
 3e4:	aa1403f7 	mov	x23, x20
 3e8:	aa1403f8 	mov	x24, x20
 3ec:	aa1403f9 	mov	x25, x20
 3f0:	aa1403fa 	mov	x26, x20
 3f4:	aa1403fb 	mov	x27, x20
 3f8:	aa1403fc 	mov	x28, x20
 3fc:	aa1403e4 	mov	x4, x20
 400:	aa1403e5 	mov	x5, x20
 404:	aa1403e6 	mov	x6, x20
 408:	aa1403e7 	mov	x7, x20
 40c:	aa1403e8 	mov	x8, x20
 410:	aa1403e9 	mov	x9, x20
 414:	aa1403ea 	mov	x10, x20
 418:	aa1403eb 	mov	x11, x20
 41c:	aa1403ec 	mov	x12, x20
 420:	aa1403ed 	mov	x13, x20
 424:	aa1403ee 	mov	x14, x20
 428:	aa1403ef 	mov	x15, x20
 42c:	aa1403f0 	mov	x16, x20
 430:	aa1403f1 	mov	x17, x20
 434:	f1000400 	subs	x0, x0, #0x1
 438:	54ffdfa1 	b.ne	0x2c  // b.any
 43c:	8b020020 	add	x0, x1, x2
 440:	a8c17bfd 	ldp	x29, x30, [sp], #16
 444:	a8c173fb 	ldp	x27, x28, [sp], #16
 448:	a8c16bf9 	ldp	x25, x26, [sp], #16
 44c:	a8c163f7 	ldp	x23, x24, [sp], #16
 450:	a8c15bf5 	ldp	x21, x22, [sp], #16
 454:	a8c153f3 	ldp	x19, x20, [sp], #16
 458:	d65f03c0 	ret

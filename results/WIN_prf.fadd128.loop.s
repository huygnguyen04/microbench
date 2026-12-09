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

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_FILL=fadd MB_N=128 ) ==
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
  30:	1e7f2bc0 	fadd	d0, d30, d31
  34:	1e7f2bc1 	fadd	d1, d30, d31
  38:	1e7f2bc2 	fadd	d2, d30, d31
  3c:	1e7f2bc3 	fadd	d3, d30, d31
  40:	1e7f2bc4 	fadd	d4, d30, d31
  44:	1e7f2bc5 	fadd	d5, d30, d31
  48:	1e7f2bc6 	fadd	d6, d30, d31
  4c:	1e7f2bc7 	fadd	d7, d30, d31
  50:	1e7f2bc8 	fadd	d8, d30, d31
  54:	1e7f2bc9 	fadd	d9, d30, d31
  58:	1e7f2bca 	fadd	d10, d30, d31
  5c:	1e7f2bcb 	fadd	d11, d30, d31
  60:	1e7f2bcc 	fadd	d12, d30, d31
  64:	1e7f2bcd 	fadd	d13, d30, d31
  68:	1e7f2bce 	fadd	d14, d30, d31
  6c:	1e7f2bcf 	fadd	d15, d30, d31
  70:	1e7f2bd0 	fadd	d16, d30, d31
  74:	1e7f2bd1 	fadd	d17, d30, d31
  78:	1e7f2bd2 	fadd	d18, d30, d31
  7c:	1e7f2bd3 	fadd	d19, d30, d31
  80:	1e7f2bd4 	fadd	d20, d30, d31
  84:	1e7f2bd5 	fadd	d21, d30, d31
  88:	1e7f2bd6 	fadd	d22, d30, d31
  8c:	1e7f2bd7 	fadd	d23, d30, d31
  90:	1e7f2bd8 	fadd	d24, d30, d31
  94:	1e7f2bd9 	fadd	d25, d30, d31
  98:	1e7f2bda 	fadd	d26, d30, d31
  9c:	1e7f2bdb 	fadd	d27, d30, d31
  a0:	1e7f2bdc 	fadd	d28, d30, d31
  a4:	1e7f2bdd 	fadd	d29, d30, d31
  a8:	1e7f2bc0 	fadd	d0, d30, d31
  ac:	1e7f2bc1 	fadd	d1, d30, d31
  b0:	1e7f2bc2 	fadd	d2, d30, d31
  b4:	1e7f2bc3 	fadd	d3, d30, d31
  b8:	1e7f2bc4 	fadd	d4, d30, d31
  bc:	1e7f2bc5 	fadd	d5, d30, d31
  c0:	1e7f2bc6 	fadd	d6, d30, d31
  c4:	1e7f2bc7 	fadd	d7, d30, d31
  c8:	1e7f2bc8 	fadd	d8, d30, d31
  cc:	1e7f2bc9 	fadd	d9, d30, d31
  d0:	1e7f2bca 	fadd	d10, d30, d31
  d4:	1e7f2bcb 	fadd	d11, d30, d31
  d8:	1e7f2bcc 	fadd	d12, d30, d31
  dc:	1e7f2bcd 	fadd	d13, d30, d31
  e0:	1e7f2bce 	fadd	d14, d30, d31
  e4:	1e7f2bcf 	fadd	d15, d30, d31
  e8:	1e7f2bd0 	fadd	d16, d30, d31
  ec:	1e7f2bd1 	fadd	d17, d30, d31
  f0:	1e7f2bd2 	fadd	d18, d30, d31
  f4:	1e7f2bd3 	fadd	d19, d30, d31
  f8:	1e7f2bd4 	fadd	d20, d30, d31
  fc:	1e7f2bd5 	fadd	d21, d30, d31
 100:	1e7f2bd6 	fadd	d22, d30, d31
 104:	1e7f2bd7 	fadd	d23, d30, d31
 108:	1e7f2bd8 	fadd	d24, d30, d31
 10c:	1e7f2bd9 	fadd	d25, d30, d31
 110:	1e7f2bda 	fadd	d26, d30, d31
 114:	1e7f2bdb 	fadd	d27, d30, d31
 118:	1e7f2bdc 	fadd	d28, d30, d31
 11c:	1e7f2bdd 	fadd	d29, d30, d31
 120:	1e7f2bc0 	fadd	d0, d30, d31
 124:	1e7f2bc1 	fadd	d1, d30, d31
 128:	1e7f2bc2 	fadd	d2, d30, d31
 12c:	1e7f2bc3 	fadd	d3, d30, d31
 130:	1e7f2bc4 	fadd	d4, d30, d31
 134:	1e7f2bc5 	fadd	d5, d30, d31
 138:	1e7f2bc6 	fadd	d6, d30, d31
 13c:	1e7f2bc7 	fadd	d7, d30, d31
 140:	1e7f2bc8 	fadd	d8, d30, d31
 144:	1e7f2bc9 	fadd	d9, d30, d31
 148:	1e7f2bca 	fadd	d10, d30, d31
 14c:	1e7f2bcb 	fadd	d11, d30, d31
 150:	1e7f2bcc 	fadd	d12, d30, d31
 154:	1e7f2bcd 	fadd	d13, d30, d31
 158:	1e7f2bce 	fadd	d14, d30, d31
 15c:	1e7f2bcf 	fadd	d15, d30, d31
 160:	1e7f2bd0 	fadd	d16, d30, d31
 164:	1e7f2bd1 	fadd	d17, d30, d31
 168:	1e7f2bd2 	fadd	d18, d30, d31
 16c:	1e7f2bd3 	fadd	d19, d30, d31
 170:	1e7f2bd4 	fadd	d20, d30, d31
 174:	1e7f2bd5 	fadd	d21, d30, d31
 178:	1e7f2bd6 	fadd	d22, d30, d31
 17c:	1e7f2bd7 	fadd	d23, d30, d31
 180:	1e7f2bd8 	fadd	d24, d30, d31
 184:	1e7f2bd9 	fadd	d25, d30, d31
 188:	1e7f2bda 	fadd	d26, d30, d31
 18c:	1e7f2bdb 	fadd	d27, d30, d31
 190:	1e7f2bdc 	fadd	d28, d30, d31
 194:	1e7f2bdd 	fadd	d29, d30, d31
 198:	1e7f2bc0 	fadd	d0, d30, d31
 19c:	1e7f2bc1 	fadd	d1, d30, d31
 1a0:	1e7f2bc2 	fadd	d2, d30, d31
 1a4:	1e7f2bc3 	fadd	d3, d30, d31
 1a8:	1e7f2bc4 	fadd	d4, d30, d31
 1ac:	1e7f2bc5 	fadd	d5, d30, d31
 1b0:	1e7f2bc6 	fadd	d6, d30, d31
 1b4:	1e7f2bc7 	fadd	d7, d30, d31
 1b8:	1e7f2bc8 	fadd	d8, d30, d31
 1bc:	1e7f2bc9 	fadd	d9, d30, d31
 1c0:	1e7f2bca 	fadd	d10, d30, d31
 1c4:	1e7f2bcb 	fadd	d11, d30, d31
 1c8:	1e7f2bcc 	fadd	d12, d30, d31
 1cc:	1e7f2bcd 	fadd	d13, d30, d31
 1d0:	1e7f2bce 	fadd	d14, d30, d31
 1d4:	1e7f2bcf 	fadd	d15, d30, d31
 1d8:	1e7f2bd0 	fadd	d16, d30, d31
 1dc:	1e7f2bd1 	fadd	d17, d30, d31
 1e0:	1e7f2bd2 	fadd	d18, d30, d31
 1e4:	1e7f2bd3 	fadd	d19, d30, d31
 1e8:	1e7f2bd4 	fadd	d20, d30, d31
 1ec:	1e7f2bd5 	fadd	d21, d30, d31
 1f0:	1e7f2bd6 	fadd	d22, d30, d31
 1f4:	1e7f2bd7 	fadd	d23, d30, d31
 1f8:	1e7f2bd8 	fadd	d24, d30, d31
 1fc:	1e7f2bd9 	fadd	d25, d30, d31
 200:	1e7f2bda 	fadd	d26, d30, d31
 204:	1e7f2bdb 	fadd	d27, d30, d31
 208:	1e7f2bdc 	fadd	d28, d30, d31
 20c:	1e7f2bdd 	fadd	d29, d30, d31
 210:	1e7f2bc0 	fadd	d0, d30, d31
 214:	1e7f2bc1 	fadd	d1, d30, d31
 218:	1e7f2bc2 	fadd	d2, d30, d31
 21c:	1e7f2bc3 	fadd	d3, d30, d31
 220:	1e7f2bc4 	fadd	d4, d30, d31
 224:	1e7f2bc5 	fadd	d5, d30, d31
 228:	1e7f2bc6 	fadd	d6, d30, d31
 22c:	1e7f2bc7 	fadd	d7, d30, d31
 230:	f9400042 	ldr	x2, [x2]
 234:	1e7f2bc8 	fadd	d8, d30, d31
 238:	1e7f2bc9 	fadd	d9, d30, d31
 23c:	1e7f2bca 	fadd	d10, d30, d31
 240:	1e7f2bcb 	fadd	d11, d30, d31
 244:	1e7f2bcc 	fadd	d12, d30, d31
 248:	1e7f2bcd 	fadd	d13, d30, d31
 24c:	1e7f2bce 	fadd	d14, d30, d31
 250:	1e7f2bcf 	fadd	d15, d30, d31
 254:	1e7f2bd0 	fadd	d16, d30, d31
 258:	1e7f2bd1 	fadd	d17, d30, d31
 25c:	1e7f2bd2 	fadd	d18, d30, d31
 260:	1e7f2bd3 	fadd	d19, d30, d31
 264:	1e7f2bd4 	fadd	d20, d30, d31
 268:	1e7f2bd5 	fadd	d21, d30, d31
 26c:	1e7f2bd6 	fadd	d22, d30, d31
 270:	1e7f2bd7 	fadd	d23, d30, d31
 274:	1e7f2bd8 	fadd	d24, d30, d31
 278:	1e7f2bd9 	fadd	d25, d30, d31
 27c:	1e7f2bda 	fadd	d26, d30, d31
 280:	1e7f2bdb 	fadd	d27, d30, d31
 284:	1e7f2bdc 	fadd	d28, d30, d31
 288:	1e7f2bdd 	fadd	d29, d30, d31
 28c:	1e7f2bc0 	fadd	d0, d30, d31
 290:	1e7f2bc1 	fadd	d1, d30, d31
 294:	1e7f2bc2 	fadd	d2, d30, d31
 298:	1e7f2bc3 	fadd	d3, d30, d31
 29c:	1e7f2bc4 	fadd	d4, d30, d31
 2a0:	1e7f2bc5 	fadd	d5, d30, d31
 2a4:	1e7f2bc6 	fadd	d6, d30, d31
 2a8:	1e7f2bc7 	fadd	d7, d30, d31
 2ac:	1e7f2bc8 	fadd	d8, d30, d31
 2b0:	1e7f2bc9 	fadd	d9, d30, d31
 2b4:	1e7f2bca 	fadd	d10, d30, d31
 2b8:	1e7f2bcb 	fadd	d11, d30, d31
 2bc:	1e7f2bcc 	fadd	d12, d30, d31
 2c0:	1e7f2bcd 	fadd	d13, d30, d31
 2c4:	1e7f2bce 	fadd	d14, d30, d31
 2c8:	1e7f2bcf 	fadd	d15, d30, d31
 2cc:	1e7f2bd0 	fadd	d16, d30, d31
 2d0:	1e7f2bd1 	fadd	d17, d30, d31
 2d4:	1e7f2bd2 	fadd	d18, d30, d31
 2d8:	1e7f2bd3 	fadd	d19, d30, d31
 2dc:	1e7f2bd4 	fadd	d20, d30, d31
 2e0:	1e7f2bd5 	fadd	d21, d30, d31
 2e4:	1e7f2bd6 	fadd	d22, d30, d31
 2e8:	1e7f2bd7 	fadd	d23, d30, d31
 2ec:	1e7f2bd8 	fadd	d24, d30, d31
 2f0:	1e7f2bd9 	fadd	d25, d30, d31
 2f4:	1e7f2bda 	fadd	d26, d30, d31
 2f8:	1e7f2bdb 	fadd	d27, d30, d31
 2fc:	1e7f2bdc 	fadd	d28, d30, d31
 300:	1e7f2bdd 	fadd	d29, d30, d31
 304:	1e7f2bc0 	fadd	d0, d30, d31
 308:	1e7f2bc1 	fadd	d1, d30, d31
 30c:	1e7f2bc2 	fadd	d2, d30, d31
 310:	1e7f2bc3 	fadd	d3, d30, d31
 314:	1e7f2bc4 	fadd	d4, d30, d31
 318:	1e7f2bc5 	fadd	d5, d30, d31
 31c:	1e7f2bc6 	fadd	d6, d30, d31
 320:	1e7f2bc7 	fadd	d7, d30, d31
 324:	1e7f2bc8 	fadd	d8, d30, d31
 328:	1e7f2bc9 	fadd	d9, d30, d31
 32c:	1e7f2bca 	fadd	d10, d30, d31
 330:	1e7f2bcb 	fadd	d11, d30, d31
 334:	1e7f2bcc 	fadd	d12, d30, d31
 338:	1e7f2bcd 	fadd	d13, d30, d31
 33c:	1e7f2bce 	fadd	d14, d30, d31
 340:	1e7f2bcf 	fadd	d15, d30, d31
 344:	1e7f2bd0 	fadd	d16, d30, d31
 348:	1e7f2bd1 	fadd	d17, d30, d31
 34c:	1e7f2bd2 	fadd	d18, d30, d31
 350:	1e7f2bd3 	fadd	d19, d30, d31
 354:	1e7f2bd4 	fadd	d20, d30, d31
 358:	1e7f2bd5 	fadd	d21, d30, d31
 35c:	1e7f2bd6 	fadd	d22, d30, d31
 360:	1e7f2bd7 	fadd	d23, d30, d31
 364:	1e7f2bd8 	fadd	d24, d30, d31
 368:	1e7f2bd9 	fadd	d25, d30, d31
 36c:	1e7f2bda 	fadd	d26, d30, d31
 370:	1e7f2bdb 	fadd	d27, d30, d31
 374:	1e7f2bdc 	fadd	d28, d30, d31
 378:	1e7f2bdd 	fadd	d29, d30, d31
 37c:	1e7f2bc0 	fadd	d0, d30, d31
 380:	1e7f2bc1 	fadd	d1, d30, d31
 384:	1e7f2bc2 	fadd	d2, d30, d31
 388:	1e7f2bc3 	fadd	d3, d30, d31
 38c:	1e7f2bc4 	fadd	d4, d30, d31
 390:	1e7f2bc5 	fadd	d5, d30, d31
 394:	1e7f2bc6 	fadd	d6, d30, d31
 398:	1e7f2bc7 	fadd	d7, d30, d31
 39c:	1e7f2bc8 	fadd	d8, d30, d31
 3a0:	1e7f2bc9 	fadd	d9, d30, d31
 3a4:	1e7f2bca 	fadd	d10, d30, d31
 3a8:	1e7f2bcb 	fadd	d11, d30, d31
 3ac:	1e7f2bcc 	fadd	d12, d30, d31
 3b0:	1e7f2bcd 	fadd	d13, d30, d31
 3b4:	1e7f2bce 	fadd	d14, d30, d31
 3b8:	1e7f2bcf 	fadd	d15, d30, d31
 3bc:	1e7f2bd0 	fadd	d16, d30, d31
 3c0:	1e7f2bd1 	fadd	d17, d30, d31
 3c4:	1e7f2bd2 	fadd	d18, d30, d31
 3c8:	1e7f2bd3 	fadd	d19, d30, d31
 3cc:	1e7f2bd4 	fadd	d20, d30, d31
 3d0:	1e7f2bd5 	fadd	d21, d30, d31
 3d4:	1e7f2bd6 	fadd	d22, d30, d31
 3d8:	1e7f2bd7 	fadd	d23, d30, d31
 3dc:	1e7f2bd8 	fadd	d24, d30, d31
 3e0:	1e7f2bd9 	fadd	d25, d30, d31
 3e4:	1e7f2bda 	fadd	d26, d30, d31
 3e8:	1e7f2bdb 	fadd	d27, d30, d31
 3ec:	1e7f2bdc 	fadd	d28, d30, d31
 3f0:	1e7f2bdd 	fadd	d29, d30, d31
 3f4:	1e7f2bc0 	fadd	d0, d30, d31
 3f8:	1e7f2bc1 	fadd	d1, d30, d31
 3fc:	1e7f2bc2 	fadd	d2, d30, d31
 400:	1e7f2bc3 	fadd	d3, d30, d31
 404:	1e7f2bc4 	fadd	d4, d30, d31
 408:	1e7f2bc5 	fadd	d5, d30, d31
 40c:	1e7f2bc6 	fadd	d6, d30, d31
 410:	1e7f2bc7 	fadd	d7, d30, d31
 414:	1e7f2bc8 	fadd	d8, d30, d31
 418:	1e7f2bc9 	fadd	d9, d30, d31
 41c:	1e7f2bca 	fadd	d10, d30, d31
 420:	1e7f2bcb 	fadd	d11, d30, d31
 424:	1e7f2bcc 	fadd	d12, d30, d31
 428:	1e7f2bcd 	fadd	d13, d30, d31
 42c:	1e7f2bce 	fadd	d14, d30, d31
 430:	1e7f2bcf 	fadd	d15, d30, d31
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

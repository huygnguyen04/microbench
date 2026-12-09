00000000004014e8 <loop>:
  4014e8:	adrp	x3, 4b1000 <_dl_main_map+0x80>
  4014ec:	add	x3, x3, #0x910
  4014f0:	ldp	x2, x1, [x3, #480]
  4014f4:	ldr	x16, [x3, #496]
  4014f8:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400b20 <mb_int>
bl	400b20 <mb_int>
bl	400b20 <mb_int>
bl	400b20 <mb_int>
bl	400b20 <mb_int>
bl	400b20 <mb_int>
bl	400b20 <mb_int>
bl	400b20 <mb_int>
bl	400b64 <mb_die>
bl	401408 <mdp_pairs_tables>
bl	402820 <getenv>
bl	423040 <strcmp>
bl	400b20 <mb_int>
bl	400bc0 <jit_open_at>
bl	401180 <mdp_gen_pairs.constprop.0>
bl	400d80 <m1roi_open>
bl	428000 <syscall>
bl	413d00 <_IO_new_fopen>
bl	4040e0 <__isoc23_fscanf>
bl	413680 <_IO_new_fclose>
bl	401f4c <_setjmp>
bl	427dc0 <__ioctl>
bl	427dc0 <__ioctl>
bl	4014e8 <loop>
bl	40100c <m1_roi_end>
bl	401408 <mdp_pairs_tables>
bl	400bc0 <jit_open_at>
bl	401180 <mdp_gen_pairs.constprop.0>
bl	400d80 <m1roi_open>
bl	400d80 <m1roi_open>
bl	4266a0 <__nanosleep>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_FLUSH=32 ) ==
0000000000000000 <.data>:
   0:	d283ffea 	mov	x10, #0x1fff                	// #8191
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
  ac:	f9402047 	ldr	x7, [x2, #64]
  b0:	f94000e7 	ldr	x7, [x7]
  b4:	8b0900e7 	add	x7, x7, x9
  b8:	f90000e0 	str	x0, [x7]
  bc:	f9402168 	ldr	x8, [x11, #64]
  c0:	f9402447 	ldr	x7, [x2, #72]
  c4:	f94000e7 	ldr	x7, [x7]
  c8:	8b0900e7 	add	x7, x7, x9
  cc:	f90000e0 	str	x0, [x7]
  d0:	f9402568 	ldr	x8, [x11, #72]
  d4:	f9402847 	ldr	x7, [x2, #80]
  d8:	f94000e7 	ldr	x7, [x7]
  dc:	8b0900e7 	add	x7, x7, x9
  e0:	f90000e0 	str	x0, [x7]
  e4:	f9402968 	ldr	x8, [x11, #80]
  e8:	f9402c47 	ldr	x7, [x2, #88]
  ec:	f94000e7 	ldr	x7, [x7]
  f0:	8b0900e7 	add	x7, x7, x9
  f4:	f90000e0 	str	x0, [x7]
  f8:	f9402d68 	ldr	x8, [x11, #88]
  fc:	f9403047 	ldr	x7, [x2, #96]
 100:	f94000e7 	ldr	x7, [x7]
 104:	8b0900e7 	add	x7, x7, x9
 108:	f90000e0 	str	x0, [x7]
 10c:	f9403168 	ldr	x8, [x11, #96]
 110:	f9403447 	ldr	x7, [x2, #104]
 114:	f94000e7 	ldr	x7, [x7]
 118:	8b0900e7 	add	x7, x7, x9
 11c:	f90000e0 	str	x0, [x7]
 120:	f9403568 	ldr	x8, [x11, #104]
 124:	f9403847 	ldr	x7, [x2, #112]
 128:	f94000e7 	ldr	x7, [x7]
 12c:	8b0900e7 	add	x7, x7, x9
 130:	f90000e0 	str	x0, [x7]
 134:	f9403968 	ldr	x8, [x11, #112]
 138:	f9403c47 	ldr	x7, [x2, #120]
 13c:	f94000e7 	ldr	x7, [x7]
 140:	8b0900e7 	add	x7, x7, x9
 144:	f90000e0 	str	x0, [x7]
 148:	f9403d68 	ldr	x8, [x11, #120]
 14c:	d280100c 	mov	x12, #0x80                  	// #128
 150:	8b0c0129 	add	x9, x9, x12
 154:	8a0a0129 	and	x9, x9, x10
 158:	8b09002b 	add	x11, x1, x9
 15c:	f1000400 	subs	x0, x0, #0x1
 160:	54fff561 	b.ne	0xc  // b.any
 164:	aa0803e0 	mov	x0, x8
 168:	d65f03c0 	ret
 16c:	d287ffea 	mov	x10, #0x3fff                	// #16383
 170:	d2800009 	mov	x9, #0x0                   	// #0
 174:	aa0103eb 	mov	x11, x1
 178:	f9400047 	ldr	x7, [x2]
 17c:	f94000e7 	ldr	x7, [x7]
 180:	8b0900e7 	add	x7, x7, x9
 184:	f90000e0 	str	x0, [x7]
 188:	f9400168 	ldr	x8, [x11]
 18c:	f9400447 	ldr	x7, [x2, #8]
 190:	f94000e7 	ldr	x7, [x7]
 194:	8b0900e7 	add	x7, x7, x9
 198:	f90000e0 	str	x0, [x7]
 19c:	f9400568 	ldr	x8, [x11, #8]
 1a0:	f9400847 	ldr	x7, [x2, #16]
 1a4:	f94000e7 	ldr	x7, [x7]
 1a8:	8b0900e7 	add	x7, x7, x9
 1ac:	f90000e0 	str	x0, [x7]
 1b0:	f9400968 	ldr	x8, [x11, #16]
 1b4:	f9400c47 	ldr	x7, [x2, #24]
 1b8:	f94000e7 	ldr	x7, [x7]
 1bc:	8b0900e7 	add	x7, x7, x9
 1c0:	f90000e0 	str	x0, [x7]
 1c4:	f9400d68 	ldr	x8, [x11, #24]
 1c8:	f9401047 	ldr	x7, [x2, #32]
 1cc:	f94000e7 	ldr	x7, [x7]
 1d0:	8b0900e7 	add	x7, x7, x9
 1d4:	f90000e0 	str	x0, [x7]
 1d8:	f9401168 	ldr	x8, [x11, #32]
 1dc:	f9401447 	ldr	x7, [x2, #40]
 1e0:	f94000e7 	ldr	x7, [x7]
 1e4:	8b0900e7 	add	x7, x7, x9
 1e8:	f90000e0 	str	x0, [x7]
 1ec:	f9401568 	ldr	x8, [x11, #40]
 1f0:	f9401847 	ldr	x7, [x2, #48]
 1f4:	f94000e7 	ldr	x7, [x7]
 1f8:	8b0900e7 	add	x7, x7, x9
 1fc:	f90000e0 	str	x0, [x7]
 200:	f9401968 	ldr	x8, [x11, #48]
 204:	f9401c47 	ldr	x7, [x2, #56]
 208:	f94000e7 	ldr	x7, [x7]
 20c:	8b0900e7 	add	x7, x7, x9
 210:	f90000e0 	str	x0, [x7]
 214:	f9401d68 	ldr	x8, [x11, #56]
 218:	f9402047 	ldr	x7, [x2, #64]
 21c:	f94000e7 	ldr	x7, [x7]
 220:	8b0900e7 	add	x7, x7, x9
 224:	f90000e0 	str	x0, [x7]
 228:	f9402168 	ldr	x8, [x11, #64]
 22c:	f9402447 	ldr	x7, [x2, #72]
 230:	f94000e7 	ldr	x7, [x7]
 234:	8b0900e7 	add	x7, x7, x9
 238:	f90000e0 	str	x0, [x7]
 23c:	f9402568 	ldr	x8, [x11, #72]
 240:	f9402847 	ldr	x7, [x2, #80]
 244:	f94000e7 	ldr	x7, [x7]
 248:	8b0900e7 	add	x7, x7, x9
 24c:	f90000e0 	str	x0, [x7]
 250:	f9402968 	ldr	x8, [x11, #80]
 254:	f9402c47 	ldr	x7, [x2, #88]
 258:	f94000e7 	ldr	x7, [x7]
 25c:	8b0900e7 	add	x7, x7, x9
 260:	f90000e0 	str	x0, [x7]
 264:	f9402d68 	ldr	x8, [x11, #88]
 268:	f9403047 	ldr	x7, [x2, #96]
 26c:	f94000e7 	ldr	x7, [x7]
 270:	8b0900e7 	add	x7, x7, x9
 274:	f90000e0 	str	x0, [x7]
 278:	f9403168 	ldr	x8, [x11, #96]
 27c:	f9403447 	ldr	x7, [x2, #104]
 280:	f94000e7 	ldr	x7, [x7]
 284:	8b0900e7 	add	x7, x7, x9
 288:	f90000e0 	str	x0, [x7]
 28c:	f9403568 	ldr	x8, [x11, #104]
 290:	f9403847 	ldr	x7, [x2, #112]
 294:	f94000e7 	ldr	x7, [x7]
 298:	8b0900e7 	add	x7, x7, x9
 29c:	f90000e0 	str	x0, [x7]
 2a0:	f9403968 	ldr	x8, [x11, #112]
 2a4:	f9403c47 	ldr	x7, [x2, #120]
 2a8:	f94000e7 	ldr	x7, [x7]
 2ac:	8b0900e7 	add	x7, x7, x9
 2b0:	f90000e0 	str	x0, [x7]
 2b4:	f9403d68 	ldr	x8, [x11, #120]
 2b8:	f9404047 	ldr	x7, [x2, #128]
 2bc:	f94000e7 	ldr	x7, [x7]
 2c0:	8b0900e7 	add	x7, x7, x9
 2c4:	f90000e0 	str	x0, [x7]
 2c8:	f9404168 	ldr	x8, [x11, #128]
 2cc:	f9404447 	ldr	x7, [x2, #136]
 2d0:	f94000e7 	ldr	x7, [x7]
 2d4:	8b0900e7 	add	x7, x7, x9
 2d8:	f90000e0 	str	x0, [x7]
 2dc:	f9404568 	ldr	x8, [x11, #136]
 2e0:	f9404847 	ldr	x7, [x2, #144]
 2e4:	f94000e7 	ldr	x7, [x7]
 2e8:	8b0900e7 	add	x7, x7, x9
 2ec:	f90000e0 	str	x0, [x7]
 2f0:	f9404968 	ldr	x8, [x11, #144]
 2f4:	f9404c47 	ldr	x7, [x2, #152]
 2f8:	f94000e7 	ldr	x7, [x7]
 2fc:	8b0900e7 	add	x7, x7, x9
 300:	f90000e0 	str	x0, [x7]
 304:	f9404d68 	ldr	x8, [x11, #152]
 308:	f9405047 	ldr	x7, [x2, #160]
 30c:	f94000e7 	ldr	x7, [x7]
 310:	8b0900e7 	add	x7, x7, x9
 314:	f90000e0 	str	x0, [x7]
 318:	f9405168 	ldr	x8, [x11, #160]
 31c:	f9405447 	ldr	x7, [x2, #168]
 320:	f94000e7 	ldr	x7, [x7]
 324:	8b0900e7 	add	x7, x7, x9
 328:	f90000e0 	str	x0, [x7]
 32c:	f9405568 	ldr	x8, [x11, #168]
 330:	f9405847 	ldr	x7, [x2, #176]
 334:	f94000e7 	ldr	x7, [x7]
 338:	8b0900e7 	add	x7, x7, x9
 33c:	f90000e0 	str	x0, [x7]
 340:	f9405968 	ldr	x8, [x11, #176]
 344:	f9405c47 	ldr	x7, [x2, #184]
 348:	f94000e7 	ldr	x7, [x7]
 34c:	8b0900e7 	add	x7, x7, x9
 350:	f90000e0 	str	x0, [x7]
 354:	f9405d68 	ldr	x8, [x11, #184]
 358:	f9406047 	ldr	x7, [x2, #192]
 35c:	f94000e7 	ldr	x7, [x7]
 360:	8b0900e7 	add	x7, x7, x9
 364:	f90000e0 	str	x0, [x7]
 368:	f9406168 	ldr	x8, [x11, #192]
 36c:	f9406447 	ldr	x7, [x2, #200]
 370:	f94000e7 	ldr	x7, [x7]
 374:	8b0900e7 	add	x7, x7, x9
 378:	f90000e0 	str	x0, [x7]
 37c:	f9406568 	ldr	x8, [x11, #200]
 380:	f9406847 	ldr	x7, [x2, #208]
 384:	f94000e7 	ldr	x7, [x7]
 388:	8b0900e7 	add	x7, x7, x9
 38c:	f90000e0 	str	x0, [x7]
 390:	f9406968 	ldr	x8, [x11, #208]
 394:	f9406c47 	ldr	x7, [x2, #216]
 398:	f94000e7 	ldr	x7, [x7]
 39c:	8b0900e7 	add	x7, x7, x9
 3a0:	f90000e0 	str	x0, [x7]
 3a4:	f9406d68 	ldr	x8, [x11, #216]
 3a8:	f9407047 	ldr	x7, [x2, #224]
 3ac:	f94000e7 	ldr	x7, [x7]
 3b0:	8b0900e7 	add	x7, x7, x9
 3b4:	f90000e0 	str	x0, [x7]
 3b8:	f9407168 	ldr	x8, [x11, #224]
 3bc:	f9407447 	ldr	x7, [x2, #232]
 3c0:	f94000e7 	ldr	x7, [x7]
 3c4:	8b0900e7 	add	x7, x7, x9
 3c8:	f90000e0 	str	x0, [x7]
 3cc:	f9407568 	ldr	x8, [x11, #232]
 3d0:	f9407847 	ldr	x7, [x2, #240]
 3d4:	f94000e7 	ldr	x7, [x7]
 3d8:	8b0900e7 	add	x7, x7, x9
 3dc:	f90000e0 	str	x0, [x7]
 3e0:	f9407968 	ldr	x8, [x11, #240]
 3e4:	f9407c47 	ldr	x7, [x2, #248]
 3e8:	f94000e7 	ldr	x7, [x7]
 3ec:	8b0900e7 	add	x7, x7, x9
 3f0:	f90000e0 	str	x0, [x7]
 3f4:	f9407d68 	ldr	x8, [x11, #248]
 3f8:	d280200c 	mov	x12, #0x100                 	// #256
 3fc:	8b0c0129 	add	x9, x9, x12
 400:	8a0a0129 	and	x9, x9, x10
 404:	8b09002b 	add	x11, x1, x9
 408:	f1000400 	subs	x0, x0, #0x1
 40c:	54ffeb61 	b.ne	0x178  // b.any
 410:	aa0803e0 	mov	x0, x8
 414:	d65f03c0 	ret

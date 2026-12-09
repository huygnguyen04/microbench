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

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_FLUSH=128 ) ==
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
 16c:	d29fffea 	mov	x10, #0xffff                	// #65535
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
 3f8:	f9408047 	ldr	x7, [x2, #256]
 3fc:	f94000e7 	ldr	x7, [x7]
 400:	8b0900e7 	add	x7, x7, x9
 404:	f90000e0 	str	x0, [x7]
 408:	f9408168 	ldr	x8, [x11, #256]
 40c:	f9408447 	ldr	x7, [x2, #264]
 410:	f94000e7 	ldr	x7, [x7]
 414:	8b0900e7 	add	x7, x7, x9
 418:	f90000e0 	str	x0, [x7]
 41c:	f9408568 	ldr	x8, [x11, #264]
 420:	f9408847 	ldr	x7, [x2, #272]
 424:	f94000e7 	ldr	x7, [x7]
 428:	8b0900e7 	add	x7, x7, x9
 42c:	f90000e0 	str	x0, [x7]
 430:	f9408968 	ldr	x8, [x11, #272]
 434:	f9408c47 	ldr	x7, [x2, #280]
 438:	f94000e7 	ldr	x7, [x7]
 43c:	8b0900e7 	add	x7, x7, x9
 440:	f90000e0 	str	x0, [x7]
 444:	f9408d68 	ldr	x8, [x11, #280]
 448:	f9409047 	ldr	x7, [x2, #288]
 44c:	f94000e7 	ldr	x7, [x7]
 450:	8b0900e7 	add	x7, x7, x9
 454:	f90000e0 	str	x0, [x7]
 458:	f9409168 	ldr	x8, [x11, #288]
 45c:	f9409447 	ldr	x7, [x2, #296]
 460:	f94000e7 	ldr	x7, [x7]
 464:	8b0900e7 	add	x7, x7, x9
 468:	f90000e0 	str	x0, [x7]
 46c:	f9409568 	ldr	x8, [x11, #296]
 470:	f9409847 	ldr	x7, [x2, #304]
 474:	f94000e7 	ldr	x7, [x7]
 478:	8b0900e7 	add	x7, x7, x9
 47c:	f90000e0 	str	x0, [x7]
 480:	f9409968 	ldr	x8, [x11, #304]
 484:	f9409c47 	ldr	x7, [x2, #312]
 488:	f94000e7 	ldr	x7, [x7]
 48c:	8b0900e7 	add	x7, x7, x9
 490:	f90000e0 	str	x0, [x7]
 494:	f9409d68 	ldr	x8, [x11, #312]
 498:	f940a047 	ldr	x7, [x2, #320]
 49c:	f94000e7 	ldr	x7, [x7]
 4a0:	8b0900e7 	add	x7, x7, x9
 4a4:	f90000e0 	str	x0, [x7]
 4a8:	f940a168 	ldr	x8, [x11, #320]
 4ac:	f940a447 	ldr	x7, [x2, #328]
 4b0:	f94000e7 	ldr	x7, [x7]
 4b4:	8b0900e7 	add	x7, x7, x9
 4b8:	f90000e0 	str	x0, [x7]
 4bc:	f940a568 	ldr	x8, [x11, #328]
 4c0:	f940a847 	ldr	x7, [x2, #336]
 4c4:	f94000e7 	ldr	x7, [x7]
 4c8:	8b0900e7 	add	x7, x7, x9
 4cc:	f90000e0 	str	x0, [x7]
 4d0:	f940a968 	ldr	x8, [x11, #336]
 4d4:	f940ac47 	ldr	x7, [x2, #344]
 4d8:	f94000e7 	ldr	x7, [x7]
 4dc:	8b0900e7 	add	x7, x7, x9
 4e0:	f90000e0 	str	x0, [x7]
 4e4:	f940ad68 	ldr	x8, [x11, #344]
 4e8:	f940b047 	ldr	x7, [x2, #352]
 4ec:	f94000e7 	ldr	x7, [x7]
 4f0:	8b0900e7 	add	x7, x7, x9
 4f4:	f90000e0 	str	x0, [x7]
 4f8:	f940b168 	ldr	x8, [x11, #352]
 4fc:	f940b447 	ldr	x7, [x2, #360]
 500:	f94000e7 	ldr	x7, [x7]
 504:	8b0900e7 	add	x7, x7, x9
 508:	f90000e0 	str	x0, [x7]
 50c:	f940b568 	ldr	x8, [x11, #360]
 510:	f940b847 	ldr	x7, [x2, #368]
 514:	f94000e7 	ldr	x7, [x7]
 518:	8b0900e7 	add	x7, x7, x9
 51c:	f90000e0 	str	x0, [x7]
 520:	f940b968 	ldr	x8, [x11, #368]
 524:	f940bc47 	ldr	x7, [x2, #376]
 528:	f94000e7 	ldr	x7, [x7]
 52c:	8b0900e7 	add	x7, x7, x9
 530:	f90000e0 	str	x0, [x7]
 534:	f940bd68 	ldr	x8, [x11, #376]
 538:	f940c047 	ldr	x7, [x2, #384]
 53c:	f94000e7 	ldr	x7, [x7]
 540:	8b0900e7 	add	x7, x7, x9
 544:	f90000e0 	str	x0, [x7]
 548:	f940c168 	ldr	x8, [x11, #384]
 54c:	f940c447 	ldr	x7, [x2, #392]
 550:	f94000e7 	ldr	x7, [x7]
 554:	8b0900e7 	add	x7, x7, x9
 558:	f90000e0 	str	x0, [x7]
 55c:	f940c568 	ldr	x8, [x11, #392]
 560:	f940c847 	ldr	x7, [x2, #400]
 564:	f94000e7 	ldr	x7, [x7]
 568:	8b0900e7 	add	x7, x7, x9
 56c:	f90000e0 	str	x0, [x7]
 570:	f940c968 	ldr	x8, [x11, #400]
 574:	f940cc47 	ldr	x7, [x2, #408]
 578:	f94000e7 	ldr	x7, [x7]
 57c:	8b0900e7 	add	x7, x7, x9
 580:	f90000e0 	str	x0, [x7]
 584:	f940cd68 	ldr	x8, [x11, #408]
 588:	f940d047 	ldr	x7, [x2, #416]
 58c:	f94000e7 	ldr	x7, [x7]
 590:	8b0900e7 	add	x7, x7, x9
 594:	f90000e0 	str	x0, [x7]
 598:	f940d168 	ldr	x8, [x11, #416]
 59c:	f940d447 	ldr	x7, [x2, #424]
 5a0:	f94000e7 	ldr	x7, [x7]
 5a4:	8b0900e7 	add	x7, x7, x9
 5a8:	f90000e0 	str	x0, [x7]
 5ac:	f940d568 	ldr	x8, [x11, #424]
 5b0:	f940d847 	ldr	x7, [x2, #432]
 5b4:	f94000e7 	ldr	x7, [x7]
 5b8:	8b0900e7 	add	x7, x7, x9
 5bc:	f90000e0 	str	x0, [x7]
 5c0:	f940d968 	ldr	x8, [x11, #432]
 5c4:	f940dc47 	ldr	x7, [x2, #440]
 5c8:	f94000e7 	ldr	x7, [x7]
 5cc:	8b0900e7 	add	x7, x7, x9
 5d0:	f90000e0 	str	x0, [x7]
 5d4:	f940dd68 	ldr	x8, [x11, #440]
 5d8:	f940e047 	ldr	x7, [x2, #448]
 5dc:	f94000e7 	ldr	x7, [x7]
 5e0:	8b0900e7 	add	x7, x7, x9
 5e4:	f90000e0 	str	x0, [x7]
 5e8:	f940e168 	ldr	x8, [x11, #448]
 5ec:	f940e447 	ldr	x7, [x2, #456]
 5f0:	f94000e7 	ldr	x7, [x7]
 5f4:	8b0900e7 	add	x7, x7, x9
 5f8:	f90000e0 	str	x0, [x7]
 5fc:	f940e568 	ldr	x8, [x11, #456]
 600:	f940e847 	ldr	x7, [x2, #464]
 604:	f94000e7 	ldr	x7, [x7]
 608:	8b0900e7 	add	x7, x7, x9
 60c:	f90000e0 	str	x0, [x7]
 610:	f940e968 	ldr	x8, [x11, #464]
 614:	f940ec47 	ldr	x7, [x2, #472]
 618:	f94000e7 	ldr	x7, [x7]
 61c:	8b0900e7 	add	x7, x7, x9
 620:	f90000e0 	str	x0, [x7]
 624:	f940ed68 	ldr	x8, [x11, #472]
 628:	f940f047 	ldr	x7, [x2, #480]
 62c:	f94000e7 	ldr	x7, [x7]
 630:	8b0900e7 	add	x7, x7, x9
 634:	f90000e0 	str	x0, [x7]
 638:	f940f168 	ldr	x8, [x11, #480]
 63c:	f940f447 	ldr	x7, [x2, #488]
 640:	f94000e7 	ldr	x7, [x7]
 644:	8b0900e7 	add	x7, x7, x9
 648:	f90000e0 	str	x0, [x7]
 64c:	f940f568 	ldr	x8, [x11, #488]
 650:	f940f847 	ldr	x7, [x2, #496]
 654:	f94000e7 	ldr	x7, [x7]
 658:	8b0900e7 	add	x7, x7, x9
 65c:	f90000e0 	str	x0, [x7]
 660:	f940f968 	ldr	x8, [x11, #496]
 664:	f940fc47 	ldr	x7, [x2, #504]
 668:	f94000e7 	ldr	x7, [x7]
 66c:	8b0900e7 	add	x7, x7, x9
 670:	f90000e0 	str	x0, [x7]
 674:	f940fd68 	ldr	x8, [x11, #504]
 678:	f9410047 	ldr	x7, [x2, #512]
 67c:	f94000e7 	ldr	x7, [x7]
 680:	8b0900e7 	add	x7, x7, x9
 684:	f90000e0 	str	x0, [x7]
 688:	f9410168 	ldr	x8, [x11, #512]
 68c:	f9410447 	ldr	x7, [x2, #520]
 690:	f94000e7 	ldr	x7, [x7]
 694:	8b0900e7 	add	x7, x7, x9
 698:	f90000e0 	str	x0, [x7]
 69c:	f9410568 	ldr	x8, [x11, #520]
 6a0:	f9410847 	ldr	x7, [x2, #528]
 6a4:	f94000e7 	ldr	x7, [x7]
 6a8:	8b0900e7 	add	x7, x7, x9
 6ac:	f90000e0 	str	x0, [x7]
 6b0:	f9410968 	ldr	x8, [x11, #528]
 6b4:	f9410c47 	ldr	x7, [x2, #536]
 6b8:	f94000e7 	ldr	x7, [x7]
 6bc:	8b0900e7 	add	x7, x7, x9
 6c0:	f90000e0 	str	x0, [x7]
 6c4:	f9410d68 	ldr	x8, [x11, #536]
 6c8:	f9411047 	ldr	x7, [x2, #544]
 6cc:	f94000e7 	ldr	x7, [x7]
 6d0:	8b0900e7 	add	x7, x7, x9
 6d4:	f90000e0 	str	x0, [x7]
 6d8:	f9411168 	ldr	x8, [x11, #544]
 6dc:	f9411447 	ldr	x7, [x2, #552]
 6e0:	f94000e7 	ldr	x7, [x7]
 6e4:	8b0900e7 	add	x7, x7, x9
 6e8:	f90000e0 	str	x0, [x7]
 6ec:	f9411568 	ldr	x8, [x11, #552]
 6f0:	f9411847 	ldr	x7, [x2, #560]
 6f4:	f94000e7 	ldr	x7, [x7]
 6f8:	8b0900e7 	add	x7, x7, x9
 6fc:	f90000e0 	str	x0, [x7]
 700:	f9411968 	ldr	x8, [x11, #560]
 704:	f9411c47 	ldr	x7, [x2, #568]
 708:	f94000e7 	ldr	x7, [x7]
 70c:	8b0900e7 	add	x7, x7, x9
 710:	f90000e0 	str	x0, [x7]
 714:	f9411d68 	ldr	x8, [x11, #568]
 718:	f9412047 	ldr	x7, [x2, #576]
 71c:	f94000e7 	ldr	x7, [x7]
 720:	8b0900e7 	add	x7, x7, x9
 724:	f90000e0 	str	x0, [x7]
 728:	f9412168 	ldr	x8, [x11, #576]
 72c:	f9412447 	ldr	x7, [x2, #584]
 730:	f94000e7 	ldr	x7, [x7]
 734:	8b0900e7 	add	x7, x7, x9
 738:	f90000e0 	str	x0, [x7]
 73c:	f9412568 	ldr	x8, [x11, #584]
 740:	f9412847 	ldr	x7, [x2, #592]
 744:	f94000e7 	ldr	x7, [x7]
 748:	8b0900e7 	add	x7, x7, x9
 74c:	f90000e0 	str	x0, [x7]
 750:	f9412968 	ldr	x8, [x11, #592]
 754:	f9412c47 	ldr	x7, [x2, #600]
 758:	f94000e7 	ldr	x7, [x7]
 75c:	8b0900e7 	add	x7, x7, x9
 760:	f90000e0 	str	x0, [x7]
 764:	f9412d68 	ldr	x8, [x11, #600]
 768:	f9413047 	ldr	x7, [x2, #608]
 76c:	f94000e7 	ldr	x7, [x7]
 770:	8b0900e7 	add	x7, x7, x9
 774:	f90000e0 	str	x0, [x7]
 778:	f9413168 	ldr	x8, [x11, #608]
 77c:	f9413447 	ldr	x7, [x2, #616]
 780:	f94000e7 	ldr	x7, [x7]
 784:	8b0900e7 	add	x7, x7, x9
 788:	f90000e0 	str	x0, [x7]
 78c:	f9413568 	ldr	x8, [x11, #616]
 790:	f9413847 	ldr	x7, [x2, #624]
 794:	f94000e7 	ldr	x7, [x7]
 798:	8b0900e7 	add	x7, x7, x9
 79c:	f90000e0 	str	x0, [x7]
 7a0:	f9413968 	ldr	x8, [x11, #624]
 7a4:	f9413c47 	ldr	x7, [x2, #632]
 7a8:	f94000e7 	ldr	x7, [x7]
 7ac:	8b0900e7 	add	x7, x7, x9
 7b0:	f90000e0 	str	x0, [x7]
 7b4:	f9413d68 	ldr	x8, [x11, #632]
 7b8:	f9414047 	ldr	x7, [x2, #640]
 7bc:	f94000e7 	ldr	x7, [x7]
 7c0:	8b0900e7 	add	x7, x7, x9
 7c4:	f90000e0 	str	x0, [x7]
 7c8:	f9414168 	ldr	x8, [x11, #640]
 7cc:	f9414447 	ldr	x7, [x2, #648]
 7d0:	f94000e7 	ldr	x7, [x7]
 7d4:	8b0900e7 	add	x7, x7, x9
 7d8:	f90000e0 	str	x0, [x7]
 7dc:	f9414568 	ldr	x8, [x11, #648]
 7e0:	f9414847 	ldr	x7, [x2, #656]
 7e4:	f94000e7 	ldr	x7, [x7]
 7e8:	8b0900e7 	add	x7, x7, x9
 7ec:	f90000e0 	str	x0, [x7]
 7f0:	f9414968 	ldr	x8, [x11, #656]
 7f4:	f9414c47 	ldr	x7, [x2, #664]
 7f8:	f94000e7 	ldr	x7, [x7]
 7fc:	8b0900e7 	add	x7, x7, x9
 800:	f90000e0 	str	x0, [x7]
 804:	f9414d68 	ldr	x8, [x11, #664]
 808:	f9415047 	ldr	x7, [x2, #672]
 80c:	f94000e7 	ldr	x7, [x7]
 810:	8b0900e7 	add	x7, x7, x9
 814:	f90000e0 	str	x0, [x7]
 818:	f9415168 	ldr	x8, [x11, #672]
 81c:	f9415447 	ldr	x7, [x2, #680]
 820:	f94000e7 	ldr	x7, [x7]
 824:	8b0900e7 	add	x7, x7, x9
 828:	f90000e0 	str	x0, [x7]
 82c:	f9415568 	ldr	x8, [x11, #680]
 830:	f9415847 	ldr	x7, [x2, #688]
 834:	f94000e7 	ldr	x7, [x7]
 838:	8b0900e7 	add	x7, x7, x9
 83c:	f90000e0 	str	x0, [x7]
 840:	f9415968 	ldr	x8, [x11, #688]
 844:	f9415c47 	ldr	x7, [x2, #696]
 848:	f94000e7 	ldr	x7, [x7]
 84c:	8b0900e7 	add	x7, x7, x9
 850:	f90000e0 	str	x0, [x7]
 854:	f9415d68 	ldr	x8, [x11, #696]
 858:	f9416047 	ldr	x7, [x2, #704]
 85c:	f94000e7 	ldr	x7, [x7]
 860:	8b0900e7 	add	x7, x7, x9
 864:	f90000e0 	str	x0, [x7]
 868:	f9416168 	ldr	x8, [x11, #704]
 86c:	f9416447 	ldr	x7, [x2, #712]
 870:	f94000e7 	ldr	x7, [x7]
 874:	8b0900e7 	add	x7, x7, x9
 878:	f90000e0 	str	x0, [x7]
 87c:	f9416568 	ldr	x8, [x11, #712]
 880:	f9416847 	ldr	x7, [x2, #720]
 884:	f94000e7 	ldr	x7, [x7]
 888:	8b0900e7 	add	x7, x7, x9
 88c:	f90000e0 	str	x0, [x7]
 890:	f9416968 	ldr	x8, [x11, #720]
 894:	f9416c47 	ldr	x7, [x2, #728]
 898:	f94000e7 	ldr	x7, [x7]
 89c:	8b0900e7 	add	x7, x7, x9
 8a0:	f90000e0 	str	x0, [x7]
 8a4:	f9416d68 	ldr	x8, [x11, #728]
 8a8:	f9417047 	ldr	x7, [x2, #736]
 8ac:	f94000e7 	ldr	x7, [x7]
 8b0:	8b0900e7 	add	x7, x7, x9
 8b4:	f90000e0 	str	x0, [x7]
 8b8:	f9417168 	ldr	x8, [x11, #736]
 8bc:	f9417447 	ldr	x7, [x2, #744]
 8c0:	f94000e7 	ldr	x7, [x7]
 8c4:	8b0900e7 	add	x7, x7, x9
 8c8:	f90000e0 	str	x0, [x7]
 8cc:	f9417568 	ldr	x8, [x11, #744]
 8d0:	f9417847 	ldr	x7, [x2, #752]
 8d4:	f94000e7 	ldr	x7, [x7]
 8d8:	8b0900e7 	add	x7, x7, x9
 8dc:	f90000e0 	str	x0, [x7]
 8e0:	f9417968 	ldr	x8, [x11, #752]
 8e4:	f9417c47 	ldr	x7, [x2, #760]
 8e8:	f94000e7 	ldr	x7, [x7]
 8ec:	8b0900e7 	add	x7, x7, x9
 8f0:	f90000e0 	str	x0, [x7]
 8f4:	f9417d68 	ldr	x8, [x11, #760]
 8f8:	f9418047 	ldr	x7, [x2, #768]
 8fc:	f94000e7 	ldr	x7, [x7]
 900:	8b0900e7 	add	x7, x7, x9
 904:	f90000e0 	str	x0, [x7]
 908:	f9418168 	ldr	x8, [x11, #768]
 90c:	f9418447 	ldr	x7, [x2, #776]
 910:	f94000e7 	ldr	x7, [x7]
 914:	8b0900e7 	add	x7, x7, x9
 918:	f90000e0 	str	x0, [x7]
 91c:	f9418568 	ldr	x8, [x11, #776]
 920:	f9418847 	ldr	x7, [x2, #784]
 924:	f94000e7 	ldr	x7, [x7]
 928:	8b0900e7 	add	x7, x7, x9
 92c:	f90000e0 	str	x0, [x7]
 930:	f9418968 	ldr	x8, [x11, #784]
 934:	f9418c47 	ldr	x7, [x2, #792]
 938:	f94000e7 	ldr	x7, [x7]
 93c:	8b0900e7 	add	x7, x7, x9
 940:	f90000e0 	str	x0, [x7]
 944:	f9418d68 	ldr	x8, [x11, #792]
 948:	f9419047 	ldr	x7, [x2, #800]
 94c:	f94000e7 	ldr	x7, [x7]
 950:	8b0900e7 	add	x7, x7, x9
 954:	f90000e0 	str	x0, [x7]
 958:	f9419168 	ldr	x8, [x11, #800]
 95c:	f9419447 	ldr	x7, [x2, #808]
 960:	f94000e7 	ldr	x7, [x7]
 964:	8b0900e7 	add	x7, x7, x9
 968:	f90000e0 	str	x0, [x7]
 96c:	f9419568 	ldr	x8, [x11, #808]
 970:	f9419847 	ldr	x7, [x2, #816]
 974:	f94000e7 	ldr	x7, [x7]
 978:	8b0900e7 	add	x7, x7, x9
 97c:	f90000e0 	str	x0, [x7]
 980:	f9419968 	ldr	x8, [x11, #816]
 984:	f9419c47 	ldr	x7, [x2, #824]
 988:	f94000e7 	ldr	x7, [x7]
 98c:	8b0900e7 	add	x7, x7, x9
 990:	f90000e0 	str	x0, [x7]
 994:	f9419d68 	ldr	x8, [x11, #824]
 998:	f941a047 	ldr	x7, [x2, #832]
 99c:	f94000e7 	ldr	x7, [x7]
 9a0:	8b0900e7 	add	x7, x7, x9
 9a4:	f90000e0 	str	x0, [x7]
 9a8:	f941a168 	ldr	x8, [x11, #832]
 9ac:	f941a447 	ldr	x7, [x2, #840]
 9b0:	f94000e7 	ldr	x7, [x7]
 9b4:	8b0900e7 	add	x7, x7, x9
 9b8:	f90000e0 	str	x0, [x7]
 9bc:	f941a568 	ldr	x8, [x11, #840]
 9c0:	f941a847 	ldr	x7, [x2, #848]
 9c4:	f94000e7 	ldr	x7, [x7]
 9c8:	8b0900e7 	add	x7, x7, x9
 9cc:	f90000e0 	str	x0, [x7]
 9d0:	f941a968 	ldr	x8, [x11, #848]
 9d4:	f941ac47 	ldr	x7, [x2, #856]
 9d8:	f94000e7 	ldr	x7, [x7]
 9dc:	8b0900e7 	add	x7, x7, x9
 9e0:	f90000e0 	str	x0, [x7]
 9e4:	f941ad68 	ldr	x8, [x11, #856]
 9e8:	f941b047 	ldr	x7, [x2, #864]
 9ec:	f94000e7 	ldr	x7, [x7]
 9f0:	8b0900e7 	add	x7, x7, x9
 9f4:	f90000e0 	str	x0, [x7]
 9f8:	f941b168 	ldr	x8, [x11, #864]
 9fc:	f941b447 	ldr	x7, [x2, #872]
 a00:	f94000e7 	ldr	x7, [x7]
 a04:	8b0900e7 	add	x7, x7, x9
 a08:	f90000e0 	str	x0, [x7]
 a0c:	f941b568 	ldr	x8, [x11, #872]
 a10:	f941b847 	ldr	x7, [x2, #880]
 a14:	f94000e7 	ldr	x7, [x7]
 a18:	8b0900e7 	add	x7, x7, x9
 a1c:	f90000e0 	str	x0, [x7]
 a20:	f941b968 	ldr	x8, [x11, #880]
 a24:	f941bc47 	ldr	x7, [x2, #888]
 a28:	f94000e7 	ldr	x7, [x7]
 a2c:	8b0900e7 	add	x7, x7, x9
 a30:	f90000e0 	str	x0, [x7]
 a34:	f941bd68 	ldr	x8, [x11, #888]
 a38:	f941c047 	ldr	x7, [x2, #896]
 a3c:	f94000e7 	ldr	x7, [x7]
 a40:	8b0900e7 	add	x7, x7, x9
 a44:	f90000e0 	str	x0, [x7]
 a48:	f941c168 	ldr	x8, [x11, #896]
 a4c:	f941c447 	ldr	x7, [x2, #904]
 a50:	f94000e7 	ldr	x7, [x7]
 a54:	8b0900e7 	add	x7, x7, x9
 a58:	f90000e0 	str	x0, [x7]
 a5c:	f941c568 	ldr	x8, [x11, #904]
 a60:	f941c847 	ldr	x7, [x2, #912]
 a64:	f94000e7 	ldr	x7, [x7]
 a68:	8b0900e7 	add	x7, x7, x9
 a6c:	f90000e0 	str	x0, [x7]
 a70:	f941c968 	ldr	x8, [x11, #912]
 a74:	f941cc47 	ldr	x7, [x2, #920]
 a78:	f94000e7 	ldr	x7, [x7]
 a7c:	8b0900e7 	add	x7, x7, x9
 a80:	f90000e0 	str	x0, [x7]
 a84:	f941cd68 	ldr	x8, [x11, #920]
 a88:	f941d047 	ldr	x7, [x2, #928]
 a8c:	f94000e7 	ldr	x7, [x7]
 a90:	8b0900e7 	add	x7, x7, x9
 a94:	f90000e0 	str	x0, [x7]
 a98:	f941d168 	ldr	x8, [x11, #928]
 a9c:	f941d447 	ldr	x7, [x2, #936]
 aa0:	f94000e7 	ldr	x7, [x7]
 aa4:	8b0900e7 	add	x7, x7, x9
 aa8:	f90000e0 	str	x0, [x7]
 aac:	f941d568 	ldr	x8, [x11, #936]
 ab0:	f941d847 	ldr	x7, [x2, #944]
 ab4:	f94000e7 	ldr	x7, [x7]
 ab8:	8b0900e7 	add	x7, x7, x9
 abc:	f90000e0 	str	x0, [x7]
 ac0:	f941d968 	ldr	x8, [x11, #944]
 ac4:	f941dc47 	ldr	x7, [x2, #952]
 ac8:	f94000e7 	ldr	x7, [x7]
 acc:	8b0900e7 	add	x7, x7, x9
 ad0:	f90000e0 	str	x0, [x7]
 ad4:	f941dd68 	ldr	x8, [x11, #952]
 ad8:	f941e047 	ldr	x7, [x2, #960]
 adc:	f94000e7 	ldr	x7, [x7]
 ae0:	8b0900e7 	add	x7, x7, x9
 ae4:	f90000e0 	str	x0, [x7]
 ae8:	f941e168 	ldr	x8, [x11, #960]
 aec:	f941e447 	ldr	x7, [x2, #968]
 af0:	f94000e7 	ldr	x7, [x7]
 af4:	8b0900e7 	add	x7, x7, x9
 af8:	f90000e0 	str	x0, [x7]
 afc:	f941e568 	ldr	x8, [x11, #968]
 b00:	f941e847 	ldr	x7, [x2, #976]
 b04:	f94000e7 	ldr	x7, [x7]
 b08:	8b0900e7 	add	x7, x7, x9
 b0c:	f90000e0 	str	x0, [x7]
 b10:	f941e968 	ldr	x8, [x11, #976]
 b14:	f941ec47 	ldr	x7, [x2, #984]
 b18:	f94000e7 	ldr	x7, [x7]
 b1c:	8b0900e7 	add	x7, x7, x9
 b20:	f90000e0 	str	x0, [x7]
 b24:	f941ed68 	ldr	x8, [x11, #984]
 b28:	f941f047 	ldr	x7, [x2, #992]
 b2c:	f94000e7 	ldr	x7, [x7]
 b30:	8b0900e7 	add	x7, x7, x9
 b34:	f90000e0 	str	x0, [x7]
 b38:	f941f168 	ldr	x8, [x11, #992]
 b3c:	f941f447 	ldr	x7, [x2, #1000]
 b40:	f94000e7 	ldr	x7, [x7]
 b44:	8b0900e7 	add	x7, x7, x9
 b48:	f90000e0 	str	x0, [x7]
 b4c:	f941f568 	ldr	x8, [x11, #1000]
 b50:	f941f847 	ldr	x7, [x2, #1008]
 b54:	f94000e7 	ldr	x7, [x7]
 b58:	8b0900e7 	add	x7, x7, x9
 b5c:	f90000e0 	str	x0, [x7]
 b60:	f941f968 	ldr	x8, [x11, #1008]
 b64:	f941fc47 	ldr	x7, [x2, #1016]
 b68:	f94000e7 	ldr	x7, [x7]
 b6c:	8b0900e7 	add	x7, x7, x9
 b70:	f90000e0 	str	x0, [x7]
 b74:	f941fd68 	ldr	x8, [x11, #1016]
 b78:	d280800c 	mov	x12, #0x400                 	// #1024
 b7c:	8b0c0129 	add	x9, x9, x12
 b80:	8a0a0129 	and	x9, x9, x10
 b84:	8b09002b 	add	x11, x1, x9
 b88:	f1000400 	subs	x0, x0, #0x1
 b8c:	54ffaf61 	b.ne	0x178  // b.any
 b90:	aa0803e0 	mov	x0, x8
 b94:	d65f03c0 	ret

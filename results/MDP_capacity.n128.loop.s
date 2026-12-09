0000000000401280 <loop>:
  401280:	adrp	x3, 4b1000 <_dl_main_map+0x90>
  401284:	add	x3, x3, #0x900
  401288:	ldp	x2, x1, [x3, #464]
  40128c:	ldr	x16, [x3, #480]
  401290:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400e30 <mb_int>
bl	400e30 <mb_int>
bl	400de0 <mb_die>
bl	427b60 <__mmap>
bl	4002c0 <.plt+0x30>
bl	4025e0 <getenv>
bl	422e00 <strcmp>
bl	400e30 <mb_int>
bl	426460 <__sysconf>
bl	400e30 <mb_int>
bl	402e80 <__getrandom>
bl	400de0 <mb_die>
bl	427b60 <__mmap>
bl	400e30 <mb_int>
bl	400d20 <e_mov64>
bl	400d20 <e_mov64>
bl	4025e0 <getenv>
bl	426460 <__sysconf>
bl	427c00 <__mprotect>
bl	4012a0 <__clear_cache>
bl	401d0c <_setjmp>
bl	427b00 <__ioctl>
bl	427b00 <__ioctl>
bl	401280 <loop>
bl	40110c <m1_roi_end>
bl	400de0 <mb_die>
bl	400de0 <mb_die>
bl	400de0 <mb_die>
bl	400e80 <m1roi_open>
bl	413ac0 <_IO_new_fopen>
bl	413ae0 <_IO_fwrite>
bl	413440 <_IO_new_fclose>
bl	403de0 <__fprintf>
bl	400de0 <mb_die>
bl	400de0 <mb_die>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_ITERS=512 MB_PAIRS=128 ) ==
0000000000000000 <.data>:
   0:	d29fffea 	mov	x10, #0xffff                	// #65535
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
 14c:	f9404047 	ldr	x7, [x2, #128]
 150:	f94000e7 	ldr	x7, [x7]
 154:	8b0900e7 	add	x7, x7, x9
 158:	f90000e0 	str	x0, [x7]
 15c:	f9404168 	ldr	x8, [x11, #128]
 160:	f9404447 	ldr	x7, [x2, #136]
 164:	f94000e7 	ldr	x7, [x7]
 168:	8b0900e7 	add	x7, x7, x9
 16c:	f90000e0 	str	x0, [x7]
 170:	f9404568 	ldr	x8, [x11, #136]
 174:	f9404847 	ldr	x7, [x2, #144]
 178:	f94000e7 	ldr	x7, [x7]
 17c:	8b0900e7 	add	x7, x7, x9
 180:	f90000e0 	str	x0, [x7]
 184:	f9404968 	ldr	x8, [x11, #144]
 188:	f9404c47 	ldr	x7, [x2, #152]
 18c:	f94000e7 	ldr	x7, [x7]
 190:	8b0900e7 	add	x7, x7, x9
 194:	f90000e0 	str	x0, [x7]
 198:	f9404d68 	ldr	x8, [x11, #152]
 19c:	f9405047 	ldr	x7, [x2, #160]
 1a0:	f94000e7 	ldr	x7, [x7]
 1a4:	8b0900e7 	add	x7, x7, x9
 1a8:	f90000e0 	str	x0, [x7]
 1ac:	f9405168 	ldr	x8, [x11, #160]
 1b0:	f9405447 	ldr	x7, [x2, #168]
 1b4:	f94000e7 	ldr	x7, [x7]
 1b8:	8b0900e7 	add	x7, x7, x9
 1bc:	f90000e0 	str	x0, [x7]
 1c0:	f9405568 	ldr	x8, [x11, #168]
 1c4:	f9405847 	ldr	x7, [x2, #176]
 1c8:	f94000e7 	ldr	x7, [x7]
 1cc:	8b0900e7 	add	x7, x7, x9
 1d0:	f90000e0 	str	x0, [x7]
 1d4:	f9405968 	ldr	x8, [x11, #176]
 1d8:	f9405c47 	ldr	x7, [x2, #184]
 1dc:	f94000e7 	ldr	x7, [x7]
 1e0:	8b0900e7 	add	x7, x7, x9
 1e4:	f90000e0 	str	x0, [x7]
 1e8:	f9405d68 	ldr	x8, [x11, #184]
 1ec:	f9406047 	ldr	x7, [x2, #192]
 1f0:	f94000e7 	ldr	x7, [x7]
 1f4:	8b0900e7 	add	x7, x7, x9
 1f8:	f90000e0 	str	x0, [x7]
 1fc:	f9406168 	ldr	x8, [x11, #192]
 200:	f9406447 	ldr	x7, [x2, #200]
 204:	f94000e7 	ldr	x7, [x7]
 208:	8b0900e7 	add	x7, x7, x9
 20c:	f90000e0 	str	x0, [x7]
 210:	f9406568 	ldr	x8, [x11, #200]
 214:	f9406847 	ldr	x7, [x2, #208]
 218:	f94000e7 	ldr	x7, [x7]
 21c:	8b0900e7 	add	x7, x7, x9
 220:	f90000e0 	str	x0, [x7]
 224:	f9406968 	ldr	x8, [x11, #208]
 228:	f9406c47 	ldr	x7, [x2, #216]
 22c:	f94000e7 	ldr	x7, [x7]
 230:	8b0900e7 	add	x7, x7, x9
 234:	f90000e0 	str	x0, [x7]
 238:	f9406d68 	ldr	x8, [x11, #216]
 23c:	f9407047 	ldr	x7, [x2, #224]
 240:	f94000e7 	ldr	x7, [x7]
 244:	8b0900e7 	add	x7, x7, x9
 248:	f90000e0 	str	x0, [x7]
 24c:	f9407168 	ldr	x8, [x11, #224]
 250:	f9407447 	ldr	x7, [x2, #232]
 254:	f94000e7 	ldr	x7, [x7]
 258:	8b0900e7 	add	x7, x7, x9
 25c:	f90000e0 	str	x0, [x7]
 260:	f9407568 	ldr	x8, [x11, #232]
 264:	f9407847 	ldr	x7, [x2, #240]
 268:	f94000e7 	ldr	x7, [x7]
 26c:	8b0900e7 	add	x7, x7, x9
 270:	f90000e0 	str	x0, [x7]
 274:	f9407968 	ldr	x8, [x11, #240]
 278:	f9407c47 	ldr	x7, [x2, #248]
 27c:	f94000e7 	ldr	x7, [x7]
 280:	8b0900e7 	add	x7, x7, x9
 284:	f90000e0 	str	x0, [x7]
 288:	f9407d68 	ldr	x8, [x11, #248]
 28c:	f9408047 	ldr	x7, [x2, #256]
 290:	f94000e7 	ldr	x7, [x7]
 294:	8b0900e7 	add	x7, x7, x9
 298:	f90000e0 	str	x0, [x7]
 29c:	f9408168 	ldr	x8, [x11, #256]
 2a0:	f9408447 	ldr	x7, [x2, #264]
 2a4:	f94000e7 	ldr	x7, [x7]
 2a8:	8b0900e7 	add	x7, x7, x9
 2ac:	f90000e0 	str	x0, [x7]
 2b0:	f9408568 	ldr	x8, [x11, #264]
 2b4:	f9408847 	ldr	x7, [x2, #272]
 2b8:	f94000e7 	ldr	x7, [x7]
 2bc:	8b0900e7 	add	x7, x7, x9
 2c0:	f90000e0 	str	x0, [x7]
 2c4:	f9408968 	ldr	x8, [x11, #272]
 2c8:	f9408c47 	ldr	x7, [x2, #280]
 2cc:	f94000e7 	ldr	x7, [x7]
 2d0:	8b0900e7 	add	x7, x7, x9
 2d4:	f90000e0 	str	x0, [x7]
 2d8:	f9408d68 	ldr	x8, [x11, #280]
 2dc:	f9409047 	ldr	x7, [x2, #288]
 2e0:	f94000e7 	ldr	x7, [x7]
 2e4:	8b0900e7 	add	x7, x7, x9
 2e8:	f90000e0 	str	x0, [x7]
 2ec:	f9409168 	ldr	x8, [x11, #288]
 2f0:	f9409447 	ldr	x7, [x2, #296]
 2f4:	f94000e7 	ldr	x7, [x7]
 2f8:	8b0900e7 	add	x7, x7, x9
 2fc:	f90000e0 	str	x0, [x7]
 300:	f9409568 	ldr	x8, [x11, #296]
 304:	f9409847 	ldr	x7, [x2, #304]
 308:	f94000e7 	ldr	x7, [x7]
 30c:	8b0900e7 	add	x7, x7, x9
 310:	f90000e0 	str	x0, [x7]
 314:	f9409968 	ldr	x8, [x11, #304]
 318:	f9409c47 	ldr	x7, [x2, #312]
 31c:	f94000e7 	ldr	x7, [x7]
 320:	8b0900e7 	add	x7, x7, x9
 324:	f90000e0 	str	x0, [x7]
 328:	f9409d68 	ldr	x8, [x11, #312]
 32c:	f940a047 	ldr	x7, [x2, #320]
 330:	f94000e7 	ldr	x7, [x7]
 334:	8b0900e7 	add	x7, x7, x9
 338:	f90000e0 	str	x0, [x7]
 33c:	f940a168 	ldr	x8, [x11, #320]
 340:	f940a447 	ldr	x7, [x2, #328]
 344:	f94000e7 	ldr	x7, [x7]
 348:	8b0900e7 	add	x7, x7, x9
 34c:	f90000e0 	str	x0, [x7]
 350:	f940a568 	ldr	x8, [x11, #328]
 354:	f940a847 	ldr	x7, [x2, #336]
 358:	f94000e7 	ldr	x7, [x7]
 35c:	8b0900e7 	add	x7, x7, x9
 360:	f90000e0 	str	x0, [x7]
 364:	f940a968 	ldr	x8, [x11, #336]
 368:	f940ac47 	ldr	x7, [x2, #344]
 36c:	f94000e7 	ldr	x7, [x7]
 370:	8b0900e7 	add	x7, x7, x9
 374:	f90000e0 	str	x0, [x7]
 378:	f940ad68 	ldr	x8, [x11, #344]
 37c:	f940b047 	ldr	x7, [x2, #352]
 380:	f94000e7 	ldr	x7, [x7]
 384:	8b0900e7 	add	x7, x7, x9
 388:	f90000e0 	str	x0, [x7]
 38c:	f940b168 	ldr	x8, [x11, #352]
 390:	f940b447 	ldr	x7, [x2, #360]
 394:	f94000e7 	ldr	x7, [x7]
 398:	8b0900e7 	add	x7, x7, x9
 39c:	f90000e0 	str	x0, [x7]
 3a0:	f940b568 	ldr	x8, [x11, #360]
 3a4:	f940b847 	ldr	x7, [x2, #368]
 3a8:	f94000e7 	ldr	x7, [x7]
 3ac:	8b0900e7 	add	x7, x7, x9
 3b0:	f90000e0 	str	x0, [x7]
 3b4:	f940b968 	ldr	x8, [x11, #368]
 3b8:	f940bc47 	ldr	x7, [x2, #376]
 3bc:	f94000e7 	ldr	x7, [x7]
 3c0:	8b0900e7 	add	x7, x7, x9
 3c4:	f90000e0 	str	x0, [x7]
 3c8:	f940bd68 	ldr	x8, [x11, #376]
 3cc:	f940c047 	ldr	x7, [x2, #384]
 3d0:	f94000e7 	ldr	x7, [x7]
 3d4:	8b0900e7 	add	x7, x7, x9
 3d8:	f90000e0 	str	x0, [x7]
 3dc:	f940c168 	ldr	x8, [x11, #384]
 3e0:	f940c447 	ldr	x7, [x2, #392]
 3e4:	f94000e7 	ldr	x7, [x7]
 3e8:	8b0900e7 	add	x7, x7, x9
 3ec:	f90000e0 	str	x0, [x7]
 3f0:	f940c568 	ldr	x8, [x11, #392]
 3f4:	f940c847 	ldr	x7, [x2, #400]
 3f8:	f94000e7 	ldr	x7, [x7]
 3fc:	8b0900e7 	add	x7, x7, x9
 400:	f90000e0 	str	x0, [x7]
 404:	f940c968 	ldr	x8, [x11, #400]
 408:	f940cc47 	ldr	x7, [x2, #408]
 40c:	f94000e7 	ldr	x7, [x7]
 410:	8b0900e7 	add	x7, x7, x9
 414:	f90000e0 	str	x0, [x7]
 418:	f940cd68 	ldr	x8, [x11, #408]
 41c:	f940d047 	ldr	x7, [x2, #416]
 420:	f94000e7 	ldr	x7, [x7]
 424:	8b0900e7 	add	x7, x7, x9
 428:	f90000e0 	str	x0, [x7]
 42c:	f940d168 	ldr	x8, [x11, #416]
 430:	f940d447 	ldr	x7, [x2, #424]
 434:	f94000e7 	ldr	x7, [x7]
 438:	8b0900e7 	add	x7, x7, x9
 43c:	f90000e0 	str	x0, [x7]
 440:	f940d568 	ldr	x8, [x11, #424]
 444:	f940d847 	ldr	x7, [x2, #432]
 448:	f94000e7 	ldr	x7, [x7]
 44c:	8b0900e7 	add	x7, x7, x9
 450:	f90000e0 	str	x0, [x7]
 454:	f940d968 	ldr	x8, [x11, #432]
 458:	f940dc47 	ldr	x7, [x2, #440]
 45c:	f94000e7 	ldr	x7, [x7]
 460:	8b0900e7 	add	x7, x7, x9
 464:	f90000e0 	str	x0, [x7]
 468:	f940dd68 	ldr	x8, [x11, #440]
 46c:	f940e047 	ldr	x7, [x2, #448]
 470:	f94000e7 	ldr	x7, [x7]
 474:	8b0900e7 	add	x7, x7, x9
 478:	f90000e0 	str	x0, [x7]
 47c:	f940e168 	ldr	x8, [x11, #448]
 480:	f940e447 	ldr	x7, [x2, #456]
 484:	f94000e7 	ldr	x7, [x7]
 488:	8b0900e7 	add	x7, x7, x9
 48c:	f90000e0 	str	x0, [x7]
 490:	f940e568 	ldr	x8, [x11, #456]
 494:	f940e847 	ldr	x7, [x2, #464]
 498:	f94000e7 	ldr	x7, [x7]
 49c:	8b0900e7 	add	x7, x7, x9
 4a0:	f90000e0 	str	x0, [x7]
 4a4:	f940e968 	ldr	x8, [x11, #464]
 4a8:	f940ec47 	ldr	x7, [x2, #472]
 4ac:	f94000e7 	ldr	x7, [x7]
 4b0:	8b0900e7 	add	x7, x7, x9
 4b4:	f90000e0 	str	x0, [x7]
 4b8:	f940ed68 	ldr	x8, [x11, #472]
 4bc:	f940f047 	ldr	x7, [x2, #480]
 4c0:	f94000e7 	ldr	x7, [x7]
 4c4:	8b0900e7 	add	x7, x7, x9
 4c8:	f90000e0 	str	x0, [x7]
 4cc:	f940f168 	ldr	x8, [x11, #480]
 4d0:	f940f447 	ldr	x7, [x2, #488]
 4d4:	f94000e7 	ldr	x7, [x7]
 4d8:	8b0900e7 	add	x7, x7, x9
 4dc:	f90000e0 	str	x0, [x7]
 4e0:	f940f568 	ldr	x8, [x11, #488]
 4e4:	f940f847 	ldr	x7, [x2, #496]
 4e8:	f94000e7 	ldr	x7, [x7]
 4ec:	8b0900e7 	add	x7, x7, x9
 4f0:	f90000e0 	str	x0, [x7]
 4f4:	f940f968 	ldr	x8, [x11, #496]
 4f8:	f940fc47 	ldr	x7, [x2, #504]
 4fc:	f94000e7 	ldr	x7, [x7]
 500:	8b0900e7 	add	x7, x7, x9
 504:	f90000e0 	str	x0, [x7]
 508:	f940fd68 	ldr	x8, [x11, #504]
 50c:	f9410047 	ldr	x7, [x2, #512]
 510:	f94000e7 	ldr	x7, [x7]
 514:	8b0900e7 	add	x7, x7, x9
 518:	f90000e0 	str	x0, [x7]
 51c:	f9410168 	ldr	x8, [x11, #512]
 520:	f9410447 	ldr	x7, [x2, #520]
 524:	f94000e7 	ldr	x7, [x7]
 528:	8b0900e7 	add	x7, x7, x9
 52c:	f90000e0 	str	x0, [x7]
 530:	f9410568 	ldr	x8, [x11, #520]
 534:	f9410847 	ldr	x7, [x2, #528]
 538:	f94000e7 	ldr	x7, [x7]
 53c:	8b0900e7 	add	x7, x7, x9
 540:	f90000e0 	str	x0, [x7]
 544:	f9410968 	ldr	x8, [x11, #528]
 548:	f9410c47 	ldr	x7, [x2, #536]
 54c:	f94000e7 	ldr	x7, [x7]
 550:	8b0900e7 	add	x7, x7, x9
 554:	f90000e0 	str	x0, [x7]
 558:	f9410d68 	ldr	x8, [x11, #536]
 55c:	f9411047 	ldr	x7, [x2, #544]
 560:	f94000e7 	ldr	x7, [x7]
 564:	8b0900e7 	add	x7, x7, x9
 568:	f90000e0 	str	x0, [x7]
 56c:	f9411168 	ldr	x8, [x11, #544]
 570:	f9411447 	ldr	x7, [x2, #552]
 574:	f94000e7 	ldr	x7, [x7]
 578:	8b0900e7 	add	x7, x7, x9
 57c:	f90000e0 	str	x0, [x7]
 580:	f9411568 	ldr	x8, [x11, #552]
 584:	f9411847 	ldr	x7, [x2, #560]
 588:	f94000e7 	ldr	x7, [x7]
 58c:	8b0900e7 	add	x7, x7, x9
 590:	f90000e0 	str	x0, [x7]
 594:	f9411968 	ldr	x8, [x11, #560]
 598:	f9411c47 	ldr	x7, [x2, #568]
 59c:	f94000e7 	ldr	x7, [x7]
 5a0:	8b0900e7 	add	x7, x7, x9
 5a4:	f90000e0 	str	x0, [x7]
 5a8:	f9411d68 	ldr	x8, [x11, #568]
 5ac:	f9412047 	ldr	x7, [x2, #576]
 5b0:	f94000e7 	ldr	x7, [x7]
 5b4:	8b0900e7 	add	x7, x7, x9
 5b8:	f90000e0 	str	x0, [x7]
 5bc:	f9412168 	ldr	x8, [x11, #576]
 5c0:	f9412447 	ldr	x7, [x2, #584]
 5c4:	f94000e7 	ldr	x7, [x7]
 5c8:	8b0900e7 	add	x7, x7, x9
 5cc:	f90000e0 	str	x0, [x7]
 5d0:	f9412568 	ldr	x8, [x11, #584]
 5d4:	f9412847 	ldr	x7, [x2, #592]
 5d8:	f94000e7 	ldr	x7, [x7]
 5dc:	8b0900e7 	add	x7, x7, x9
 5e0:	f90000e0 	str	x0, [x7]
 5e4:	f9412968 	ldr	x8, [x11, #592]
 5e8:	f9412c47 	ldr	x7, [x2, #600]
 5ec:	f94000e7 	ldr	x7, [x7]
 5f0:	8b0900e7 	add	x7, x7, x9
 5f4:	f90000e0 	str	x0, [x7]
 5f8:	f9412d68 	ldr	x8, [x11, #600]
 5fc:	f9413047 	ldr	x7, [x2, #608]
 600:	f94000e7 	ldr	x7, [x7]
 604:	8b0900e7 	add	x7, x7, x9
 608:	f90000e0 	str	x0, [x7]
 60c:	f9413168 	ldr	x8, [x11, #608]
 610:	f9413447 	ldr	x7, [x2, #616]
 614:	f94000e7 	ldr	x7, [x7]
 618:	8b0900e7 	add	x7, x7, x9
 61c:	f90000e0 	str	x0, [x7]
 620:	f9413568 	ldr	x8, [x11, #616]
 624:	f9413847 	ldr	x7, [x2, #624]
 628:	f94000e7 	ldr	x7, [x7]
 62c:	8b0900e7 	add	x7, x7, x9
 630:	f90000e0 	str	x0, [x7]
 634:	f9413968 	ldr	x8, [x11, #624]
 638:	f9413c47 	ldr	x7, [x2, #632]
 63c:	f94000e7 	ldr	x7, [x7]
 640:	8b0900e7 	add	x7, x7, x9
 644:	f90000e0 	str	x0, [x7]
 648:	f9413d68 	ldr	x8, [x11, #632]
 64c:	f9414047 	ldr	x7, [x2, #640]
 650:	f94000e7 	ldr	x7, [x7]
 654:	8b0900e7 	add	x7, x7, x9
 658:	f90000e0 	str	x0, [x7]
 65c:	f9414168 	ldr	x8, [x11, #640]
 660:	f9414447 	ldr	x7, [x2, #648]
 664:	f94000e7 	ldr	x7, [x7]
 668:	8b0900e7 	add	x7, x7, x9
 66c:	f90000e0 	str	x0, [x7]
 670:	f9414568 	ldr	x8, [x11, #648]
 674:	f9414847 	ldr	x7, [x2, #656]
 678:	f94000e7 	ldr	x7, [x7]
 67c:	8b0900e7 	add	x7, x7, x9
 680:	f90000e0 	str	x0, [x7]
 684:	f9414968 	ldr	x8, [x11, #656]
 688:	f9414c47 	ldr	x7, [x2, #664]
 68c:	f94000e7 	ldr	x7, [x7]
 690:	8b0900e7 	add	x7, x7, x9
 694:	f90000e0 	str	x0, [x7]
 698:	f9414d68 	ldr	x8, [x11, #664]
 69c:	f9415047 	ldr	x7, [x2, #672]
 6a0:	f94000e7 	ldr	x7, [x7]
 6a4:	8b0900e7 	add	x7, x7, x9
 6a8:	f90000e0 	str	x0, [x7]
 6ac:	f9415168 	ldr	x8, [x11, #672]
 6b0:	f9415447 	ldr	x7, [x2, #680]
 6b4:	f94000e7 	ldr	x7, [x7]
 6b8:	8b0900e7 	add	x7, x7, x9
 6bc:	f90000e0 	str	x0, [x7]
 6c0:	f9415568 	ldr	x8, [x11, #680]
 6c4:	f9415847 	ldr	x7, [x2, #688]
 6c8:	f94000e7 	ldr	x7, [x7]
 6cc:	8b0900e7 	add	x7, x7, x9
 6d0:	f90000e0 	str	x0, [x7]
 6d4:	f9415968 	ldr	x8, [x11, #688]
 6d8:	f9415c47 	ldr	x7, [x2, #696]
 6dc:	f94000e7 	ldr	x7, [x7]
 6e0:	8b0900e7 	add	x7, x7, x9
 6e4:	f90000e0 	str	x0, [x7]
 6e8:	f9415d68 	ldr	x8, [x11, #696]
 6ec:	f9416047 	ldr	x7, [x2, #704]
 6f0:	f94000e7 	ldr	x7, [x7]
 6f4:	8b0900e7 	add	x7, x7, x9
 6f8:	f90000e0 	str	x0, [x7]
 6fc:	f9416168 	ldr	x8, [x11, #704]
 700:	f9416447 	ldr	x7, [x2, #712]
 704:	f94000e7 	ldr	x7, [x7]
 708:	8b0900e7 	add	x7, x7, x9
 70c:	f90000e0 	str	x0, [x7]
 710:	f9416568 	ldr	x8, [x11, #712]
 714:	f9416847 	ldr	x7, [x2, #720]
 718:	f94000e7 	ldr	x7, [x7]
 71c:	8b0900e7 	add	x7, x7, x9
 720:	f90000e0 	str	x0, [x7]
 724:	f9416968 	ldr	x8, [x11, #720]
 728:	f9416c47 	ldr	x7, [x2, #728]
 72c:	f94000e7 	ldr	x7, [x7]
 730:	8b0900e7 	add	x7, x7, x9
 734:	f90000e0 	str	x0, [x7]
 738:	f9416d68 	ldr	x8, [x11, #728]
 73c:	f9417047 	ldr	x7, [x2, #736]
 740:	f94000e7 	ldr	x7, [x7]
 744:	8b0900e7 	add	x7, x7, x9
 748:	f90000e0 	str	x0, [x7]
 74c:	f9417168 	ldr	x8, [x11, #736]
 750:	f9417447 	ldr	x7, [x2, #744]
 754:	f94000e7 	ldr	x7, [x7]
 758:	8b0900e7 	add	x7, x7, x9
 75c:	f90000e0 	str	x0, [x7]
 760:	f9417568 	ldr	x8, [x11, #744]
 764:	f9417847 	ldr	x7, [x2, #752]
 768:	f94000e7 	ldr	x7, [x7]
 76c:	8b0900e7 	add	x7, x7, x9
 770:	f90000e0 	str	x0, [x7]
 774:	f9417968 	ldr	x8, [x11, #752]
 778:	f9417c47 	ldr	x7, [x2, #760]
 77c:	f94000e7 	ldr	x7, [x7]
 780:	8b0900e7 	add	x7, x7, x9
 784:	f90000e0 	str	x0, [x7]
 788:	f9417d68 	ldr	x8, [x11, #760]
 78c:	f9418047 	ldr	x7, [x2, #768]
 790:	f94000e7 	ldr	x7, [x7]
 794:	8b0900e7 	add	x7, x7, x9
 798:	f90000e0 	str	x0, [x7]
 79c:	f9418168 	ldr	x8, [x11, #768]
 7a0:	f9418447 	ldr	x7, [x2, #776]
 7a4:	f94000e7 	ldr	x7, [x7]
 7a8:	8b0900e7 	add	x7, x7, x9
 7ac:	f90000e0 	str	x0, [x7]
 7b0:	f9418568 	ldr	x8, [x11, #776]
 7b4:	f9418847 	ldr	x7, [x2, #784]
 7b8:	f94000e7 	ldr	x7, [x7]
 7bc:	8b0900e7 	add	x7, x7, x9
 7c0:	f90000e0 	str	x0, [x7]
 7c4:	f9418968 	ldr	x8, [x11, #784]
 7c8:	f9418c47 	ldr	x7, [x2, #792]
 7cc:	f94000e7 	ldr	x7, [x7]
 7d0:	8b0900e7 	add	x7, x7, x9
 7d4:	f90000e0 	str	x0, [x7]
 7d8:	f9418d68 	ldr	x8, [x11, #792]
 7dc:	f9419047 	ldr	x7, [x2, #800]
 7e0:	f94000e7 	ldr	x7, [x7]
 7e4:	8b0900e7 	add	x7, x7, x9
 7e8:	f90000e0 	str	x0, [x7]
 7ec:	f9419168 	ldr	x8, [x11, #800]
 7f0:	f9419447 	ldr	x7, [x2, #808]
 7f4:	f94000e7 	ldr	x7, [x7]
 7f8:	8b0900e7 	add	x7, x7, x9
 7fc:	f90000e0 	str	x0, [x7]
 800:	f9419568 	ldr	x8, [x11, #808]
 804:	f9419847 	ldr	x7, [x2, #816]
 808:	f94000e7 	ldr	x7, [x7]
 80c:	8b0900e7 	add	x7, x7, x9
 810:	f90000e0 	str	x0, [x7]
 814:	f9419968 	ldr	x8, [x11, #816]
 818:	f9419c47 	ldr	x7, [x2, #824]
 81c:	f94000e7 	ldr	x7, [x7]
 820:	8b0900e7 	add	x7, x7, x9
 824:	f90000e0 	str	x0, [x7]
 828:	f9419d68 	ldr	x8, [x11, #824]
 82c:	f941a047 	ldr	x7, [x2, #832]
 830:	f94000e7 	ldr	x7, [x7]
 834:	8b0900e7 	add	x7, x7, x9
 838:	f90000e0 	str	x0, [x7]
 83c:	f941a168 	ldr	x8, [x11, #832]
 840:	f941a447 	ldr	x7, [x2, #840]
 844:	f94000e7 	ldr	x7, [x7]
 848:	8b0900e7 	add	x7, x7, x9
 84c:	f90000e0 	str	x0, [x7]
 850:	f941a568 	ldr	x8, [x11, #840]
 854:	f941a847 	ldr	x7, [x2, #848]
 858:	f94000e7 	ldr	x7, [x7]
 85c:	8b0900e7 	add	x7, x7, x9
 860:	f90000e0 	str	x0, [x7]
 864:	f941a968 	ldr	x8, [x11, #848]
 868:	f941ac47 	ldr	x7, [x2, #856]
 86c:	f94000e7 	ldr	x7, [x7]
 870:	8b0900e7 	add	x7, x7, x9
 874:	f90000e0 	str	x0, [x7]
 878:	f941ad68 	ldr	x8, [x11, #856]
 87c:	f941b047 	ldr	x7, [x2, #864]
 880:	f94000e7 	ldr	x7, [x7]
 884:	8b0900e7 	add	x7, x7, x9
 888:	f90000e0 	str	x0, [x7]
 88c:	f941b168 	ldr	x8, [x11, #864]
 890:	f941b447 	ldr	x7, [x2, #872]
 894:	f94000e7 	ldr	x7, [x7]
 898:	8b0900e7 	add	x7, x7, x9
 89c:	f90000e0 	str	x0, [x7]
 8a0:	f941b568 	ldr	x8, [x11, #872]
 8a4:	f941b847 	ldr	x7, [x2, #880]
 8a8:	f94000e7 	ldr	x7, [x7]
 8ac:	8b0900e7 	add	x7, x7, x9
 8b0:	f90000e0 	str	x0, [x7]
 8b4:	f941b968 	ldr	x8, [x11, #880]
 8b8:	f941bc47 	ldr	x7, [x2, #888]
 8bc:	f94000e7 	ldr	x7, [x7]
 8c0:	8b0900e7 	add	x7, x7, x9
 8c4:	f90000e0 	str	x0, [x7]
 8c8:	f941bd68 	ldr	x8, [x11, #888]
 8cc:	f941c047 	ldr	x7, [x2, #896]
 8d0:	f94000e7 	ldr	x7, [x7]
 8d4:	8b0900e7 	add	x7, x7, x9
 8d8:	f90000e0 	str	x0, [x7]
 8dc:	f941c168 	ldr	x8, [x11, #896]
 8e0:	f941c447 	ldr	x7, [x2, #904]
 8e4:	f94000e7 	ldr	x7, [x7]
 8e8:	8b0900e7 	add	x7, x7, x9
 8ec:	f90000e0 	str	x0, [x7]
 8f0:	f941c568 	ldr	x8, [x11, #904]
 8f4:	f941c847 	ldr	x7, [x2, #912]
 8f8:	f94000e7 	ldr	x7, [x7]
 8fc:	8b0900e7 	add	x7, x7, x9
 900:	f90000e0 	str	x0, [x7]
 904:	f941c968 	ldr	x8, [x11, #912]
 908:	f941cc47 	ldr	x7, [x2, #920]
 90c:	f94000e7 	ldr	x7, [x7]
 910:	8b0900e7 	add	x7, x7, x9
 914:	f90000e0 	str	x0, [x7]
 918:	f941cd68 	ldr	x8, [x11, #920]
 91c:	f941d047 	ldr	x7, [x2, #928]
 920:	f94000e7 	ldr	x7, [x7]
 924:	8b0900e7 	add	x7, x7, x9
 928:	f90000e0 	str	x0, [x7]
 92c:	f941d168 	ldr	x8, [x11, #928]
 930:	f941d447 	ldr	x7, [x2, #936]
 934:	f94000e7 	ldr	x7, [x7]
 938:	8b0900e7 	add	x7, x7, x9
 93c:	f90000e0 	str	x0, [x7]
 940:	f941d568 	ldr	x8, [x11, #936]
 944:	f941d847 	ldr	x7, [x2, #944]
 948:	f94000e7 	ldr	x7, [x7]
 94c:	8b0900e7 	add	x7, x7, x9
 950:	f90000e0 	str	x0, [x7]
 954:	f941d968 	ldr	x8, [x11, #944]
 958:	f941dc47 	ldr	x7, [x2, #952]
 95c:	f94000e7 	ldr	x7, [x7]
 960:	8b0900e7 	add	x7, x7, x9
 964:	f90000e0 	str	x0, [x7]
 968:	f941dd68 	ldr	x8, [x11, #952]
 96c:	f941e047 	ldr	x7, [x2, #960]
 970:	f94000e7 	ldr	x7, [x7]
 974:	8b0900e7 	add	x7, x7, x9
 978:	f90000e0 	str	x0, [x7]
 97c:	f941e168 	ldr	x8, [x11, #960]
 980:	f941e447 	ldr	x7, [x2, #968]
 984:	f94000e7 	ldr	x7, [x7]
 988:	8b0900e7 	add	x7, x7, x9
 98c:	f90000e0 	str	x0, [x7]
 990:	f941e568 	ldr	x8, [x11, #968]
 994:	f941e847 	ldr	x7, [x2, #976]
 998:	f94000e7 	ldr	x7, [x7]
 99c:	8b0900e7 	add	x7, x7, x9
 9a0:	f90000e0 	str	x0, [x7]
 9a4:	f941e968 	ldr	x8, [x11, #976]
 9a8:	f941ec47 	ldr	x7, [x2, #984]
 9ac:	f94000e7 	ldr	x7, [x7]
 9b0:	8b0900e7 	add	x7, x7, x9
 9b4:	f90000e0 	str	x0, [x7]
 9b8:	f941ed68 	ldr	x8, [x11, #984]
 9bc:	f941f047 	ldr	x7, [x2, #992]
 9c0:	f94000e7 	ldr	x7, [x7]
 9c4:	8b0900e7 	add	x7, x7, x9
 9c8:	f90000e0 	str	x0, [x7]
 9cc:	f941f168 	ldr	x8, [x11, #992]
 9d0:	f941f447 	ldr	x7, [x2, #1000]
 9d4:	f94000e7 	ldr	x7, [x7]
 9d8:	8b0900e7 	add	x7, x7, x9
 9dc:	f90000e0 	str	x0, [x7]
 9e0:	f941f568 	ldr	x8, [x11, #1000]
 9e4:	f941f847 	ldr	x7, [x2, #1008]
 9e8:	f94000e7 	ldr	x7, [x7]
 9ec:	8b0900e7 	add	x7, x7, x9
 9f0:	f90000e0 	str	x0, [x7]
 9f4:	f941f968 	ldr	x8, [x11, #1008]
 9f8:	f941fc47 	ldr	x7, [x2, #1016]
 9fc:	f94000e7 	ldr	x7, [x7]
 a00:	8b0900e7 	add	x7, x7, x9
 a04:	f90000e0 	str	x0, [x7]
 a08:	f941fd68 	ldr	x8, [x11, #1016]
 a0c:	d280800c 	mov	x12, #0x400                 	// #1024
 a10:	8b0c0129 	add	x9, x9, x12
 a14:	8a0a0129 	and	x9, x9, x10
 a18:	8b09002b 	add	x11, x1, x9
 a1c:	f1000400 	subs	x0, x0, #0x1
 a20:	54ffaf61 	b.ne	0xc  // b.any
 a24:	aa0803e0 	mov	x0, x8
 a28:	d65f03c0 	ret

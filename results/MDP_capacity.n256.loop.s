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

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_ITERS=256 MB_PAIRS=256 ) ==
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
     a0c:	f9420047 	ldr	x7, [x2, #1024]
     a10:	f94000e7 	ldr	x7, [x7]
     a14:	8b0900e7 	add	x7, x7, x9
     a18:	f90000e0 	str	x0, [x7]
     a1c:	f9420168 	ldr	x8, [x11, #1024]
     a20:	f9420447 	ldr	x7, [x2, #1032]
     a24:	f94000e7 	ldr	x7, [x7]
     a28:	8b0900e7 	add	x7, x7, x9
     a2c:	f90000e0 	str	x0, [x7]
     a30:	f9420568 	ldr	x8, [x11, #1032]
     a34:	f9420847 	ldr	x7, [x2, #1040]
     a38:	f94000e7 	ldr	x7, [x7]
     a3c:	8b0900e7 	add	x7, x7, x9
     a40:	f90000e0 	str	x0, [x7]
     a44:	f9420968 	ldr	x8, [x11, #1040]
     a48:	f9420c47 	ldr	x7, [x2, #1048]
     a4c:	f94000e7 	ldr	x7, [x7]
     a50:	8b0900e7 	add	x7, x7, x9
     a54:	f90000e0 	str	x0, [x7]
     a58:	f9420d68 	ldr	x8, [x11, #1048]
     a5c:	f9421047 	ldr	x7, [x2, #1056]
     a60:	f94000e7 	ldr	x7, [x7]
     a64:	8b0900e7 	add	x7, x7, x9
     a68:	f90000e0 	str	x0, [x7]
     a6c:	f9421168 	ldr	x8, [x11, #1056]
     a70:	f9421447 	ldr	x7, [x2, #1064]
     a74:	f94000e7 	ldr	x7, [x7]
     a78:	8b0900e7 	add	x7, x7, x9
     a7c:	f90000e0 	str	x0, [x7]
     a80:	f9421568 	ldr	x8, [x11, #1064]
     a84:	f9421847 	ldr	x7, [x2, #1072]
     a88:	f94000e7 	ldr	x7, [x7]
     a8c:	8b0900e7 	add	x7, x7, x9
     a90:	f90000e0 	str	x0, [x7]
     a94:	f9421968 	ldr	x8, [x11, #1072]
     a98:	f9421c47 	ldr	x7, [x2, #1080]
     a9c:	f94000e7 	ldr	x7, [x7]
     aa0:	8b0900e7 	add	x7, x7, x9
     aa4:	f90000e0 	str	x0, [x7]
     aa8:	f9421d68 	ldr	x8, [x11, #1080]
     aac:	f9422047 	ldr	x7, [x2, #1088]
     ab0:	f94000e7 	ldr	x7, [x7]
     ab4:	8b0900e7 	add	x7, x7, x9
     ab8:	f90000e0 	str	x0, [x7]
     abc:	f9422168 	ldr	x8, [x11, #1088]
     ac0:	f9422447 	ldr	x7, [x2, #1096]
     ac4:	f94000e7 	ldr	x7, [x7]
     ac8:	8b0900e7 	add	x7, x7, x9
     acc:	f90000e0 	str	x0, [x7]
     ad0:	f9422568 	ldr	x8, [x11, #1096]
     ad4:	f9422847 	ldr	x7, [x2, #1104]
     ad8:	f94000e7 	ldr	x7, [x7]
     adc:	8b0900e7 	add	x7, x7, x9
     ae0:	f90000e0 	str	x0, [x7]
     ae4:	f9422968 	ldr	x8, [x11, #1104]
     ae8:	f9422c47 	ldr	x7, [x2, #1112]
     aec:	f94000e7 	ldr	x7, [x7]
     af0:	8b0900e7 	add	x7, x7, x9
     af4:	f90000e0 	str	x0, [x7]
     af8:	f9422d68 	ldr	x8, [x11, #1112]
     afc:	f9423047 	ldr	x7, [x2, #1120]
     b00:	f94000e7 	ldr	x7, [x7]
     b04:	8b0900e7 	add	x7, x7, x9
     b08:	f90000e0 	str	x0, [x7]
     b0c:	f9423168 	ldr	x8, [x11, #1120]
     b10:	f9423447 	ldr	x7, [x2, #1128]
     b14:	f94000e7 	ldr	x7, [x7]
     b18:	8b0900e7 	add	x7, x7, x9
     b1c:	f90000e0 	str	x0, [x7]
     b20:	f9423568 	ldr	x8, [x11, #1128]
     b24:	f9423847 	ldr	x7, [x2, #1136]
     b28:	f94000e7 	ldr	x7, [x7]
     b2c:	8b0900e7 	add	x7, x7, x9
     b30:	f90000e0 	str	x0, [x7]
     b34:	f9423968 	ldr	x8, [x11, #1136]
     b38:	f9423c47 	ldr	x7, [x2, #1144]
     b3c:	f94000e7 	ldr	x7, [x7]
     b40:	8b0900e7 	add	x7, x7, x9
     b44:	f90000e0 	str	x0, [x7]
     b48:	f9423d68 	ldr	x8, [x11, #1144]
     b4c:	f9424047 	ldr	x7, [x2, #1152]
     b50:	f94000e7 	ldr	x7, [x7]
     b54:	8b0900e7 	add	x7, x7, x9
     b58:	f90000e0 	str	x0, [x7]
     b5c:	f9424168 	ldr	x8, [x11, #1152]
     b60:	f9424447 	ldr	x7, [x2, #1160]
     b64:	f94000e7 	ldr	x7, [x7]
     b68:	8b0900e7 	add	x7, x7, x9
     b6c:	f90000e0 	str	x0, [x7]
     b70:	f9424568 	ldr	x8, [x11, #1160]
     b74:	f9424847 	ldr	x7, [x2, #1168]
     b78:	f94000e7 	ldr	x7, [x7]
     b7c:	8b0900e7 	add	x7, x7, x9
     b80:	f90000e0 	str	x0, [x7]
     b84:	f9424968 	ldr	x8, [x11, #1168]
     b88:	f9424c47 	ldr	x7, [x2, #1176]
     b8c:	f94000e7 	ldr	x7, [x7]
     b90:	8b0900e7 	add	x7, x7, x9
     b94:	f90000e0 	str	x0, [x7]
     b98:	f9424d68 	ldr	x8, [x11, #1176]
     b9c:	f9425047 	ldr	x7, [x2, #1184]
     ba0:	f94000e7 	ldr	x7, [x7]
     ba4:	8b0900e7 	add	x7, x7, x9
     ba8:	f90000e0 	str	x0, [x7]
     bac:	f9425168 	ldr	x8, [x11, #1184]
     bb0:	f9425447 	ldr	x7, [x2, #1192]
     bb4:	f94000e7 	ldr	x7, [x7]
     bb8:	8b0900e7 	add	x7, x7, x9
     bbc:	f90000e0 	str	x0, [x7]
     bc0:	f9425568 	ldr	x8, [x11, #1192]
     bc4:	f9425847 	ldr	x7, [x2, #1200]
     bc8:	f94000e7 	ldr	x7, [x7]
     bcc:	8b0900e7 	add	x7, x7, x9
     bd0:	f90000e0 	str	x0, [x7]
     bd4:	f9425968 	ldr	x8, [x11, #1200]
     bd8:	f9425c47 	ldr	x7, [x2, #1208]
     bdc:	f94000e7 	ldr	x7, [x7]
     be0:	8b0900e7 	add	x7, x7, x9
     be4:	f90000e0 	str	x0, [x7]
     be8:	f9425d68 	ldr	x8, [x11, #1208]
     bec:	f9426047 	ldr	x7, [x2, #1216]
     bf0:	f94000e7 	ldr	x7, [x7]
     bf4:	8b0900e7 	add	x7, x7, x9
     bf8:	f90000e0 	str	x0, [x7]
     bfc:	f9426168 	ldr	x8, [x11, #1216]
     c00:	f9426447 	ldr	x7, [x2, #1224]
     c04:	f94000e7 	ldr	x7, [x7]
     c08:	8b0900e7 	add	x7, x7, x9
     c0c:	f90000e0 	str	x0, [x7]
     c10:	f9426568 	ldr	x8, [x11, #1224]
     c14:	f9426847 	ldr	x7, [x2, #1232]
     c18:	f94000e7 	ldr	x7, [x7]
     c1c:	8b0900e7 	add	x7, x7, x9
     c20:	f90000e0 	str	x0, [x7]
     c24:	f9426968 	ldr	x8, [x11, #1232]
     c28:	f9426c47 	ldr	x7, [x2, #1240]
     c2c:	f94000e7 	ldr	x7, [x7]
     c30:	8b0900e7 	add	x7, x7, x9
     c34:	f90000e0 	str	x0, [x7]
     c38:	f9426d68 	ldr	x8, [x11, #1240]
     c3c:	f9427047 	ldr	x7, [x2, #1248]
     c40:	f94000e7 	ldr	x7, [x7]
     c44:	8b0900e7 	add	x7, x7, x9
     c48:	f90000e0 	str	x0, [x7]
     c4c:	f9427168 	ldr	x8, [x11, #1248]
     c50:	f9427447 	ldr	x7, [x2, #1256]
     c54:	f94000e7 	ldr	x7, [x7]
     c58:	8b0900e7 	add	x7, x7, x9
     c5c:	f90000e0 	str	x0, [x7]
     c60:	f9427568 	ldr	x8, [x11, #1256]
     c64:	f9427847 	ldr	x7, [x2, #1264]
     c68:	f94000e7 	ldr	x7, [x7]
     c6c:	8b0900e7 	add	x7, x7, x9
     c70:	f90000e0 	str	x0, [x7]
     c74:	f9427968 	ldr	x8, [x11, #1264]
     c78:	f9427c47 	ldr	x7, [x2, #1272]
     c7c:	f94000e7 	ldr	x7, [x7]
     c80:	8b0900e7 	add	x7, x7, x9
     c84:	f90000e0 	str	x0, [x7]
     c88:	f9427d68 	ldr	x8, [x11, #1272]
     c8c:	f9428047 	ldr	x7, [x2, #1280]
     c90:	f94000e7 	ldr	x7, [x7]
     c94:	8b0900e7 	add	x7, x7, x9
     c98:	f90000e0 	str	x0, [x7]
     c9c:	f9428168 	ldr	x8, [x11, #1280]
     ca0:	f9428447 	ldr	x7, [x2, #1288]
     ca4:	f94000e7 	ldr	x7, [x7]
     ca8:	8b0900e7 	add	x7, x7, x9
     cac:	f90000e0 	str	x0, [x7]
     cb0:	f9428568 	ldr	x8, [x11, #1288]
     cb4:	f9428847 	ldr	x7, [x2, #1296]
     cb8:	f94000e7 	ldr	x7, [x7]
     cbc:	8b0900e7 	add	x7, x7, x9
     cc0:	f90000e0 	str	x0, [x7]
     cc4:	f9428968 	ldr	x8, [x11, #1296]
     cc8:	f9428c47 	ldr	x7, [x2, #1304]
     ccc:	f94000e7 	ldr	x7, [x7]
     cd0:	8b0900e7 	add	x7, x7, x9
     cd4:	f90000e0 	str	x0, [x7]
     cd8:	f9428d68 	ldr	x8, [x11, #1304]
     cdc:	f9429047 	ldr	x7, [x2, #1312]
     ce0:	f94000e7 	ldr	x7, [x7]
     ce4:	8b0900e7 	add	x7, x7, x9
     ce8:	f90000e0 	str	x0, [x7]
     cec:	f9429168 	ldr	x8, [x11, #1312]
     cf0:	f9429447 	ldr	x7, [x2, #1320]
     cf4:	f94000e7 	ldr	x7, [x7]
     cf8:	8b0900e7 	add	x7, x7, x9
     cfc:	f90000e0 	str	x0, [x7]
     d00:	f9429568 	ldr	x8, [x11, #1320]
     d04:	f9429847 	ldr	x7, [x2, #1328]
     d08:	f94000e7 	ldr	x7, [x7]
     d0c:	8b0900e7 	add	x7, x7, x9
     d10:	f90000e0 	str	x0, [x7]
     d14:	f9429968 	ldr	x8, [x11, #1328]
     d18:	f9429c47 	ldr	x7, [x2, #1336]
     d1c:	f94000e7 	ldr	x7, [x7]
     d20:	8b0900e7 	add	x7, x7, x9
     d24:	f90000e0 	str	x0, [x7]
     d28:	f9429d68 	ldr	x8, [x11, #1336]
     d2c:	f942a047 	ldr	x7, [x2, #1344]
     d30:	f94000e7 	ldr	x7, [x7]
     d34:	8b0900e7 	add	x7, x7, x9
     d38:	f90000e0 	str	x0, [x7]
     d3c:	f942a168 	ldr	x8, [x11, #1344]
     d40:	f942a447 	ldr	x7, [x2, #1352]
     d44:	f94000e7 	ldr	x7, [x7]
     d48:	8b0900e7 	add	x7, x7, x9
     d4c:	f90000e0 	str	x0, [x7]
     d50:	f942a568 	ldr	x8, [x11, #1352]
     d54:	f942a847 	ldr	x7, [x2, #1360]
     d58:	f94000e7 	ldr	x7, [x7]
     d5c:	8b0900e7 	add	x7, x7, x9
     d60:	f90000e0 	str	x0, [x7]
     d64:	f942a968 	ldr	x8, [x11, #1360]
     d68:	f942ac47 	ldr	x7, [x2, #1368]
     d6c:	f94000e7 	ldr	x7, [x7]
     d70:	8b0900e7 	add	x7, x7, x9
     d74:	f90000e0 	str	x0, [x7]
     d78:	f942ad68 	ldr	x8, [x11, #1368]
     d7c:	f942b047 	ldr	x7, [x2, #1376]
     d80:	f94000e7 	ldr	x7, [x7]
     d84:	8b0900e7 	add	x7, x7, x9
     d88:	f90000e0 	str	x0, [x7]
     d8c:	f942b168 	ldr	x8, [x11, #1376]
     d90:	f942b447 	ldr	x7, [x2, #1384]
     d94:	f94000e7 	ldr	x7, [x7]
     d98:	8b0900e7 	add	x7, x7, x9
     d9c:	f90000e0 	str	x0, [x7]
     da0:	f942b568 	ldr	x8, [x11, #1384]
     da4:	f942b847 	ldr	x7, [x2, #1392]
     da8:	f94000e7 	ldr	x7, [x7]
     dac:	8b0900e7 	add	x7, x7, x9
     db0:	f90000e0 	str	x0, [x7]
     db4:	f942b968 	ldr	x8, [x11, #1392]
     db8:	f942bc47 	ldr	x7, [x2, #1400]
     dbc:	f94000e7 	ldr	x7, [x7]
     dc0:	8b0900e7 	add	x7, x7, x9
     dc4:	f90000e0 	str	x0, [x7]
     dc8:	f942bd68 	ldr	x8, [x11, #1400]
     dcc:	f942c047 	ldr	x7, [x2, #1408]
     dd0:	f94000e7 	ldr	x7, [x7]
     dd4:	8b0900e7 	add	x7, x7, x9
     dd8:	f90000e0 	str	x0, [x7]
     ddc:	f942c168 	ldr	x8, [x11, #1408]
     de0:	f942c447 	ldr	x7, [x2, #1416]
     de4:	f94000e7 	ldr	x7, [x7]
     de8:	8b0900e7 	add	x7, x7, x9
     dec:	f90000e0 	str	x0, [x7]
     df0:	f942c568 	ldr	x8, [x11, #1416]
     df4:	f942c847 	ldr	x7, [x2, #1424]
     df8:	f94000e7 	ldr	x7, [x7]
     dfc:	8b0900e7 	add	x7, x7, x9
     e00:	f90000e0 	str	x0, [x7]
     e04:	f942c968 	ldr	x8, [x11, #1424]
     e08:	f942cc47 	ldr	x7, [x2, #1432]
     e0c:	f94000e7 	ldr	x7, [x7]
     e10:	8b0900e7 	add	x7, x7, x9
     e14:	f90000e0 	str	x0, [x7]
     e18:	f942cd68 	ldr	x8, [x11, #1432]
     e1c:	f942d047 	ldr	x7, [x2, #1440]
     e20:	f94000e7 	ldr	x7, [x7]
     e24:	8b0900e7 	add	x7, x7, x9
     e28:	f90000e0 	str	x0, [x7]
     e2c:	f942d168 	ldr	x8, [x11, #1440]
     e30:	f942d447 	ldr	x7, [x2, #1448]
     e34:	f94000e7 	ldr	x7, [x7]
     e38:	8b0900e7 	add	x7, x7, x9
     e3c:	f90000e0 	str	x0, [x7]
     e40:	f942d568 	ldr	x8, [x11, #1448]
     e44:	f942d847 	ldr	x7, [x2, #1456]
     e48:	f94000e7 	ldr	x7, [x7]
     e4c:	8b0900e7 	add	x7, x7, x9
     e50:	f90000e0 	str	x0, [x7]
     e54:	f942d968 	ldr	x8, [x11, #1456]
     e58:	f942dc47 	ldr	x7, [x2, #1464]
     e5c:	f94000e7 	ldr	x7, [x7]
     e60:	8b0900e7 	add	x7, x7, x9
     e64:	f90000e0 	str	x0, [x7]
     e68:	f942dd68 	ldr	x8, [x11, #1464]
     e6c:	f942e047 	ldr	x7, [x2, #1472]
     e70:	f94000e7 	ldr	x7, [x7]
     e74:	8b0900e7 	add	x7, x7, x9
     e78:	f90000e0 	str	x0, [x7]
     e7c:	f942e168 	ldr	x8, [x11, #1472]
     e80:	f942e447 	ldr	x7, [x2, #1480]
     e84:	f94000e7 	ldr	x7, [x7]
     e88:	8b0900e7 	add	x7, x7, x9
     e8c:	f90000e0 	str	x0, [x7]
     e90:	f942e568 	ldr	x8, [x11, #1480]
     e94:	f942e847 	ldr	x7, [x2, #1488]
     e98:	f94000e7 	ldr	x7, [x7]
     e9c:	8b0900e7 	add	x7, x7, x9
     ea0:	f90000e0 	str	x0, [x7]
     ea4:	f942e968 	ldr	x8, [x11, #1488]
     ea8:	f942ec47 	ldr	x7, [x2, #1496]
     eac:	f94000e7 	ldr	x7, [x7]
     eb0:	8b0900e7 	add	x7, x7, x9
     eb4:	f90000e0 	str	x0, [x7]
     eb8:	f942ed68 	ldr	x8, [x11, #1496]
     ebc:	f942f047 	ldr	x7, [x2, #1504]
     ec0:	f94000e7 	ldr	x7, [x7]
     ec4:	8b0900e7 	add	x7, x7, x9
     ec8:	f90000e0 	str	x0, [x7]
     ecc:	f942f168 	ldr	x8, [x11, #1504]
     ed0:	f942f447 	ldr	x7, [x2, #1512]
     ed4:	f94000e7 	ldr	x7, [x7]
     ed8:	8b0900e7 	add	x7, x7, x9
     edc:	f90000e0 	str	x0, [x7]
     ee0:	f942f568 	ldr	x8, [x11, #1512]
     ee4:	f942f847 	ldr	x7, [x2, #1520]
     ee8:	f94000e7 	ldr	x7, [x7]
     eec:	8b0900e7 	add	x7, x7, x9
     ef0:	f90000e0 	str	x0, [x7]
     ef4:	f942f968 	ldr	x8, [x11, #1520]
     ef8:	f942fc47 	ldr	x7, [x2, #1528]
     efc:	f94000e7 	ldr	x7, [x7]
     f00:	8b0900e7 	add	x7, x7, x9
     f04:	f90000e0 	str	x0, [x7]
     f08:	f942fd68 	ldr	x8, [x11, #1528]
     f0c:	f9430047 	ldr	x7, [x2, #1536]
     f10:	f94000e7 	ldr	x7, [x7]
     f14:	8b0900e7 	add	x7, x7, x9
     f18:	f90000e0 	str	x0, [x7]
     f1c:	f9430168 	ldr	x8, [x11, #1536]
     f20:	f9430447 	ldr	x7, [x2, #1544]
     f24:	f94000e7 	ldr	x7, [x7]
     f28:	8b0900e7 	add	x7, x7, x9
     f2c:	f90000e0 	str	x0, [x7]
     f30:	f9430568 	ldr	x8, [x11, #1544]
     f34:	f9430847 	ldr	x7, [x2, #1552]
     f38:	f94000e7 	ldr	x7, [x7]
     f3c:	8b0900e7 	add	x7, x7, x9
     f40:	f90000e0 	str	x0, [x7]
     f44:	f9430968 	ldr	x8, [x11, #1552]
     f48:	f9430c47 	ldr	x7, [x2, #1560]
     f4c:	f94000e7 	ldr	x7, [x7]
     f50:	8b0900e7 	add	x7, x7, x9
     f54:	f90000e0 	str	x0, [x7]
     f58:	f9430d68 	ldr	x8, [x11, #1560]
     f5c:	f9431047 	ldr	x7, [x2, #1568]
     f60:	f94000e7 	ldr	x7, [x7]
     f64:	8b0900e7 	add	x7, x7, x9
     f68:	f90000e0 	str	x0, [x7]
     f6c:	f9431168 	ldr	x8, [x11, #1568]
     f70:	f9431447 	ldr	x7, [x2, #1576]
     f74:	f94000e7 	ldr	x7, [x7]
     f78:	8b0900e7 	add	x7, x7, x9
     f7c:	f90000e0 	str	x0, [x7]
     f80:	f9431568 	ldr	x8, [x11, #1576]
     f84:	f9431847 	ldr	x7, [x2, #1584]
     f88:	f94000e7 	ldr	x7, [x7]
     f8c:	8b0900e7 	add	x7, x7, x9
     f90:	f90000e0 	str	x0, [x7]
     f94:	f9431968 	ldr	x8, [x11, #1584]
     f98:	f9431c47 	ldr	x7, [x2, #1592]
     f9c:	f94000e7 	ldr	x7, [x7]
     fa0:	8b0900e7 	add	x7, x7, x9
     fa4:	f90000e0 	str	x0, [x7]
     fa8:	f9431d68 	ldr	x8, [x11, #1592]
     fac:	f9432047 	ldr	x7, [x2, #1600]
     fb0:	f94000e7 	ldr	x7, [x7]
     fb4:	8b0900e7 	add	x7, x7, x9
     fb8:	f90000e0 	str	x0, [x7]
     fbc:	f9432168 	ldr	x8, [x11, #1600]
     fc0:	f9432447 	ldr	x7, [x2, #1608]
     fc4:	f94000e7 	ldr	x7, [x7]
     fc8:	8b0900e7 	add	x7, x7, x9
     fcc:	f90000e0 	str	x0, [x7]
     fd0:	f9432568 	ldr	x8, [x11, #1608]
     fd4:	f9432847 	ldr	x7, [x2, #1616]
     fd8:	f94000e7 	ldr	x7, [x7]
     fdc:	8b0900e7 	add	x7, x7, x9
     fe0:	f90000e0 	str	x0, [x7]
     fe4:	f9432968 	ldr	x8, [x11, #1616]
     fe8:	f9432c47 	ldr	x7, [x2, #1624]
     fec:	f94000e7 	ldr	x7, [x7]
     ff0:	8b0900e7 	add	x7, x7, x9
     ff4:	f90000e0 	str	x0, [x7]
     ff8:	f9432d68 	ldr	x8, [x11, #1624]
     ffc:	f9433047 	ldr	x7, [x2, #1632]
    1000:	f94000e7 	ldr	x7, [x7]
    1004:	8b0900e7 	add	x7, x7, x9
    1008:	f90000e0 	str	x0, [x7]
    100c:	f9433168 	ldr	x8, [x11, #1632]
    1010:	f9433447 	ldr	x7, [x2, #1640]
    1014:	f94000e7 	ldr	x7, [x7]
    1018:	8b0900e7 	add	x7, x7, x9
    101c:	f90000e0 	str	x0, [x7]
    1020:	f9433568 	ldr	x8, [x11, #1640]
    1024:	f9433847 	ldr	x7, [x2, #1648]
    1028:	f94000e7 	ldr	x7, [x7]
    102c:	8b0900e7 	add	x7, x7, x9
    1030:	f90000e0 	str	x0, [x7]
    1034:	f9433968 	ldr	x8, [x11, #1648]
    1038:	f9433c47 	ldr	x7, [x2, #1656]
    103c:	f94000e7 	ldr	x7, [x7]
    1040:	8b0900e7 	add	x7, x7, x9
    1044:	f90000e0 	str	x0, [x7]
    1048:	f9433d68 	ldr	x8, [x11, #1656]
    104c:	f9434047 	ldr	x7, [x2, #1664]
    1050:	f94000e7 	ldr	x7, [x7]
    1054:	8b0900e7 	add	x7, x7, x9
    1058:	f90000e0 	str	x0, [x7]
    105c:	f9434168 	ldr	x8, [x11, #1664]
    1060:	f9434447 	ldr	x7, [x2, #1672]
    1064:	f94000e7 	ldr	x7, [x7]
    1068:	8b0900e7 	add	x7, x7, x9
    106c:	f90000e0 	str	x0, [x7]
    1070:	f9434568 	ldr	x8, [x11, #1672]
    1074:	f9434847 	ldr	x7, [x2, #1680]
    1078:	f94000e7 	ldr	x7, [x7]
    107c:	8b0900e7 	add	x7, x7, x9
    1080:	f90000e0 	str	x0, [x7]
    1084:	f9434968 	ldr	x8, [x11, #1680]
    1088:	f9434c47 	ldr	x7, [x2, #1688]
    108c:	f94000e7 	ldr	x7, [x7]
    1090:	8b0900e7 	add	x7, x7, x9
    1094:	f90000e0 	str	x0, [x7]
    1098:	f9434d68 	ldr	x8, [x11, #1688]
    109c:	f9435047 	ldr	x7, [x2, #1696]
    10a0:	f94000e7 	ldr	x7, [x7]
    10a4:	8b0900e7 	add	x7, x7, x9
    10a8:	f90000e0 	str	x0, [x7]
    10ac:	f9435168 	ldr	x8, [x11, #1696]
    10b0:	f9435447 	ldr	x7, [x2, #1704]
    10b4:	f94000e7 	ldr	x7, [x7]
    10b8:	8b0900e7 	add	x7, x7, x9
    10bc:	f90000e0 	str	x0, [x7]
    10c0:	f9435568 	ldr	x8, [x11, #1704]
    10c4:	f9435847 	ldr	x7, [x2, #1712]
    10c8:	f94000e7 	ldr	x7, [x7]
    10cc:	8b0900e7 	add	x7, x7, x9
    10d0:	f90000e0 	str	x0, [x7]
    10d4:	f9435968 	ldr	x8, [x11, #1712]
    10d8:	f9435c47 	ldr	x7, [x2, #1720]
    10dc:	f94000e7 	ldr	x7, [x7]
    10e0:	8b0900e7 	add	x7, x7, x9
    10e4:	f90000e0 	str	x0, [x7]
    10e8:	f9435d68 	ldr	x8, [x11, #1720]
    10ec:	f9436047 	ldr	x7, [x2, #1728]
    10f0:	f94000e7 	ldr	x7, [x7]
    10f4:	8b0900e7 	add	x7, x7, x9
    10f8:	f90000e0 	str	x0, [x7]
    10fc:	f9436168 	ldr	x8, [x11, #1728]
    1100:	f9436447 	ldr	x7, [x2, #1736]
    1104:	f94000e7 	ldr	x7, [x7]
    1108:	8b0900e7 	add	x7, x7, x9
    110c:	f90000e0 	str	x0, [x7]
    1110:	f9436568 	ldr	x8, [x11, #1736]
    1114:	f9436847 	ldr	x7, [x2, #1744]
    1118:	f94000e7 	ldr	x7, [x7]
    111c:	8b0900e7 	add	x7, x7, x9
    1120:	f90000e0 	str	x0, [x7]
    1124:	f9436968 	ldr	x8, [x11, #1744]
    1128:	f9436c47 	ldr	x7, [x2, #1752]
    112c:	f94000e7 	ldr	x7, [x7]
    1130:	8b0900e7 	add	x7, x7, x9
    1134:	f90000e0 	str	x0, [x7]
    1138:	f9436d68 	ldr	x8, [x11, #1752]
    113c:	f9437047 	ldr	x7, [x2, #1760]
    1140:	f94000e7 	ldr	x7, [x7]
    1144:	8b0900e7 	add	x7, x7, x9
    1148:	f90000e0 	str	x0, [x7]
    114c:	f9437168 	ldr	x8, [x11, #1760]
    1150:	f9437447 	ldr	x7, [x2, #1768]
    1154:	f94000e7 	ldr	x7, [x7]
    1158:	8b0900e7 	add	x7, x7, x9
    115c:	f90000e0 	str	x0, [x7]
    1160:	f9437568 	ldr	x8, [x11, #1768]
    1164:	f9437847 	ldr	x7, [x2, #1776]
    1168:	f94000e7 	ldr	x7, [x7]
    116c:	8b0900e7 	add	x7, x7, x9
    1170:	f90000e0 	str	x0, [x7]
    1174:	f9437968 	ldr	x8, [x11, #1776]
    1178:	f9437c47 	ldr	x7, [x2, #1784]
    117c:	f94000e7 	ldr	x7, [x7]
    1180:	8b0900e7 	add	x7, x7, x9
    1184:	f90000e0 	str	x0, [x7]
    1188:	f9437d68 	ldr	x8, [x11, #1784]
    118c:	f9438047 	ldr	x7, [x2, #1792]
    1190:	f94000e7 	ldr	x7, [x7]
    1194:	8b0900e7 	add	x7, x7, x9
    1198:	f90000e0 	str	x0, [x7]
    119c:	f9438168 	ldr	x8, [x11, #1792]
    11a0:	f9438447 	ldr	x7, [x2, #1800]
    11a4:	f94000e7 	ldr	x7, [x7]
    11a8:	8b0900e7 	add	x7, x7, x9
    11ac:	f90000e0 	str	x0, [x7]
    11b0:	f9438568 	ldr	x8, [x11, #1800]
    11b4:	f9438847 	ldr	x7, [x2, #1808]
    11b8:	f94000e7 	ldr	x7, [x7]
    11bc:	8b0900e7 	add	x7, x7, x9
    11c0:	f90000e0 	str	x0, [x7]
    11c4:	f9438968 	ldr	x8, [x11, #1808]
    11c8:	f9438c47 	ldr	x7, [x2, #1816]
    11cc:	f94000e7 	ldr	x7, [x7]
    11d0:	8b0900e7 	add	x7, x7, x9
    11d4:	f90000e0 	str	x0, [x7]
    11d8:	f9438d68 	ldr	x8, [x11, #1816]
    11dc:	f9439047 	ldr	x7, [x2, #1824]
    11e0:	f94000e7 	ldr	x7, [x7]
    11e4:	8b0900e7 	add	x7, x7, x9
    11e8:	f90000e0 	str	x0, [x7]
    11ec:	f9439168 	ldr	x8, [x11, #1824]
    11f0:	f9439447 	ldr	x7, [x2, #1832]
    11f4:	f94000e7 	ldr	x7, [x7]
    11f8:	8b0900e7 	add	x7, x7, x9
    11fc:	f90000e0 	str	x0, [x7]
    1200:	f9439568 	ldr	x8, [x11, #1832]
    1204:	f9439847 	ldr	x7, [x2, #1840]
    1208:	f94000e7 	ldr	x7, [x7]
    120c:	8b0900e7 	add	x7, x7, x9
    1210:	f90000e0 	str	x0, [x7]
    1214:	f9439968 	ldr	x8, [x11, #1840]
    1218:	f9439c47 	ldr	x7, [x2, #1848]
    121c:	f94000e7 	ldr	x7, [x7]
    1220:	8b0900e7 	add	x7, x7, x9
    1224:	f90000e0 	str	x0, [x7]
    1228:	f9439d68 	ldr	x8, [x11, #1848]
    122c:	f943a047 	ldr	x7, [x2, #1856]
    1230:	f94000e7 	ldr	x7, [x7]
    1234:	8b0900e7 	add	x7, x7, x9
    1238:	f90000e0 	str	x0, [x7]
    123c:	f943a168 	ldr	x8, [x11, #1856]
    1240:	f943a447 	ldr	x7, [x2, #1864]
    1244:	f94000e7 	ldr	x7, [x7]
    1248:	8b0900e7 	add	x7, x7, x9
    124c:	f90000e0 	str	x0, [x7]
    1250:	f943a568 	ldr	x8, [x11, #1864]
    1254:	f943a847 	ldr	x7, [x2, #1872]
    1258:	f94000e7 	ldr	x7, [x7]
    125c:	8b0900e7 	add	x7, x7, x9
    1260:	f90000e0 	str	x0, [x7]
    1264:	f943a968 	ldr	x8, [x11, #1872]
    1268:	f943ac47 	ldr	x7, [x2, #1880]
    126c:	f94000e7 	ldr	x7, [x7]
    1270:	8b0900e7 	add	x7, x7, x9
    1274:	f90000e0 	str	x0, [x7]
    1278:	f943ad68 	ldr	x8, [x11, #1880]
    127c:	f943b047 	ldr	x7, [x2, #1888]
    1280:	f94000e7 	ldr	x7, [x7]
    1284:	8b0900e7 	add	x7, x7, x9
    1288:	f90000e0 	str	x0, [x7]
    128c:	f943b168 	ldr	x8, [x11, #1888]
    1290:	f943b447 	ldr	x7, [x2, #1896]
    1294:	f94000e7 	ldr	x7, [x7]
    1298:	8b0900e7 	add	x7, x7, x9
    129c:	f90000e0 	str	x0, [x7]
    12a0:	f943b568 	ldr	x8, [x11, #1896]
    12a4:	f943b847 	ldr	x7, [x2, #1904]
    12a8:	f94000e7 	ldr	x7, [x7]
    12ac:	8b0900e7 	add	x7, x7, x9
    12b0:	f90000e0 	str	x0, [x7]
    12b4:	f943b968 	ldr	x8, [x11, #1904]
    12b8:	f943bc47 	ldr	x7, [x2, #1912]
    12bc:	f94000e7 	ldr	x7, [x7]
    12c0:	8b0900e7 	add	x7, x7, x9
    12c4:	f90000e0 	str	x0, [x7]
    12c8:	f943bd68 	ldr	x8, [x11, #1912]
    12cc:	f943c047 	ldr	x7, [x2, #1920]
    12d0:	f94000e7 	ldr	x7, [x7]
    12d4:	8b0900e7 	add	x7, x7, x9
    12d8:	f90000e0 	str	x0, [x7]
    12dc:	f943c168 	ldr	x8, [x11, #1920]
    12e0:	f943c447 	ldr	x7, [x2, #1928]
    12e4:	f94000e7 	ldr	x7, [x7]
    12e8:	8b0900e7 	add	x7, x7, x9
    12ec:	f90000e0 	str	x0, [x7]
    12f0:	f943c568 	ldr	x8, [x11, #1928]
    12f4:	f943c847 	ldr	x7, [x2, #1936]
    12f8:	f94000e7 	ldr	x7, [x7]
    12fc:	8b0900e7 	add	x7, x7, x9
    1300:	f90000e0 	str	x0, [x7]
    1304:	f943c968 	ldr	x8, [x11, #1936]
    1308:	f943cc47 	ldr	x7, [x2, #1944]
    130c:	f94000e7 	ldr	x7, [x7]
    1310:	8b0900e7 	add	x7, x7, x9
    1314:	f90000e0 	str	x0, [x7]
    1318:	f943cd68 	ldr	x8, [x11, #1944]
    131c:	f943d047 	ldr	x7, [x2, #1952]
    1320:	f94000e7 	ldr	x7, [x7]
    1324:	8b0900e7 	add	x7, x7, x9
    1328:	f90000e0 	str	x0, [x7]
    132c:	f943d168 	ldr	x8, [x11, #1952]
    1330:	f943d447 	ldr	x7, [x2, #1960]
    1334:	f94000e7 	ldr	x7, [x7]
    1338:	8b0900e7 	add	x7, x7, x9
    133c:	f90000e0 	str	x0, [x7]
    1340:	f943d568 	ldr	x8, [x11, #1960]
    1344:	f943d847 	ldr	x7, [x2, #1968]
    1348:	f94000e7 	ldr	x7, [x7]
    134c:	8b0900e7 	add	x7, x7, x9
    1350:	f90000e0 	str	x0, [x7]
    1354:	f943d968 	ldr	x8, [x11, #1968]
    1358:	f943dc47 	ldr	x7, [x2, #1976]
    135c:	f94000e7 	ldr	x7, [x7]
    1360:	8b0900e7 	add	x7, x7, x9
    1364:	f90000e0 	str	x0, [x7]
    1368:	f943dd68 	ldr	x8, [x11, #1976]
    136c:	f943e047 	ldr	x7, [x2, #1984]
    1370:	f94000e7 	ldr	x7, [x7]
    1374:	8b0900e7 	add	x7, x7, x9
    1378:	f90000e0 	str	x0, [x7]
    137c:	f943e168 	ldr	x8, [x11, #1984]
    1380:	f943e447 	ldr	x7, [x2, #1992]
    1384:	f94000e7 	ldr	x7, [x7]
    1388:	8b0900e7 	add	x7, x7, x9
    138c:	f90000e0 	str	x0, [x7]
    1390:	f943e568 	ldr	x8, [x11, #1992]
    1394:	f943e847 	ldr	x7, [x2, #2000]
    1398:	f94000e7 	ldr	x7, [x7]
    139c:	8b0900e7 	add	x7, x7, x9
    13a0:	f90000e0 	str	x0, [x7]
    13a4:	f943e968 	ldr	x8, [x11, #2000]
    13a8:	f943ec47 	ldr	x7, [x2, #2008]
    13ac:	f94000e7 	ldr	x7, [x7]
    13b0:	8b0900e7 	add	x7, x7, x9
    13b4:	f90000e0 	str	x0, [x7]
    13b8:	f943ed68 	ldr	x8, [x11, #2008]
    13bc:	f943f047 	ldr	x7, [x2, #2016]
    13c0:	f94000e7 	ldr	x7, [x7]
    13c4:	8b0900e7 	add	x7, x7, x9
    13c8:	f90000e0 	str	x0, [x7]
    13cc:	f943f168 	ldr	x8, [x11, #2016]
    13d0:	f943f447 	ldr	x7, [x2, #2024]
    13d4:	f94000e7 	ldr	x7, [x7]
    13d8:	8b0900e7 	add	x7, x7, x9
    13dc:	f90000e0 	str	x0, [x7]
    13e0:	f943f568 	ldr	x8, [x11, #2024]
    13e4:	f943f847 	ldr	x7, [x2, #2032]
    13e8:	f94000e7 	ldr	x7, [x7]
    13ec:	8b0900e7 	add	x7, x7, x9
    13f0:	f90000e0 	str	x0, [x7]
    13f4:	f943f968 	ldr	x8, [x11, #2032]
    13f8:	f943fc47 	ldr	x7, [x2, #2040]
    13fc:	f94000e7 	ldr	x7, [x7]
    1400:	8b0900e7 	add	x7, x7, x9
    1404:	f90000e0 	str	x0, [x7]
    1408:	f943fd68 	ldr	x8, [x11, #2040]
    140c:	d281000c 	mov	x12, #0x800                 	// #2048
    1410:	8b0c0129 	add	x9, x9, x12
    1414:	8a0a0129 	and	x9, x9, x10
    1418:	8b09002b 	add	x11, x1, x9
    141c:	f1000400 	subs	x0, x0, #0x1
    1420:	54ff5f61 	b.ne	0xc  // b.any
    1424:	aa0803e0 	mov	x0, x8
    1428:	d65f03c0 	ret

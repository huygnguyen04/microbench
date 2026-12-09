0000000000401270 <loop>:
  401270:	adrp	x5, 4b1000 <_dl_main_map+0x90>
  401274:	add	x5, x5, #0x900
  401278:	mov	x4, #0x1                   	// #1
  40127c:	mov	x3, #0x0                   	// #0
  401280:	ldp	x2, x1, [x5, #464]
  401284:	ldr	x16, [x5, #480]
  401288:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400d60 <mb_int>
bl	400d60 <mb_int>
bl	400d60 <mb_int>
bl	400d60 <mb_int>
bl	401200 <mb_alloc.constprop.0>
bl	401200 <mb_alloc.constprop.0>
bl	4025e0 <getenv>
bl	422e00 <strcmp>
bl	400d60 <mb_int>
bl	426460 <__sysconf>
bl	400d60 <mb_int>
bl	402e80 <__getrandom>
bl	400da4 <mb_die>
bl	427b60 <__mmap>
bl	4025e0 <getenv>
bl	426460 <__sysconf>
bl	427c00 <__mprotect>
bl	4012a0 <__clear_cache>
bl	401d0c <_setjmp>
bl	427b00 <__ioctl>
bl	427b00 <__ioctl>
bl	401270 <loop>
bl	401088 <m1_roi_end>
bl	400da4 <mb_die>
bl	400da4 <mb_die>
bl	400da4 <mb_die>
bl	400da4 <mb_die>
bl	400e00 <m1roi_open>
bl	413ac0 <_IO_new_fopen>
bl	413ae0 <_IO_fwrite>
bl	413440 <_IO_new_fclose>
bl	403de0 <__fprintf>
bl	400da4 <mb_die>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_JITTER=1 MB_K=64 ) ==
0000000000000000 <.data>:
   0:	d2860725 	mov	x5, #0x3039                	// #12345
   4:	d280000c 	mov	x12, #0x0                   	// #0
   8:	d280002d 	mov	x13, #0x1                   	// #1
   c:	9b047ca5 	mul	x5, x5, x4
  10:	9b047ca5 	mul	x5, x5, x4
  14:	9b047ca5 	mul	x5, x5, x4
  18:	9b047ca5 	mul	x5, x5, x4
  1c:	9b047ca5 	mul	x5, x5, x4
  20:	9b047ca5 	mul	x5, x5, x4
  24:	9b047ca5 	mul	x5, x5, x4
  28:	9b047ca5 	mul	x5, x5, x4
  2c:	9b047ca5 	mul	x5, x5, x4
  30:	9b047ca5 	mul	x5, x5, x4
  34:	9b047ca5 	mul	x5, x5, x4
  38:	9b047ca5 	mul	x5, x5, x4
  3c:	9b047ca5 	mul	x5, x5, x4
  40:	9b047ca5 	mul	x5, x5, x4
  44:	9b047ca5 	mul	x5, x5, x4
  48:	9b047ca5 	mul	x5, x5, x4
  4c:	9b047ca5 	mul	x5, x5, x4
  50:	9b047ca5 	mul	x5, x5, x4
  54:	9b047ca5 	mul	x5, x5, x4
  58:	9b047ca5 	mul	x5, x5, x4
  5c:	9b047ca5 	mul	x5, x5, x4
  60:	9b047ca5 	mul	x5, x5, x4
  64:	9b047ca5 	mul	x5, x5, x4
  68:	9b047ca5 	mul	x5, x5, x4
  6c:	9b047ca5 	mul	x5, x5, x4
  70:	9b047ca5 	mul	x5, x5, x4
  74:	9b047ca5 	mul	x5, x5, x4
  78:	9b047ca5 	mul	x5, x5, x4
  7c:	9b047ca5 	mul	x5, x5, x4
  80:	9b047ca5 	mul	x5, x5, x4
  84:	9b047ca5 	mul	x5, x5, x4
  88:	9b047ca5 	mul	x5, x5, x4
  8c:	8a0300a7 	and	x7, x5, x3
  90:	8b0100e7 	add	x7, x7, x1
  94:	f90000e0 	str	x0, [x7]
  98:	f9002040 	str	x0, [x2, #64]
  9c:	f9004040 	str	x0, [x2, #128]
  a0:	f9006040 	str	x0, [x2, #192]
  a4:	f9008040 	str	x0, [x2, #256]
  a8:	f900a040 	str	x0, [x2, #320]
  ac:	f900c040 	str	x0, [x2, #384]
  b0:	f900e040 	str	x0, [x2, #448]
  b4:	f9010040 	str	x0, [x2, #512]
  b8:	f9012040 	str	x0, [x2, #576]
  bc:	f9014040 	str	x0, [x2, #640]
  c0:	f9016040 	str	x0, [x2, #704]
  c4:	f9018040 	str	x0, [x2, #768]
  c8:	f901a040 	str	x0, [x2, #832]
  cc:	f901c040 	str	x0, [x2, #896]
  d0:	f901e040 	str	x0, [x2, #960]
  d4:	f9020040 	str	x0, [x2, #1024]
  d8:	f9022040 	str	x0, [x2, #1088]
  dc:	f9024040 	str	x0, [x2, #1152]
  e0:	f9026040 	str	x0, [x2, #1216]
  e4:	f9028040 	str	x0, [x2, #1280]
  e8:	f902a040 	str	x0, [x2, #1344]
  ec:	f902c040 	str	x0, [x2, #1408]
  f0:	f902e040 	str	x0, [x2, #1472]
  f4:	f9030040 	str	x0, [x2, #1536]
  f8:	f9032040 	str	x0, [x2, #1600]
  fc:	f9034040 	str	x0, [x2, #1664]
 100:	f9036040 	str	x0, [x2, #1728]
 104:	f9038040 	str	x0, [x2, #1792]
 108:	f903a040 	str	x0, [x2, #1856]
 10c:	f903c040 	str	x0, [x2, #1920]
 110:	f903e040 	str	x0, [x2, #1984]
 114:	f9040040 	str	x0, [x2, #2048]
 118:	f9042040 	str	x0, [x2, #2112]
 11c:	f9044040 	str	x0, [x2, #2176]
 120:	f9046040 	str	x0, [x2, #2240]
 124:	f9048040 	str	x0, [x2, #2304]
 128:	f904a040 	str	x0, [x2, #2368]
 12c:	f904c040 	str	x0, [x2, #2432]
 130:	f904e040 	str	x0, [x2, #2496]
 134:	f9050040 	str	x0, [x2, #2560]
 138:	f9052040 	str	x0, [x2, #2624]
 13c:	f9054040 	str	x0, [x2, #2688]
 140:	f9056040 	str	x0, [x2, #2752]
 144:	f9058040 	str	x0, [x2, #2816]
 148:	f905a040 	str	x0, [x2, #2880]
 14c:	f905c040 	str	x0, [x2, #2944]
 150:	f905e040 	str	x0, [x2, #3008]
 154:	f9060040 	str	x0, [x2, #3072]
 158:	f9062040 	str	x0, [x2, #3136]
 15c:	f9064040 	str	x0, [x2, #3200]
 160:	f9066040 	str	x0, [x2, #3264]
 164:	f9068040 	str	x0, [x2, #3328]
 168:	f906a040 	str	x0, [x2, #3392]
 16c:	f906c040 	str	x0, [x2, #3456]
 170:	f906e040 	str	x0, [x2, #3520]
 174:	f9070040 	str	x0, [x2, #3584]
 178:	f9072040 	str	x0, [x2, #3648]
 17c:	f9074040 	str	x0, [x2, #3712]
 180:	f9076040 	str	x0, [x2, #3776]
 184:	f9078040 	str	x0, [x2, #3840]
 188:	f907a040 	str	x0, [x2, #3904]
 18c:	f907c040 	str	x0, [x2, #3968]
 190:	f907e040 	str	x0, [x2, #4032]
 194:	b400004c 	cbz	x12, 0x19c
 198:	f9000040 	str	x0, [x2]
 19c:	ca0d018c 	eor	x12, x12, x13
 1a0:	f9400028 	ldr	x8, [x1]
 1a4:	f1000400 	subs	x0, x0, #0x1
 1a8:	54fff321 	b.ne	0xc  // b.any
 1ac:	aa0803e0 	mov	x0, x8
 1b0:	d65f03c0 	ret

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

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_N=64 ) ==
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
  30:	f9400064 	ldr	x4, [x3]
  34:	f9400465 	ldr	x5, [x3, #8]
  38:	f9400866 	ldr	x6, [x3, #16]
  3c:	f9400c67 	ldr	x7, [x3, #24]
  40:	f9401068 	ldr	x8, [x3, #32]
  44:	f9401469 	ldr	x9, [x3, #40]
  48:	f940186a 	ldr	x10, [x3, #48]
  4c:	f9401c6b 	ldr	x11, [x3, #56]
  50:	f940206c 	ldr	x12, [x3, #64]
  54:	f940246d 	ldr	x13, [x3, #72]
  58:	f940286e 	ldr	x14, [x3, #80]
  5c:	f9402c6f 	ldr	x15, [x3, #88]
  60:	f9403070 	ldr	x16, [x3, #96]
  64:	f9403471 	ldr	x17, [x3, #104]
  68:	f9403875 	ldr	x21, [x3, #112]
  6c:	f9403c76 	ldr	x22, [x3, #120]
  70:	f9404077 	ldr	x23, [x3, #128]
  74:	f9404478 	ldr	x24, [x3, #136]
  78:	f9404879 	ldr	x25, [x3, #144]
  7c:	f9404c7a 	ldr	x26, [x3, #152]
  80:	f940507b 	ldr	x27, [x3, #160]
  84:	f940547c 	ldr	x28, [x3, #168]
  88:	f9405864 	ldr	x4, [x3, #176]
  8c:	f9405c65 	ldr	x5, [x3, #184]
  90:	f9406066 	ldr	x6, [x3, #192]
  94:	f9406467 	ldr	x7, [x3, #200]
  98:	f9406868 	ldr	x8, [x3, #208]
  9c:	f9406c69 	ldr	x9, [x3, #216]
  a0:	f940706a 	ldr	x10, [x3, #224]
  a4:	f940746b 	ldr	x11, [x3, #232]
  a8:	f940786c 	ldr	x12, [x3, #240]
  ac:	f9407c6d 	ldr	x13, [x3, #248]
  b0:	f940806e 	ldr	x14, [x3, #256]
  b4:	f940846f 	ldr	x15, [x3, #264]
  b8:	f9408870 	ldr	x16, [x3, #272]
  bc:	f9408c71 	ldr	x17, [x3, #280]
  c0:	f9409075 	ldr	x21, [x3, #288]
  c4:	f9409476 	ldr	x22, [x3, #296]
  c8:	f9409877 	ldr	x23, [x3, #304]
  cc:	f9409c78 	ldr	x24, [x3, #312]
  d0:	f940a079 	ldr	x25, [x3, #320]
  d4:	f940a47a 	ldr	x26, [x3, #328]
  d8:	f940a87b 	ldr	x27, [x3, #336]
  dc:	f940ac7c 	ldr	x28, [x3, #344]
  e0:	f940b064 	ldr	x4, [x3, #352]
  e4:	f940b465 	ldr	x5, [x3, #360]
  e8:	f940b866 	ldr	x6, [x3, #368]
  ec:	f940bc67 	ldr	x7, [x3, #376]
  f0:	f940c068 	ldr	x8, [x3, #384]
  f4:	f940c469 	ldr	x9, [x3, #392]
  f8:	f940c86a 	ldr	x10, [x3, #400]
  fc:	f940cc6b 	ldr	x11, [x3, #408]
 100:	f940d06c 	ldr	x12, [x3, #416]
 104:	f940d46d 	ldr	x13, [x3, #424]
 108:	f940d86e 	ldr	x14, [x3, #432]
 10c:	f940dc6f 	ldr	x15, [x3, #440]
 110:	f940e070 	ldr	x16, [x3, #448]
 114:	f940e471 	ldr	x17, [x3, #456]
 118:	f940e875 	ldr	x21, [x3, #464]
 11c:	f940ec76 	ldr	x22, [x3, #472]
 120:	f940f077 	ldr	x23, [x3, #480]
 124:	f940f478 	ldr	x24, [x3, #488]
 128:	f940f879 	ldr	x25, [x3, #496]
 12c:	f940fc7a 	ldr	x26, [x3, #504]
 130:	f9400042 	ldr	x2, [x2]
 134:	f941007b 	ldr	x27, [x3, #512]
 138:	f941047c 	ldr	x28, [x3, #520]
 13c:	f9410864 	ldr	x4, [x3, #528]
 140:	f9410c65 	ldr	x5, [x3, #536]
 144:	f9411066 	ldr	x6, [x3, #544]
 148:	f9411467 	ldr	x7, [x3, #552]
 14c:	f9411868 	ldr	x8, [x3, #560]
 150:	f9411c69 	ldr	x9, [x3, #568]
 154:	f941206a 	ldr	x10, [x3, #576]
 158:	f941246b 	ldr	x11, [x3, #584]
 15c:	f941286c 	ldr	x12, [x3, #592]
 160:	f9412c6d 	ldr	x13, [x3, #600]
 164:	f941306e 	ldr	x14, [x3, #608]
 168:	f941346f 	ldr	x15, [x3, #616]
 16c:	f9413870 	ldr	x16, [x3, #624]
 170:	f9413c71 	ldr	x17, [x3, #632]
 174:	f9414075 	ldr	x21, [x3, #640]
 178:	f9414476 	ldr	x22, [x3, #648]
 17c:	f9414877 	ldr	x23, [x3, #656]
 180:	f9414c78 	ldr	x24, [x3, #664]
 184:	f9415079 	ldr	x25, [x3, #672]
 188:	f941547a 	ldr	x26, [x3, #680]
 18c:	f941587b 	ldr	x27, [x3, #688]
 190:	f9415c7c 	ldr	x28, [x3, #696]
 194:	f9416064 	ldr	x4, [x3, #704]
 198:	f9416465 	ldr	x5, [x3, #712]
 19c:	f9416866 	ldr	x6, [x3, #720]
 1a0:	f9416c67 	ldr	x7, [x3, #728]
 1a4:	f9417068 	ldr	x8, [x3, #736]
 1a8:	f9417469 	ldr	x9, [x3, #744]
 1ac:	f941786a 	ldr	x10, [x3, #752]
 1b0:	f9417c6b 	ldr	x11, [x3, #760]
 1b4:	f941806c 	ldr	x12, [x3, #768]
 1b8:	f941846d 	ldr	x13, [x3, #776]
 1bc:	f941886e 	ldr	x14, [x3, #784]
 1c0:	f9418c6f 	ldr	x15, [x3, #792]
 1c4:	f9419070 	ldr	x16, [x3, #800]
 1c8:	f9419471 	ldr	x17, [x3, #808]
 1cc:	f9419875 	ldr	x21, [x3, #816]
 1d0:	f9419c76 	ldr	x22, [x3, #824]
 1d4:	f941a077 	ldr	x23, [x3, #832]
 1d8:	f941a478 	ldr	x24, [x3, #840]
 1dc:	f941a879 	ldr	x25, [x3, #848]
 1e0:	f941ac7a 	ldr	x26, [x3, #856]
 1e4:	f941b07b 	ldr	x27, [x3, #864]
 1e8:	f941b47c 	ldr	x28, [x3, #872]
 1ec:	f941b864 	ldr	x4, [x3, #880]
 1f0:	f941bc65 	ldr	x5, [x3, #888]
 1f4:	f941c066 	ldr	x6, [x3, #896]
 1f8:	f941c467 	ldr	x7, [x3, #904]
 1fc:	f941c868 	ldr	x8, [x3, #912]
 200:	f941cc69 	ldr	x9, [x3, #920]
 204:	f941d06a 	ldr	x10, [x3, #928]
 208:	f941d46b 	ldr	x11, [x3, #936]
 20c:	f941d86c 	ldr	x12, [x3, #944]
 210:	f941dc6d 	ldr	x13, [x3, #952]
 214:	f941e06e 	ldr	x14, [x3, #960]
 218:	f941e46f 	ldr	x15, [x3, #968]
 21c:	f941e870 	ldr	x16, [x3, #976]
 220:	f941ec71 	ldr	x17, [x3, #984]
 224:	f941f075 	ldr	x21, [x3, #992]
 228:	f941f476 	ldr	x22, [x3, #1000]
 22c:	f941f877 	ldr	x23, [x3, #1008]
 230:	f941fc78 	ldr	x24, [x3, #1016]
 234:	f1000400 	subs	x0, x0, #0x1
 238:	54ffefa1 	b.ne	0x2c  // b.any
 23c:	8b020020 	add	x0, x1, x2
 240:	a8c17bfd 	ldp	x29, x30, [sp], #16
 244:	a8c173fb 	ldp	x27, x28, [sp], #16
 248:	a8c16bf9 	ldp	x25, x26, [sp], #16
 24c:	a8c163f7 	ldp	x23, x24, [sp], #16
 250:	a8c15bf5 	ldp	x21, x22, [sp], #16
 254:	a8c153f3 	ldp	x19, x20, [sp], #16
 258:	d65f03c0 	ret

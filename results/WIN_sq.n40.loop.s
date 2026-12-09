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

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_N=40 ) ==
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
  30:	f9000074 	str	x20, [x3]
  34:	f9000474 	str	x20, [x3, #8]
  38:	f9000874 	str	x20, [x3, #16]
  3c:	f9000c74 	str	x20, [x3, #24]
  40:	f9001074 	str	x20, [x3, #32]
  44:	f9001474 	str	x20, [x3, #40]
  48:	f9001874 	str	x20, [x3, #48]
  4c:	f9001c74 	str	x20, [x3, #56]
  50:	f9002074 	str	x20, [x3, #64]
  54:	f9002474 	str	x20, [x3, #72]
  58:	f9002874 	str	x20, [x3, #80]
  5c:	f9002c74 	str	x20, [x3, #88]
  60:	f9003074 	str	x20, [x3, #96]
  64:	f9003474 	str	x20, [x3, #104]
  68:	f9003874 	str	x20, [x3, #112]
  6c:	f9003c74 	str	x20, [x3, #120]
  70:	f9004074 	str	x20, [x3, #128]
  74:	f9004474 	str	x20, [x3, #136]
  78:	f9004874 	str	x20, [x3, #144]
  7c:	f9004c74 	str	x20, [x3, #152]
  80:	f9005074 	str	x20, [x3, #160]
  84:	f9005474 	str	x20, [x3, #168]
  88:	f9005874 	str	x20, [x3, #176]
  8c:	f9005c74 	str	x20, [x3, #184]
  90:	f9006074 	str	x20, [x3, #192]
  94:	f9006474 	str	x20, [x3, #200]
  98:	f9006874 	str	x20, [x3, #208]
  9c:	f9006c74 	str	x20, [x3, #216]
  a0:	f9007074 	str	x20, [x3, #224]
  a4:	f9007474 	str	x20, [x3, #232]
  a8:	f9007874 	str	x20, [x3, #240]
  ac:	f9007c74 	str	x20, [x3, #248]
  b0:	f9008074 	str	x20, [x3, #256]
  b4:	f9008474 	str	x20, [x3, #264]
  b8:	f9008874 	str	x20, [x3, #272]
  bc:	f9008c74 	str	x20, [x3, #280]
  c0:	f9009074 	str	x20, [x3, #288]
  c4:	f9009474 	str	x20, [x3, #296]
  c8:	f9009874 	str	x20, [x3, #304]
  cc:	f9009c74 	str	x20, [x3, #312]
  d0:	f9400042 	ldr	x2, [x2]
  d4:	f900a074 	str	x20, [x3, #320]
  d8:	f900a474 	str	x20, [x3, #328]
  dc:	f900a874 	str	x20, [x3, #336]
  e0:	f900ac74 	str	x20, [x3, #344]
  e4:	f900b074 	str	x20, [x3, #352]
  e8:	f900b474 	str	x20, [x3, #360]
  ec:	f900b874 	str	x20, [x3, #368]
  f0:	f900bc74 	str	x20, [x3, #376]
  f4:	f900c074 	str	x20, [x3, #384]
  f8:	f900c474 	str	x20, [x3, #392]
  fc:	f900c874 	str	x20, [x3, #400]
 100:	f900cc74 	str	x20, [x3, #408]
 104:	f900d074 	str	x20, [x3, #416]
 108:	f900d474 	str	x20, [x3, #424]
 10c:	f900d874 	str	x20, [x3, #432]
 110:	f900dc74 	str	x20, [x3, #440]
 114:	f900e074 	str	x20, [x3, #448]
 118:	f900e474 	str	x20, [x3, #456]
 11c:	f900e874 	str	x20, [x3, #464]
 120:	f900ec74 	str	x20, [x3, #472]
 124:	f900f074 	str	x20, [x3, #480]
 128:	f900f474 	str	x20, [x3, #488]
 12c:	f900f874 	str	x20, [x3, #496]
 130:	f900fc74 	str	x20, [x3, #504]
 134:	f9010074 	str	x20, [x3, #512]
 138:	f9010474 	str	x20, [x3, #520]
 13c:	f9010874 	str	x20, [x3, #528]
 140:	f9010c74 	str	x20, [x3, #536]
 144:	f9011074 	str	x20, [x3, #544]
 148:	f9011474 	str	x20, [x3, #552]
 14c:	f9011874 	str	x20, [x3, #560]
 150:	f9011c74 	str	x20, [x3, #568]
 154:	f9012074 	str	x20, [x3, #576]
 158:	f9012474 	str	x20, [x3, #584]
 15c:	f9012874 	str	x20, [x3, #592]
 160:	f9012c74 	str	x20, [x3, #600]
 164:	f9013074 	str	x20, [x3, #608]
 168:	f9013474 	str	x20, [x3, #616]
 16c:	f9013874 	str	x20, [x3, #624]
 170:	f9013c74 	str	x20, [x3, #632]
 174:	f1000400 	subs	x0, x0, #0x1
 178:	54fff5a1 	b.ne	0x2c  // b.any
 17c:	8b020020 	add	x0, x1, x2
 180:	a8c17bfd 	ldp	x29, x30, [sp], #16
 184:	a8c173fb 	ldp	x27, x28, [sp], #16
 188:	a8c16bf9 	ldp	x25, x26, [sp], #16
 18c:	a8c163f7 	ldp	x23, x24, [sp], #16
 190:	a8c15bf5 	ldp	x21, x22, [sp], #16
 194:	a8c153f3 	ldp	x19, x20, [sp], #16
 198:	d65f03c0 	ret

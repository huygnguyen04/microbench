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

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_N=8 ) ==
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
  50:	f9400042 	ldr	x2, [x2]
  54:	f9002074 	str	x20, [x3, #64]
  58:	f9002474 	str	x20, [x3, #72]
  5c:	f9002874 	str	x20, [x3, #80]
  60:	f9002c74 	str	x20, [x3, #88]
  64:	f9003074 	str	x20, [x3, #96]
  68:	f9003474 	str	x20, [x3, #104]
  6c:	f9003874 	str	x20, [x3, #112]
  70:	f9003c74 	str	x20, [x3, #120]
  74:	f1000400 	subs	x0, x0, #0x1
  78:	54fffda1 	b.ne	0x2c  // b.any
  7c:	8b020020 	add	x0, x1, x2
  80:	a8c17bfd 	ldp	x29, x30, [sp], #16
  84:	a8c173fb 	ldp	x27, x28, [sp], #16
  88:	a8c16bf9 	ldp	x25, x26, [sp], #16
  8c:	a8c163f7 	ldp	x23, x24, [sp], #16
  90:	a8c15bf5 	ldp	x21, x22, [sp], #16
  94:	a8c153f3 	ldp	x19, x20, [sp], #16
  98:	d65f03c0 	ret

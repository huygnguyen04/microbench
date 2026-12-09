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

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_FILL=fadd MB_N=32 ) ==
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
  b0:	f9400042 	ldr	x2, [x2]
  b4:	1e7f2bc2 	fadd	d2, d30, d31
  b8:	1e7f2bc3 	fadd	d3, d30, d31
  bc:	1e7f2bc4 	fadd	d4, d30, d31
  c0:	1e7f2bc5 	fadd	d5, d30, d31
  c4:	1e7f2bc6 	fadd	d6, d30, d31
  c8:	1e7f2bc7 	fadd	d7, d30, d31
  cc:	1e7f2bc8 	fadd	d8, d30, d31
  d0:	1e7f2bc9 	fadd	d9, d30, d31
  d4:	1e7f2bca 	fadd	d10, d30, d31
  d8:	1e7f2bcb 	fadd	d11, d30, d31
  dc:	1e7f2bcc 	fadd	d12, d30, d31
  e0:	1e7f2bcd 	fadd	d13, d30, d31
  e4:	1e7f2bce 	fadd	d14, d30, d31
  e8:	1e7f2bcf 	fadd	d15, d30, d31
  ec:	1e7f2bd0 	fadd	d16, d30, d31
  f0:	1e7f2bd1 	fadd	d17, d30, d31
  f4:	1e7f2bd2 	fadd	d18, d30, d31
  f8:	1e7f2bd3 	fadd	d19, d30, d31
  fc:	1e7f2bd4 	fadd	d20, d30, d31
 100:	1e7f2bd5 	fadd	d21, d30, d31
 104:	1e7f2bd6 	fadd	d22, d30, d31
 108:	1e7f2bd7 	fadd	d23, d30, d31
 10c:	1e7f2bd8 	fadd	d24, d30, d31
 110:	1e7f2bd9 	fadd	d25, d30, d31
 114:	1e7f2bda 	fadd	d26, d30, d31
 118:	1e7f2bdb 	fadd	d27, d30, d31
 11c:	1e7f2bdc 	fadd	d28, d30, d31
 120:	1e7f2bdd 	fadd	d29, d30, d31
 124:	1e7f2bc0 	fadd	d0, d30, d31
 128:	1e7f2bc1 	fadd	d1, d30, d31
 12c:	1e7f2bc2 	fadd	d2, d30, d31
 130:	1e7f2bc3 	fadd	d3, d30, d31
 134:	f1000400 	subs	x0, x0, #0x1
 138:	54fff7a1 	b.ne	0x2c  // b.any
 13c:	8b020020 	add	x0, x1, x2
 140:	a8c17bfd 	ldp	x29, x30, [sp], #16
 144:	a8c173fb 	ldp	x27, x28, [sp], #16
 148:	a8c16bf9 	ldp	x25, x26, [sp], #16
 14c:	a8c163f7 	ldp	x23, x24, [sp], #16
 150:	a8c15bf5 	ldp	x21, x22, [sp], #16
 154:	a8c153f3 	ldp	x19, x20, [sp], #16
 158:	d65f03c0 	ret

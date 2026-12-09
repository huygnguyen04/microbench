0000000000400bc0 <loop>:
  400bc0:	adrp	x2, 4b1000 <_dl_main_map+0x90>
  400bc4:	add	x2, x2, #0x900
  400bc8:	ldp	x1, x16, [x2, #464]
  400bcc:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400bd0 <ex_main.constprop.0.isra.0>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_OP=vfadd ) ==
0000000000000000 <.data>:
   0:	a9bf53f3 	stp	x19, x20, [sp, #-16]!
   4:	a9bf5bf5 	stp	x21, x22, [sp, #-16]!
   8:	a9bf63f7 	stp	x23, x24, [sp, #-16]!
   c:	a9bf6bf9 	stp	x25, x26, [sp, #-16]!
  10:	a9bf73fb 	stp	x27, x28, [sp, #-16]!
  14:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
  18:	d2800024 	mov	x4, #0x1                   	// #1
  1c:	d2800006 	mov	x6, #0x0                   	// #0
  20:	f100009f 	cmp	x4, #0x0
  24:	d2800013 	mov	x19, #0x0                   	// #0
  28:	f2e7fe13 	movk	x19, #0x3ff0, lsl #48
  2c:	9e670261 	fmov	d1, x19
  30:	9e6700c2 	fmov	d2, x6
  34:	d2800033 	mov	x19, #0x1                   	// #1
  38:	9e670263 	fmov	d3, x19
  3c:	d2800013 	mov	x19, #0x0                   	// #0
  40:	f2e7ff13 	movk	x19, #0x3ff8, lsl #48
  44:	9e670268 	fmov	d8, x19
  48:	9e670269 	fmov	d9, x19
  4c:	9e67026a 	fmov	d10, x19
  50:	9e67026b 	fmov	d11, x19
  54:	9e67026c 	fmov	d12, x19
  58:	9e67026d 	fmov	d13, x19
  5c:	9e67026e 	fmov	d14, x19
  60:	9e67026f 	fmov	d15, x19
  64:	9e670270 	fmov	d16, x19
  68:	9e670271 	fmov	d17, x19
  6c:	9e670272 	fmov	d18, x19
  70:	9e670273 	fmov	d19, x19
  74:	9e670274 	fmov	d20, x19
  78:	9e670275 	fmov	d21, x19
  7c:	9e670276 	fmov	d22, x19
  80:	9e670277 	fmov	d23, x19
  84:	9e670278 	fmov	d24, x19
  88:	9e670279 	fmov	d25, x19
  8c:	9e67027a 	fmov	d26, x19
  90:	9e67027b 	fmov	d27, x19
  94:	9e67027c 	fmov	d28, x19
  98:	9e67027d 	fmov	d29, x19
  9c:	9e67027e 	fmov	d30, x19
  a0:	9e67027f 	fmov	d31, x19
  a4:	4e22d508 	fadd	v8.4s, v8.4s, v2.4s
  a8:	4e22d529 	fadd	v9.4s, v9.4s, v2.4s
  ac:	4e22d54a 	fadd	v10.4s, v10.4s, v2.4s
  b0:	4e22d56b 	fadd	v11.4s, v11.4s, v2.4s
  b4:	4e22d58c 	fadd	v12.4s, v12.4s, v2.4s
  b8:	4e22d5ad 	fadd	v13.4s, v13.4s, v2.4s
  bc:	4e22d5ce 	fadd	v14.4s, v14.4s, v2.4s
  c0:	4e22d5ef 	fadd	v15.4s, v15.4s, v2.4s
  c4:	4e22d610 	fadd	v16.4s, v16.4s, v2.4s
  c8:	4e22d631 	fadd	v17.4s, v17.4s, v2.4s
  cc:	4e22d652 	fadd	v18.4s, v18.4s, v2.4s
  d0:	4e22d673 	fadd	v19.4s, v19.4s, v2.4s
  d4:	4e22d694 	fadd	v20.4s, v20.4s, v2.4s
  d8:	4e22d6b5 	fadd	v21.4s, v21.4s, v2.4s
  dc:	4e22d6d6 	fadd	v22.4s, v22.4s, v2.4s
  e0:	4e22d6f7 	fadd	v23.4s, v23.4s, v2.4s
  e4:	4e22d718 	fadd	v24.4s, v24.4s, v2.4s
  e8:	4e22d739 	fadd	v25.4s, v25.4s, v2.4s
  ec:	4e22d75a 	fadd	v26.4s, v26.4s, v2.4s
  f0:	4e22d77b 	fadd	v27.4s, v27.4s, v2.4s
  f4:	4e22d79c 	fadd	v28.4s, v28.4s, v2.4s
  f8:	4e22d7bd 	fadd	v29.4s, v29.4s, v2.4s
  fc:	4e22d7de 	fadd	v30.4s, v30.4s, v2.4s
 100:	4e22d7ff 	fadd	v31.4s, v31.4s, v2.4s
 104:	4e22d508 	fadd	v8.4s, v8.4s, v2.4s
 108:	4e22d529 	fadd	v9.4s, v9.4s, v2.4s
 10c:	4e22d54a 	fadd	v10.4s, v10.4s, v2.4s
 110:	4e22d56b 	fadd	v11.4s, v11.4s, v2.4s
 114:	4e22d58c 	fadd	v12.4s, v12.4s, v2.4s
 118:	4e22d5ad 	fadd	v13.4s, v13.4s, v2.4s
 11c:	4e22d5ce 	fadd	v14.4s, v14.4s, v2.4s
 120:	4e22d5ef 	fadd	v15.4s, v15.4s, v2.4s
 124:	4e22d610 	fadd	v16.4s, v16.4s, v2.4s
 128:	4e22d631 	fadd	v17.4s, v17.4s, v2.4s
 12c:	4e22d652 	fadd	v18.4s, v18.4s, v2.4s
 130:	4e22d673 	fadd	v19.4s, v19.4s, v2.4s
 134:	4e22d694 	fadd	v20.4s, v20.4s, v2.4s
 138:	4e22d6b5 	fadd	v21.4s, v21.4s, v2.4s
 13c:	4e22d6d6 	fadd	v22.4s, v22.4s, v2.4s
 140:	4e22d6f7 	fadd	v23.4s, v23.4s, v2.4s
 144:	4e22d718 	fadd	v24.4s, v24.4s, v2.4s
 148:	4e22d739 	fadd	v25.4s, v25.4s, v2.4s
 14c:	4e22d75a 	fadd	v26.4s, v26.4s, v2.4s
 150:	4e22d77b 	fadd	v27.4s, v27.4s, v2.4s
 154:	4e22d79c 	fadd	v28.4s, v28.4s, v2.4s
 158:	4e22d7bd 	fadd	v29.4s, v29.4s, v2.4s
 15c:	4e22d7de 	fadd	v30.4s, v30.4s, v2.4s
 160:	4e22d7ff 	fadd	v31.4s, v31.4s, v2.4s
 164:	f1000400 	subs	x0, x0, #0x1
 168:	54fff9e1 	b.ne	0xa4  // b.any
 16c:	a8c17bfd 	ldp	x29, x30, [sp], #16
 170:	a8c173fb 	ldp	x27, x28, [sp], #16
 174:	a8c16bf9 	ldp	x25, x26, [sp], #16
 178:	a8c163f7 	ldp	x23, x24, [sp], #16
 17c:	a8c15bf5 	ldp	x21, x22, [sp], #16
 180:	a8c153f3 	ldp	x19, x20, [sp], #16
 184:	d65f03c0 	ret

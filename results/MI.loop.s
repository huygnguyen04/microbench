0000000000400c20 <loop>:
  400c20:	mov	w5, #0x20                  	// #32
  400c24:	cmp	w0, #0x7ff
  400c28:	b.le	400c40 <loop+0x20>
  400c2c:	subs	w5, w5, #0x1
  400c30:	b.ne	400c24 <loop+0x4>  // b.any
  400c34:	mov	w2, #0x0                   	// #0
  400c38:	mov	w0, w2
  400c3c:	ret
  400c40:	mov	w6, #0x7ff                 	// #2047
  400c44:	sub	w6, w6, w0
  400c48:	adrp	x3, 4b1000 <_dl_main_map+0x90>
  400c4c:	add	x3, x3, #0xad0
  400c50:	lsr	w6, w6, #3
  400c54:	add	x8, x3, w0, sxtw #2
  400c58:	add	w6, w6, #0x1
  400c5c:	mov	w1, #0x80                  	// #128
  400c60:	dup	v20.4s, w0
  400c64:	sub	w7, w0, #0x7e8
  400c68:	lsr	w4, w6, #2
  400c6c:	stp	x29, x30, [sp, #-16]!
  400c70:	mov	w2, #0x0                   	// #0
  400c74:	lsl	w9, w4, #2
  400c78:	add	w11, w0, w4, lsl #5
  400c7c:	movi	v21.4s, #0x20
  400c80:	umaddl	x4, w4, w1, x8
  400c84:	adrp	x10, 476000 <__PRETTY_FUNCTION__.0+0xd8>
  400c88:	mov	x29, sp
  400c8c:	cmp	w7, #0x17
  400c90:	b.ls	400ebc <loop+0x29c>  // b.plast
  400c94:	ldr	q22, [x10, #768]
  400c98:	mov	x1, x8
  400c9c:	movi	v19.4s, #0x0
  400ca0:	add	v22.4s, v20.4s, v22.4s
  400ca4:	ldp	q31, q23, [x1]
  400ca8:	ldp	q25, q26, [x1, #32]
  400cac:	ldp	q29, q30, [x1, #64]
  400cb0:	ldp	q28, q24, [x1, #96]
  400cb4:	add	x1, x1, #0x80
  400cb8:	uzp1	v16.4s, v25.4s, v26.4s
  400cbc:	uzp1	v27.4s, v31.4s, v23.4s
  400cc0:	uzp2	v25.4s, v25.4s, v26.4s
  400cc4:	uzp2	v31.4s, v31.4s, v23.4s
  400cc8:	uzp1	v26.4s, v29.4s, v30.4s
  400ccc:	uzp2	v29.4s, v29.4s, v30.4s
  400cd0:	uzp1	v30.4s, v28.4s, v24.4s
  400cd4:	uzp2	v28.4s, v28.4s, v24.4s
  400cd8:	uzp1	v23.4s, v27.4s, v16.4s
  400cdc:	uzp1	v24.4s, v31.4s, v25.4s
  400ce0:	uzp1	v17.4s, v26.4s, v30.4s
  400ce4:	uzp1	v18.4s, v29.4s, v28.4s
  400ce8:	uzp2	v27.4s, v27.4s, v16.4s
  400cec:	uzp2	v29.4s, v29.4s, v28.4s
  400cf0:	uzp2	v26.4s, v26.4s, v30.4s
  400cf4:	uzp2	v31.4s, v31.4s, v25.4s
  400cf8:	uzp1	v30.4s, v23.4s, v17.4s
  400cfc:	uzp1	v16.4s, v24.4s, v18.4s
  400d00:	add	v19.4s, v19.4s, v22.4s
  400d04:	uzp1	v25.4s, v31.4s, v29.4s
  400d08:	uzp1	v28.4s, v27.4s, v26.4s
  400d0c:	add	v30.4s, v30.4s, v16.4s
  400d10:	uzp2	v23.4s, v23.4s, v17.4s
  400d14:	uzp2	v24.4s, v24.4s, v18.4s
  400d18:	add	v28.4s, v28.4s, v19.4s
  400d1c:	add	v30.4s, v30.4s, v25.4s
  400d20:	uzp2	v31.4s, v31.4s, v29.4s
  400d24:	uzp2	v27.4s, v27.4s, v26.4s
  400d28:	add	v28.4s, v28.4s, v23.4s
  400d2c:	add	v30.4s, v30.4s, v24.4s
  400d30:	add	v22.4s, v22.4s, v21.4s
  400d34:	add	v29.4s, v28.4s, v27.4s
  400d38:	add	v31.4s, v30.4s, v31.4s
  400d3c:	add	v19.4s, v31.4s, v29.4s
  400d40:	cmp	x4, x1
  400d44:	b.ne	400ca4 <loop+0x84>  // b.any
  400d48:	addv	s31, v19.4s
  400d4c:	fmov	w1, s31
  400d50:	add	w2, w2, w1
  400d54:	mov	w1, w11
  400d58:	cmp	w9, w6
  400d5c:	b.eq	400eac <loop+0x28c>  // b.none
  400d60:	add	w17, w1, #0x1
  400d64:	add	w13, w1, #0x2
  400d68:	ldr	w12, [x3, w1, sxtw #2]
  400d6c:	add	w16, w1, #0x3
  400d70:	add	w15, w1, #0x4
  400d74:	add	w14, w1, #0x5
  400d78:	ldr	w18, [x3, w17, sxtw #2]
  400d7c:	add	w2, w2, w12
  400d80:	ldr	w12, [x3, w13, sxtw #2]
  400d84:	add	w13, w1, #0x6
  400d88:	ldr	w17, [x3, w16, sxtw #2]
  400d8c:	add	w2, w2, w18
  400d90:	ldr	w16, [x3, w15, sxtw #2]
  400d94:	add	w2, w2, w12
  400d98:	add	w12, w1, #0x7
  400d9c:	ldr	w15, [x3, w14, sxtw #2]
  400da0:	add	w2, w2, w17
  400da4:	ldr	w14, [x3, w13, sxtw #2]
  400da8:	add	w2, w2, w16
  400dac:	add	w13, w1, #0x8
  400db0:	ldr	w12, [x3, w12, sxtw #2]
  400db4:	add	w2, w2, w15
  400db8:	add	w2, w2, w14
  400dbc:	add	w2, w2, w12
  400dc0:	add	w2, w2, w1
  400dc4:	cmp	w13, #0x7ff
  400dc8:	b.gt	400eac <loop+0x28c>
  400dcc:	add	w18, w1, #0x9
  400dd0:	add	w14, w1, #0xa
  400dd4:	ldr	w12, [x3, w13, sxtw #2]
  400dd8:	add	w17, w1, #0xb
  400ddc:	add	w16, w1, #0xc
  400de0:	add	w15, w1, #0xd
  400de4:	ldr	w30, [x3, w18, sxtw #2]
  400de8:	add	w2, w2, w12
  400dec:	ldr	w12, [x3, w14, sxtw #2]
  400df0:	add	w14, w1, #0xe
  400df4:	ldr	w18, [x3, w17, sxtw #2]
  400df8:	add	w2, w2, w30
  400dfc:	ldr	w17, [x3, w16, sxtw #2]
  400e00:	add	w2, w2, w12
  400e04:	add	w12, w1, #0xf
  400e08:	ldr	w16, [x3, w15, sxtw #2]
  400e0c:	add	w2, w2, w18
  400e10:	ldr	w15, [x3, w14, sxtw #2]
  400e14:	add	w2, w2, w17
  400e18:	add	w14, w1, #0x10
  400e1c:	ldr	w12, [x3, w12, sxtw #2]
  400e20:	add	w2, w2, w16
  400e24:	add	w2, w2, w15
  400e28:	add	w2, w2, w12
  400e2c:	add	w2, w13, w2
  400e30:	cmp	w14, #0x7ff
  400e34:	b.gt	400eac <loop+0x28c>
  400e38:	add	w17, w1, #0x11
  400e3c:	add	w13, w1, #0x12
  400e40:	ldr	w12, [x3, w14, sxtw #2]
  400e44:	add	w16, w1, #0x13
  400e48:	add	w18, w1, #0x14
  400e4c:	add	w15, w1, #0x15
  400e50:	ldr	w30, [x3, w17, sxtw #2]
  400e54:	add	w2, w2, w12
  400e58:	ldr	w17, [x3, w13, sxtw #2]
  400e5c:	add	w13, w1, #0x16
  400e60:	ldr	w16, [x3, w16, sxtw #2]
  400e64:	add	w2, w2, w30
  400e68:	ldr	w12, [x3, w18, sxtw #2]
  400e6c:	add	w1, w1, #0x17
  400e70:	add	w2, w2, w17
  400e74:	ldr	w15, [x3, w15, sxtw #2]
  400e78:	add	w2, w2, w16
  400e7c:	ldr	w13, [x3, w13, sxtw #2]
  400e80:	add	w2, w2, w12
  400e84:	ldr	w12, [x3, w1, sxtw #2]
  400e88:	add	w1, w2, w15
  400e8c:	subs	w5, w5, #0x1
  400e90:	add	w1, w1, w13
  400e94:	add	w1, w1, w12
  400e98:	add	w2, w1, w14
  400e9c:	b.ne	400c8c <loop+0x6c>  // b.any
  400ea0:	mov	w0, w2
  400ea4:	ldp	x29, x30, [sp], #16
  400ea8:	ret
  400eac:	subs	w5, w5, #0x1
  400eb0:	b.eq	400ea0 <loop+0x280>  // b.none
  400eb4:	cmp	w7, #0x17
  400eb8:	b.hi	400c94 <loop+0x74>  // b.pmore
  400ebc:	mov	w1, w0
  400ec0:	b	400d60 <loop+0x140>

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40188c <_setjmp>
bl	426580 <__ioctl>
bl	426580 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

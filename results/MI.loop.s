0000000000400be0 <loop>:
  400be0:	mov	w5, #0x20                  	// #32
  400be4:	cmp	w0, #0x7ff
  400be8:	b.le	400c00 <loop+0x20>
  400bec:	subs	w5, w5, #0x1
  400bf0:	b.ne	400be4 <loop+0x4>  // b.any
  400bf4:	mov	w2, #0x0                   	// #0
  400bf8:	mov	w0, w2
  400bfc:	ret
  400c00:	mov	w6, #0x7ff                 	// #2047
  400c04:	sub	w6, w6, w0
  400c08:	adrp	x3, 4b1000 <_dl_main_map+0x90>
  400c0c:	add	x3, x3, #0xad0
  400c10:	lsr	w6, w6, #3
  400c14:	add	x8, x3, w0, sxtw #2
  400c18:	add	w6, w6, #0x1
  400c1c:	mov	w1, #0x80                  	// #128
  400c20:	dup	v20.4s, w0
  400c24:	sub	w7, w0, #0x7e8
  400c28:	lsr	w4, w6, #2
  400c2c:	stp	x29, x30, [sp, #-16]!
  400c30:	mov	w2, #0x0                   	// #0
  400c34:	lsl	w9, w4, #2
  400c38:	add	w11, w0, w4, lsl #5
  400c3c:	movi	v21.4s, #0x20
  400c40:	umaddl	x4, w4, w1, x8
  400c44:	adrp	x10, 476000 <__PRETTY_FUNCTION__.0+0x118>
  400c48:	mov	x29, sp
  400c4c:	cmp	w7, #0x17
  400c50:	b.ls	400e7c <loop+0x29c>  // b.plast
  400c54:	ldr	q22, [x10, #704]
  400c58:	mov	x1, x8
  400c5c:	movi	v19.4s, #0x0
  400c60:	add	v22.4s, v20.4s, v22.4s
  400c64:	ldp	q31, q23, [x1]
  400c68:	ldp	q25, q26, [x1, #32]
  400c6c:	ldp	q29, q30, [x1, #64]
  400c70:	ldp	q28, q24, [x1, #96]
  400c74:	add	x1, x1, #0x80
  400c78:	uzp1	v16.4s, v25.4s, v26.4s
  400c7c:	uzp1	v27.4s, v31.4s, v23.4s
  400c80:	uzp2	v25.4s, v25.4s, v26.4s
  400c84:	uzp2	v31.4s, v31.4s, v23.4s
  400c88:	uzp1	v26.4s, v29.4s, v30.4s
  400c8c:	uzp2	v29.4s, v29.4s, v30.4s
  400c90:	uzp1	v30.4s, v28.4s, v24.4s
  400c94:	uzp2	v28.4s, v28.4s, v24.4s
  400c98:	uzp1	v23.4s, v27.4s, v16.4s
  400c9c:	uzp1	v24.4s, v31.4s, v25.4s
  400ca0:	uzp1	v17.4s, v26.4s, v30.4s
  400ca4:	uzp1	v18.4s, v29.4s, v28.4s
  400ca8:	uzp2	v27.4s, v27.4s, v16.4s
  400cac:	uzp2	v29.4s, v29.4s, v28.4s
  400cb0:	uzp2	v26.4s, v26.4s, v30.4s
  400cb4:	uzp2	v31.4s, v31.4s, v25.4s
  400cb8:	uzp1	v30.4s, v23.4s, v17.4s
  400cbc:	uzp1	v16.4s, v24.4s, v18.4s
  400cc0:	add	v19.4s, v19.4s, v22.4s
  400cc4:	uzp1	v25.4s, v31.4s, v29.4s
  400cc8:	uzp1	v28.4s, v27.4s, v26.4s
  400ccc:	add	v30.4s, v30.4s, v16.4s
  400cd0:	uzp2	v23.4s, v23.4s, v17.4s
  400cd4:	uzp2	v24.4s, v24.4s, v18.4s
  400cd8:	add	v28.4s, v28.4s, v19.4s
  400cdc:	add	v30.4s, v30.4s, v25.4s
  400ce0:	uzp2	v31.4s, v31.4s, v29.4s
  400ce4:	uzp2	v27.4s, v27.4s, v26.4s
  400ce8:	add	v28.4s, v28.4s, v23.4s
  400cec:	add	v30.4s, v30.4s, v24.4s
  400cf0:	add	v22.4s, v22.4s, v21.4s
  400cf4:	add	v29.4s, v28.4s, v27.4s
  400cf8:	add	v31.4s, v30.4s, v31.4s
  400cfc:	add	v19.4s, v31.4s, v29.4s
  400d00:	cmp	x4, x1
  400d04:	b.ne	400c64 <loop+0x84>  // b.any
  400d08:	addv	s31, v19.4s
  400d0c:	fmov	w1, s31
  400d10:	add	w2, w2, w1
  400d14:	mov	w1, w11
  400d18:	cmp	w9, w6
  400d1c:	b.eq	400e6c <loop+0x28c>  // b.none
  400d20:	add	w17, w1, #0x1
  400d24:	add	w13, w1, #0x2
  400d28:	ldr	w12, [x3, w1, sxtw #2]
  400d2c:	add	w16, w1, #0x3
  400d30:	add	w15, w1, #0x4
  400d34:	add	w14, w1, #0x5
  400d38:	ldr	w18, [x3, w17, sxtw #2]
  400d3c:	add	w2, w2, w12
  400d40:	ldr	w12, [x3, w13, sxtw #2]
  400d44:	add	w13, w1, #0x6
  400d48:	ldr	w17, [x3, w16, sxtw #2]
  400d4c:	add	w2, w2, w18
  400d50:	ldr	w16, [x3, w15, sxtw #2]
  400d54:	add	w2, w2, w12
  400d58:	add	w12, w1, #0x7
  400d5c:	ldr	w15, [x3, w14, sxtw #2]
  400d60:	add	w2, w2, w17
  400d64:	ldr	w14, [x3, w13, sxtw #2]
  400d68:	add	w2, w2, w16
  400d6c:	add	w13, w1, #0x8
  400d70:	ldr	w12, [x3, w12, sxtw #2]
  400d74:	add	w2, w2, w15
  400d78:	add	w2, w2, w14
  400d7c:	add	w2, w2, w12
  400d80:	add	w2, w2, w1
  400d84:	cmp	w13, #0x7ff
  400d88:	b.gt	400e6c <loop+0x28c>
  400d8c:	add	w18, w1, #0x9
  400d90:	add	w14, w1, #0xa
  400d94:	ldr	w12, [x3, w13, sxtw #2]
  400d98:	add	w17, w1, #0xb
  400d9c:	add	w16, w1, #0xc
  400da0:	add	w15, w1, #0xd
  400da4:	ldr	w30, [x3, w18, sxtw #2]
  400da8:	add	w2, w2, w12
  400dac:	ldr	w12, [x3, w14, sxtw #2]
  400db0:	add	w14, w1, #0xe
  400db4:	ldr	w18, [x3, w17, sxtw #2]
  400db8:	add	w2, w2, w30
  400dbc:	ldr	w17, [x3, w16, sxtw #2]
  400dc0:	add	w2, w2, w12
  400dc4:	add	w12, w1, #0xf
  400dc8:	ldr	w16, [x3, w15, sxtw #2]
  400dcc:	add	w2, w2, w18
  400dd0:	ldr	w15, [x3, w14, sxtw #2]
  400dd4:	add	w2, w2, w17
  400dd8:	add	w14, w1, #0x10
  400ddc:	ldr	w12, [x3, w12, sxtw #2]
  400de0:	add	w2, w2, w16
  400de4:	add	w2, w2, w15
  400de8:	add	w2, w2, w12
  400dec:	add	w2, w13, w2
  400df0:	cmp	w14, #0x7ff
  400df4:	b.gt	400e6c <loop+0x28c>
  400df8:	add	w17, w1, #0x11
  400dfc:	add	w13, w1, #0x12
  400e00:	ldr	w12, [x3, w14, sxtw #2]
  400e04:	add	w16, w1, #0x13
  400e08:	add	w18, w1, #0x14
  400e0c:	add	w15, w1, #0x15
  400e10:	ldr	w30, [x3, w17, sxtw #2]
  400e14:	add	w2, w2, w12
  400e18:	ldr	w17, [x3, w13, sxtw #2]
  400e1c:	add	w13, w1, #0x16
  400e20:	ldr	w16, [x3, w16, sxtw #2]
  400e24:	add	w2, w2, w30
  400e28:	ldr	w12, [x3, w18, sxtw #2]
  400e2c:	add	w1, w1, #0x17
  400e30:	add	w2, w2, w17
  400e34:	ldr	w15, [x3, w15, sxtw #2]
  400e38:	add	w2, w2, w16
  400e3c:	ldr	w13, [x3, w13, sxtw #2]
  400e40:	add	w2, w2, w12
  400e44:	ldr	w12, [x3, w1, sxtw #2]
  400e48:	add	w1, w2, w15
  400e4c:	subs	w5, w5, #0x1
  400e50:	add	w1, w1, w13
  400e54:	add	w1, w1, w12
  400e58:	add	w2, w1, w14
  400e5c:	b.ne	400c4c <loop+0x6c>  // b.any
  400e60:	mov	w0, w2
  400e64:	ldp	x29, x30, [sp], #16
  400e68:	ret
  400e6c:	subs	w5, w5, #0x1
  400e70:	b.eq	400e60 <loop+0x280>  // b.none
  400e74:	cmp	w7, #0x17
  400e78:	b.hi	400c54 <loop+0x74>  // b.pmore
  400e7c:	mov	w1, w0
  400e80:	b	400d20 <loop+0x140>

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	40184c <_setjmp>
bl	400be0 <loop>
bl	401940 <__libc_longjmp>
bl	426540 <__ioctl>
bl	426540 <__ioctl>
bl	400be0 <loop>
bl	426540 <__ioctl>
bl	425980 <__libc_read>
bl	426780 <syscall>
bl	4032e0 <_IO_printf>
bl	4032e0 <_IO_printf>
bl	413140 <_IO_puts>
bl	412ac0 <_IO_fflush>
bl	400920 <m1roi_fail>
bl	412e60 <_IO_fwrite>
bl	400948 <m1roi_open>

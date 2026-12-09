0000000000400c20 <loop>:
  400c20:	stp	x29, x30, [sp, #-96]!
  400c24:	mov	x29, sp
  400c28:	stp	x27, x28, [sp, #80]
  400c2c:	mov	w27, w0
  400c30:	mov	w28, #0x20                  	// #32
  400c34:	cmp	w27, #0x7ff
  400c38:	b.le	400c68 <loop+0x48>
  400c3c:	subs	w28, w28, #0x1
  400c40:	b.ne	400c34 <loop+0x14>  // b.any
  400c44:	mov	w5, #0x0                   	// #0
  400c48:	mov	w6, #0x0                   	// #0
  400c4c:	mov	w7, #0x0                   	// #0
  400c50:	mov	w8, #0x0                   	// #0
  400c54:	mov	w9, #0x0                   	// #0
  400c58:	mov	w10, #0x0                   	// #0
  400c5c:	mov	w11, #0x0                   	// #0
  400c60:	mov	w2, #0x0                   	// #0
  400c64:	b	400fac <loop+0x38c>
  400c68:	add	w0, w27, #0x7
  400c6c:	stp	x19, x20, [sp, #16]
  400c70:	add	w20, w27, #0x5
  400c74:	add	w19, w27, #0x6
  400c78:	stp	x21, x22, [sp, #32]
  400c7c:	add	w22, w27, #0x3
  400c80:	add	w21, w27, #0x4
  400c84:	stp	x23, x24, [sp, #48]
  400c88:	add	w24, w27, #0x1
  400c8c:	add	w23, w27, #0x2
  400c90:	sxtw	x1, w27
  400c94:	sxtw	x24, w24
  400c98:	sxtw	x22, w22
  400c9c:	sxtw	x23, w23
  400ca0:	sxtw	x21, w21
  400ca4:	sxtw	x20, w20
  400ca8:	sxtw	x19, w19
  400cac:	sxtw	x0, w0
  400cb0:	stp	x25, x26, [sp, #64]
  400cb4:	adrp	x25, 4b1000 <_dl_main_map+0x90>
  400cb8:	add	x25, x25, #0xac0
  400cbc:	sub	x24, x24, x1
  400cc0:	sub	x23, x23, x1
  400cc4:	sub	x22, x22, x1
  400cc8:	sub	x21, x21, x1
  400ccc:	sub	x20, x20, x1
  400cd0:	sub	x19, x19, x1
  400cd4:	sub	x0, x0, x1
  400cd8:	add	x25, x25, w27, sxtw #2
  400cdc:	mov	w5, #0x0                   	// #0
  400ce0:	mov	w6, #0x0                   	// #0
  400ce4:	mov	w7, #0x0                   	// #0
  400ce8:	mov	w8, #0x0                   	// #0
  400cec:	mov	w9, #0x0                   	// #0
  400cf0:	mov	w10, #0x0                   	// #0
  400cf4:	mov	w11, #0x0                   	// #0
  400cf8:	mov	w2, #0x0                   	// #0
  400cfc:	nop
  400d00:	ldr	w30, [x25]
  400d04:	mvn	x3, x27
  400d08:	ldr	w18, [x25, x24, lsl #2]
  400d0c:	add	w4, w27, #0x8
  400d10:	ldr	w17, [x25, x23, lsl #2]
  400d14:	add	w2, w2, w30
  400d18:	ldr	w16, [x25, x22, lsl #2]
  400d1c:	ubfx	x3, x3, #3, #2
  400d20:	ldr	w15, [x25, x21, lsl #2]
  400d24:	add	w11, w11, w18
  400d28:	ldr	w14, [x25, x20, lsl #2]
  400d2c:	add	w10, w10, w17
  400d30:	ldr	w13, [x25, x19, lsl #2]
  400d34:	add	w9, w9, w16
  400d38:	ldr	w12, [x25, x0, lsl #2]
  400d3c:	add	w8, w8, w15
  400d40:	add	w7, w7, w14
  400d44:	add	w6, w6, w13
  400d48:	add	w5, w5, w12
  400d4c:	add	x1, x25, #0x20
  400d50:	add	w2, w2, w27
  400d54:	cmp	w4, #0x7ff
  400d58:	b.gt	400f94 <loop+0x374>
  400d5c:	cbz	w3, 400e5c <loop+0x23c>
  400d60:	cmp	w3, #0x1
  400d64:	b.eq	400e08 <loop+0x1e8>  // b.none
  400d68:	cmp	w3, #0x2
  400d6c:	b.eq	400dbc <loop+0x19c>  // b.none
  400d70:	ldr	w30, [x25, #32]
  400d74:	ldr	w18, [x1, x24, lsl #2]
  400d78:	ldr	w17, [x1, x23, lsl #2]
  400d7c:	add	w2, w2, w30
  400d80:	ldr	w16, [x1, x22, lsl #2]
  400d84:	add	w2, w2, w4
  400d88:	ldr	w15, [x1, x21, lsl #2]
  400d8c:	add	w11, w11, w18
  400d90:	ldr	w14, [x1, x20, lsl #2]
  400d94:	add	w10, w10, w17
  400d98:	ldr	w13, [x1, x19, lsl #2]
  400d9c:	add	w9, w9, w16
  400da0:	ldr	w12, [x1, x0, lsl #2]
  400da4:	add	w8, w8, w15
  400da8:	add	w7, w7, w14
  400dac:	add	w6, w6, w13
  400db0:	add	w5, w5, w12
  400db4:	add	x1, x1, #0x20
  400db8:	add	w4, w4, #0x8
  400dbc:	ldr	w30, [x1]
  400dc0:	ldr	w18, [x1, x24, lsl #2]
  400dc4:	ldr	w17, [x1, x23, lsl #2]
  400dc8:	add	w2, w2, w30
  400dcc:	ldr	w16, [x1, x22, lsl #2]
  400dd0:	add	w2, w2, w4
  400dd4:	ldr	w15, [x1, x21, lsl #2]
  400dd8:	add	w11, w11, w18
  400ddc:	ldr	w14, [x1, x20, lsl #2]
  400de0:	add	w10, w10, w17
  400de4:	ldr	w13, [x1, x19, lsl #2]
  400de8:	add	w9, w9, w16
  400dec:	ldr	w12, [x1, x0, lsl #2]
  400df0:	add	w8, w8, w15
  400df4:	add	w7, w7, w14
  400df8:	add	w6, w6, w13
  400dfc:	add	w5, w5, w12
  400e00:	add	w4, w4, #0x8
  400e04:	add	x1, x1, #0x20
  400e08:	ldr	w30, [x1]
  400e0c:	ldr	w18, [x1, x24, lsl #2]
  400e10:	ldr	w17, [x1, x23, lsl #2]
  400e14:	add	w2, w2, w30
  400e18:	ldr	w16, [x1, x22, lsl #2]
  400e1c:	add	w2, w2, w4
  400e20:	ldr	w15, [x1, x21, lsl #2]
  400e24:	add	w4, w4, #0x8
  400e28:	ldr	w14, [x1, x20, lsl #2]
  400e2c:	add	w11, w11, w18
  400e30:	ldr	w13, [x1, x19, lsl #2]
  400e34:	add	w10, w10, w17
  400e38:	ldr	w12, [x1, x0, lsl #2]
  400e3c:	add	w9, w9, w16
  400e40:	add	w8, w8, w15
  400e44:	add	w7, w7, w14
  400e48:	add	w6, w6, w13
  400e4c:	add	w5, w5, w12
  400e50:	add	x1, x1, #0x20
  400e54:	cmp	w4, #0x7ff
  400e58:	b.gt	400f94 <loop+0x374>
  400e5c:	add	x3, x1, #0x20
  400e60:	ldr	w30, [x1]
  400e64:	ldr	w18, [x1, x24, lsl #2]
  400e68:	add	w26, w4, #0x8
  400e6c:	ldr	w17, [x1, x23, lsl #2]
  400e70:	add	w2, w2, w30
  400e74:	ldr	w16, [x1, x22, lsl #2]
  400e78:	add	w11, w11, w18
  400e7c:	ldr	w15, [x1, x21, lsl #2]
  400e80:	add	w10, w10, w17
  400e84:	ldr	w14, [x1, x20, lsl #2]
  400e88:	add	w9, w9, w16
  400e8c:	ldr	w13, [x1, x19, lsl #2]
  400e90:	add	w8, w8, w15
  400e94:	ldr	w12, [x1, x0, lsl #2]
  400e98:	add	x1, x1, #0x40
  400e9c:	ldur	w30, [x1, #-32]
  400ea0:	add	w7, w7, w14
  400ea4:	ldr	w18, [x3, x24, lsl #2]
  400ea8:	add	w6, w6, w13
  400eac:	ldr	w17, [x3, x23, lsl #2]
  400eb0:	add	w5, w5, w12
  400eb4:	ldr	w16, [x3, x22, lsl #2]
  400eb8:	add	w2, w2, w4
  400ebc:	ldr	w15, [x3, x21, lsl #2]
  400ec0:	add	w2, w2, w30
  400ec4:	ldr	w14, [x3, x20, lsl #2]
  400ec8:	add	w11, w11, w18
  400ecc:	ldr	w13, [x3, x19, lsl #2]
  400ed0:	add	w10, w10, w17
  400ed4:	ldr	w12, [x3, x0, lsl #2]
  400ed8:	add	w9, w9, w16
  400edc:	ldr	w30, [x3, #32]
  400ee0:	add	w8, w8, w15
  400ee4:	ldr	w18, [x1, x24, lsl #2]
  400ee8:	add	w7, w7, w14
  400eec:	ldr	w17, [x1, x23, lsl #2]
  400ef0:	add	w6, w6, w13
  400ef4:	ldr	w16, [x1, x22, lsl #2]
  400ef8:	add	w5, w5, w12
  400efc:	ldr	w15, [x1, x21, lsl #2]
  400f00:	add	w2, w2, w26
  400f04:	ldr	w14, [x1, x20, lsl #2]
  400f08:	add	w4, w26, #0x8
  400f0c:	ldr	w13, [x1, x19, lsl #2]
  400f10:	add	w2, w2, w30
  400f14:	ldr	w12, [x1, x0, lsl #2]
  400f18:	add	x1, x3, #0x40
  400f1c:	ldr	w30, [x3, #64]
  400f20:	add	w2, w2, w4
  400f24:	add	w11, w11, w18
  400f28:	add	w10, w10, w17
  400f2c:	ldr	w18, [x1, x24, lsl #2]
  400f30:	add	w9, w9, w16
  400f34:	ldr	w17, [x1, x23, lsl #2]
  400f38:	add	w8, w8, w15
  400f3c:	ldr	w16, [x1, x22, lsl #2]
  400f40:	add	w7, w7, w14
  400f44:	ldr	w15, [x1, x21, lsl #2]
  400f48:	add	w6, w6, w13
  400f4c:	ldr	w14, [x1, x20, lsl #2]
  400f50:	add	w5, w5, w12
  400f54:	ldr	w13, [x1, x19, lsl #2]
  400f58:	add	w4, w26, #0x10
  400f5c:	ldr	w12, [x1, x0, lsl #2]
  400f60:	add	w2, w2, w30
  400f64:	add	w2, w2, w4
  400f68:	add	w4, w26, #0x18
  400f6c:	add	w11, w11, w18
  400f70:	add	w10, w10, w17
  400f74:	add	w9, w9, w16
  400f78:	add	w8, w8, w15
  400f7c:	add	w7, w7, w14
  400f80:	add	w6, w6, w13
  400f84:	add	w5, w5, w12
  400f88:	add	x1, x3, #0x60
  400f8c:	cmp	w4, #0x7ff
  400f90:	b.le	400e5c <loop+0x23c>
  400f94:	subs	w28, w28, #0x1
  400f98:	b.ne	400d00 <loop+0xe0>  // b.any
  400f9c:	ldp	x19, x20, [sp, #16]
  400fa0:	ldp	x21, x22, [sp, #32]
  400fa4:	ldp	x23, x24, [sp, #48]
  400fa8:	ldp	x25, x26, [sp, #64]
  400fac:	add	w0, w2, w11
  400fb0:	add	w0, w0, w10
  400fb4:	add	w0, w0, w9
  400fb8:	add	w0, w0, w8
  400fbc:	add	w0, w0, w7
  400fc0:	add	w0, w0, w6
  400fc4:	ldp	x27, x28, [sp, #80]
  400fc8:	add	w0, w0, w5
  400fcc:	ldp	x29, x30, [sp], #96
  400fd0:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40198c <_setjmp>
bl	426680 <__ioctl>
bl	426680 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

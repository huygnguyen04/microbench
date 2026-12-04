0000000000400c20 <loop>:
  400c20:	stp	x29, x30, [sp, #-96]!
  400c24:	adrp	x0, 4b1000 <_dl_main_map+0x90>
  400c28:	add	x0, x0, #0xad0
  400c2c:	mov	x29, sp
  400c30:	mov	w18, #0x1000                	// #4096
  400c34:	mov	w13, #0x6488                	// #25736
  400c38:	mov	w12, #0x9b29                	// #39721
  400c3c:	mov	w11, #0x9141                	// #37185
  400c40:	mov	w10, #0x10ab                	// #4267
  400c44:	mov	w9, #0x666c                	// #26220
  400c48:	mov	w8, #0xb9bc                	// #47548
  400c4c:	mov	w7, #0xb6b4                	// #46772
  400c50:	mov	w6, #0xace1                	// #44257
  400c54:	mov	w1, #0xb400                	// #46080
  400c58:	stp	x19, x20, [sp, #16]
  400c5c:	stp	x21, x22, [sp, #32]
  400c60:	stp	x23, x24, [sp, #48]
  400c64:	stp	x25, x26, [sp, #64]
  400c68:	stp	x27, x28, [sp, #80]
  400c6c:	sbfx	x2, x6, #0, #1
  400c70:	sbfx	x3, x7, #0, #1
  400c74:	and	w2, w2, w1
  400c78:	eor	w6, w2, w6, lsr #1
  400c7c:	and	w3, w3, w1
  400c80:	eor	w7, w3, w7, lsr #1
  400c84:	sbfx	x2, x8, #0, #1
  400c88:	sbfx	x3, x9, #0, #1
  400c8c:	ubfiz	x5, x6, #4, #31
  400c90:	add	x22, x0, x5
  400c94:	ubfiz	x17, x7, #4, #31
  400c98:	and	w2, w2, w1
  400c9c:	and	w3, w3, w1
  400ca0:	add	x23, x0, x17
  400ca4:	eor	w8, w2, w8, lsr #1
  400ca8:	eor	w9, w3, w9, lsr #1
  400cac:	sbfx	x2, x10, #0, #1
  400cb0:	and	w2, w2, w1
  400cb4:	ubfiz	x14, x8, #4, #31
  400cb8:	ldp	w16, w15, [x22, #4]
  400cbc:	eor	w10, w2, w10, lsr #1
  400cc0:	sbfx	x3, x11, #0, #1
  400cc4:	sbfx	x4, x12, #0, #1
  400cc8:	ubfiz	x2, x9, #4, #31
  400ccc:	add	x20, x0, x14
  400cd0:	ldp	w21, w19, [x23, #4]
  400cd4:	add	x30, x0, x2
  400cd8:	and	w3, w3, w1
  400cdc:	and	w4, w4, w1
  400ce0:	ldr	w5, [x0, x5]
  400ce4:	eor	w11, w3, w11, lsr #1
  400ce8:	ubfiz	x25, x10, #4, #31
  400cec:	eor	w12, w4, w12, lsr #1
  400cf0:	sbfx	x3, x13, #0, #1
  400cf4:	ldr	w4, [x0, x17]
  400cf8:	and	w3, w3, w1
  400cfc:	add	x17, x0, x25
  400d00:	add	w5, w5, w16
  400d04:	add	w15, w6, w15
  400d08:	ldr	w28, [x0, x14]
  400d0c:	eor	w13, w3, w13, lsr #1
  400d10:	add	w5, w5, w15
  400d14:	ubfiz	x27, x11, #4, #31
  400d18:	ldp	w3, w14, [x20, #4]
  400d1c:	add	w4, w4, w21
  400d20:	ldp	w26, w21, [x30, #4]
  400d24:	str	w5, [x22, #12]
  400d28:	add	x16, x0, x27
  400d2c:	add	w19, w7, w19
  400d30:	add	w4, w4, w19
  400d34:	ldr	w5, [x0, x25]
  400d38:	ubfiz	x24, x12, #4, #31
  400d3c:	ldr	w2, [x0, x2]
  400d40:	ldp	w25, w19, [x17, #4]
  400d44:	str	w4, [x23, #12]
  400d48:	add	x15, x0, x24
  400d4c:	add	w3, w28, w3
  400d50:	add	w28, w8, w14
  400d54:	add	w2, w2, w26
  400d58:	add	w3, w3, w28
  400d5c:	add	w21, w9, w21
  400d60:	ldp	w26, w23, [x16, #4]
  400d64:	str	w3, [x20, #12]
  400d68:	ubfiz	x22, x13, #4, #31
  400d6c:	add	w2, w2, w21
  400d70:	add	x14, x0, x22
  400d74:	ldr	w4, [x0, x27]
  400d78:	ldp	w21, w20, [x15, #4]
  400d7c:	add	w19, w10, w19
  400d80:	ldr	w3, [x0, x24]
  400d84:	add	w5, w5, w25
  400d88:	str	w2, [x30, #12]
  400d8c:	add	w5, w5, w19
  400d90:	add	w4, w4, w26
  400d94:	add	w19, w11, w23
  400d98:	add	w4, w4, w19
  400d9c:	add	w3, w3, w21
  400da0:	ldp	w21, w19, [x14, #4]
  400da4:	str	w5, [x17, #12]
  400da8:	ldr	w2, [x0, x22]
  400dac:	add	w20, w12, w20
  400db0:	str	w4, [x16, #12]
  400db4:	add	w3, w3, w20
  400db8:	add	w2, w2, w21
  400dbc:	add	w4, w13, w19
  400dc0:	str	w3, [x15, #12]
  400dc4:	add	w2, w2, w4
  400dc8:	str	w2, [x14, #12]
  400dcc:	subs	w18, w18, #0x1
  400dd0:	b.ne	400c6c <loop+0x4c>  // b.any
  400dd4:	ldp	x19, x20, [sp, #16]
  400dd8:	mov	w0, #0x0                   	// #0
  400ddc:	ldp	x21, x22, [sp, #32]
  400de0:	ldp	x23, x24, [sp, #48]
  400de4:	ldp	x25, x26, [sp, #64]
  400de8:	ldp	x27, x28, [sp, #80]
  400dec:	ldp	x29, x30, [sp], #96
  400df0:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4002c0 <.plt+0x30>
bl	40178c <_setjmp>
bl	426480 <__ioctl>
bl	426480 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

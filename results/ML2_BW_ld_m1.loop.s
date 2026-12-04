0000000000400c20 <loop>:
  400c20:	stp	x29, x30, [sp, #-80]!
  400c24:	adrp	x1, 4b1000 <_dl_main_map+0x90>
  400c28:	add	x1, x1, #0xad0
  400c2c:	mov	x29, sp
  400c30:	mov	w0, #0x0                   	// #0
  400c34:	mov	w16, #0x1000                	// #4096
  400c38:	mov	w15, #0x6488                	// #25736
  400c3c:	mov	w14, #0x9b29                	// #39721
  400c40:	mov	w13, #0x9141                	// #37185
  400c44:	mov	w12, #0x10ab                	// #4267
  400c48:	mov	w11, #0x666c                	// #26220
  400c4c:	mov	w10, #0xb9bc                	// #47548
  400c50:	mov	w9, #0xb6b4                	// #46772
  400c54:	mov	w8, #0xace1                	// #44257
  400c58:	mov	w7, #0xb400                	// #46080
  400c5c:	stp	x19, x20, [sp, #16]
  400c60:	stp	x21, x22, [sp, #32]
  400c64:	stp	x23, x24, [sp, #48]
  400c68:	stp	x25, x26, [sp, #64]
  400c6c:	sbfx	x2, x8, #0, #1
  400c70:	sbfx	x3, x9, #0, #1
  400c74:	and	w2, w2, w7
  400c78:	and	w3, w3, w7
  400c7c:	eor	w8, w2, w8, lsr #1
  400c80:	sbfx	x2, x10, #0, #1
  400c84:	eor	w9, w3, w9, lsr #1
  400c88:	and	w2, w2, w7
  400c8c:	ubfiz	x21, x8, #4, #31
  400c90:	eor	w10, w2, w10, lsr #1
  400c94:	sbfx	x2, x12, #0, #1
  400c98:	add	x6, x1, x21
  400c9c:	ubfiz	x20, x9, #4, #31
  400ca0:	sbfx	x3, x11, #0, #1
  400ca4:	and	w2, w2, w7
  400ca8:	and	w3, w3, w7
  400cac:	eor	w12, w2, w12, lsr #1
  400cb0:	sbfx	x2, x14, #0, #1
  400cb4:	eor	w11, w3, w11, lsr #1
  400cb8:	and	w2, w2, w7
  400cbc:	sbfx	x3, x13, #0, #1
  400cc0:	add	x18, x1, x20
  400cc4:	ubfiz	x19, x10, #4, #31
  400cc8:	and	w3, w3, w7
  400ccc:	eor	w14, w2, w14, lsr #1
  400cd0:	ldr	w2, [x1, x20]
  400cd4:	add	x17, x1, x19
  400cd8:	ldp	w20, w24, [x6, #4]
  400cdc:	eor	w13, w3, w13, lsr #1
  400ce0:	ldr	w3, [x1, x21]
  400ce4:	sbfx	x4, x15, #0, #1
  400ce8:	ubfiz	x5, x11, #4, #31
  400cec:	and	w4, w4, w7
  400cf0:	add	w3, w3, w20
  400cf4:	ubfiz	x23, x12, #4, #31
  400cf8:	add	w3, w3, w24
  400cfc:	add	x22, x1, x5
  400d00:	eor	w15, w4, w15, lsr #1
  400d04:	ldr	w6, [x1, x19]
  400d08:	ldp	w4, w26, [x18, #4]
  400d0c:	add	x21, x1, x23
  400d10:	ldp	w18, w24, [x17, #4]
  400d14:	ubfiz	x25, x13, #4, #31
  400d18:	add	w2, w2, w4
  400d1c:	ldr	w4, [x1, x23]
  400d20:	add	w6, w6, w18
  400d24:	ubfiz	x20, x14, #4, #31
  400d28:	ldp	w23, w22, [x22, #4]
  400d2c:	add	x19, x1, x25
  400d30:	add	w6, w6, w24
  400d34:	ldr	w5, [x1, x5]
  400d38:	ldp	w24, w21, [x21, #4]
  400d3c:	add	x17, x1, x20
  400d40:	ubfiz	x30, x15, #4, #31
  400d44:	add	w0, w3, w0
  400d48:	add	w2, w2, w26
  400d4c:	add	x18, x1, x30
  400d50:	add	w5, w5, w23
  400d54:	add	w0, w2, w0
  400d58:	add	w5, w5, w22
  400d5c:	ldr	w2, [x1, x20]
  400d60:	add	w4, w4, w24
  400d64:	add	w6, w6, w0
  400d68:	ldp	w22, w20, [x19, #4]
  400d6c:	add	w4, w4, w21
  400d70:	ldr	w3, [x1, x25]
  400d74:	add	w5, w5, w6
  400d78:	ldp	w21, w19, [x17, #4]
  400d7c:	add	w3, w3, w22
  400d80:	ldp	w17, w6, [x18, #4]
  400d84:	add	w4, w4, w5
  400d88:	ldr	w0, [x1, x30]
  400d8c:	add	w3, w3, w20
  400d90:	add	w2, w2, w21
  400d94:	add	w3, w3, w4
  400d98:	add	w2, w2, w19
  400d9c:	add	w0, w0, w17
  400da0:	add	w2, w2, w3
  400da4:	add	w0, w0, w6
  400da8:	subs	w16, w16, #0x1
  400dac:	add	w0, w0, w2
  400db0:	b.ne	400c6c <loop+0x4c>  // b.any
  400db4:	ldp	x19, x20, [sp, #16]
  400db8:	ldp	x21, x22, [sp, #32]
  400dbc:	ldp	x23, x24, [sp, #48]
  400dc0:	ldp	x25, x26, [sp, #64]
  400dc4:	ldp	x29, x30, [sp], #80
  400dc8:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4002c0 <.plt+0x30>
bl	40178c <_setjmp>
bl	426480 <__ioctl>
bl	426480 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

0000000000400c20 <loop>:
  400c20:	adrp	x0, 4b1000 <_dl_main_map+0x90>
  400c24:	add	x0, x0, #0xad0
  400c28:	mov	w17, #0x1000                	// #4096
  400c2c:	mov	w9, #0x6488                	// #25736
  400c30:	mov	w8, #0x9b29                	// #39721
  400c34:	mov	w7, #0x9141                	// #37185
  400c38:	mov	w6, #0x10ab                	// #4267
  400c3c:	mov	w5, #0x666c                	// #26220
  400c40:	mov	w4, #0xb9bc                	// #47548
  400c44:	mov	w3, #0xb6b4                	// #46772
  400c48:	mov	w2, #0xace1                	// #44257
  400c4c:	mov	w1, #0xb400                	// #46080
  400c50:	sbfx	x11, x2, #0, #1
  400c54:	sbfx	x10, x3, #0, #1
  400c58:	and	w11, w11, w1
  400c5c:	and	w10, w10, w1
  400c60:	eor	w2, w11, w2, lsr #1
  400c64:	sbfx	x11, x4, #0, #1
  400c68:	eor	w3, w10, w3, lsr #1
  400c6c:	and	w11, w11, w1
  400c70:	sbfx	x10, x5, #0, #1
  400c74:	eor	w4, w11, w4, lsr #1
  400c78:	and	w10, w10, w1
  400c7c:	sbfx	x14, x6, #0, #1
  400c80:	ubfiz	x12, x2, #4, #31
  400c84:	eor	w5, w10, w5, lsr #1
  400c88:	add	x12, x0, x12
  400c8c:	and	w14, w14, w1
  400c90:	sbfx	x13, x7, #0, #1
  400c94:	ubfiz	x11, x3, #4, #31
  400c98:	eor	w6, w14, w6, lsr #1
  400c9c:	add	x11, x0, x11
  400ca0:	and	w13, w13, w1
  400ca4:	sbfx	x16, x8, #0, #1
  400ca8:	ubfiz	x10, x4, #4, #31
  400cac:	eor	w7, w13, w7, lsr #1
  400cb0:	add	x10, x0, x10
  400cb4:	sbfx	x15, x9, #0, #1
  400cb8:	ubfiz	x14, x5, #4, #31
  400cbc:	and	w16, w16, w1
  400cc0:	eor	w8, w16, w8, lsr #1
  400cc4:	add	x14, x0, x14
  400cc8:	ubfiz	x13, x6, #4, #31
  400ccc:	and	w15, w15, w1
  400cd0:	str	w2, [x12, #12]
  400cd4:	eor	w9, w15, w9, lsr #1
  400cd8:	add	x13, x0, x13
  400cdc:	ubfiz	x12, x7, #4, #31
  400ce0:	str	w3, [x11, #12]
  400ce4:	add	x12, x0, x12
  400ce8:	ubfiz	x11, x8, #4, #31
  400cec:	str	w4, [x10, #12]
  400cf0:	add	x11, x0, x11
  400cf4:	ubfiz	x10, x9, #4, #31
  400cf8:	str	w5, [x14, #12]
  400cfc:	add	x10, x0, x10
  400d00:	str	w6, [x13, #12]
  400d04:	subs	w17, w17, #0x1
  400d08:	str	w7, [x12, #12]
  400d0c:	str	w8, [x11, #12]
  400d10:	str	w9, [x10, #12]
  400d14:	b.ne	400c50 <loop+0x30>  // b.any
  400d18:	mov	w0, #0x0                   	// #0
  400d1c:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4002c0 <.plt+0x30>
bl	4016cc <_setjmp>
bl	4263c0 <__ioctl>
bl	4263c0 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

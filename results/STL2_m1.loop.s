0000000000400c20 <loop>:
  400c20:	adrp	x1, 4b1000 <_dl_main_map+0x90>
  400c24:	add	x1, x1, #0xad0
  400c28:	mov	w13, #0x200                 	// #512
  400c2c:	mov	w10, #0xefa8                	// #61352
  400c30:	mov	w9, #0x98fc                	// #39164
  400c34:	mov	w8, #0xf007                	// #61447
  400c38:	mov	w7, #0xcb5f                	// #52063
  400c3c:	mov	w6, #0x14e6                	// #5350
  400c40:	mov	w5, #0xf1bc                	// #61884
  400c44:	mov	w4, #0x3cc2                	// #15554
  400c48:	mov	w3, #0xace1                	// #44257
  400c4c:	mov	w2, #0xb400                	// #46080
  400c50:	sbfx	x12, x3, #0, #1
  400c54:	sbfx	x11, x4, #0, #1
  400c58:	and	w12, w12, w2
  400c5c:	and	w11, w11, w2
  400c60:	eor	w3, w12, w3, lsr #1
  400c64:	sbfx	x12, x5, #0, #1
  400c68:	eor	w4, w11, w4, lsr #1
  400c6c:	and	w12, w12, w2
  400c70:	sbfx	x11, x6, #0, #1
  400c74:	eor	w5, w12, w5, lsr #1
  400c78:	ubfiz	x15, x3, #4, #31
  400c7c:	and	w11, w11, w2
  400c80:	sbfx	x12, x7, #0, #1
  400c84:	eor	w6, w11, w6, lsr #1
  400c88:	ubfiz	x14, x4, #4, #31
  400c8c:	and	w12, w12, w2
  400c90:	sbfx	x11, x8, #0, #1
  400c94:	eor	w7, w12, w7, lsr #1
  400c98:	and	w11, w11, w2
  400c9c:	sbfx	x12, x9, #0, #1
  400ca0:	ubfiz	x17, x5, #4, #31
  400ca4:	eor	w8, w11, w8, lsr #1
  400ca8:	and	w12, w12, w2
  400cac:	sbfx	x11, x10, #0, #1
  400cb0:	ubfiz	x16, x6, #4, #31
  400cb4:	str	w3, [x1, x15]
  400cb8:	eor	w9, w12, w9, lsr #1
  400cbc:	and	w11, w11, w2
  400cc0:	ubfiz	x15, x7, #4, #31
  400cc4:	str	w4, [x1, x14]
  400cc8:	eor	w10, w11, w10, lsr #1
  400ccc:	ubfiz	x14, x8, #4, #31
  400cd0:	str	w5, [x1, x17]
  400cd4:	ubfiz	x12, x9, #4, #31
  400cd8:	str	w6, [x1, x16]
  400cdc:	ubfiz	x11, x10, #4, #31
  400ce0:	str	w7, [x1, x15]
  400ce4:	subs	w13, w13, #0x1
  400ce8:	str	w8, [x1, x14]
  400cec:	str	w9, [x1, x12]
  400cf0:	str	w10, [x1, x11]
  400cf4:	b.ne	400c50 <loop+0x30>  // b.any
  400cf8:	sbfiz	x0, x0, #4, #32
  400cfc:	ldr	w0, [x1, x0]
  400d00:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4002c0 <.plt+0x30>
bl	4016cc <_setjmp>
bl	4263c0 <__ioctl>
bl	4263c0 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

0000000000400c20 <loop>:
  400c20:	mov	w6, w0
  400c24:	cmn	w0, #0x7f
  400c28:	b.lt	400d30 <loop+0x110>  // b.tstop
  400c2c:	add	w7, w0, #0x80
  400c30:	mov	w5, #0x0                   	// #0
  400c34:	cmp	w6, #0x7f
  400c38:	b.gt	400d24 <loop+0x104>
  400c3c:	adrp	x3, 476000 <__PRETTY_FUNCTION__.0+0x30>
  400c40:	add	x3, x3, #0x134
  400c44:	mov	w0, #0x0                   	// #0
  400c48:	mov	w8, #0x5                   	// #5
  400c4c:	mov	w1, w6
  400c50:	cmp	w1, #0x1d
  400c54:	b.ls	400c74 <loop+0x54>  // b.plast
  400c58:	add	w1, w1, #0x1
  400c5c:	cmp	w1, #0x80
  400c60:	b.ne	400c50 <loop+0x30>  // b.any
  400c64:	add	w5, w5, #0x1
  400c68:	cmp	w7, w5
  400c6c:	b.ne	400c4c <loop+0x2c>  // b.any
  400c70:	ret
  400c74:	ldrb	w2, [x3, w1, uxtw]
  400c78:	adr	x4, 400c84 <loop+0x64>
  400c7c:	add	x2, x4, w2, sxtb #2
  400c80:	br	x2
  400c84:	sub	w2, w0, #0x2
  400c88:	add	w1, w1, #0x1
  400c8c:	orr	w0, w2, #0x3
  400c90:	b	400c50 <loop+0x30>
  400c94:	sub	w2, w0, #0x1
  400c98:	add	w1, w1, #0x1
  400c9c:	orr	w0, w2, #0x2
  400ca0:	b	400c50 <loop+0x30>
  400ca4:	sub	w2, w0, #0x3
  400ca8:	add	w1, w1, #0x1
  400cac:	orr	w0, w2, #0x2
  400cb0:	b	400c50 <loop+0x30>
  400cb4:	add	w2, w0, #0x2
  400cb8:	add	w1, w1, #0x1
  400cbc:	orr	w0, w2, #0x3
  400cc0:	b	400c50 <loop+0x30>
  400cc4:	sub	w2, w0, #0x3
  400cc8:	add	w1, w1, #0x1
  400ccc:	orr	w0, w2, w8
  400cd0:	b	400c50 <loop+0x30>
  400cd4:	add	w2, w0, #0x2
  400cd8:	add	w1, w1, #0x1
  400cdc:	orr	w0, w2, #0x4
  400ce0:	b	400c50 <loop+0x30>
  400ce4:	sub	w2, w0, #0x4
  400ce8:	add	w1, w1, #0x1
  400cec:	orr	w0, w2, #0x3
  400cf0:	b	400c50 <loop+0x30>
  400cf4:	add	w2, w0, #0x4
  400cf8:	add	w1, w1, #0x1
  400cfc:	orr	w0, w2, #0x4
  400d00:	b	400c50 <loop+0x30>
  400d04:	add	w2, w0, #0x1
  400d08:	add	w1, w1, #0x1
  400d0c:	orr	w0, w2, #0x2
  400d10:	b	400c50 <loop+0x30>
  400d14:	sub	w2, w0, #0x1
  400d18:	add	w1, w1, #0x1
  400d1c:	orr	w0, w2, #0x1
  400d20:	b	400c50 <loop+0x30>
  400d24:	add	w5, w5, #0x1
  400d28:	cmp	w7, w5
  400d2c:	b.ne	400c34 <loop+0x14>  // b.any
  400d30:	mov	w0, #0x0                   	// #0
  400d34:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4016cc <_setjmp>
bl	4263c0 <__ioctl>
bl	4263c0 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

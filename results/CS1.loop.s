0000000000400c20 <loop>:
  400c20:	mov	w6, w0
  400c24:	cmn	w0, #0x3f
  400c28:	b.lt	400d1c <loop+0xfc>  // b.tstop
  400c2c:	add	w7, w0, #0x40
  400c30:	mov	w5, #0x0                   	// #0
  400c34:	cmp	w6, #0x9
  400c38:	b.gt	400d10 <loop+0xf0>
  400c3c:	adrp	x3, 476000 <__PRETTY_FUNCTION__.0+0x30>
  400c40:	add	x3, x3, #0x134
  400c44:	mov	w0, #0x0                   	// #0
  400c48:	mov	w8, #0x5                   	// #5
  400c4c:	mov	w2, w6
  400c50:	cmp	w2, #0x9
  400c54:	b.hi	400c70 <loop+0x50>  // b.pmore
  400c58:	ldrb	w1, [x3, w2, uxtw]
  400c5c:	adr	x4, 400c68 <loop+0x48>
  400c60:	add	x1, x4, w1, sxtb #2
  400c64:	br	x1
  400c68:	sub	w1, w0, #0x2
  400c6c:	orr	w0, w1, #0x3
  400c70:	add	w2, w2, #0x1
  400c74:	b	400c50 <loop+0x30>
  400c78:	sub	w1, w0, #0x3
  400c7c:	add	w2, w2, #0x1
  400c80:	orr	w0, w1, #0x2
  400c84:	b	400c50 <loop+0x30>
  400c88:	add	w1, w0, #0x2
  400c8c:	add	w2, w2, #0x1
  400c90:	orr	w0, w1, #0x3
  400c94:	b	400c50 <loop+0x30>
  400c98:	sub	w1, w0, #0x1
  400c9c:	add	w2, w2, #0x1
  400ca0:	orr	w0, w1, #0x2
  400ca4:	b	400c50 <loop+0x30>
  400ca8:	sub	w1, w0, #0x3
  400cac:	add	w2, w2, #0x1
  400cb0:	orr	w0, w1, w8
  400cb4:	b	400c50 <loop+0x30>
  400cb8:	add	w1, w0, #0x2
  400cbc:	add	w2, w2, #0x1
  400cc0:	orr	w0, w1, #0x4
  400cc4:	b	400c50 <loop+0x30>
  400cc8:	add	w1, w0, #0x1
  400ccc:	add	w2, w2, #0x1
  400cd0:	orr	w0, w1, #0x2
  400cd4:	b	400c50 <loop+0x30>
  400cd8:	sub	w1, w0, #0x1
  400cdc:	add	w5, w5, #0x1
  400ce0:	orr	w0, w1, #0x1
  400ce4:	cmp	w7, w5
  400ce8:	b.ne	400c4c <loop+0x2c>  // b.any
  400cec:	ret
  400cf0:	sub	w1, w0, #0x4
  400cf4:	add	w2, w2, #0x1
  400cf8:	orr	w0, w1, #0x3
  400cfc:	b	400c50 <loop+0x30>
  400d00:	add	w1, w0, #0x4
  400d04:	add	w2, w2, #0x1
  400d08:	orr	w0, w1, #0x4
  400d0c:	b	400c50 <loop+0x30>
  400d10:	add	w5, w5, #0x1
  400d14:	cmp	w5, w7
  400d18:	b.ne	400c34 <loop+0x14>  // b.any
  400d1c:	mov	w0, #0x0                   	// #0
  400d20:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4016cc <_setjmp>
bl	4263c0 <__ioctl>
bl	4263c0 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

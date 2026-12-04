0000000000400c20 <loop>:
  400c20:	mov	w3, w0
  400c24:	mov	w5, #0x8                   	// #8
  400c28:	cmn	w3, #0xff
  400c2c:	b.lt	400d08 <loop+0xe8>  // b.tstop
  400c30:	adrp	x4, 4b0000 <.got.plt+0x18>
  400c34:	add	w3, w3, #0xff
  400c38:	add	x4, x4, #0x50
  400c3c:	mov	w0, #0x0                   	// #0
  400c40:	mov	x2, #0x0                   	// #0
  400c44:	b	400ca0 <loop+0x80>
  400c48:	lsl	w0, w0, #2
  400c4c:	add	x2, x2, #0x1
  400c50:	add	w0, w0, #0x3
  400c54:	ubfiz	w0, w0, #2, #12
  400c58:	add	w0, w0, #0x3
  400c5c:	ubfiz	w0, w0, #2, #12
  400c60:	add	w0, w0, #0x3
  400c64:	ubfiz	w0, w0, #2, #12
  400c68:	add	w0, w0, #0x3
  400c6c:	ubfiz	w0, w0, #2, #12
  400c70:	add	w0, w0, #0x3
  400c74:	ubfiz	w0, w0, #2, #12
  400c78:	add	w0, w0, #0x3
  400c7c:	ubfiz	w0, w0, #2, #12
  400c80:	add	w0, w0, #0x3
  400c84:	ubfiz	w0, w0, #2, #12
  400c88:	add	w0, w0, #0x3
  400c8c:	ubfiz	w0, w0, #2, #12
  400c90:	add	w0, w0, #0x3
  400c94:	and	w0, w0, #0xfff
  400c98:	cmp	w3, w2
  400c9c:	b.lt	400cfc <loop+0xdc>  // b.tstop
  400ca0:	ubfiz	w1, w0, #2, #12
  400ca4:	ldrb	w6, [x4, x2]
  400ca8:	add	w1, w1, #0x3
  400cac:	ubfiz	w1, w1, #2, #12
  400cb0:	add	w1, w1, #0x3
  400cb4:	cbnz	w6, 400c48 <loop+0x28>
  400cb8:	ubfiz	w0, w1, #2, #12
  400cbc:	add	x2, x2, #0x1
  400cc0:	add	w0, w0, #0x3
  400cc4:	ubfiz	w0, w0, #2, #12
  400cc8:	add	w0, w0, #0x3
  400ccc:	ubfiz	w0, w0, #2, #12
  400cd0:	add	w0, w0, #0x3
  400cd4:	ubfiz	w0, w0, #2, #12
  400cd8:	add	w0, w0, #0x3
  400cdc:	ubfiz	w0, w0, #2, #12
  400ce0:	add	w0, w0, #0x3
  400ce4:	ubfiz	w0, w0, #2, #12
  400ce8:	add	w0, w0, #0x3
  400cec:	ubfiz	w0, w0, #2, #12
  400cf0:	add	w0, w0, #0x3
  400cf4:	cmp	w3, w2
  400cf8:	b.ge	400ca0 <loop+0x80>  // b.tcont
  400cfc:	subs	w5, w5, #0x1
  400d00:	b.ne	400c40 <loop+0x20>  // b.any
  400d04:	ret
  400d08:	subs	w5, w5, #0x1
  400d0c:	b.ne	400c28 <loop+0x8>  // b.any
  400d10:	mov	w0, #0x0                   	// #0
  400d14:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4016cc <_setjmp>
bl	4263c0 <__ioctl>
bl	4263c0 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

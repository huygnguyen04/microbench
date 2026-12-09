0000000000400c20 <loop>:
  400c20:	mov	w4, w0
  400c24:	mov	w6, #0x20                  	// #32
  400c28:	cmn	w4, #0xff
  400c2c:	b.ge	400c40 <loop+0x20>  // b.tcont
  400c30:	subs	w6, w6, #0x1
  400c34:	b.ne	400c28 <loop+0x8>  // b.any
  400c38:	mov	w0, #0x0                   	// #0
  400c3c:	ret
  400c40:	adrp	x5, 4b0000 <.got.plt+0x18>
  400c44:	add	w4, w4, #0xff
  400c48:	add	x5, x5, #0x50
  400c4c:	mov	w0, #0x0                   	// #0
  400c50:	mov	x2, #0x0                   	// #0
  400c54:	b	400c6c <loop+0x4c>
  400c58:	lsl	w0, w0, #2
  400c5c:	add	x2, x2, #0x1
  400c60:	add	w0, w0, #0x3
  400c64:	cmp	w4, w2
  400c68:	b.lt	400c8c <loop+0x6c>  // b.tstop
  400c6c:	ldrb	w3, [x5, x2]
  400c70:	add	w1, w0, w0, lsl #2
  400c74:	add	w1, w0, w1
  400c78:	cbnz	w3, 400c58 <loop+0x38>
  400c7c:	add	x2, x2, #0x1
  400c80:	sub	w0, w1, #0x1
  400c84:	cmp	w4, w2
  400c88:	b.ge	400c6c <loop+0x4c>  // b.tcont
  400c8c:	subs	w6, w6, #0x1
  400c90:	b.ne	400c50 <loop+0x30>  // b.any
  400c94:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40164c <_setjmp>
bl	426340 <__ioctl>
bl	426340 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

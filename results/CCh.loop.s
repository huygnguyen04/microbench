0000000000400c20 <loop>:
  400c20:	mov	w4, w0
  400c24:	mov	w6, #0x8                   	// #8
  400c28:	mov	w0, #0xffffc001            	// #-16383
  400c2c:	cmp	w4, w0
  400c30:	b.lt	400c90 <loop+0x70>  // b.tstop
  400c34:	mov	w1, #0x3fff                	// #16383
  400c38:	adrp	x5, 4b0000 <.got.plt+0x18>
  400c3c:	add	w4, w4, w1
  400c40:	add	x5, x5, #0x50
  400c44:	mov	w0, #0x0                   	// #0
  400c48:	mov	x2, #0x0                   	// #0
  400c4c:	b	400c64 <loop+0x44>
  400c50:	lsl	w0, w0, #2
  400c54:	add	x2, x2, #0x1
  400c58:	add	w0, w0, #0x3
  400c5c:	cmp	w4, w2
  400c60:	b.lt	400c84 <loop+0x64>  // b.tstop
  400c64:	ldrb	w3, [x5, x2]
  400c68:	add	w1, w0, w0, lsl #2
  400c6c:	add	w1, w0, w1
  400c70:	cbnz	w3, 400c50 <loop+0x30>
  400c74:	add	x2, x2, #0x1
  400c78:	sub	w0, w1, #0x1
  400c7c:	cmp	w4, w2
  400c80:	b.ge	400c64 <loop+0x44>  // b.tcont
  400c84:	subs	w6, w6, #0x1
  400c88:	b.ne	400c48 <loop+0x28>  // b.any
  400c8c:	ret
  400c90:	subs	w6, w6, #0x1
  400c94:	b.ne	400c2c <loop+0xc>  // b.any
  400c98:	mov	w0, #0x0                   	// #0
  400c9c:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40164c <_setjmp>
bl	426340 <__ioctl>
bl	426340 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

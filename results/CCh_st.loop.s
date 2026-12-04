0000000000400c20 <loop>:
  400c20:	mov	w8, #0x20                  	// #32
  400c24:	cmn	w0, #0xff
  400c28:	b.ge	400c4c <loop+0x2c>  // b.tcont
  400c2c:	subs	w8, w8, #0x1
  400c30:	b.ne	400c24 <loop+0x4>  // b.any
  400c34:	adrp	x7, 4b5000 <_dl_main_map+0x80>
  400c38:	add	x7, x7, #0xae0
  400c3c:	mov	w1, #0x0                   	// #0
  400c40:	ldr	w0, [x7, w0, sxtw #2]
  400c44:	add	w0, w1, w0
  400c48:	ret
  400c4c:	adrp	x5, 4b0000 <.got.plt+0x18>
  400c50:	adrp	x7, 4b5000 <_dl_main_map+0x80>
  400c54:	add	x5, x5, #0x50
  400c58:	add	x7, x7, #0xae0
  400c5c:	add	w6, w0, #0xff
  400c60:	mov	w1, #0x0                   	// #0
  400c64:	mov	x2, #0x0                   	// #0
  400c68:	b	400c80 <loop+0x60>
  400c6c:	add	w1, w1, #0x3
  400c70:	str	w1, [x7, x2, lsl #2]
  400c74:	add	x2, x2, #0x1
  400c78:	cmp	w6, w2
  400c7c:	b.lt	400ca4 <loop+0x84>  // b.tstop
  400c80:	ldrb	w4, [x5, x2]
  400c84:	add	w3, w1, w1, lsl #2
  400c88:	add	w3, w1, w3
  400c8c:	lsl	w1, w1, #2
  400c90:	cbnz	w4, 400c6c <loop+0x4c>
  400c94:	add	x2, x2, #0x1
  400c98:	sub	w1, w3, #0x1
  400c9c:	cmp	w6, w2
  400ca0:	b.ge	400c80 <loop+0x60>  // b.tcont
  400ca4:	subs	w8, w8, #0x1
  400ca8:	b.ne	400c64 <loop+0x44>  // b.any
  400cac:	ldr	w0, [x7, w0, sxtw #2]
  400cb0:	add	w0, w1, w0
  400cb4:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40164c <_setjmp>
bl	426340 <__ioctl>
bl	426340 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

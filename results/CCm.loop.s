0000000000400c20 <loop>:
  400c20:	add	w3, w0, #0x2
  400c24:	mov	w4, #0x20                  	// #32
  400c28:	mov	w0, #0x0                   	// #0
  400c2c:	mov	w1, #0x0                   	// #0
  400c30:	add	w2, w0, w0, lsl #2
  400c34:	cmp	w3, w1
  400c38:	b.eq	400c5c <loop+0x3c>  // b.none
  400c3c:	add	w0, w0, w2
  400c40:	add	w1, w1, #0x1
  400c44:	sub	w0, w0, #0x1
  400c48:	cmp	w1, #0x100
  400c4c:	b.ne	400c30 <loop+0x10>  // b.any
  400c50:	subs	w4, w4, #0x1
  400c54:	b.ne	400c2c <loop+0xc>  // b.any
  400c58:	ret
  400c5c:	lsl	w0, w0, #2
  400c60:	add	w1, w3, #0x1
  400c64:	add	w0, w0, #0x3
  400c68:	cmp	w3, #0xff
  400c6c:	b.ne	400c30 <loop+0x10>  // b.any
  400c70:	subs	w4, w4, #0x1
  400c74:	b.ne	400c2c <loop+0xc>  // b.any
  400c78:	b	400c58 <loop+0x38>

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40160c <_setjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

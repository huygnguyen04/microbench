0000000000400c20 <loop>:
  400c20:	mov	w3, w0
  400c24:	mov	w4, #0x0                   	// #0
  400c28:	mov	w0, #0x0                   	// #0
  400c2c:	cmp	w3, #0xff
  400c30:	b.gt	400c7c <loop+0x5c>
  400c34:	mov	w1, w3
  400c38:	b	400c50 <loop+0x30>
  400c3c:	lsl	w0, w0, #2
  400c40:	add	w1, w1, #0x1
  400c44:	add	w0, w0, #0x3
  400c48:	cmp	w1, #0x100
  400c4c:	b.eq	400c70 <loop+0x50>  // b.none
  400c50:	add	w2, w0, w0, lsl #2
  400c54:	add	w2, w0, w2
  400c58:	cmp	w3, w1
  400c5c:	b.gt	400c3c <loop+0x1c>
  400c60:	add	w1, w1, #0x1
  400c64:	sub	w0, w2, #0x1
  400c68:	cmp	w1, #0x100
  400c6c:	b.ne	400c50 <loop+0x30>  // b.any
  400c70:	add	w4, w4, #0x1
  400c74:	cmp	w4, #0x20
  400c78:	b.ne	400c2c <loop+0xc>  // b.any
  400c7c:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40160c <_setjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

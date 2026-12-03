0000000000400c20 <loop>:
  400c20:	add	w6, w0, #0x1
  400c24:	add	w5, w0, #0x59
  400c28:	mov	w1, w6
  400c2c:	add	w4, w0, #0x3
  400c30:	add	w3, w0, #0x15
  400c34:	add	w2, w0, #0x2
  400c38:	cmp	w0, #0xfff
  400c3c:	b.le	400c48 <loop+0x28>
  400c40:	b	400c64 <loop+0x44>
  400c44:	add	w6, w6, #0x1
  400c48:	mul	w1, w1, w5
  400c4c:	mul	w5, w5, w4
  400c50:	mul	w4, w4, w3
  400c54:	mul	w3, w3, w2
  400c58:	mul	w2, w2, w1
  400c5c:	cmp	w6, #0x1, lsl #12
  400c60:	b.ne	400c44 <loop+0x24>  // b.any
  400c64:	add	w0, w1, w5
  400c68:	add	w0, w0, w4
  400c6c:	add	w0, w0, w3
  400c70:	add	w0, w0, w2
  400c74:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40160c <_setjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

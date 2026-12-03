0000000000400c20 <loop>:
  400c20:	mov	w1, w0
  400c24:	madd	w0, w0, w0, w0
  400c28:	add	w0, w0, #0x1
  400c2c:	cmp	w1, #0xfff
  400c30:	b.gt	400c50 <loop+0x30>
  400c34:	add	w1, w1, #0x1
  400c38:	mov	w2, w1
  400c3c:	b	400c44 <loop+0x24>
  400c40:	add	w1, w1, #0x1
  400c44:	sdiv	w0, w0, w2
  400c48:	cmp	w1, #0x1, lsl #12
  400c4c:	b.ne	400c40 <loop+0x20>  // b.any
  400c50:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40160c <_setjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

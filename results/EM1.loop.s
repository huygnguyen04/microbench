0000000000400c20 <loop>:
  400c20:	add	w1, w0, #0x1
  400c24:	cmp	w0, #0xfff
  400c28:	mov	w0, w1
  400c2c:	b.le	400c38 <loop+0x18>
  400c30:	b	400c44 <loop+0x24>
  400c34:	add	w1, w1, #0x1
  400c38:	mul	w0, w0, w0
  400c3c:	cmp	w1, #0x1, lsl #12
  400c40:	b.ne	400c34 <loop+0x14>  // b.any
  400c44:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40160c <_setjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

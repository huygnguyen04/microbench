0000000000400c20 <loop>:
  400c20:	cbz	x1, 400c4c <loop+0x2c>
  400c24:	mov	x0, x1
  400c28:	mov	w2, #0x7                   	// #7
  400c2c:	str	w2, [x0]
  400c30:	ldr	x0, [x0, #168]
  400c34:	cbnz	x0, 400c2c <loop+0xc>
  400c38:	mov	w0, #0x7                   	// #7
  400c3c:	nop
  400c40:	str	w0, [x1]
  400c44:	ldr	x1, [x1, #168]
  400c48:	cbnz	x1, 400c40 <loop+0x20>
  400c4c:	mov	w0, #0x0                   	// #0
  400c50:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	41fed0 <__libc_malloc>
bl	41fed0 <__libc_malloc>
bl	40160c <_setjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

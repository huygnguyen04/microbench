0000000000400d60 <loop>:
  400d60:	cbz	x1, 400d8c <loop+0x2c>
  400d64:	mov	x0, x1
  400d68:	mov	w2, #0x7                   	// #7
  400d6c:	str	w2, [x0]
  400d70:	ldr	x0, [x0, #168]
  400d74:	cbnz	x0, 400d6c <loop+0xc>
  400d78:	mov	w0, #0x7                   	// #7
  400d7c:	nop
  400d80:	str	w0, [x1]
  400d84:	ldr	x1, [x1, #168]
  400d88:	cbnz	x1, 400d80 <loop+0x20>
  400d8c:	mov	w0, #0x0                   	// #0
  400d90:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	420010 <__libc_malloc>
bl	420010 <__libc_malloc>
bl	420010 <__libc_malloc>
bl	4204e0 <__libc_free>
bl	40174c <_setjmp>
bl	426440 <__ioctl>
bl	426440 <__ioctl>
bl	400d60 <loop>
bl	400be0 <m1_roi_end>
bl	400948 <m1roi_open>

0000000000400d60 <loop>:
  400d60:	mov	w0, #0x0                   	// #0
  400d64:	cbz	x1, 400d90 <loop+0x30>
  400d68:	mov	x2, x1
  400d6c:	ldr	w3, [x2]
  400d70:	ldr	x2, [x2, #168]
  400d74:	add	w0, w0, w3
  400d78:	cbnz	x2, 400d6c <loop+0xc>
  400d7c:	nop
  400d80:	ldr	w2, [x1]
  400d84:	ldr	x1, [x1, #168]
  400d88:	add	w0, w0, w2
  400d8c:	cbnz	x1, 400d80 <loop+0x20>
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

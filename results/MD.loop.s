0000000000400c20 <loop>:
  400c20:	mov	w4, #0x4                   	// #4
  400c24:	mov	w0, #0x0                   	// #0
  400c28:	cbz	x1, 400c4c <loop+0x2c>
  400c2c:	mov	x2, x1
  400c30:	ldr	w3, [x2]
  400c34:	ldr	x2, [x2, #8]
  400c38:	add	w0, w0, w3
  400c3c:	cbnz	x2, 400c30 <loop+0x10>
  400c40:	subs	w4, w4, #0x1
  400c44:	b.ne	400c2c <loop+0xc>  // b.any
  400c48:	ret
  400c4c:	subs	w4, w4, #0x1
  400c50:	b.ne	400c4c <loop+0x2c>  // b.any
  400c54:	mov	w0, #0x0                   	// #0
  400c58:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	41fed0 <__libc_malloc>
bl	41fed0 <__libc_malloc>
bl	40160c <_setjmp>
bl	400c20 <loop>
bl	401700 <__libc_longjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400c20 <loop>
bl	426300 <__ioctl>
bl	425740 <__libc_read>
bl	426540 <syscall>
bl	4030a0 <_IO_printf>
bl	4030a0 <_IO_printf>
bl	412f00 <_IO_puts>
bl	412880 <_IO_fflush>
bl	400960 <m1roi_fail>
bl	412c20 <_IO_fwrite>
bl	400988 <m1roi_open>

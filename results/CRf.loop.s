0000000000400c48 <loop>:
  400c48:	stp	x29, x30, [sp, #-16]!
  400c4c:	mov	w1, #0x0                   	// #0
  400c50:	mov	w2, #0x0                   	// #0
  400c54:	mov	x29, sp
  400c58:	nop
  400c5c:	nop
  400c60:	mov	w0, w1
  400c64:	add	w1, w1, #0x1
  400c68:	bl	400be0 <fib>
  400c6c:	add	w2, w2, w0
  400c70:	cmp	w1, #0x12
  400c74:	b.ne	400c60 <loop+0x18>  // b.any
  400c78:	mov	w0, w2
  400c7c:	ldp	x29, x30, [sp], #16
  400c80:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	40164c <_setjmp>
bl	400c48 <loop>
bl	401740 <__libc_longjmp>
bl	426340 <__ioctl>
bl	426340 <__ioctl>
bl	400c48 <loop>
bl	426340 <__ioctl>
bl	425780 <__libc_read>
bl	426580 <syscall>
bl	4030e0 <_IO_printf>
bl	4030e0 <_IO_printf>
bl	412f40 <_IO_puts>
bl	4128c0 <_IO_fflush>
bl	400920 <m1roi_fail>
bl	412c60 <_IO_fwrite>
bl	400948 <m1roi_open>

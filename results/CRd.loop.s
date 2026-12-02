0000000000400c60 <loop>:
  400c60:	stp	x29, x30, [sp, #-16]!
  400c64:	mov	w1, #0x0                   	// #0
  400c68:	mov	w2, #0x0                   	// #0
  400c6c:	mov	x29, sp
  400c70:	mov	w0, w1
  400c74:	add	w1, w1, #0x8
  400c78:	bl	400be0 <rec>
  400c7c:	add	w2, w2, w0
  400c80:	cmp	w1, #0xa0
  400c84:	b.ne	400c70 <loop+0x10>  // b.any
  400c88:	mov	w0, w2
  400c8c:	ldp	x29, x30, [sp], #16
  400c90:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	40164c <_setjmp>
bl	400c60 <loop>
bl	401740 <__libc_longjmp>
bl	426340 <__ioctl>
bl	426340 <__ioctl>
bl	400c60 <loop>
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

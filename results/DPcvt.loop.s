0000000000400ba0 <loop>:
  400ba0:	cmp	w0, #0x3
  400ba4:	b.gt	400bfc <loop+0x5c>
  400ba8:	adrp	x1, 475000 <not_available+0x1c8>
  400bac:	adrp	x3, 4b2000 <arrB+0x530>
  400bb0:	sxtw	x4, w0
  400bb4:	add	x3, x3, #0xad0
  400bb8:	ldr	d31, [x1, #4088]
  400bbc:	nop
  400bc0:	mov	x1, x4
  400bc4:	lsl	x2, x1, #2
  400bc8:	add	x1, x1, #0x1
  400bcc:	ldr	s1, [x3, x2]
  400bd0:	fcvt	d1, s1
  400bd4:	fmul	d1, d1, d31
  400bd8:	fcvt	s1, d1
  400bdc:	str	s1, [x3, x2]
  400be0:	cmp	w1, #0x3ff
  400be4:	b.le	400bc4 <loop+0x24>
  400be8:	ldr	s30, [x3, #4092]
  400bec:	add	w0, w0, #0x1
  400bf0:	fadd	s0, s0, s30
  400bf4:	cmp	w0, #0x4
  400bf8:	b.ne	400bc0 <loop+0x20>  // b.any
  400bfc:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	40158c <_setjmp>
bl	400ba0 <loop>
bl	401680 <__libc_longjmp>
bl	426280 <__ioctl>
bl	426280 <__ioctl>
bl	400ba0 <loop>
bl	426280 <__ioctl>
bl	4256c0 <__libc_read>
bl	4264c0 <syscall>
bl	403020 <_IO_printf>
bl	403020 <_IO_printf>
bl	412e80 <_IO_puts>
bl	412800 <_IO_fflush>
bl	400920 <m1roi_fail>
bl	412ba0 <_IO_fwrite>
bl	400948 <m1roi_open>

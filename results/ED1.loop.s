0000000000400be0 <loop>:
  400be0:	mov	w1, w0
  400be4:	madd	w0, w0, w0, w0
  400be8:	add	w0, w0, #0x1
  400bec:	cmp	w1, #0xfff
  400bf0:	b.gt	400c10 <loop+0x30>
  400bf4:	add	w1, w1, #0x1
  400bf8:	mov	w2, w1
  400bfc:	b	400c04 <loop+0x24>
  400c00:	add	w1, w1, #0x1
  400c04:	sdiv	w0, w0, w2
  400c08:	cmp	w1, #0x1, lsl #12
  400c0c:	b.ne	400c00 <loop+0x20>  // b.any
  400c10:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a loop between _setjmp and __libc_longjmp is the uncounted warm-up pass ==
bl	4015cc <_setjmp>
bl	4016c0 <__libc_longjmp>
bl	4262c0 <__ioctl>
bl	4262c0 <__ioctl>
bl	400be0 <loop>
bl	4262c0 <__ioctl>
bl	425700 <__libc_read>
bl	426500 <syscall>
bl	403060 <_IO_printf>
bl	403060 <_IO_printf>
bl	412ec0 <_IO_puts>
bl	412840 <_IO_fflush>
bl	400920 <m1roi_fail>
bl	412be0 <_IO_fwrite>
bl	400948 <m1roi_open>

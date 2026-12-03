0000000000400be0 <loop>:
  400be0:	add	w6, w0, #0x1
  400be4:	add	w5, w0, #0x59
  400be8:	mov	w1, w6
  400bec:	add	w4, w0, #0x3
  400bf0:	add	w3, w0, #0x15
  400bf4:	add	w2, w0, #0x2
  400bf8:	cmp	w0, #0xfff
  400bfc:	b.le	400c08 <loop+0x28>
  400c00:	b	400c24 <loop+0x44>
  400c04:	add	w6, w6, #0x1
  400c08:	mul	w1, w1, w5
  400c0c:	mul	w5, w5, w4
  400c10:	mul	w4, w4, w3
  400c14:	mul	w3, w3, w2
  400c18:	mul	w2, w2, w1
  400c1c:	cmp	w6, #0x1, lsl #12
  400c20:	b.ne	400c04 <loop+0x24>  // b.any
  400c24:	add	w0, w1, w5
  400c28:	add	w0, w0, w4
  400c2c:	add	w0, w0, w3
  400c30:	add	w0, w0, w2
  400c34:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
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

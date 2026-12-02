0000000000400be0 <loop>:
  400be0:	add	w3, w0, #0x2
  400be4:	mov	w4, #0x20                  	// #32
  400be8:	mov	w0, #0x0                   	// #0
  400bec:	mov	w1, #0x0                   	// #0
  400bf0:	add	w2, w0, w0, lsl #2
  400bf4:	cmp	w3, w1
  400bf8:	b.eq	400c1c <loop+0x3c>  // b.none
  400bfc:	add	w0, w0, w2
  400c00:	add	w1, w1, #0x1
  400c04:	sub	w0, w0, #0x1
  400c08:	cmp	w1, #0x100
  400c0c:	b.ne	400bf0 <loop+0x10>  // b.any
  400c10:	subs	w4, w4, #0x1
  400c14:	b.ne	400bec <loop+0xc>  // b.any
  400c18:	ret
  400c1c:	lsl	w0, w0, #2
  400c20:	add	w1, w3, #0x1
  400c24:	add	w0, w0, #0x3
  400c28:	cmp	w3, #0xff
  400c2c:	b.ne	400bf0 <loop+0x10>  // b.any
  400c30:	subs	w4, w4, #0x1
  400c34:	b.ne	400bec <loop+0xc>  // b.any
  400c38:	b	400c18 <loop+0x38>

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

0000000000400be0 <loop>:
  400be0:	mov	w3, w0
  400be4:	mov	w4, #0x0                   	// #0
  400be8:	mov	w0, #0x0                   	// #0
  400bec:	cmp	w3, #0xff
  400bf0:	b.gt	400c3c <loop+0x5c>
  400bf4:	mov	w1, w3
  400bf8:	b	400c10 <loop+0x30>
  400bfc:	lsl	w0, w0, #2
  400c00:	add	w1, w1, #0x1
  400c04:	add	w0, w0, #0x3
  400c08:	cmp	w1, #0x100
  400c0c:	b.eq	400c30 <loop+0x50>  // b.none
  400c10:	add	w2, w0, w0, lsl #2
  400c14:	add	w2, w0, w2
  400c18:	cmp	w3, w1
  400c1c:	b.gt	400bfc <loop+0x1c>
  400c20:	add	w1, w1, #0x1
  400c24:	sub	w0, w2, #0x1
  400c28:	cmp	w1, #0x100
  400c2c:	b.ne	400c10 <loop+0x30>  // b.any
  400c30:	add	w4, w4, #0x1
  400c34:	cmp	w4, #0x20
  400c38:	b.ne	400bec <loop+0xc>  // b.any
  400c3c:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	4015cc <_setjmp>
bl	400be0 <loop>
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

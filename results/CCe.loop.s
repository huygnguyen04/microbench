0000000000400be0 <loop>:
  400be0:	mov	w4, w0
  400be4:	mov	w6, #0x20                  	// #32
  400be8:	cmn	w4, #0xff
  400bec:	b.ge	400c00 <loop+0x20>  // b.tcont
  400bf0:	subs	w6, w6, #0x1
  400bf4:	b.ne	400be8 <loop+0x8>  // b.any
  400bf8:	mov	w0, #0x0                   	// #0
  400bfc:	ret
  400c00:	adrp	x5, 4b0000 <.got.plt+0x18>
  400c04:	add	w4, w4, #0xff
  400c08:	add	x5, x5, #0x50
  400c0c:	mov	w0, #0x0                   	// #0
  400c10:	mov	x2, #0x0                   	// #0
  400c14:	b	400c2c <loop+0x4c>
  400c18:	lsl	w0, w0, #2
  400c1c:	add	x2, x2, #0x1
  400c20:	add	w0, w0, #0x3
  400c24:	cmp	w4, w2
  400c28:	b.lt	400c4c <loop+0x6c>  // b.tstop
  400c2c:	ldrb	w3, [x5, x2]
  400c30:	add	w1, w0, w0, lsl #2
  400c34:	add	w1, w0, w1
  400c38:	cbnz	w3, 400c18 <loop+0x38>
  400c3c:	add	x2, x2, #0x1
  400c40:	sub	w0, w1, #0x1
  400c44:	cmp	w4, w2
  400c48:	b.ge	400c2c <loop+0x4c>  // b.tcont
  400c4c:	subs	w6, w6, #0x1
  400c50:	b.ne	400c10 <loop+0x30>  // b.any
  400c54:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	40160c <_setjmp>
bl	400be0 <loop>
bl	401700 <__libc_longjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400be0 <loop>
bl	426300 <__ioctl>
bl	425740 <__libc_read>
bl	426540 <syscall>
bl	4030a0 <_IO_printf>
bl	4030a0 <_IO_printf>
bl	412f00 <_IO_puts>
bl	412880 <_IO_fflush>
bl	400920 <m1roi_fail>
bl	412c20 <_IO_fwrite>
bl	400948 <m1roi_open>

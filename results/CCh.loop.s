0000000000400be0 <loop>:
  400be0:	mov	w4, w0
  400be4:	mov	w6, #0x8                   	// #8
  400be8:	mov	w0, #0xffffc001            	// #-16383
  400bec:	cmp	w4, w0
  400bf0:	b.lt	400c50 <loop+0x70>  // b.tstop
  400bf4:	mov	w1, #0x3fff                	// #16383
  400bf8:	adrp	x5, 4b0000 <.got.plt+0x18>
  400bfc:	add	w4, w4, w1
  400c00:	add	x5, x5, #0x50
  400c04:	mov	w0, #0x0                   	// #0
  400c08:	mov	x2, #0x0                   	// #0
  400c0c:	b	400c24 <loop+0x44>
  400c10:	lsl	w0, w0, #2
  400c14:	add	x2, x2, #0x1
  400c18:	add	w0, w0, #0x3
  400c1c:	cmp	w4, w2
  400c20:	b.lt	400c44 <loop+0x64>  // b.tstop
  400c24:	ldrb	w3, [x5, x2]
  400c28:	add	w1, w0, w0, lsl #2
  400c2c:	add	w1, w0, w1
  400c30:	cbnz	w3, 400c10 <loop+0x30>
  400c34:	add	x2, x2, #0x1
  400c38:	sub	w0, w1, #0x1
  400c3c:	cmp	w4, w2
  400c40:	b.ge	400c24 <loop+0x44>  // b.tcont
  400c44:	subs	w6, w6, #0x1
  400c48:	b.ne	400c08 <loop+0x28>  // b.any
  400c4c:	ret
  400c50:	subs	w6, w6, #0x1
  400c54:	b.ne	400bec <loop+0xc>  // b.any
  400c58:	mov	w0, #0x0                   	// #0
  400c5c:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a loop between _setjmp and __libc_longjmp is the uncounted warm-up pass ==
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

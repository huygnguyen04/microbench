0000000000400be0 <loop>:
  400be0:	mov	w8, #0x20                  	// #32
  400be4:	cmn	w0, #0xff
  400be8:	b.ge	400c0c <loop+0x2c>  // b.tcont
  400bec:	subs	w8, w8, #0x1
  400bf0:	b.ne	400be4 <loop+0x4>  // b.any
  400bf4:	adrp	x7, 4b5000 <_dl_main_map+0x80>
  400bf8:	add	x7, x7, #0xae0
  400bfc:	mov	w1, #0x0                   	// #0
  400c00:	ldr	w0, [x7, w0, sxtw #2]
  400c04:	add	w0, w1, w0
  400c08:	ret
  400c0c:	adrp	x5, 4b0000 <.got.plt+0x18>
  400c10:	adrp	x7, 4b5000 <_dl_main_map+0x80>
  400c14:	add	x5, x5, #0x50
  400c18:	add	x7, x7, #0xae0
  400c1c:	add	w6, w0, #0xff
  400c20:	mov	w1, #0x0                   	// #0
  400c24:	mov	x2, #0x0                   	// #0
  400c28:	b	400c40 <loop+0x60>
  400c2c:	add	w1, w1, #0x3
  400c30:	str	w1, [x7, x2, lsl #2]
  400c34:	add	x2, x2, #0x1
  400c38:	cmp	w6, w2
  400c3c:	b.lt	400c64 <loop+0x84>  // b.tstop
  400c40:	ldrb	w4, [x5, x2]
  400c44:	add	w3, w1, w1, lsl #2
  400c48:	add	w3, w1, w3
  400c4c:	lsl	w1, w1, #2
  400c50:	cbnz	w4, 400c2c <loop+0x4c>
  400c54:	add	x2, x2, #0x1
  400c58:	sub	w1, w3, #0x1
  400c5c:	cmp	w6, w2
  400c60:	b.ge	400c40 <loop+0x60>  // b.tcont
  400c64:	subs	w8, w8, #0x1
  400c68:	b.ne	400c24 <loop+0x44>  // b.any
  400c6c:	ldr	w0, [x7, w0, sxtw #2]
  400c70:	add	w0, w1, w0
  400c74:	ret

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

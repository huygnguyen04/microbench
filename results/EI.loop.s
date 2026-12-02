0000000000400be0 <loop>:
  400be0:	cmp	w0, #0xfff
  400be4:	b.gt	400c54 <loop+0x74>
  400be8:	mov	w6, #0x7                   	// #7
  400bec:	mov	w2, #0x2                   	// #2
  400bf0:	mov	w4, #0x15                  	// #21
  400bf4:	mov	w3, #0x3                   	// #3
  400bf8:	mov	w5, #0x59                  	// #89
  400bfc:	mov	w1, #0x1                   	// #1
  400c00:	add	w1, w1, w0
  400c04:	add	w5, w5, w0
  400c08:	add	w3, w3, w0
  400c0c:	add	w4, w4, w0
  400c10:	add	w2, w2, w0
  400c14:	add	w6, w6, w0
  400c18:	add	w0, w0, #0x1
  400c1c:	cmp	w0, #0x1, lsl #12
  400c20:	b.ne	400c00 <loop+0x20>  // b.any
  400c24:	add	w7, w1, w5
  400c28:	add	w8, w6, w2, lsl #1
  400c2c:	add	w7, w7, w3
  400c30:	add	w2, w7, w4
  400c34:	add	w2, w8, w2
  400c38:	madd	w1, w1, w3, w2
  400c3c:	add	w1, w1, w5
  400c40:	add	w1, w1, w3
  400c44:	add	w1, w1, w4
  400c48:	add	w0, w8, w1
  400c4c:	add	w0, w0, w3
  400c50:	ret
  400c54:	mov	w0, #0xff                  	// #255
  400c58:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	40160c <_setjmp>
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

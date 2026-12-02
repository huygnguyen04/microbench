0000000000400be0 <loop>:
  400be0:	mov	w3, w0
  400be4:	mov	w5, #0x8                   	// #8
  400be8:	cmn	w3, #0xff
  400bec:	b.lt	400cc8 <loop+0xe8>  // b.tstop
  400bf0:	adrp	x4, 4b0000 <.got.plt+0x18>
  400bf4:	add	w3, w3, #0xff
  400bf8:	add	x4, x4, #0x50
  400bfc:	mov	w0, #0x0                   	// #0
  400c00:	mov	x2, #0x0                   	// #0
  400c04:	b	400c60 <loop+0x80>
  400c08:	lsl	w0, w0, #2
  400c0c:	add	x2, x2, #0x1
  400c10:	add	w0, w0, #0x3
  400c14:	ubfiz	w0, w0, #2, #12
  400c18:	add	w0, w0, #0x3
  400c1c:	ubfiz	w0, w0, #2, #12
  400c20:	add	w0, w0, #0x3
  400c24:	ubfiz	w0, w0, #2, #12
  400c28:	add	w0, w0, #0x3
  400c2c:	ubfiz	w0, w0, #2, #12
  400c30:	add	w0, w0, #0x3
  400c34:	ubfiz	w0, w0, #2, #12
  400c38:	add	w0, w0, #0x3
  400c3c:	ubfiz	w0, w0, #2, #12
  400c40:	add	w0, w0, #0x3
  400c44:	ubfiz	w0, w0, #2, #12
  400c48:	add	w0, w0, #0x3
  400c4c:	ubfiz	w0, w0, #2, #12
  400c50:	add	w0, w0, #0x3
  400c54:	and	w0, w0, #0xfff
  400c58:	cmp	w3, w2
  400c5c:	b.lt	400cbc <loop+0xdc>  // b.tstop
  400c60:	ubfiz	w1, w0, #2, #12
  400c64:	ldrb	w6, [x4, x2]
  400c68:	add	w1, w1, #0x3
  400c6c:	ubfiz	w1, w1, #2, #12
  400c70:	add	w1, w1, #0x3
  400c74:	cbnz	w6, 400c08 <loop+0x28>
  400c78:	ubfiz	w0, w1, #2, #12
  400c7c:	add	x2, x2, #0x1
  400c80:	add	w0, w0, #0x3
  400c84:	ubfiz	w0, w0, #2, #12
  400c88:	add	w0, w0, #0x3
  400c8c:	ubfiz	w0, w0, #2, #12
  400c90:	add	w0, w0, #0x3
  400c94:	ubfiz	w0, w0, #2, #12
  400c98:	add	w0, w0, #0x3
  400c9c:	ubfiz	w0, w0, #2, #12
  400ca0:	add	w0, w0, #0x3
  400ca4:	ubfiz	w0, w0, #2, #12
  400ca8:	add	w0, w0, #0x3
  400cac:	ubfiz	w0, w0, #2, #12
  400cb0:	add	w0, w0, #0x3
  400cb4:	cmp	w3, w2
  400cb8:	b.ge	400c60 <loop+0x80>  // b.tcont
  400cbc:	subs	w5, w5, #0x1
  400cc0:	b.ne	400c00 <loop+0x20>  // b.any
  400cc4:	ret
  400cc8:	subs	w5, w5, #0x1
  400ccc:	b.ne	400be8 <loop+0x8>  // b.any
  400cd0:	mov	w0, #0x0                   	// #0
  400cd4:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	40168c <_setjmp>
bl	400be0 <loop>
bl	401780 <__libc_longjmp>
bl	426380 <__ioctl>
bl	426380 <__ioctl>
bl	400be0 <loop>
bl	426380 <__ioctl>
bl	4257c0 <__libc_read>
bl	4265c0 <syscall>
bl	403120 <_IO_printf>
bl	403120 <_IO_printf>
bl	412f80 <_IO_puts>
bl	412900 <_IO_fflush>
bl	400920 <m1roi_fail>
bl	412ca0 <_IO_fwrite>
bl	400948 <m1roi_open>

0000000000400be0 <loop>:
  400be0:	mov	w6, w0
  400be4:	cmn	w0, #0x7f
  400be8:	b.lt	400cf0 <loop+0x110>  // b.tstop
  400bec:	add	w7, w0, #0x80
  400bf0:	mov	w5, #0x0                   	// #0
  400bf4:	cmp	w6, #0x7f
  400bf8:	b.gt	400ce4 <loop+0x104>
  400bfc:	adrp	x3, 476000 <__PRETTY_FUNCTION__.0+0x70>
  400c00:	add	x3, x3, #0xf4
  400c04:	mov	w0, #0x0                   	// #0
  400c08:	mov	w8, #0x5                   	// #5
  400c0c:	mov	w1, w6
  400c10:	cmp	w1, #0x1d
  400c14:	b.ls	400c34 <loop+0x54>  // b.plast
  400c18:	add	w1, w1, #0x1
  400c1c:	cmp	w1, #0x80
  400c20:	b.ne	400c10 <loop+0x30>  // b.any
  400c24:	add	w5, w5, #0x1
  400c28:	cmp	w7, w5
  400c2c:	b.ne	400c0c <loop+0x2c>  // b.any
  400c30:	ret
  400c34:	ldrb	w2, [x3, w1, uxtw]
  400c38:	adr	x4, 400c44 <loop+0x64>
  400c3c:	add	x2, x4, w2, sxtb #2
  400c40:	br	x2
  400c44:	sub	w2, w0, #0x2
  400c48:	add	w1, w1, #0x1
  400c4c:	orr	w0, w2, #0x3
  400c50:	b	400c10 <loop+0x30>
  400c54:	sub	w2, w0, #0x1
  400c58:	add	w1, w1, #0x1
  400c5c:	orr	w0, w2, #0x2
  400c60:	b	400c10 <loop+0x30>
  400c64:	sub	w2, w0, #0x3
  400c68:	add	w1, w1, #0x1
  400c6c:	orr	w0, w2, #0x2
  400c70:	b	400c10 <loop+0x30>
  400c74:	add	w2, w0, #0x2
  400c78:	add	w1, w1, #0x1
  400c7c:	orr	w0, w2, #0x3
  400c80:	b	400c10 <loop+0x30>
  400c84:	sub	w2, w0, #0x3
  400c88:	add	w1, w1, #0x1
  400c8c:	orr	w0, w2, w8
  400c90:	b	400c10 <loop+0x30>
  400c94:	add	w2, w0, #0x2
  400c98:	add	w1, w1, #0x1
  400c9c:	orr	w0, w2, #0x4
  400ca0:	b	400c10 <loop+0x30>
  400ca4:	sub	w2, w0, #0x4
  400ca8:	add	w1, w1, #0x1
  400cac:	orr	w0, w2, #0x3
  400cb0:	b	400c10 <loop+0x30>
  400cb4:	add	w2, w0, #0x4
  400cb8:	add	w1, w1, #0x1
  400cbc:	orr	w0, w2, #0x4
  400cc0:	b	400c10 <loop+0x30>
  400cc4:	add	w2, w0, #0x1
  400cc8:	add	w1, w1, #0x1
  400ccc:	orr	w0, w2, #0x2
  400cd0:	b	400c10 <loop+0x30>
  400cd4:	sub	w2, w0, #0x1
  400cd8:	add	w1, w1, #0x1
  400cdc:	orr	w0, w2, #0x1
  400ce0:	b	400c10 <loop+0x30>
  400ce4:	add	w5, w5, #0x1
  400ce8:	cmp	w7, w5
  400cec:	b.ne	400bf4 <loop+0x14>  // b.any
  400cf0:	mov	w0, #0x0                   	// #0
  400cf4:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	40168c <_setjmp>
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

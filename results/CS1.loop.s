0000000000400be0 <loop>:
  400be0:	mov	w6, w0
  400be4:	cmn	w0, #0x3f
  400be8:	b.lt	400cdc <loop+0xfc>  // b.tstop
  400bec:	add	w7, w0, #0x40
  400bf0:	mov	w5, #0x0                   	// #0
  400bf4:	cmp	w6, #0x9
  400bf8:	b.gt	400cd0 <loop+0xf0>
  400bfc:	adrp	x3, 476000 <__PRETTY_FUNCTION__.0+0x70>
  400c00:	add	x3, x3, #0xf4
  400c04:	mov	w0, #0x0                   	// #0
  400c08:	mov	w8, #0x5                   	// #5
  400c0c:	mov	w2, w6
  400c10:	cmp	w2, #0x9
  400c14:	b.hi	400c30 <loop+0x50>  // b.pmore
  400c18:	ldrb	w1, [x3, w2, uxtw]
  400c1c:	adr	x4, 400c28 <loop+0x48>
  400c20:	add	x1, x4, w1, sxtb #2
  400c24:	br	x1
  400c28:	sub	w1, w0, #0x2
  400c2c:	orr	w0, w1, #0x3
  400c30:	add	w2, w2, #0x1
  400c34:	b	400c10 <loop+0x30>
  400c38:	sub	w1, w0, #0x3
  400c3c:	add	w2, w2, #0x1
  400c40:	orr	w0, w1, #0x2
  400c44:	b	400c10 <loop+0x30>
  400c48:	add	w1, w0, #0x2
  400c4c:	add	w2, w2, #0x1
  400c50:	orr	w0, w1, #0x3
  400c54:	b	400c10 <loop+0x30>
  400c58:	sub	w1, w0, #0x1
  400c5c:	add	w2, w2, #0x1
  400c60:	orr	w0, w1, #0x2
  400c64:	b	400c10 <loop+0x30>
  400c68:	sub	w1, w0, #0x3
  400c6c:	add	w2, w2, #0x1
  400c70:	orr	w0, w1, w8
  400c74:	b	400c10 <loop+0x30>
  400c78:	add	w1, w0, #0x2
  400c7c:	add	w2, w2, #0x1
  400c80:	orr	w0, w1, #0x4
  400c84:	b	400c10 <loop+0x30>
  400c88:	add	w1, w0, #0x1
  400c8c:	add	w2, w2, #0x1
  400c90:	orr	w0, w1, #0x2
  400c94:	b	400c10 <loop+0x30>
  400c98:	sub	w1, w0, #0x1
  400c9c:	add	w5, w5, #0x1
  400ca0:	orr	w0, w1, #0x1
  400ca4:	cmp	w7, w5
  400ca8:	b.ne	400c0c <loop+0x2c>  // b.any
  400cac:	ret
  400cb0:	sub	w1, w0, #0x4
  400cb4:	add	w2, w2, #0x1
  400cb8:	orr	w0, w1, #0x3
  400cbc:	b	400c10 <loop+0x30>
  400cc0:	add	w1, w0, #0x4
  400cc4:	add	w2, w2, #0x1
  400cc8:	orr	w0, w1, #0x4
  400ccc:	b	400c10 <loop+0x30>
  400cd0:	add	w5, w5, #0x1
  400cd4:	cmp	w5, w7
  400cd8:	b.ne	400bf4 <loop+0x14>  // b.any
  400cdc:	mov	w0, #0x0                   	// #0
  400ce0:	ret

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

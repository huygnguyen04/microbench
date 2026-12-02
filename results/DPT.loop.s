0000000000400be0 <loop>:
  400be0:	cmp	w0, #0x3
  400be4:	b.gt	400c74 <loop+0x94>
  400be8:	stp	x29, x30, [sp, #-64]!
  400bec:	mov	x29, sp
  400bf0:	str	x23, [sp, #48]
  400bf4:	sxtw	x23, w0
  400bf8:	stp	x21, x22, [sp, #32]
  400bfc:	adrp	x21, 4b2000 <arrB+0x530>
  400c00:	mov	x22, x23
  400c04:	add	x21, x21, #0xad0
  400c08:	stp	x19, x20, [sp, #16]
  400c0c:	str	d15, [sp, #56]
  400c10:	mov	x19, x23
  400c14:	nop
  400c18:	nop
  400c1c:	nop
  400c20:	lsl	x20, x19, #2
  400c24:	add	x19, x19, #0x1
  400c28:	ldr	s0, [x21, x20]
  400c2c:	fcvt	d0, s0
  400c30:	bl	400c80 <__sin>
  400c34:	fcvt	s0, d0
  400c38:	str	s0, [x21, x20]
  400c3c:	cmp	w19, #0x3ff
  400c40:	b.le	400c20 <loop+0x40>
  400c44:	ldr	s31, [x21, #4092]
  400c48:	add	w22, w22, #0x1
  400c4c:	fadd	s15, s15, s31
  400c50:	cmp	w22, #0x4
  400c54:	b.ne	400c10 <loop+0x30>  // b.any
  400c58:	ldr	x23, [sp, #48]
  400c5c:	fmov	s0, s15
  400c60:	ldr	d15, [sp, #56]
  400c64:	ldp	x19, x20, [sp, #16]
  400c68:	ldp	x21, x22, [sp, #32]
  400c6c:	ldp	x29, x30, [sp], #64
  400c70:	ret
  400c74:	fmov	s0, s15
  400c78:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	402e4c <_setjmp>
bl	400be0 <loop>
bl	402f40 <__libc_longjmp>
bl	427b40 <__ioctl>
bl	427b40 <__ioctl>
bl	400be0 <loop>
bl	427b40 <__ioctl>
bl	426f80 <__libc_read>
bl	427d80 <syscall>
bl	4048e0 <_IO_printf>
bl	4048e0 <_IO_printf>
bl	414740 <_IO_puts>
bl	4140c0 <_IO_fflush>
bl	400920 <m1roi_fail>
bl	414460 <_IO_fwrite>
bl	400948 <m1roi_open>

0000000000400be0 <loop>:
  400be0:	cmp	w0, #0xf
  400be4:	b.gt	400c64 <loop+0x84>
  400be8:	stp	x29, x30, [sp, #-64]!
  400bec:	mov	x29, sp
  400bf0:	stp	x19, x20, [sp, #16]
  400bf4:	adrp	x20, 4b1000 <_dl_main_map+0x90>
  400bf8:	add	x20, x20, #0x900
  400bfc:	stp	x21, x22, [sp, #32]
  400c00:	sxtw	x22, w0
  400c04:	mov	x21, x22
  400c08:	add	x20, x20, #0x90
  400c0c:	str	d15, [sp, #48]
  400c10:	mov	x19, x22
  400c14:	nop
  400c18:	nop
  400c1c:	nop
  400c20:	ldr	d0, [x20, x19, lsl #3]
  400c24:	bl	400c80 <__sin>
  400c28:	str	d0, [x20, x19, lsl #3]
  400c2c:	add	x19, x19, #0x1
  400c30:	cmp	w19, #0x7f
  400c34:	b.le	400c20 <loop+0x40>
  400c38:	ldr	d31, [x20, #1016]
  400c3c:	add	w21, w21, #0x1
  400c40:	fadd	d15, d15, d31
  400c44:	cmp	w21, #0x10
  400c48:	b.ne	400c10 <loop+0x30>  // b.any
  400c4c:	fmov	d0, d15
  400c50:	ldr	d15, [sp, #48]
  400c54:	ldp	x19, x20, [sp, #16]
  400c58:	ldp	x21, x22, [sp, #32]
  400c5c:	ldp	x29, x30, [sp], #64
  400c60:	ret
  400c64:	fmov	d0, d15
  400c68:	ret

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

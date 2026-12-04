0000000000400c20 <loop>:
  400c20:	cmp	w0, #0xf
  400c24:	b.gt	400ca4 <loop+0x84>
  400c28:	stp	x29, x30, [sp, #-64]!
  400c2c:	mov	x29, sp
  400c30:	stp	x19, x20, [sp, #16]
  400c34:	adrp	x20, 4b1000 <_dl_main_map+0x90>
  400c38:	add	x20, x20, #0x900
  400c3c:	stp	x21, x22, [sp, #32]
  400c40:	sxtw	x22, w0
  400c44:	mov	x21, x22
  400c48:	add	x20, x20, #0x1d0
  400c4c:	str	d15, [sp, #48]
  400c50:	mov	x19, x22
  400c54:	nop
  400c58:	nop
  400c5c:	nop
  400c60:	ldr	d0, [x20, x19, lsl #3]
  400c64:	bl	400cc0 <__sin>
  400c68:	str	d0, [x20, x19, lsl #3]
  400c6c:	add	x19, x19, #0x1
  400c70:	cmp	w19, #0x7f
  400c74:	b.le	400c60 <loop+0x40>
  400c78:	ldr	d31, [x20, #1016]
  400c7c:	add	w21, w21, #0x1
  400c80:	fadd	d15, d15, d31
  400c84:	cmp	w21, #0x10
  400c88:	b.ne	400c50 <loop+0x30>  // b.any
  400c8c:	fmov	d0, d15
  400c90:	ldr	d15, [sp, #48]
  400c94:	ldp	x19, x20, [sp, #16]
  400c98:	ldp	x21, x22, [sp, #32]
  400c9c:	ldp	x29, x30, [sp], #64
  400ca0:	ret
  400ca4:	fmov	d0, d15
  400ca8:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	402e8c <_setjmp>
bl	427b80 <__ioctl>
bl	427b80 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

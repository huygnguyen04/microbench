0000000000400c20 <loop>:
  400c20:	cmp	w0, #0x3
  400c24:	b.gt	400cb4 <loop+0x94>
  400c28:	stp	x29, x30, [sp, #-64]!
  400c2c:	mov	x29, sp
  400c30:	str	x23, [sp, #48]
  400c34:	sxtw	x23, w0
  400c38:	stp	x21, x22, [sp, #32]
  400c3c:	adrp	x21, 4b2000 <arrB+0x530>
  400c40:	mov	x22, x23
  400c44:	add	x21, x21, #0xad0
  400c48:	stp	x19, x20, [sp, #16]
  400c4c:	str	d15, [sp, #56]
  400c50:	mov	x19, x23
  400c54:	nop
  400c58:	nop
  400c5c:	nop
  400c60:	lsl	x20, x19, #2
  400c64:	add	x19, x19, #0x1
  400c68:	ldr	s0, [x21, x20]
  400c6c:	fcvt	d0, s0
  400c70:	bl	400cc0 <__sin>
  400c74:	fcvt	s0, d0
  400c78:	str	s0, [x21, x20]
  400c7c:	cmp	w19, #0x3ff
  400c80:	b.le	400c60 <loop+0x40>
  400c84:	ldr	s31, [x21, #4092]
  400c88:	add	w22, w22, #0x1
  400c8c:	fadd	s15, s15, s31
  400c90:	cmp	w22, #0x4
  400c94:	b.ne	400c50 <loop+0x30>  // b.any
  400c98:	ldr	x23, [sp, #48]
  400c9c:	fmov	s0, s15
  400ca0:	ldr	d15, [sp, #56]
  400ca4:	ldp	x19, x20, [sp, #16]
  400ca8:	ldp	x21, x22, [sp, #32]
  400cac:	ldp	x29, x30, [sp], #64
  400cb0:	ret
  400cb4:	fmov	s0, s15
  400cb8:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	402e8c <_setjmp>
bl	427b80 <__ioctl>
bl	427b80 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

0000000000400ce0 <loop>:
  400ce0:	cmp	w0, #0xf
  400ce4:	b.gt	400d6c <loop+0x8c>
  400ce8:	stp	x29, x30, [sp, #-64]!
  400cec:	mov	x29, sp
  400cf0:	stp	x19, x20, [sp, #16]
  400cf4:	adrp	x20, 4b1000 <_dl_main_map+0x80>
  400cf8:	add	x20, x20, #0x910
  400cfc:	str	x23, [sp, #48]
  400d00:	sxtw	x23, w0
  400d04:	stp	x21, x22, [sp, #32]
  400d08:	add	x21, x20, #0x1d0
  400d0c:	mov	x22, x23
  400d10:	add	x20, x20, #0x5d0
  400d14:	str	d15, [sp, #56]
  400d18:	nop
  400d1c:	nop
  400d20:	mov	x19, x23
  400d24:	ldr	d0, [x21, x19, lsl #3]
  400d28:	bl	400d80 <__sin>
  400d2c:	str	d0, [x20, x19, lsl #3]
  400d30:	add	x19, x19, #0x1
  400d34:	cmp	w19, #0x7f
  400d38:	b.le	400d24 <loop+0x44>
  400d3c:	ldr	d31, [x20, #1016]
  400d40:	add	w22, w22, #0x1
  400d44:	fadd	d15, d15, d31
  400d48:	cmp	w22, #0x10
  400d4c:	b.ne	400d20 <loop+0x40>  // b.any
  400d50:	ldr	x23, [sp, #48]
  400d54:	fmov	d0, d15
  400d58:	ldr	d15, [sp, #56]
  400d5c:	ldp	x19, x20, [sp, #16]
  400d60:	ldp	x21, x22, [sp, #32]
  400d64:	ldp	x29, x30, [sp], #64
  400d68:	ret
  400d6c:	fmov	d0, d15
  400d70:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4002c0 <.plt+0x30>
bl	402f4c <_setjmp>
bl	427c40 <__ioctl>
bl	427c40 <__ioctl>
bl	400ce0 <loop>
bl	400b60 <m1_roi_end>
bl	4008c8 <m1roi_open>

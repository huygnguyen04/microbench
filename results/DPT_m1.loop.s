0000000000400ce0 <loop>:
  400ce0:	cmp	w0, #0x3
  400ce4:	b.gt	400d78 <loop+0x98>
  400ce8:	stp	x29, x30, [sp, #-80]!
  400cec:	mov	x29, sp
  400cf0:	stp	x23, x24, [sp, #48]
  400cf4:	sxtw	x24, w0
  400cf8:	mov	x23, x24
  400cfc:	stp	x21, x22, [sp, #32]
  400d00:	adrp	x22, 4b2000 <arrB+0x520>
  400d04:	adrp	x21, 4b1000 <_dl_main_map+0x80>
  400d08:	add	x22, x22, #0xae0
  400d0c:	add	x21, x21, #0xae0
  400d10:	stp	x19, x20, [sp, #16]
  400d14:	str	d15, [sp, #64]
  400d18:	nop
  400d1c:	nop
  400d20:	mov	x19, x24
  400d24:	lsl	x20, x19, #2
  400d28:	add	x19, x19, #0x1
  400d2c:	ldr	s0, [x22, x20]
  400d30:	fcvt	d0, s0
  400d34:	bl	400d80 <__sin>
  400d38:	fcvt	s0, d0
  400d3c:	str	s0, [x21, x20]
  400d40:	cmp	w19, #0x3ff
  400d44:	b.le	400d24 <loop+0x44>
  400d48:	ldr	s31, [x21, #4092]
  400d4c:	add	w23, w23, #0x1
  400d50:	fadd	s15, s15, s31
  400d54:	cmp	w23, #0x4
  400d58:	b.ne	400d20 <loop+0x40>  // b.any
  400d5c:	fmov	s0, s15
  400d60:	ldr	d15, [sp, #64]
  400d64:	ldp	x19, x20, [sp, #16]
  400d68:	ldp	x21, x22, [sp, #32]
  400d6c:	ldp	x23, x24, [sp, #48]
  400d70:	ldp	x29, x30, [sp], #80
  400d74:	ret
  400d78:	fmov	s0, s15
  400d7c:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4002c0 <.plt+0x30>
bl	402f4c <_setjmp>
bl	427c40 <__ioctl>
bl	427c40 <__ioctl>
bl	400ce0 <loop>
bl	400b60 <m1_roi_end>
bl	4008c8 <m1roi_open>

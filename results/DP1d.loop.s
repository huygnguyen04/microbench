0000000000400be0 <loop>:
  400be0:	cmp	w0, #0x3
  400be4:	b.gt	400c58 <loop+0x78>
  400be8:	adrp	x1, 476000 <__PRETTY_FUNCTION__.0+0xf0>
  400bec:	adrp	x3, 4c1000 <arrB+0xf530>
  400bf0:	adrp	x4, 4b1000 <_dl_main_map+0x90>
  400bf4:	adrp	x6, 4c9000 <arrA+0x7830>
  400bf8:	add	x3, x3, #0x7d0
  400bfc:	add	x4, x4, #0xad0
  400c00:	add	x6, x6, #0x7d0
  400c04:	sxtw	x7, w0
  400c08:	ldr	d31, [x1, #120]
  400c0c:	mov	w5, #0x1f9f                	// #8095
  400c10:	mov	x1, x7
  400c14:	nop
  400c18:	nop
  400c1c:	nop
  400c20:	lsl	x2, x1, #3
  400c24:	add	x1, x1, #0x1
  400c28:	ldr	d30, [x3, x2]
  400c2c:	ldr	d1, [x4, x2]
  400c30:	fmul	d30, d30, d31
  400c34:	fadd	d1, d30, d1
  400c38:	str	d1, [x3, x2]
  400c3c:	cmp	w1, w5
  400c40:	b.le	400c20 <loop+0x40>
  400c44:	ldr	d29, [x6, #31992]
  400c48:	add	w0, w0, #0x1
  400c4c:	fadd	d0, d0, d29
  400c50:	cmp	w0, #0x4
  400c54:	b.ne	400c10 <loop+0x30>  // b.any
  400c58:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40160c <_setjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400be0 <loop>
bl	400a60 <m1_roi_end>
bl	400808 <m1roi_open>

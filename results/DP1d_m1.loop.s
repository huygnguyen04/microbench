0000000000400be0 <loop>:
  400be0:	cmp	w0, #0xf
  400be4:	b.gt	400c40 <loop+0x60>
  400be8:	adrp	x1, 476000 <__PRETTY_FUNCTION__.0+0xf0>
  400bec:	adrp	x3, 4b5000 <arrB+0x3530>
  400bf0:	adrp	x4, 4b1000 <_dl_main_map+0x90>
  400bf4:	add	x3, x3, #0xad0
  400bf8:	add	x4, x4, #0xad0
  400bfc:	sxtw	x5, w0
  400c00:	ldr	d31, [x1, #120]
  400c04:	mov	x1, x5
  400c08:	lsl	x2, x1, #3
  400c0c:	add	x1, x1, #0x1
  400c10:	ldr	d30, [x3, x2]
  400c14:	ldr	d1, [x4, x2]
  400c18:	fmul	d30, d30, d31
  400c1c:	fadd	d1, d30, d1
  400c20:	str	d1, [x3, x2]
  400c24:	cmp	w1, #0x7ff
  400c28:	b.le	400c08 <loop+0x28>
  400c2c:	ldr	d29, [x3, #16376]
  400c30:	add	w0, w0, #0x1
  400c34:	fadd	d0, d0, d29
  400c38:	cmp	w0, #0x10
  400c3c:	b.ne	400c04 <loop+0x24>  // b.any
  400c40:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	40160c <_setjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400be0 <loop>
bl	400a60 <m1_roi_end>
bl	400808 <m1roi_open>

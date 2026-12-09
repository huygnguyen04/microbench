0000000000400be0 <loop>:
  400be0:	cmp	w0, #0x1
  400be4:	b.gt	400c5c <loop+0x7c>
  400be8:	adrp	x3, 4b9000 <arrB+0x7530>
  400bec:	adrp	x4, 4b1000 <_dl_main_map+0x90>
  400bf0:	adrp	x6, 4bd000 <arrA+0x3530>
  400bf4:	mov	w1, #0xcccd                	// #52429
  400bf8:	add	x3, x3, #0xad0
  400bfc:	add	x4, x4, #0xad0
  400c00:	add	x6, x6, #0xad0
  400c04:	sxtw	x7, w0
  400c08:	movk	w1, #0x404c, lsl #16
  400c0c:	mov	w5, #0x1fff                	// #8191
  400c10:	fmov	s29, w1
  400c14:	nop
  400c18:	nop
  400c1c:	nop
  400c20:	mov	x1, x7
  400c24:	lsl	x2, x1, #2
  400c28:	add	x1, x1, #0x1
  400c2c:	ldr	s31, [x3, x2]
  400c30:	ldr	s30, [x4, x2]
  400c34:	fmul	s31, s31, s29
  400c38:	fadd	s31, s31, s30
  400c3c:	str	s31, [x3, x2]
  400c40:	cmp	w1, w5
  400c44:	b.le	400c24 <loop+0x44>
  400c48:	ldr	s31, [x6, #16380]
  400c4c:	add	w0, w0, #0x1
  400c50:	fadd	s0, s0, s31
  400c54:	cmp	w0, #0x2
  400c58:	b.ne	400c20 <loop+0x40>  // b.any
  400c5c:	ret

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

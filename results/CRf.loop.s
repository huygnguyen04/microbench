0000000000400c88 <loop>:
  400c88:	stp	x29, x30, [sp, #-16]!
  400c8c:	mov	w1, #0x0                   	// #0
  400c90:	mov	w2, #0x0                   	// #0
  400c94:	mov	x29, sp
  400c98:	nop
  400c9c:	nop
  400ca0:	mov	w0, w1
  400ca4:	add	w1, w1, #0x1
  400ca8:	bl	400c20 <fib>
  400cac:	add	w2, w2, w0
  400cb0:	cmp	w1, #0x12
  400cb4:	b.ne	400ca0 <loop+0x18>  // b.any
  400cb8:	mov	w0, w2
  400cbc:	ldp	x29, x30, [sp], #16
  400cc0:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40168c <_setjmp>
bl	426380 <__ioctl>
bl	426380 <__ioctl>
bl	400c88 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

0000000000400ca0 <loop>:
  400ca0:	stp	x29, x30, [sp, #-16]!
  400ca4:	mov	w1, #0x0                   	// #0
  400ca8:	mov	w2, #0x0                   	// #0
  400cac:	mov	x29, sp
  400cb0:	mov	w0, w1
  400cb4:	add	w1, w1, #0x8
  400cb8:	bl	400c20 <rec>
  400cbc:	add	w2, w2, w0
  400cc0:	cmp	w1, #0xa0
  400cc4:	b.ne	400cb0 <loop+0x10>  // b.any
  400cc8:	mov	w0, w2
  400ccc:	ldp	x29, x30, [sp], #16
  400cd0:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40168c <_setjmp>
bl	426380 <__ioctl>
bl	426380 <__ioctl>
bl	400ca0 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

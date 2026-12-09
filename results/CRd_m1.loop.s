0000000000400cc0 <loop>:
  400cc0:	stp	x29, x30, [sp, #-16]!
  400cc4:	mov	w1, #0x0                   	// #0
  400cc8:	mov	w2, #0x0                   	// #0
  400ccc:	mov	x29, sp
  400cd0:	mov	w0, w1
  400cd4:	add	w1, w1, #0x19
  400cd8:	bl	400c40 <rec>
  400cdc:	add	w2, w2, w0
  400ce0:	cmp	w1, #0x401
  400ce4:	b.ne	400cd0 <loop+0x10>  // b.any
  400ce8:	mov	w0, w2
  400cec:	ldp	x29, x30, [sp], #16
  400cf0:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4007e0 <touch_stack>
bl	40168c <_setjmp>
bl	426380 <__ioctl>
bl	426380 <__ioctl>
bl	400cc0 <loop>
bl	400ac0 <m1_roi_end>
bl	40082c <m1roi_open>

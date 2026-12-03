0000000000400c20 <loop>:
  400c20:	adrp	x4, 4b1000 <_dl_main_map+0x90>
  400c24:	add	x4, x4, #0xad0
  400c28:	mov	w3, #0x1000                	// #4096
  400c2c:	mov	w1, #0xace1                	// #44257
  400c30:	mov	w5, #0xb400                	// #46080
  400c34:	nop
  400c38:	nop
  400c3c:	nop
  400c40:	sbfx	x2, x1, #0, #1
  400c44:	subs	w3, w3, #0x1
  400c48:	and	w2, w2, w5
  400c4c:	eor	w1, w2, w1, lsr #1
  400c50:	ubfiz	x2, x1, #4, #31
  400c54:	str	w1, [x4, x2]
  400c58:	b.ne	400c40 <loop+0x20>  // b.any
  400c5c:	sbfiz	x0, x0, #4, #32
  400c60:	ldr	w0, [x4, x0]
  400c64:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40160c <_setjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

0000000000400c20 <loop>:
  400c20:	mov	w0, #0xace1                	// #44257
  400c24:	adrp	x2, 4b1000 <_dl_main_map+0x90>
  400c28:	mov	w4, w0
  400c2c:	add	x2, x2, #0xad0
  400c30:	mov	w3, #0xb400                	// #46080
  400c34:	nop
  400c38:	nop
  400c3c:	nop
  400c40:	sbfx	x1, x0, #0, #1
  400c44:	and	w1, w1, w3
  400c48:	eor	w0, w1, w0, lsr #1
  400c4c:	ubfiz	x1, x0, #4, #31
  400c50:	ldr	w1, [x2, x1]
  400c54:	add	w0, w1, w0
  400c58:	cmp	w0, w4
  400c5c:	b.ne	400c40 <loop+0x20>  // b.any
  400c60:	mov	w0, #0x0                   	// #0
  400c64:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4002c0 <.plt+0x30>
bl	40160c <_setjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

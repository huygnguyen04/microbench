0000000000400c20 <loop>:
  400c20:	adrp	x5, 4b1000 <_dl_main_map+0x90>
  400c24:	add	x5, x5, #0xad0
  400c28:	mov	w0, #0x0                   	// #0
  400c2c:	mov	w3, #0x8000                	// #32768
  400c30:	mov	w2, #0xace1                	// #44257
  400c34:	mov	w7, #0xb400                	// #46080
  400c38:	nop
  400c3c:	nop
  400c40:	sbfx	x1, x2, #0, #1
  400c44:	subs	w3, w3, #0x1
  400c48:	and	w1, w1, w7
  400c4c:	eor	w2, w1, w2, lsr #1
  400c50:	ubfiz	x1, x2, #4, #31
  400c54:	add	x4, x5, x1
  400c58:	ldr	w1, [x5, x1]
  400c5c:	ldp	w6, w4, [x4, #4]
  400c60:	add	w1, w1, w6
  400c64:	add	w1, w1, w4
  400c68:	add	w0, w0, w1
  400c6c:	b.ne	400c40 <loop+0x20>  // b.any
  400c70:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40160c <_setjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

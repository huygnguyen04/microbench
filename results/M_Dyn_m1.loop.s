0000000000400c20 <loop>:
  400c20:	adrp	x6, 4b2000 <arr2+0x480>
  400c24:	add	x6, x6, #0xb80
  400c28:	mov	w3, #0x143                 	// #323
  400c2c:	mov	w2, #0xace1                	// #44257
  400c30:	mov	w1, #0x2                   	// #2
  400c34:	mov	w0, #0x1                   	// #1
  400c38:	mov	w7, #0xb400                	// #46080
  400c3c:	mov	w8, #0x1002                	// #4098
  400c40:	sbfx	x5, x2, #0, #1
  400c44:	sbfx	x4, x3, #0, #1
  400c48:	and	w5, w5, w7
  400c4c:	and	w4, w4, w7
  400c50:	eor	w2, w5, w2, lsr #1
  400c54:	eor	w3, w4, w3, lsr #1
  400c58:	add	w1, w1, #0x1
  400c5c:	ubfiz	x4, x2, #5, #5
  400c60:	ubfiz	x5, x3, #5, #5
  400c64:	ldr	w4, [x6, x4, lsl #2]
  400c68:	str	w1, [x6, x5, lsl #2]
  400c6c:	add	w0, w0, w4
  400c70:	cmp	w1, w8
  400c74:	b.ne	400c40 <loop+0x20>  // b.any
  400c78:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	40160c <_setjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

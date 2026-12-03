0000000000400c20 <loop>:
  400c20:	cmp	w0, #0xfff
  400c24:	b.gt	400c94 <loop+0x74>
  400c28:	mov	w6, #0x7                   	// #7
  400c2c:	mov	w2, #0x2                   	// #2
  400c30:	mov	w4, #0x15                  	// #21
  400c34:	mov	w3, #0x3                   	// #3
  400c38:	mov	w5, #0x59                  	// #89
  400c3c:	mov	w1, #0x1                   	// #1
  400c40:	add	w1, w1, w0
  400c44:	add	w5, w5, w0
  400c48:	add	w3, w3, w0
  400c4c:	add	w4, w4, w0
  400c50:	add	w2, w2, w0
  400c54:	add	w6, w6, w0
  400c58:	add	w0, w0, #0x1
  400c5c:	cmp	w0, #0x1, lsl #12
  400c60:	b.ne	400c40 <loop+0x20>  // b.any
  400c64:	add	w7, w1, w5
  400c68:	add	w8, w6, w2, lsl #1
  400c6c:	add	w7, w7, w3
  400c70:	add	w2, w7, w4
  400c74:	add	w2, w8, w2
  400c78:	madd	w1, w1, w3, w2
  400c7c:	add	w1, w1, w5
  400c80:	add	w1, w1, w3
  400c84:	add	w1, w1, w4
  400c88:	add	w0, w8, w1
  400c8c:	add	w0, w0, w3
  400c90:	ret
  400c94:	mov	w0, #0xff                  	// #255
  400c98:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40164c <_setjmp>
bl	426340 <__ioctl>
bl	426340 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

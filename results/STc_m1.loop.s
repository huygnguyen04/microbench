0000000000400c20 <loop>:
  400c20:	sxtw	x4, w0
  400c24:	mov	w6, #0x7ff                 	// #2047
  400c28:	adrp	x2, 4b1000 <_dl_main_map+0x90>
  400c2c:	sub	w6, w6, w4
  400c30:	add	x2, x2, #0xac0
  400c34:	mov	w5, #0x10                  	// #16
  400c38:	mov	w0, #0x0                   	// #0
  400c3c:	cmp	w4, #0x3ff
  400c40:	b.le	400c68 <loop+0x48>
  400c44:	ldr	w1, [x2, w6, sxtw #2]
  400c48:	subs	w5, w5, #0x1
  400c4c:	add	w0, w0, w1
  400c50:	b.ne	400c3c <loop+0x1c>  // b.any
  400c54:	ret
  400c58:	ldr	w1, [x2, w6, sxtw #2]
  400c5c:	subs	w5, w5, #0x1
  400c60:	add	w0, w0, w1
  400c64:	b.eq	400c54 <loop+0x34>  // b.none
  400c68:	mvn	w3, w4
  400c6c:	add	x1, x4, #0x1
  400c70:	str	w4, [x2, x4, lsl #2]
  400c74:	and	w3, w3, #0x7
  400c78:	cmp	w1, #0x3ff
  400c7c:	b.gt	400c58 <loop+0x38>
  400c80:	cbz	w3, 400cf4 <loop+0xd4>
  400c84:	cmp	w3, #0x1
  400c88:	b.eq	400ce4 <loop+0xc4>  // b.none
  400c8c:	cmp	w3, #0x2
  400c90:	b.eq	400cdc <loop+0xbc>  // b.none
  400c94:	cmp	w3, #0x3
  400c98:	b.eq	400cd4 <loop+0xb4>  // b.none
  400c9c:	cmp	w3, #0x4
  400ca0:	b.eq	400ccc <loop+0xac>  // b.none
  400ca4:	cmp	w3, #0x5
  400ca8:	b.eq	400cc4 <loop+0xa4>  // b.none
  400cac:	cmp	w3, #0x6
  400cb0:	b.eq	400cbc <loop+0x9c>  // b.none
  400cb4:	str	w1, [x2, x1, lsl #2]
  400cb8:	add	x1, x1, #0x1
  400cbc:	str	w1, [x2, x1, lsl #2]
  400cc0:	add	x1, x1, #0x1
  400cc4:	str	w1, [x2, x1, lsl #2]
  400cc8:	add	x1, x1, #0x1
  400ccc:	str	w1, [x2, x1, lsl #2]
  400cd0:	add	x1, x1, #0x1
  400cd4:	str	w1, [x2, x1, lsl #2]
  400cd8:	add	x1, x1, #0x1
  400cdc:	str	w1, [x2, x1, lsl #2]
  400ce0:	add	x1, x1, #0x1
  400ce4:	str	w1, [x2, x1, lsl #2]
  400ce8:	add	x1, x1, #0x1
  400cec:	cmp	w1, #0x3ff
  400cf0:	b.gt	400c58 <loop+0x38>
  400cf4:	add	x3, x1, #0x1
  400cf8:	str	w1, [x2, x1, lsl #2]
  400cfc:	add	x1, x1, #0x2
  400d00:	str	w3, [x2, x3, lsl #2]
  400d04:	str	w1, [x2, x1, lsl #2]
  400d08:	add	x1, x3, #0x2
  400d0c:	str	w1, [x2, x1, lsl #2]
  400d10:	add	x1, x3, #0x3
  400d14:	str	w1, [x2, x1, lsl #2]
  400d18:	add	x1, x3, #0x4
  400d1c:	str	w1, [x2, x1, lsl #2]
  400d20:	add	x1, x3, #0x5
  400d24:	str	w1, [x2, x1, lsl #2]
  400d28:	add	x1, x3, #0x6
  400d2c:	str	w1, [x2, x1, lsl #2]
  400d30:	add	x1, x3, #0x7
  400d34:	cmp	w1, #0x3ff
  400d38:	b.le	400cf4 <loop+0xd4>
  400d3c:	ldr	w1, [x2, w6, sxtw #2]
  400d40:	subs	w5, w5, #0x1
  400d44:	add	w0, w0, w1
  400d48:	b.ne	400c68 <loop+0x48>  // b.any
  400d4c:	b	400c54 <loop+0x34>

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4002c0 <.plt+0x30>
bl	40170c <_setjmp>
bl	426400 <__ioctl>
bl	426400 <__ioctl>
bl	400c20 <loop>
bl	400aa8 <m1_roi_end>
bl	400808 <m1roi_open>

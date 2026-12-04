0000000000400c20 <loop>:
  400c20:	cmp	w0, #0x1f
  400c24:	b.gt	400d3c <loop+0x11c>
  400c28:	stp	x29, x30, [sp, #-48]!
  400c2c:	adrp	x15, 4b1000 <_dl_main_map+0x90>
  400c30:	add	x15, x15, #0xb80
  400c34:	mov	x29, sp
  400c38:	add	x15, x15, w0, sxtw #2
  400c3c:	sxtw	x11, w0
  400c40:	add	w30, w0, #0x1e0
  400c44:	add	w18, w0, #0x280
  400c48:	add	w17, w0, #0x320
  400c4c:	add	w16, w0, #0x3c0
  400c50:	add	w14, w0, #0x460
  400c54:	mov	x13, #0x1400                	// #5120
  400c58:	mov	w12, #0x4ffff               	// #327679
  400c5c:	stp	x19, x20, [sp, #16]
  400c60:	add	w20, w0, #0xa0
  400c64:	add	w19, w0, #0x140
  400c68:	mov	w0, #0x0                   	// #0
  400c6c:	str	x21, [sp, #32]
  400c70:	sxtw	x10, w20
  400c74:	sxtw	x9, w19
  400c78:	sxtw	x8, w30
  400c7c:	sxtw	x7, w18
  400c80:	sxtw	x6, w17
  400c84:	sxtw	x5, w16
  400c88:	sxtw	x4, w14
  400c8c:	sub	x10, x10, x11
  400c90:	sub	x9, x9, x11
  400c94:	sub	x8, x8, x11
  400c98:	sub	x7, x7, x11
  400c9c:	sub	x6, x6, x11
  400ca0:	sub	x5, x5, x11
  400ca4:	sub	x4, x4, x11
  400ca8:	mov	w3, w11
  400cac:	mov	x2, x15
  400cb0:	ldr	w1, [x2]
  400cb4:	add	w3, w3, #0x500
  400cb8:	ldr	w21, [x2, x9, lsl #2]
  400cbc:	add	w0, w0, w1
  400cc0:	ldr	w1, [x2, x10, lsl #2]
  400cc4:	add	w0, w0, w1
  400cc8:	ldr	w1, [x2, x7, lsl #2]
  400ccc:	add	w0, w0, w21
  400cd0:	ldr	w21, [x2, x8, lsl #2]
  400cd4:	add	w0, w0, w21
  400cd8:	ldr	w21, [x2, x6, lsl #2]
  400cdc:	add	w0, w0, w1
  400ce0:	ldr	w1, [x2, x4, lsl #2]
  400ce4:	add	w0, w0, w21
  400ce8:	ldr	w21, [x2, x5, lsl #2]
  400cec:	add	x2, x2, x13
  400cf0:	add	w0, w0, w21
  400cf4:	add	w0, w0, w1
  400cf8:	cmp	w3, w12
  400cfc:	b.le	400cb0 <loop+0x90>
  400d00:	add	x11, x11, #0x1
  400d04:	add	x15, x15, #0x4
  400d08:	add	w20, w20, #0x1
  400d0c:	add	w19, w19, #0x1
  400d10:	add	w30, w30, #0x1
  400d14:	add	w18, w18, #0x1
  400d18:	add	w17, w17, #0x1
  400d1c:	add	w16, w16, #0x1
  400d20:	add	w14, w14, #0x1
  400d24:	cmp	w11, #0x1f
  400d28:	b.le	400c70 <loop+0x50>
  400d2c:	ldr	x21, [sp, #32]
  400d30:	ldp	x19, x20, [sp, #16]
  400d34:	ldp	x29, x30, [sp], #48
  400d38:	ret
  400d3c:	mov	w0, #0x0                   	// #0
  400d40:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4002c0 <.plt+0x30>
bl	40170c <_setjmp>
bl	426400 <__ioctl>
bl	426400 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

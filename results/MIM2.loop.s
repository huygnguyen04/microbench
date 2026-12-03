0000000000400c20 <loop>:
  400c20:	cmp	w0, #0x1f
  400c24:	b.gt	400d54 <loop+0x134>
  400c28:	stp	x29, x30, [sp, #-48]!
  400c2c:	adrp	x13, 4b1000 <_dl_main_map+0x90>
  400c30:	add	x13, x13, #0xad0
  400c34:	mov	x29, sp
  400c38:	add	x13, x13, w0, sxtw #2
  400c3c:	stp	x19, x20, [sp, #16]
  400c40:	adrp	x19, 4b2000 <arr+0x530>
  400c44:	add	x19, x19, #0xad0
  400c48:	sxtw	x11, w0
  400c4c:	add	w30, w0, #0x80
  400c50:	add	w18, w0, #0x100
  400c54:	add	w17, w0, #0x180
  400c58:	add	w16, w0, #0x200
  400c5c:	add	w15, w0, #0x201
  400c60:	add	w14, w0, #0x300
  400c64:	add	w12, w0, #0x301
  400c68:	mov	w20, #0x400                 	// #1024
  400c6c:	mov	w0, #0x0                   	// #0
  400c70:	stp	x21, x22, [sp, #32]
  400c74:	mov	w21, #0xffff                	// #65535
  400c78:	nop
  400c7c:	nop
  400c80:	sub	w3, w21, w11
  400c84:	sxtw	x10, w30
  400c88:	sxtw	x9, w18
  400c8c:	lsr	w3, w3, #10
  400c90:	sxtw	x8, w17
  400c94:	sxtw	x7, w16
  400c98:	sxtw	x6, w15
  400c9c:	sxtw	x5, w14
  400ca0:	sxtw	x4, w12
  400ca4:	umaddl	x3, w3, w20, x11
  400ca8:	sub	x10, x10, x11
  400cac:	sub	x9, x9, x11
  400cb0:	sub	x8, x8, x11
  400cb4:	sub	x7, x7, x11
  400cb8:	sub	x6, x6, x11
  400cbc:	sub	x5, x5, x11
  400cc0:	add	x3, x19, x3, lsl #2
  400cc4:	sub	x4, x4, x11
  400cc8:	mov	x2, x13
  400ccc:	ldr	w1, [x2]
  400cd0:	ldr	w22, [x2, x9, lsl #2]
  400cd4:	add	w0, w0, w1
  400cd8:	ldr	w1, [x2, x10, lsl #2]
  400cdc:	add	w0, w0, w1
  400ce0:	ldr	w1, [x2, x7, lsl #2]
  400ce4:	add	w0, w0, w22
  400ce8:	ldr	w22, [x2, x8, lsl #2]
  400cec:	add	w0, w0, w22
  400cf0:	ldr	w22, [x2, x6, lsl #2]
  400cf4:	add	w0, w0, w1
  400cf8:	ldr	w1, [x2, x4, lsl #2]
  400cfc:	add	w0, w0, w22
  400d00:	ldr	w22, [x2, x5, lsl #2]
  400d04:	add	x2, x2, #0x1, lsl #12
  400d08:	add	w0, w0, w22
  400d0c:	add	w0, w0, w1
  400d10:	cmp	x3, x2
  400d14:	b.ne	400ccc <loop+0xac>  // b.any
  400d18:	add	x11, x11, #0x1
  400d1c:	add	x13, x13, #0x4
  400d20:	add	w30, w30, #0x1
  400d24:	add	w18, w18, #0x1
  400d28:	add	w17, w17, #0x1
  400d2c:	add	w16, w16, #0x1
  400d30:	add	w15, w15, #0x1
  400d34:	add	w14, w14, #0x1
  400d38:	add	w12, w12, #0x1
  400d3c:	cmp	w11, #0x1f
  400d40:	b.le	400c80 <loop+0x60>
  400d44:	ldp	x19, x20, [sp, #16]
  400d48:	ldp	x21, x22, [sp, #32]
  400d4c:	ldp	x29, x30, [sp], #48
  400d50:	ret
  400d54:	mov	w0, #0x0                   	// #0
  400d58:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40170c <_setjmp>
bl	426400 <__ioctl>
bl	426400 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

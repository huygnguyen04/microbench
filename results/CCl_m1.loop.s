0000000000400de0 <loop>:
  400de0:	adrp	x2, 4b1000 <_dl_main_map+0x80>
  400de4:	add	x2, x2, #0x910
  400de8:	mov	w4, w0
  400dec:	adrp	x6, 4b1000 <_dl_main_map+0x80>
  400df0:	add	x6, x6, #0xaf0
  400df4:	mov	w5, #0x0                   	// #0
  400df8:	ldr	w1, [x2, #464]
  400dfc:	negs	w3, w1
  400e00:	and	w0, w1, #0x7
  400e04:	and	w3, w3, #0x7
  400e08:	add	w1, w1, #0x1
  400e0c:	csneg	w3, w0, w3, mi	// mi = first
  400e10:	str	w1, [x2, #464]
  400e14:	lsl	w3, w3, #11
  400e18:	add	x3, x6, w3, sxtw
  400e1c:	cmn	w4, #0xff
  400e20:	b.lt	400efc <loop+0x11c>  // b.tstop
  400e24:	add	w4, w4, #0xff
  400e28:	mov	w0, #0x0                   	// #0
  400e2c:	mov	x2, #0x0                   	// #0
  400e30:	b	400e8c <loop+0xac>
  400e34:	lsl	w0, w0, #2
  400e38:	add	x2, x2, #0x1
  400e3c:	add	w0, w0, #0x3
  400e40:	ubfiz	w0, w0, #2, #12
  400e44:	add	w0, w0, #0x3
  400e48:	ubfiz	w0, w0, #2, #12
  400e4c:	add	w0, w0, #0x3
  400e50:	ubfiz	w0, w0, #2, #12
  400e54:	add	w0, w0, #0x3
  400e58:	ubfiz	w0, w0, #2, #12
  400e5c:	add	w0, w0, #0x3
  400e60:	ubfiz	w0, w0, #2, #12
  400e64:	add	w0, w0, #0x3
  400e68:	ubfiz	w0, w0, #2, #12
  400e6c:	add	w0, w0, #0x3
  400e70:	ubfiz	w0, w0, #2, #12
  400e74:	add	w0, w0, #0x3
  400e78:	ubfiz	w0, w0, #2, #12
  400e7c:	add	w0, w0, #0x3
  400e80:	and	w0, w0, #0xfff
  400e84:	cmp	w4, w2
  400e88:	b.lt	400ee8 <loop+0x108>  // b.tstop
  400e8c:	ubfiz	w1, w0, #2, #12
  400e90:	ldrb	w6, [x3, x2]
  400e94:	add	w1, w1, #0x3
  400e98:	ubfiz	w1, w1, #2, #12
  400e9c:	add	w1, w1, #0x3
  400ea0:	cbnz	w6, 400e34 <loop+0x54>
  400ea4:	ubfiz	w0, w1, #2, #12
  400ea8:	add	x2, x2, #0x1
  400eac:	add	w0, w0, #0x3
  400eb0:	ubfiz	w0, w0, #2, #12
  400eb4:	add	w0, w0, #0x3
  400eb8:	ubfiz	w0, w0, #2, #12
  400ebc:	add	w0, w0, #0x3
  400ec0:	ubfiz	w0, w0, #2, #12
  400ec4:	add	w0, w0, #0x3
  400ec8:	ubfiz	w0, w0, #2, #12
  400ecc:	add	w0, w0, #0x3
  400ed0:	ubfiz	w0, w0, #2, #12
  400ed4:	add	w0, w0, #0x3
  400ed8:	ubfiz	w0, w0, #2, #12
  400edc:	add	w0, w0, #0x3
  400ee0:	cmp	w4, w2
  400ee4:	b.ge	400e8c <loop+0xac>  // b.tcont
  400ee8:	add	w5, w5, #0x100
  400eec:	add	x3, x3, #0x100
  400ef0:	cmp	w5, #0x800
  400ef4:	b.ne	400e2c <loop+0x4c>  // b.any
  400ef8:	ret
  400efc:	add	w5, w5, #0x100
  400f00:	add	x3, x3, #0x100
  400f04:	cmp	w5, #0x800
  400f08:	b.ne	400e1c <loop+0x3c>  // b.any
  400f0c:	mov	w0, #0x0                   	// #0
  400f10:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4018cc <_setjmp>
bl	4265c0 <__ioctl>
bl	4265c0 <__ioctl>
bl	400de0 <loop>
bl	400c60 <m1_roi_end>
bl	4009c8 <m1roi_open>

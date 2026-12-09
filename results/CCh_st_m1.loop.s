0000000000400de0 <loop>:
  400de0:	adrp	x3, 4b1000 <_dl_main_map+0x80>
  400de4:	add	x3, x3, #0x910
  400de8:	adrp	x5, 4b1000 <_dl_main_map+0x80>
  400dec:	add	x5, x5, #0xaf0
  400df0:	add	x8, x5, #0x2, lsl #12
  400df4:	ldr	w2, [x3, #464]
  400df8:	negs	w1, w2
  400dfc:	and	w4, w2, #0x7
  400e00:	and	w1, w1, #0x7
  400e04:	add	w2, w2, #0x1
  400e08:	csneg	w1, w4, w1, mi	// mi = first
  400e0c:	str	w2, [x3, #464]
  400e10:	lsl	w1, w1, #13
  400e14:	sxtw	x1, w1
  400e18:	add	x5, x1, x5
  400e1c:	add	x8, x8, x1
  400e20:	cmn	w0, #0xff
  400e24:	b.ge	400e4c <loop+0x6c>  // b.tcont
  400e28:	add	x5, x5, #0x100
  400e2c:	cmp	x5, x8
  400e30:	b.ne	400e20 <loop+0x40>  // b.any
  400e34:	adrp	x7, 4c1000 <randArr+0xf510>
  400e38:	add	x7, x7, #0xaf0
  400e3c:	mov	w1, #0x0                   	// #0
  400e40:	ldr	w0, [x7, w0, sxtw #2]
  400e44:	add	w0, w1, w0
  400e48:	ret
  400e4c:	adrp	x7, 4c1000 <randArr+0xf510>
  400e50:	add	w6, w0, #0xff
  400e54:	add	x7, x7, #0xaf0
  400e58:	mov	w1, #0x0                   	// #0
  400e5c:	nop
  400e60:	mov	x2, #0x0                   	// #0
  400e64:	b	400e7c <loop+0x9c>
  400e68:	add	w1, w1, #0x3
  400e6c:	str	w1, [x7, x2, lsl #2]
  400e70:	add	x2, x2, #0x1
  400e74:	cmp	w6, w2
  400e78:	b.lt	400ea0 <loop+0xc0>  // b.tstop
  400e7c:	ldrb	w4, [x5, x2]
  400e80:	add	w3, w1, w1, lsl #2
  400e84:	add	w3, w1, w3
  400e88:	lsl	w1, w1, #2
  400e8c:	cbnz	w4, 400e68 <loop+0x88>
  400e90:	add	x2, x2, #0x1
  400e94:	sub	w1, w3, #0x1
  400e98:	cmp	w6, w2
  400e9c:	b.ge	400e7c <loop+0x9c>  // b.tcont
  400ea0:	add	x5, x5, #0x100
  400ea4:	cmp	x8, x5
  400ea8:	b.ne	400e60 <loop+0x80>  // b.any
  400eac:	ldr	w0, [x7, w0, sxtw #2]
  400eb0:	add	w0, w1, w0
  400eb4:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4002c0 <.plt+0x30>
bl	40184c <_setjmp>
bl	426540 <__ioctl>
bl	426540 <__ioctl>
bl	400de0 <loop>
bl	400c60 <m1_roi_end>
bl	4009c8 <m1roi_open>

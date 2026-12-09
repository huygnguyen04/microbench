0000000000400de0 <loop>:
  400de0:	adrp	x1, 4b1000 <_dl_main_map+0x80>
  400de4:	add	x1, x1, #0x910
  400de8:	mov	w5, w0
  400dec:	adrp	x2, 4b1000 <_dl_main_map+0x80>
  400df0:	add	x2, x2, #0xaf0
  400df4:	mov	w6, #0x0                   	// #0
  400df8:	ldr	w0, [x1, #464]
  400dfc:	mov	w3, #0xffffc001            	// #-16383
  400e00:	negs	w4, w0
  400e04:	and	w7, w0, #0x7
  400e08:	and	w4, w4, #0x7
  400e0c:	add	w0, w0, #0x1
  400e10:	csneg	w4, w7, w4, mi	// mi = first
  400e14:	str	w0, [x1, #464]
  400e18:	lsl	w4, w4, #17
  400e1c:	add	x4, x2, w4, sxtw
  400e20:	cmp	w5, w3
  400e24:	b.lt	400e90 <loop+0xb0>  // b.tstop
  400e28:	mov	w1, #0x3fff                	// #16383
  400e2c:	add	w5, w5, w1
  400e30:	mov	w0, #0x0                   	// #0
  400e34:	nop
  400e38:	nop
  400e3c:	nop
  400e40:	mov	x2, #0x0                   	// #0
  400e44:	b	400e5c <loop+0x7c>
  400e48:	lsl	w0, w0, #2
  400e4c:	add	x2, x2, #0x1
  400e50:	add	w0, w0, #0x3
  400e54:	cmp	w5, w2
  400e58:	b.lt	400e7c <loop+0x9c>  // b.tstop
  400e5c:	ldrb	w3, [x4, x2]
  400e60:	add	w1, w0, w0, lsl #2
  400e64:	add	w1, w0, w1
  400e68:	cbnz	w3, 400e48 <loop+0x68>
  400e6c:	add	x2, x2, #0x1
  400e70:	sub	w0, w1, #0x1
  400e74:	cmp	w5, w2
  400e78:	b.ge	400e5c <loop+0x7c>  // b.tcont
  400e7c:	add	w6, w6, #0x4, lsl #12
  400e80:	add	x4, x4, #0x4, lsl #12
  400e84:	cmp	w6, #0x20, lsl #12
  400e88:	b.ne	400e40 <loop+0x60>  // b.any
  400e8c:	ret
  400e90:	add	w6, w6, #0x4, lsl #12
  400e94:	add	x4, x4, #0x4, lsl #12
  400e98:	cmp	w6, #0x20, lsl #12
  400e9c:	b.ne	400e20 <loop+0x40>  // b.any
  400ea0:	mov	w0, #0x0                   	// #0
  400ea4:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40184c <_setjmp>
bl	426540 <__ioctl>
bl	426540 <__ioctl>
bl	400de0 <loop>
bl	400c60 <m1_roi_end>
bl	4009c8 <m1roi_open>

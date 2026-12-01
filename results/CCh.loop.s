0000000000400b40 <loop>:
  400b40:	mov	w4, w0
  400b44:	mov	w6, #0x8                   	// #8
  400b48:	mov	w0, #0xffffc001            	// #-16383
  400b4c:	cmp	w4, w0
  400b50:	b.lt	400bb0 <loop+0x70>  // b.tstop
  400b54:	mov	w1, #0x3fff                	// #16383
  400b58:	adrp	x5, 4b0000 <.got.plt+0x18>
  400b5c:	add	w4, w4, w1
  400b60:	add	x5, x5, #0x50
  400b64:	mov	w0, #0x0                   	// #0
  400b68:	mov	x2, #0x0                   	// #0
  400b6c:	b	400b84 <loop+0x44>
  400b70:	lsl	w0, w0, #2
  400b74:	add	x2, x2, #0x1
  400b78:	add	w0, w0, #0x3
  400b7c:	cmp	w4, w2
  400b80:	b.lt	400ba4 <loop+0x64>  // b.tstop
  400b84:	ldrb	w3, [x5, x2]
  400b88:	add	w1, w0, w0, lsl #2
  400b8c:	add	w1, w0, w1
  400b90:	cbnz	w3, 400b70 <loop+0x30>
  400b94:	add	x2, x2, #0x1
  400b98:	sub	w0, w1, #0x1
  400b9c:	cmp	w4, w2
  400ba0:	b.ge	400b84 <loop+0x44>  // b.tcont
  400ba4:	subs	w6, w6, #0x1
  400ba8:	b.ne	400b68 <loop+0x28>  // b.any
  400bac:	ret
  400bb0:	subs	w6, w6, #0x1
  400bb4:	b.ne	400b4c <loop+0xc>  // b.any
  400bb8:	mov	w0, #0x0                   	// #0
  400bbc:	ret

Disassembly of section .fini:

== calls in main(), in order: loop must sit between m1_roi_begin and __ioctl ==
bl	4008c8 <m1_roi_begin>
bl	400b40 <loop>
bl	425940 <__ioctl>
bl	424d80 <__libc_read>
bl	425b80 <syscall>
bl	4027a0 <_IO_printf>
bl	4027a0 <_IO_printf>
bl	412600 <_IO_puts>
bl	411f80 <_IO_fflush>
bl	4008a0 <m1roi_fail>
bl	412320 <_IO_fwrite>

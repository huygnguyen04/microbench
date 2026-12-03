0000000000400c20 <loop>:
  400c20:	adrp	x2, 4b1000 <_dl_main_map+0x90>
  400c24:	add	x2, x2, #0xac0
  400c28:	mov	w5, w0
  400c2c:	mov	w4, #0x7ff                 	// #2047
  400c30:	mov	w3, #0x10                  	// #16
  400c34:	sub	w4, w4, w0
  400c38:	mov	w0, #0x0                   	// #0
  400c3c:	cmp	w5, #0x3ff
  400c40:	b.le	400c68 <loop+0x48>
  400c44:	ldr	w1, [x2, w4, sxtw #2]
  400c48:	subs	w3, w3, #0x1
  400c4c:	add	w0, w0, w1
  400c50:	b.ne	400c3c <loop+0x1c>  // b.any
  400c54:	ret
  400c58:	ldr	w1, [x2, w4, sxtw #2]
  400c5c:	subs	w3, w3, #0x1
  400c60:	add	w0, w0, w1
  400c64:	b.eq	400c54 <loop+0x34>  // b.none
  400c68:	sxtw	x1, w5
  400c6c:	str	w1, [x2, x1, lsl #2]
  400c70:	add	x1, x1, #0x1
  400c74:	cmp	w1, #0x3ff
  400c78:	b.le	400c6c <loop+0x4c>
  400c7c:	b	400c58 <loop+0x38>

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40160c <_setjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

0000000000400c20 <loop>:
  400c20:	adrp	x2, 4b1000 <_dl_main_map+0x90>
  400c24:	add	x2, x2, #0xad0
  400c28:	mov	x4, #0x0                   	// #0
  400c2c:	mov	w5, #0x0                   	// #0
  400c30:	mov	w3, #0x1ffff               	// #131071
  400c34:	nop
  400c38:	nop
  400c3c:	nop
  400c40:	mov	x1, x4
  400c44:	str	w1, [x2, x1, lsl #2]
  400c48:	add	x1, x1, #0x200
  400c4c:	cmp	w1, w3
  400c50:	b.le	400c44 <loop+0x24>
  400c54:	ldr	w1, [x2, w0, sxtw #2]
  400c58:	add	x4, x4, #0x1
  400c5c:	add	w5, w5, w1
  400c60:	cmp	x4, #0x100
  400c64:	b.ne	400c40 <loop+0x20>  // b.any
  400c68:	add	w0, w1, w5
  400c6c:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40160c <_setjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

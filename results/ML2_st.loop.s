0000000000400be0 <loop>:
  400be0:	mov	w0, #0xace1                	// #44257
  400be4:	adrp	x2, 4b1000 <_dl_main_map+0x90>
  400be8:	mov	w5, w0
  400bec:	add	x2, x2, #0xad0
  400bf0:	mov	w4, #0xb400                	// #46080
  400bf4:	nop
  400bf8:	nop
  400bfc:	nop
  400c00:	sbfx	x1, x0, #0, #1
  400c04:	and	w1, w1, w4
  400c08:	eor	w0, w1, w0, lsr #1
  400c0c:	ubfiz	x1, x0, #4, #31
  400c10:	add	x3, x2, x1
  400c14:	ldr	w1, [x2, x1]
  400c18:	str	w0, [x3, #12]
  400c1c:	add	w0, w1, w0
  400c20:	cmp	w0, w5
  400c24:	b.ne	400c00 <loop+0x20>  // b.any
  400c28:	mov	w0, #0x0                   	// #0
  400c2c:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4015cc <_setjmp>
bl	4262c0 <__ioctl>
bl	4262c0 <__ioctl>
bl	400be0 <loop>
bl	400a60 <m1_roi_end>
bl	4007c8 <m1roi_open>

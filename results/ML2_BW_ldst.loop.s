0000000000400be0 <loop>:
  400be0:	adrp	x5, 4b1000 <_dl_main_map+0x90>
  400be4:	add	x5, x5, #0xad0
  400be8:	mov	w4, #0x8000                	// #32768
  400bec:	mov	w1, #0xace1                	// #44257
  400bf0:	mov	w7, #0xb400                	// #46080
  400bf4:	nop
  400bf8:	nop
  400bfc:	nop
  400c00:	sbfx	x0, x1, #0, #1
  400c04:	subs	w4, w4, #0x1
  400c08:	and	w0, w0, w7
  400c0c:	eor	w1, w0, w1, lsr #1
  400c10:	ubfiz	x0, x1, #4, #31
  400c14:	add	x2, x5, x0
  400c18:	ldr	w0, [x5, x0]
  400c1c:	ldp	w6, w3, [x2, #4]
  400c20:	add	w0, w0, w6
  400c24:	add	w3, w1, w3
  400c28:	add	w0, w0, w3
  400c2c:	str	w0, [x2, #12]
  400c30:	b.ne	400c00 <loop+0x20>  // b.any
  400c34:	mov	w0, #0x0                   	// #0
  400c38:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4015cc <_setjmp>
bl	4262c0 <__ioctl>
bl	4262c0 <__ioctl>
bl	400be0 <loop>
bl	400a60 <m1_roi_end>
bl	4007c8 <m1roi_open>

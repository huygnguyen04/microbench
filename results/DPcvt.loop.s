0000000000400be0 <loop>:
  400be0:	cmp	w0, #0x3
  400be4:	b.gt	400c3c <loop+0x5c>
  400be8:	adrp	x1, 476000 <__PRETTY_FUNCTION__.1+0x8>
  400bec:	adrp	x3, 4b2000 <arrB+0x530>
  400bf0:	sxtw	x4, w0
  400bf4:	add	x3, x3, #0xad0
  400bf8:	ldr	d31, [x1, #56]
  400bfc:	nop
  400c00:	mov	x1, x4
  400c04:	lsl	x2, x1, #2
  400c08:	add	x1, x1, #0x1
  400c0c:	ldr	s1, [x3, x2]
  400c10:	fcvt	d1, s1
  400c14:	fmul	d1, d1, d31
  400c18:	fcvt	s1, d1
  400c1c:	str	s1, [x3, x2]
  400c20:	cmp	w1, #0x3ff
  400c24:	b.le	400c04 <loop+0x24>
  400c28:	ldr	s30, [x3, #4092]
  400c2c:	add	w0, w0, #0x1
  400c30:	fadd	s0, s0, s30
  400c34:	cmp	w0, #0x4
  400c38:	b.ne	400c00 <loop+0x20>  // b.any
  400c3c:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4015cc <_setjmp>
bl	4262c0 <__ioctl>
bl	4262c0 <__ioctl>
bl	400be0 <loop>
bl	400a60 <m1_roi_end>
bl	400808 <m1roi_open>

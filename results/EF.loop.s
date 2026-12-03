0000000000400be0 <loop>:
  400be0:	mov	w1, #0xcccd                	// #52429
  400be4:	mov	w2, #0x42b20000            	// #1118961664
  400be8:	movk	w1, #0x404c, lsl #16
  400bec:	fmov	s25, w1
  400bf0:	sub	w1, w1, #0xc00, lsl #12
  400bf4:	fmov	s31, w1
  400bf8:	mov	w1, #0xcccd                	// #52429
  400bfc:	mov	w0, #0x1000                	// #4096
  400c00:	movk	w1, #0x3e4c, lsl #16
  400c04:	fmov	s17, w1
  400c08:	add	w1, w1, #0x800, lsl #12
  400c0c:	fmov	s24, w1
  400c10:	mov	w1, #0x999a                	// #39322
  400c14:	fmov	s0, #3.000000000000000000e+00
  400c18:	movk	w1, #0x3f99, lsl #16
  400c1c:	fmov	s18, w1
  400c20:	mov	w1, #0xc28f                	// #49807
  400c24:	fmov	s29, #2.500000000000000000e+00
  400c28:	movk	w1, #0x3df5, lsl #16
  400c2c:	fmov	s19, w1
  400c30:	mov	w1, #0x1eb8                	// #7864
  400c34:	fmov	s28, #7.000000000000000000e+00
  400c38:	movk	w1, #0x3e05, lsl #16
  400c3c:	fmov	s20, w1
  400c40:	mov	w1, #0x5c29                	// #23593
  400c44:	fmov	s27, #2.000000000000000000e+00
  400c48:	movk	w1, #0x3e0f, lsl #16
  400c4c:	fmov	s21, w1
  400c50:	mov	w1, #0x999a                	// #39322
  400c54:	fmov	s26, #2.100000000000000000e+01
  400c58:	movk	w1, #0x3e19, lsl #16
  400c5c:	fmov	s22, w1
  400c60:	mov	w1, #0xd70a                	// #55050
  400c64:	fmov	s30, w2
  400c68:	movk	w1, #0x3e23, lsl #16
  400c6c:	fmov	s23, w1
  400c70:	fmul	s31, s31, s17
  400c74:	fmul	s30, s30, s24
  400c78:	fmul	s25, s25, s18
  400c7c:	fmul	s26, s26, s19
  400c80:	fmul	s27, s27, s20
  400c84:	fmul	s28, s28, s21
  400c88:	fmul	s29, s29, s22
  400c8c:	fmul	s0, s0, s23
  400c90:	subs	w0, w0, #0x1
  400c94:	b.ne	400c70 <loop+0x90>  // b.any
  400c98:	fadd	s31, s31, s30
  400c9c:	fadd	s31, s31, s25
  400ca0:	fadd	s31, s31, s26
  400ca4:	fadd	s31, s31, s27
  400ca8:	fadd	s31, s31, s28
  400cac:	fadd	s31, s31, s29
  400cb0:	fadd	s0, s31, s0
  400cb4:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40164c <_setjmp>
bl	426340 <__ioctl>
bl	426340 <__ioctl>
bl	400be0 <loop>
bl	400a60 <m1_roi_end>
bl	400808 <m1roi_open>

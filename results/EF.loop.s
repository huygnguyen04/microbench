0000000000400ba0 <loop>:
  400ba0:	mov	w1, #0xcccd                	// #52429
  400ba4:	mov	w2, #0x42b20000            	// #1118961664
  400ba8:	movk	w1, #0x404c, lsl #16
  400bac:	fmov	s25, w1
  400bb0:	sub	w1, w1, #0xc00, lsl #12
  400bb4:	fmov	s31, w1
  400bb8:	mov	w1, #0xcccd                	// #52429
  400bbc:	mov	w0, #0x1000                	// #4096
  400bc0:	movk	w1, #0x3e4c, lsl #16
  400bc4:	fmov	s17, w1
  400bc8:	add	w1, w1, #0x800, lsl #12
  400bcc:	fmov	s24, w1
  400bd0:	mov	w1, #0x999a                	// #39322
  400bd4:	fmov	s0, #3.000000000000000000e+00
  400bd8:	movk	w1, #0x3f99, lsl #16
  400bdc:	fmov	s18, w1
  400be0:	mov	w1, #0xc28f                	// #49807
  400be4:	fmov	s29, #2.500000000000000000e+00
  400be8:	movk	w1, #0x3df5, lsl #16
  400bec:	fmov	s19, w1
  400bf0:	mov	w1, #0x1eb8                	// #7864
  400bf4:	fmov	s28, #7.000000000000000000e+00
  400bf8:	movk	w1, #0x3e05, lsl #16
  400bfc:	fmov	s20, w1
  400c00:	mov	w1, #0x5c29                	// #23593
  400c04:	fmov	s27, #2.000000000000000000e+00
  400c08:	movk	w1, #0x3e0f, lsl #16
  400c0c:	fmov	s21, w1
  400c10:	mov	w1, #0x999a                	// #39322
  400c14:	fmov	s26, #2.100000000000000000e+01
  400c18:	movk	w1, #0x3e19, lsl #16
  400c1c:	fmov	s22, w1
  400c20:	mov	w1, #0xd70a                	// #55050
  400c24:	fmov	s30, w2
  400c28:	movk	w1, #0x3e23, lsl #16
  400c2c:	fmov	s23, w1
  400c30:	fmul	s31, s31, s17
  400c34:	fmul	s30, s30, s24
  400c38:	fmul	s25, s25, s18
  400c3c:	fmul	s26, s26, s19
  400c40:	fmul	s27, s27, s20
  400c44:	fmul	s28, s28, s21
  400c48:	fmul	s29, s29, s22
  400c4c:	fmul	s0, s0, s23
  400c50:	subs	w0, w0, #0x1
  400c54:	b.ne	400c30 <loop+0x90>  // b.any
  400c58:	fadd	s31, s31, s30
  400c5c:	fadd	s31, s31, s25
  400c60:	fadd	s31, s31, s26
  400c64:	fadd	s31, s31, s27
  400c68:	fadd	s31, s31, s28
  400c6c:	fadd	s31, s31, s29
  400c70:	fadd	s0, s31, s0
  400c74:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	40160c <_setjmp>
bl	401700 <__libc_longjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400ba0 <loop>
bl	426300 <__ioctl>
bl	425740 <__libc_read>
bl	426540 <syscall>
bl	4030a0 <_IO_printf>
bl	4030a0 <_IO_printf>
bl	412f00 <_IO_puts>
bl	412880 <_IO_fflush>
bl	400920 <m1roi_fail>
bl	412c20 <_IO_fwrite>
bl	400948 <m1roi_open>

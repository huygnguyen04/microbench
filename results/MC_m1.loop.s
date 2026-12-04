0000000000400d20 <loop>:
  400d20:	movi	v0.2s, #0x0
  400d24:	adrp	x17, 534000 <arr1>
  400d28:	adrp	x16, 52c000 <arr2>
  400d2c:	adrp	x15, 524000 <arr3>
  400d30:	adrp	x14, 51c000 <arr4>
  400d34:	adrp	x13, 514000 <arr5>
  400d38:	adrp	x12, 50c000 <arr6>
  400d3c:	adrp	x11, 504000 <arr7>
  400d40:	fmov	s30, s0
  400d44:	fmov	s29, s0
  400d48:	fmov	s28, s0
  400d4c:	fmov	s27, s0
  400d50:	fmov	s26, s0
  400d54:	fmov	s25, s0
  400d58:	fmov	s24, s0
  400d5c:	fmov	s23, s0
  400d60:	fmov	s22, s0
  400d64:	fmov	s21, s0
  400d68:	fmov	s20, s0
  400d6c:	fmov	s19, s0
  400d70:	fmov	s18, s0
  400d74:	fmov	s17, s0
  400d78:	fmov	s31, s0
  400d7c:	adrp	x10, 4fc000 <arr8>
  400d80:	adrp	x9, 4f4000 <arr9>
  400d84:	adrp	x8, 4ec000 <arr10>
  400d88:	adrp	x7, 4e4000 <arr11>
  400d8c:	adrp	x6, 4dc000 <arr12>
  400d90:	adrp	x5, 4d4000 <arr13>
  400d94:	adrp	x4, 4cc000 <arr14>
  400d98:	adrp	x3, 4c4000 <arr15>
  400d9c:	adrp	x2, 4bc000 <arr16>
  400da0:	add	x17, x17, #0x0
  400da4:	add	x16, x16, #0x0
  400da8:	add	x15, x15, #0x0
  400dac:	add	x14, x14, #0x0
  400db0:	add	x13, x13, #0x0
  400db4:	add	x12, x12, #0x0
  400db8:	add	x11, x11, #0x0
  400dbc:	add	x10, x10, #0x0
  400dc0:	add	x9, x9, #0x0
  400dc4:	add	x8, x8, #0x0
  400dc8:	add	x7, x7, #0x0
  400dcc:	add	x6, x6, #0x0
  400dd0:	add	x5, x5, #0x0
  400dd4:	add	x4, x4, #0x0
  400dd8:	add	x3, x3, #0x0
  400ddc:	add	x2, x2, #0x0
  400de0:	mov	w1, #0x0                   	// #0
  400de4:	and	w0, w1, #0x7f
  400de8:	add	w1, w1, #0x1
  400dec:	ldr	s5, [x17, w0, sxtw #2]
  400df0:	ldr	s6, [x16, w0, sxtw #2]
  400df4:	ldr	s7, [x15, w0, sxtw #2]
  400df8:	ldr	s16, [x14, w0, sxtw #2]
  400dfc:	fadd	s31, s31, s5
  400e00:	ldr	s5, [x13, w0, sxtw #2]
  400e04:	fadd	s17, s17, s6
  400e08:	ldr	s6, [x12, w0, sxtw #2]
  400e0c:	fadd	s18, s18, s7
  400e10:	ldr	s7, [x11, w0, sxtw #2]
  400e14:	fadd	s19, s19, s16
  400e18:	ldr	s16, [x10, w0, sxtw #2]
  400e1c:	fadd	s20, s20, s5
  400e20:	ldr	s5, [x9, w0, sxtw #2]
  400e24:	fadd	s21, s21, s6
  400e28:	ldr	s6, [x8, w0, sxtw #2]
  400e2c:	fadd	s22, s22, s7
  400e30:	ldr	s7, [x7, w0, sxtw #2]
  400e34:	fadd	s23, s23, s16
  400e38:	ldr	s16, [x6, w0, sxtw #2]
  400e3c:	fadd	s24, s24, s5
  400e40:	ldr	s5, [x5, w0, sxtw #2]
  400e44:	fadd	s25, s25, s6
  400e48:	ldr	s6, [x4, w0, sxtw #2]
  400e4c:	fadd	s26, s26, s7
  400e50:	ldr	s7, [x3, w0, sxtw #2]
  400e54:	fadd	s27, s27, s16
  400e58:	ldr	s16, [x2, w0, sxtw #2]
  400e5c:	fadd	s28, s28, s5
  400e60:	fadd	s29, s29, s6
  400e64:	fadd	s30, s30, s7
  400e68:	fadd	s0, s0, s16
  400e6c:	cmp	w1, #0x2, lsl #12
  400e70:	b.ne	400de4 <loop+0xc4>  // b.any
  400e74:	fadd	s31, s31, s17
  400e78:	fadd	s31, s31, s18
  400e7c:	fadd	s31, s31, s19
  400e80:	fadd	s31, s31, s20
  400e84:	fadd	s31, s31, s21
  400e88:	fadd	s31, s31, s22
  400e8c:	fadd	s31, s31, s23
  400e90:	fadd	s31, s31, s24
  400e94:	fadd	s31, s31, s25
  400e98:	fadd	s31, s31, s26
  400e9c:	fadd	s31, s31, s27
  400ea0:	fadd	s31, s31, s28
  400ea4:	fadd	s31, s31, s29
  400ea8:	fadd	s31, s31, s30
  400eac:	fadd	s0, s31, s0
  400eb0:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	40184c <_setjmp>
bl	426540 <__ioctl>
bl	426540 <__ioctl>
bl	400d20 <loop>
bl	400ba0 <m1_roi_end>
bl	400908 <m1roi_open>

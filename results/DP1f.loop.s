0000000000400ba0 <loop>:
  400ba0:	cmp	w0, #0x1
  400ba4:	b.gt	400c1c <loop+0x7c>
  400ba8:	adrp	x3, 4b9000 <arrB+0x7530>
  400bac:	adrp	x4, 4b1000 <_dl_main_map+0x90>
  400bb0:	adrp	x6, 4bd000 <arrA+0x3530>
  400bb4:	mov	w1, #0xcccd                	// #52429
  400bb8:	add	x3, x3, #0xad0
  400bbc:	add	x4, x4, #0xad0
  400bc0:	add	x6, x6, #0xad0
  400bc4:	sxtw	x7, w0
  400bc8:	movk	w1, #0x404c, lsl #16
  400bcc:	mov	w5, #0x1fff                	// #8191
  400bd0:	fmov	s29, w1
  400bd4:	nop
  400bd8:	nop
  400bdc:	nop
  400be0:	mov	x1, x7
  400be4:	lsl	x2, x1, #2
  400be8:	add	x1, x1, #0x1
  400bec:	ldr	s31, [x3, x2]
  400bf0:	ldr	s30, [x4, x2]
  400bf4:	fmul	s31, s31, s29
  400bf8:	fadd	s31, s31, s30
  400bfc:	str	s31, [x3, x2]
  400c00:	cmp	w1, w5
  400c04:	b.le	400be4 <loop+0x44>
  400c08:	ldr	s31, [x6, #16380]
  400c0c:	add	w0, w0, #0x1
  400c10:	fadd	s0, s0, s31
  400c14:	cmp	w0, #0x2
  400c18:	b.ne	400be0 <loop+0x40>  // b.any
  400c1c:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	4015cc <_setjmp>
bl	400ba0 <loop>
bl	4016c0 <__libc_longjmp>
bl	4262c0 <__ioctl>
bl	4262c0 <__ioctl>
bl	400ba0 <loop>
bl	4262c0 <__ioctl>
bl	425700 <__libc_read>
bl	426500 <syscall>
bl	403060 <_IO_printf>
bl	403060 <_IO_printf>
bl	412ec0 <_IO_puts>
bl	412840 <_IO_fflush>
bl	400920 <m1roi_fail>
bl	412be0 <_IO_fwrite>
bl	400948 <m1roi_open>

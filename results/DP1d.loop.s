0000000000400ba0 <loop>:
  400ba0:	cmp	w0, #0x3
  400ba4:	b.gt	400c18 <loop+0x78>
  400ba8:	adrp	x1, 476000 <__PRETTY_FUNCTION__.1+0x8>
  400bac:	adrp	x3, 4c1000 <arrB+0xf530>
  400bb0:	adrp	x4, 4b1000 <_dl_main_map+0x90>
  400bb4:	adrp	x6, 4c9000 <arrA+0x7830>
  400bb8:	add	x3, x3, #0x7d0
  400bbc:	add	x4, x4, #0xad0
  400bc0:	add	x6, x6, #0x7d0
  400bc4:	sxtw	x7, w0
  400bc8:	ldr	d31, [x1, #56]
  400bcc:	mov	w5, #0x1f9f                	// #8095
  400bd0:	mov	x1, x7
  400bd4:	nop
  400bd8:	nop
  400bdc:	nop
  400be0:	lsl	x2, x1, #3
  400be4:	add	x1, x1, #0x1
  400be8:	ldr	d30, [x3, x2]
  400bec:	ldr	d1, [x4, x2]
  400bf0:	fmul	d30, d30, d31
  400bf4:	fadd	d1, d30, d1
  400bf8:	str	d1, [x3, x2]
  400bfc:	cmp	w1, w5
  400c00:	b.le	400be0 <loop+0x40>
  400c04:	ldr	d29, [x6, #31992]
  400c08:	add	w0, w0, #0x1
  400c0c:	fadd	d0, d0, d29
  400c10:	cmp	w0, #0x4
  400c14:	b.ne	400bd0 <loop+0x30>  // b.any
  400c18:	ret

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

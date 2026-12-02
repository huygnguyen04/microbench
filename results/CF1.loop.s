0000000000400af0 <loop>:
  400af0:	stp	x29, x30, [sp, #-176]!
  400af4:	adrp	x1, 4b2000 <_dl_main_map+0x80>
  400af8:	add	x1, x1, #0x910
  400afc:	mov	x29, sp
  400b00:	stp	x19, x20, [sp, #16]
  400b04:	stp	x21, x22, [sp, #32]
  400b08:	str	x23, [sp, #48]
  400b0c:	stp	wzr, w0, [sp, #72]
  400b10:	add	x0, x1, #0x90
  400b14:	bl	40170c <_setjmp>
  400b18:	adrp	x0, 4b0000 <.got.plt+0x18>
  400b1c:	ldr	w0, [x0, #64]
  400b20:	tbnz	w0, #31, 400d2c <loop+0x23c>
  400b24:	adrp	x0, 4b2000 <_dl_main_map+0x80>
  400b28:	add	x1, x0, #0x910
  400b2c:	ldr	w21, [x0, #2320]
  400b30:	ldr	w20, [x1, #456]
  400b34:	cmp	w20, w21
  400b38:	b.ge	400cc4 <loop+0x1d4>  // b.tcont
  400b3c:	ldr	w0, [sp, #76]
  400b40:	cmp	w0, #0x2f
  400b44:	b.gt	400d34 <loop+0x244>
  400b48:	ldr	w9, [sp, #76]
  400b4c:	ldr	w1, [sp, #76]
  400b50:	mov	w0, w9
  400b54:	add	w9, w9, #0x1
  400b58:	bl	400a44 <func_loopy>
  400b5c:	ldr	w1, [sp, #72]
  400b60:	add	w0, w1, w0
  400b64:	str	w0, [sp, #72]
  400b68:	cmp	w9, #0x30
  400b6c:	b.ne	400b4c <loop+0x5c>  // b.any
  400b70:	cmp	w20, w21
  400b74:	b.lt	400d34 <loop+0x244>  // b.tstop
  400b78:	adrp	x0, 4b0000 <.got.plt+0x18>
  400b7c:	ldr	w19, [x0, #64]
  400b80:	mov	w2, #0x1                   	// #1
  400b84:	mov	x1, #0x2401                	// #9217
  400b88:	mov	w0, w19
  400b8c:	bl	426400 <__ioctl>
  400b90:	mov	x2, #0x58                  	// #88
  400b94:	mov	w0, w19
  400b98:	add	x1, sp, x2
  400b9c:	bl	425840 <__libc_read>
  400ba0:	adrp	x1, 4b2000 <_dl_main_map+0x80>
  400ba4:	ldr	w1, [x1, #2324]
  400ba8:	add	w1, w1, #0x3
  400bac:	lsl	w1, w1, #3
  400bb0:	cmp	x0, w1, sxtw
  400bb4:	b.lt	400d1c <loop+0x22c>  // b.tstop
  400bb8:	ldr	x0, [sp, #104]
  400bbc:	cbz	x0, 400cfc <loop+0x20c>
  400bc0:	add	x1, sp, #0x54
  400bc4:	mov	x3, #0x0                   	// #0
  400bc8:	mov	x2, #0x0                   	// #0
  400bcc:	mov	x0, #0xa8                  	// #168
  400bd0:	str	wzr, [sp, #84]
  400bd4:	bl	426640 <syscall>
  400bd8:	ldp	x5, x4, [sp, #96]
  400bdc:	adrp	x2, 4b2000 <_dl_main_map+0x80>
  400be0:	ldr	w1, [sp, #84]
  400be4:	add	x23, x2, #0x910
  400be8:	ldr	w3, [x2, #2320]
  400bec:	adrp	x0, 46f000 <__aarch64_swp8_acq_rel+0x10>
  400bf0:	add	x0, x0, #0x1e0
  400bf4:	add	x23, x23, #0x10
  400bf8:	mov	x19, #0x0                   	// #0
  400bfc:	cmp	x5, x4
  400c00:	cset	w2, ne	// ne = any
  400c04:	bl	4031a0 <_IO_printf>
  400c08:	ldur	w0, [x23, #-12]
  400c0c:	cmp	w0, #0x0
  400c10:	b.le	400c64 <loop+0x174>
  400c14:	adrp	x20, 46f000 <__aarch64_swp8_acq_rel+0x10>
  400c18:	add	x20, x20, #0x220
  400c1c:	adrp	x22, 46f000 <__aarch64_swp8_acq_rel+0x10>
  400c20:	adrp	x21, 46f000 <__aarch64_swp8_acq_rel+0x10>
  400c24:	mov	x0, sp
  400c28:	cmp	x19, #0x0
  400c2c:	add	x3, x0, x19, lsl #3
  400c30:	add	x1, x22, #0x1d8
  400c34:	add	x0, x21, #0x110
  400c38:	mov	x2, x23
  400c3c:	csel	x1, x1, x0, eq	// eq = none
  400c40:	mov	x0, x20
  400c44:	ldr	x3, [x3, #112]
  400c48:	add	x19, x19, #0x1
  400c4c:	add	x23, x23, #0x10
  400c50:	bl	4031a0 <_IO_printf>
  400c54:	adrp	x0, 4b2000 <_dl_main_map+0x80>
  400c58:	ldr	w0, [x0, #2324]
  400c5c:	cmp	w0, w19
  400c60:	b.gt	400c24 <loop+0x134>
  400c64:	adrp	x0, 46f000 <__aarch64_swp8_acq_rel+0x10>
  400c68:	add	x0, x0, #0x218
  400c6c:	bl	413000 <_IO_puts>
  400c70:	adrp	x0, 4b1000 <randArr+0xfb0>
  400c74:	ldr	x0, [x0, #1480]
  400c78:	bl	412980 <_IO_fflush>
  400c7c:	ldr	w0, [sp, #76]
  400c80:	cmp	w0, #0x2f
  400c84:	b.gt	400cac <loop+0x1bc>
  400c88:	ldr	w3, [sp, #76]
  400c8c:	mov	w0, w3
  400c90:	bl	400ac8 <func_no_loopy>
  400c94:	ldr	w1, [sp, #72]
  400c98:	add	w3, w3, #0x1
  400c9c:	add	w0, w1, w0
  400ca0:	str	w0, [sp, #72]
  400ca4:	cmp	w3, #0x30
  400ca8:	b.ne	400c8c <loop+0x19c>  // b.any
  400cac:	ldr	x23, [sp, #48]
  400cb0:	ldr	w0, [sp, #72]
  400cb4:	ldp	x19, x20, [sp, #16]
  400cb8:	ldp	x21, x22, [sp, #32]
  400cbc:	ldp	x29, x30, [sp], #176
  400cc0:	ret
  400cc4:	adrp	x0, 4b0000 <.got.plt+0x18>
  400cc8:	mov	w2, #0x1                   	// #1
  400ccc:	mov	x1, #0x2403                	// #9219
  400cd0:	ldr	w19, [x0, #64]
  400cd4:	mov	w0, w19
  400cd8:	bl	426400 <__ioctl>
  400cdc:	mov	w0, w19
  400ce0:	mov	w2, #0x1                   	// #1
  400ce4:	mov	x1, #0x2400                	// #9216
  400ce8:	bl	426400 <__ioctl>
  400cec:	ldr	w0, [sp, #76]
  400cf0:	cmp	w0, #0x2f
  400cf4:	b.le	400b48 <loop+0x58>
  400cf8:	b	400b80 <loop+0x90>
  400cfc:	adrp	x1, 4b1000 <randArr+0xfb0>
  400d00:	adrp	x0, 46f000 <__aarch64_swp8_acq_rel+0x10>
  400d04:	mov	x2, #0x50                  	// #80
  400d08:	add	x0, x0, #0x188
  400d0c:	ldr	x3, [x1, #1472]
  400d10:	mov	x1, #0x1                   	// #1
  400d14:	bl	412d20 <_IO_fwrite>
  400d18:	b	400bc0 <loop+0xd0>
  400d1c:	adrp	x0, 46f000 <__aarch64_swp8_acq_rel+0x10>
  400d20:	add	x0, x0, #0x178
  400d24:	bl	400760 <m1roi_fail>
  400d28:	b	400bb8 <loop+0xc8>
  400d2c:	bl	400788 <m1roi_open>
  400d30:	b	400b24 <loop+0x34>
  400d34:	adrp	x2, 4b2000 <_dl_main_map+0x80>
  400d38:	add	x2, x2, #0x910
  400d3c:	add	w20, w20, #0x1
  400d40:	add	x0, x2, #0x90
  400d44:	mov	w1, #0x1                   	// #1
  400d48:	str	w20, [x2, #456]
  400d4c:	bl	401800 <__libc_longjmp>

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	400af0 <loop>

0000000000400c70 <loop>:
  400c70:	stp	x29, x30, [sp, #-32]!
  400c74:	adrp	x1, 4b2000 <_dl_main_map+0x80>
  400c78:	add	x1, x1, #0x910
  400c7c:	mov	x29, sp
  400c80:	str	w0, [sp, #20]
  400c84:	add	x0, x1, #0x98
  400c88:	bl	40170c <_setjmp>
  400c8c:	adrp	x0, 4b0000 <.got.plt+0x18>
  400c90:	ldr	w0, [x0, #64]
  400c94:	tbnz	w0, #31, 400d44 <loop+0xd4>
  400c98:	adrp	x0, 4b2000 <_dl_main_map+0x80>
  400c9c:	add	x1, x0, #0x910
  400ca0:	ldr	w0, [x0, #2320]
  400ca4:	ldr	w1, [x1, #144]
  400ca8:	cmp	w1, w0
  400cac:	b.lt	400cdc <loop+0x6c>  // b.tstop
  400cb0:	adrp	x0, 4b0000 <.got.plt+0x18>
  400cb4:	mov	w2, #0x1                   	// #1
  400cb8:	mov	x1, #0x2403                	// #9219
  400cbc:	ldr	w3, [x0, #64]
  400cc0:	str	w3, [sp, #28]
  400cc4:	mov	w0, w3
  400cc8:	bl	426400 <__ioctl>
  400ccc:	ldr	w0, [sp, #28]
  400cd0:	mov	w2, #0x1                   	// #1
  400cd4:	mov	x1, #0x2400                	// #9216
  400cd8:	bl	426400 <__ioctl>
  400cdc:	ldr	w0, [sp, #20]
  400ce0:	cmp	w0, #0x2f
  400ce4:	b.gt	400d4c <loop+0xdc>
  400ce8:	mov	w10, w0
  400cec:	mov	w9, #0x0                   	// #0
  400cf0:	ldr	w1, [sp, #20]
  400cf4:	mov	w0, w10
  400cf8:	add	w10, w10, #0x1
  400cfc:	bl	400bc0 <func_loopy>
  400d00:	add	w0, w0, w9
  400d04:	mov	w9, w0
  400d08:	cmp	w10, #0x30
  400d0c:	b.ne	400cf0 <loop+0x80>  // b.any
  400d10:	str	w0, [sp, #24]
  400d14:	bl	400a30 <m1_roi_end>
  400d18:	ldr	w9, [sp, #24]
  400d1c:	ldr	w3, [sp, #20]
  400d20:	mov	w0, w3
  400d24:	add	w3, w3, #0x1
  400d28:	bl	400c48 <func_no_loopy>
  400d2c:	add	w9, w9, w0
  400d30:	cmp	w3, #0x30
  400d34:	b.ne	400d20 <loop+0xb0>  // b.any
  400d38:	mov	w0, w9
  400d3c:	ldp	x29, x30, [sp], #32
  400d40:	ret
  400d44:	bl	400788 <m1roi_open>
  400d48:	b	400c98 <loop+0x28>
  400d4c:	bl	400a30 <m1_roi_end>
  400d50:	mov	w9, #0x0                   	// #0
  400d54:	b	400d38 <loop+0xc8>

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400c70 <loop>

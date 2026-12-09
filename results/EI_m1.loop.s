0000000000400c20 <loop>:
  400c20:	mov	w4, w0
  400c24:	cmp	w0, #0xfff
  400c28:	b.gt	400d00 <loop+0xe0>
  400c2c:	mov	w8, #0xd                   	// #13
  400c30:	mov	w0, #0x5                   	// #5
  400c34:	mov	w2, #0x7                   	// #7
  400c38:	mov	w3, #0x2                   	// #2
  400c3c:	mov	w5, #0x15                  	// #21
  400c40:	mov	w6, #0x3                   	// #3
  400c44:	mov	w7, #0x59                  	// #89
  400c48:	mov	w1, #0x1                   	// #1
  400c4c:	add	w10, w4, #0x1
  400c50:	add	w9, w4, #0x2
  400c54:	add	w1, w1, w4
  400c58:	add	w7, w7, w4
  400c5c:	add	w6, w6, w4
  400c60:	add	w5, w5, w4
  400c64:	add	w3, w3, w4
  400c68:	add	w2, w2, w4
  400c6c:	add	w0, w0, w4
  400c70:	add	w8, w8, w4
  400c74:	add	w1, w10, w1
  400c78:	add	w7, w10, w7
  400c7c:	add	w6, w10, w6
  400c80:	add	w5, w10, w5
  400c84:	add	w3, w10, w3
  400c88:	add	w2, w10, w2
  400c8c:	add	w0, w10, w0
  400c90:	add	w10, w10, w8
  400c94:	add	w8, w4, #0x3
  400c98:	add	w4, w4, #0x4
  400c9c:	add	w1, w9, w1
  400ca0:	add	w7, w9, w7
  400ca4:	add	w6, w9, w6
  400ca8:	add	w5, w9, w5
  400cac:	add	w3, w9, w3
  400cb0:	add	w2, w9, w2
  400cb4:	add	w0, w9, w0
  400cb8:	add	w9, w9, w10
  400cbc:	add	w1, w8, w1
  400cc0:	add	w7, w8, w7
  400cc4:	add	w6, w8, w6
  400cc8:	add	w5, w8, w5
  400ccc:	add	w3, w8, w3
  400cd0:	add	w2, w8, w2
  400cd4:	add	w0, w8, w0
  400cd8:	add	w8, w8, w9
  400cdc:	cmp	w4, #0xfff
  400ce0:	b.le	400c4c <loop+0x2c>
  400ce4:	add	w1, w1, w7
  400ce8:	add	w1, w1, w6
  400cec:	add	w1, w1, w5
  400cf0:	add	w1, w1, w3
  400cf4:	add	w1, w1, w2
  400cf8:	madd	w0, w0, w8, w1
  400cfc:	ret
  400d00:	mov	w0, #0xbc                  	// #188
  400d04:	ret

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4016cc <_setjmp>
bl	4263c0 <__ioctl>
bl	4263c0 <__ioctl>
bl	400c20 <loop>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

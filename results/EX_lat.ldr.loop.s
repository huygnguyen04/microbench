0000000000400bc0 <loop>:
  400bc0:	adrp	x2, 4b1000 <_dl_main_map+0x90>
  400bc4:	add	x2, x2, #0x900
  400bc8:	ldp	x1, x16, [x2, #464]
  400bcc:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400bd0 <ex_main.constprop.0.isra.0>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_OP=ldr ) ==
0000000000000000 <.data>:
   0:	a9bf53f3 	stp	x19, x20, [sp, #-16]!
   4:	a9bf5bf5 	stp	x21, x22, [sp, #-16]!
   8:	a9bf63f7 	stp	x23, x24, [sp, #-16]!
   c:	a9bf6bf9 	stp	x25, x26, [sp, #-16]!
  10:	a9bf73fb 	stp	x27, x28, [sp, #-16]!
  14:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
  18:	d2800024 	mov	x4, #0x1                   	// #1
  1c:	d2800006 	mov	x6, #0x0                   	// #0
  20:	f100009f 	cmp	x4, #0x0
  24:	d2800013 	mov	x19, #0x0                   	// #0
  28:	f2e7fe13 	movk	x19, #0x3ff0, lsl #48
  2c:	9e670261 	fmov	d1, x19
  30:	9e6700c2 	fmov	d2, x6
  34:	d2800033 	mov	x19, #0x1                   	// #1
  38:	9e670263 	fmov	d3, x19
  3c:	d2800013 	mov	x19, #0x0                   	// #0
  40:	f2e7ff13 	movk	x19, #0x3ff8, lsl #48
  44:	91000025 	add	x5, x1, #0x0
  48:	91010027 	add	x7, x1, #0x40
  4c:	91020028 	add	x8, x1, #0x80
  50:	91030029 	add	x9, x1, #0xc0
  54:	9104002a 	add	x10, x1, #0x100
  58:	9105002b 	add	x11, x1, #0x140
  5c:	9106002c 	add	x12, x1, #0x180
  60:	9107002d 	add	x13, x1, #0x1c0
  64:	9108002e 	add	x14, x1, #0x200
  68:	9109002f 	add	x15, x1, #0x240
  6c:	910a0030 	add	x16, x1, #0x280
  70:	910b0031 	add	x17, x1, #0x2c0
  74:	910c0033 	add	x19, x1, #0x300
  78:	910d0034 	add	x20, x1, #0x340
  7c:	910e0035 	add	x21, x1, #0x380
  80:	910f0036 	add	x22, x1, #0x3c0
  84:	91100037 	add	x23, x1, #0x400
  88:	91110038 	add	x24, x1, #0x440
  8c:	91120039 	add	x25, x1, #0x480
  90:	9113003a 	add	x26, x1, #0x4c0
  94:	f94000a5 	ldr	x5, [x5]
  98:	f94000a5 	ldr	x5, [x5]
  9c:	f94000a5 	ldr	x5, [x5]
  a0:	f94000a5 	ldr	x5, [x5]
  a4:	f94000a5 	ldr	x5, [x5]
  a8:	f94000a5 	ldr	x5, [x5]
  ac:	f94000a5 	ldr	x5, [x5]
  b0:	f94000a5 	ldr	x5, [x5]
  b4:	f94000a5 	ldr	x5, [x5]
  b8:	f94000a5 	ldr	x5, [x5]
  bc:	f94000a5 	ldr	x5, [x5]
  c0:	f94000a5 	ldr	x5, [x5]
  c4:	f94000a5 	ldr	x5, [x5]
  c8:	f94000a5 	ldr	x5, [x5]
  cc:	f94000a5 	ldr	x5, [x5]
  d0:	f94000a5 	ldr	x5, [x5]
  d4:	f94000a5 	ldr	x5, [x5]
  d8:	f94000a5 	ldr	x5, [x5]
  dc:	f94000a5 	ldr	x5, [x5]
  e0:	f94000a5 	ldr	x5, [x5]
  e4:	f94000a5 	ldr	x5, [x5]
  e8:	f94000a5 	ldr	x5, [x5]
  ec:	f94000a5 	ldr	x5, [x5]
  f0:	f94000a5 	ldr	x5, [x5]
  f4:	f94000a5 	ldr	x5, [x5]
  f8:	f94000a5 	ldr	x5, [x5]
  fc:	f94000a5 	ldr	x5, [x5]
 100:	f94000a5 	ldr	x5, [x5]
 104:	f94000a5 	ldr	x5, [x5]
 108:	f94000a5 	ldr	x5, [x5]
 10c:	f94000a5 	ldr	x5, [x5]
 110:	f94000a5 	ldr	x5, [x5]
 114:	f94000a5 	ldr	x5, [x5]
 118:	f94000a5 	ldr	x5, [x5]
 11c:	f94000a5 	ldr	x5, [x5]
 120:	f94000a5 	ldr	x5, [x5]
 124:	f94000a5 	ldr	x5, [x5]
 128:	f94000a5 	ldr	x5, [x5]
 12c:	f94000a5 	ldr	x5, [x5]
 130:	f94000a5 	ldr	x5, [x5]
 134:	f94000a5 	ldr	x5, [x5]
 138:	f94000a5 	ldr	x5, [x5]
 13c:	f94000a5 	ldr	x5, [x5]
 140:	f94000a5 	ldr	x5, [x5]
 144:	f94000a5 	ldr	x5, [x5]
 148:	f94000a5 	ldr	x5, [x5]
 14c:	f94000a5 	ldr	x5, [x5]
 150:	f94000a5 	ldr	x5, [x5]
 154:	f1000400 	subs	x0, x0, #0x1
 158:	54fff9e1 	b.ne	0x94  // b.any
 15c:	a8c17bfd 	ldp	x29, x30, [sp], #16
 160:	a8c173fb 	ldp	x27, x28, [sp], #16
 164:	a8c16bf9 	ldp	x25, x26, [sp], #16
 168:	a8c163f7 	ldp	x23, x24, [sp], #16
 16c:	a8c15bf5 	ldp	x21, x22, [sp], #16
 170:	a8c153f3 	ldp	x19, x20, [sp], #16
 174:	d65f03c0 	ret

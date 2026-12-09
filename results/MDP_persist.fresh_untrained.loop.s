00000000004014e8 <loop>:
  4014e8:	adrp	x3, 4b1000 <_dl_main_map+0x80>
  4014ec:	add	x3, x3, #0x910
  4014f0:	ldp	x2, x1, [x3, #480]
  4014f4:	ldr	x16, [x3, #496]
  4014f8:	br	x16

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	400b20 <mb_int>
bl	400b20 <mb_int>
bl	400b20 <mb_int>
bl	400b20 <mb_int>
bl	400b20 <mb_int>
bl	400b20 <mb_int>
bl	400b20 <mb_int>
bl	400b20 <mb_int>
bl	400b64 <mb_die>
bl	401408 <mdp_pairs_tables>
bl	402820 <getenv>
bl	423040 <strcmp>
bl	400b20 <mb_int>
bl	400bc0 <jit_open_at>
bl	401180 <mdp_gen_pairs.constprop.0>
bl	400d80 <m1roi_open>
bl	428000 <syscall>
bl	413d00 <_IO_new_fopen>
bl	4040e0 <__isoc23_fscanf>
bl	413680 <_IO_new_fclose>
bl	401f4c <_setjmp>
bl	427dc0 <__ioctl>
bl	427dc0 <__ioctl>
bl	4014e8 <loop>
bl	40100c <m1_roi_end>
bl	401408 <mdp_pairs_tables>
bl	400bc0 <jit_open_at>
bl	401180 <mdp_gen_pairs.constprop.0>
bl	400d80 <m1roi_open>
bl	400d80 <m1roi_open>
bl	4266a0 <__nanosleep>

== generated code, as it runs (offsets from the start of each generated region; parameters: MB_CODE=fresh MB_PRETRAIN=0 ) ==
0000000000000000 <.data>:
   0:	d283ffea 	mov	x10, #0x1fff                	// #8191
   4:	d2800009 	mov	x9, #0x0                   	// #0
   8:	aa0103eb 	mov	x11, x1
   c:	f9400047 	ldr	x7, [x2]
  10:	f94000e7 	ldr	x7, [x7]
  14:	8b0900e7 	add	x7, x7, x9
  18:	f90000e0 	str	x0, [x7]
  1c:	f9400168 	ldr	x8, [x11]
  20:	f9400447 	ldr	x7, [x2, #8]
  24:	f94000e7 	ldr	x7, [x7]
  28:	8b0900e7 	add	x7, x7, x9
  2c:	f90000e0 	str	x0, [x7]
  30:	f9400568 	ldr	x8, [x11, #8]
  34:	f9400847 	ldr	x7, [x2, #16]
  38:	f94000e7 	ldr	x7, [x7]
  3c:	8b0900e7 	add	x7, x7, x9
  40:	f90000e0 	str	x0, [x7]
  44:	f9400968 	ldr	x8, [x11, #16]
  48:	f9400c47 	ldr	x7, [x2, #24]
  4c:	f94000e7 	ldr	x7, [x7]
  50:	8b0900e7 	add	x7, x7, x9
  54:	f90000e0 	str	x0, [x7]
  58:	f9400d68 	ldr	x8, [x11, #24]
  5c:	f9401047 	ldr	x7, [x2, #32]
  60:	f94000e7 	ldr	x7, [x7]
  64:	8b0900e7 	add	x7, x7, x9
  68:	f90000e0 	str	x0, [x7]
  6c:	f9401168 	ldr	x8, [x11, #32]
  70:	f9401447 	ldr	x7, [x2, #40]
  74:	f94000e7 	ldr	x7, [x7]
  78:	8b0900e7 	add	x7, x7, x9
  7c:	f90000e0 	str	x0, [x7]
  80:	f9401568 	ldr	x8, [x11, #40]
  84:	f9401847 	ldr	x7, [x2, #48]
  88:	f94000e7 	ldr	x7, [x7]
  8c:	8b0900e7 	add	x7, x7, x9
  90:	f90000e0 	str	x0, [x7]
  94:	f9401968 	ldr	x8, [x11, #48]
  98:	f9401c47 	ldr	x7, [x2, #56]
  9c:	f94000e7 	ldr	x7, [x7]
  a0:	8b0900e7 	add	x7, x7, x9
  a4:	f90000e0 	str	x0, [x7]
  a8:	f9401d68 	ldr	x8, [x11, #56]
  ac:	f9402047 	ldr	x7, [x2, #64]
  b0:	f94000e7 	ldr	x7, [x7]
  b4:	8b0900e7 	add	x7, x7, x9
  b8:	f90000e0 	str	x0, [x7]
  bc:	f9402168 	ldr	x8, [x11, #64]
  c0:	f9402447 	ldr	x7, [x2, #72]
  c4:	f94000e7 	ldr	x7, [x7]
  c8:	8b0900e7 	add	x7, x7, x9
  cc:	f90000e0 	str	x0, [x7]
  d0:	f9402568 	ldr	x8, [x11, #72]
  d4:	f9402847 	ldr	x7, [x2, #80]
  d8:	f94000e7 	ldr	x7, [x7]
  dc:	8b0900e7 	add	x7, x7, x9
  e0:	f90000e0 	str	x0, [x7]
  e4:	f9402968 	ldr	x8, [x11, #80]
  e8:	f9402c47 	ldr	x7, [x2, #88]
  ec:	f94000e7 	ldr	x7, [x7]
  f0:	8b0900e7 	add	x7, x7, x9
  f4:	f90000e0 	str	x0, [x7]
  f8:	f9402d68 	ldr	x8, [x11, #88]
  fc:	f9403047 	ldr	x7, [x2, #96]
 100:	f94000e7 	ldr	x7, [x7]
 104:	8b0900e7 	add	x7, x7, x9
 108:	f90000e0 	str	x0, [x7]
 10c:	f9403168 	ldr	x8, [x11, #96]
 110:	f9403447 	ldr	x7, [x2, #104]
 114:	f94000e7 	ldr	x7, [x7]
 118:	8b0900e7 	add	x7, x7, x9
 11c:	f90000e0 	str	x0, [x7]
 120:	f9403568 	ldr	x8, [x11, #104]
 124:	f9403847 	ldr	x7, [x2, #112]
 128:	f94000e7 	ldr	x7, [x7]
 12c:	8b0900e7 	add	x7, x7, x9
 130:	f90000e0 	str	x0, [x7]
 134:	f9403968 	ldr	x8, [x11, #112]
 138:	f9403c47 	ldr	x7, [x2, #120]
 13c:	f94000e7 	ldr	x7, [x7]
 140:	8b0900e7 	add	x7, x7, x9
 144:	f90000e0 	str	x0, [x7]
 148:	f9403d68 	ldr	x8, [x11, #120]
 14c:	d280100c 	mov	x12, #0x80                  	// #128
 150:	8b0c0129 	add	x9, x9, x12
 154:	8a0a0129 	and	x9, x9, x10
 158:	8b09002b 	add	x11, x1, x9
 15c:	f1000400 	subs	x0, x0, #0x1
 160:	54fff561 	b.ne	0xc  // b.any
 164:	aa0803e0 	mov	x0, x8
 168:	d65f03c0 	ret

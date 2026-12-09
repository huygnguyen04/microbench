00000000004016e0 <loop>:
  4016e0:	stp	x29, x30, [sp, #-16]!
  4016e4:	adrp	x0, 4b5000 <_dl_main_map+0x80>
  4016e8:	add	x0, x0, #0x910
  4016ec:	mov	x29, sp
  4016f0:	mov	x2, #0x400                 	// #1024
  4016f4:	add	x0, x0, #0x5d0
  4016f8:	adrp	x1, 4b0000 <.got.plt+0x18>
  4016fc:	add	x1, x1, #0x50
  401700:	bl	4002a0 <.plt+0x10>
  401704:	ldp	x29, x30, [sp], #16
  401708:	b	401288 <mergeSort.constprop.0>

Disassembly of section .fini:

== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	4002c0 <.plt+0x30>
bl	4002c0 <.plt+0x30>
bl	4020cc <_setjmp>
bl	426dc0 <__ioctl>
bl	426dc0 <__ioctl>
bl	4016e0 <loop>
bl	400ae0 <m1_roi_end>
bl	400848 <m1roi_open>

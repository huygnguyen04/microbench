
== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	40204c <_setjmp>
bl	401200 <mergeSort.constprop.0>
bl	402140 <__libc_longjmp>
bl	426d40 <__ioctl>
bl	426d40 <__ioctl>
bl	401200 <mergeSort.constprop.0>
bl	426d40 <__ioctl>
bl	426180 <__libc_read>
bl	426f80 <syscall>
bl	403ae0 <_IO_printf>
bl	403ae0 <_IO_printf>
bl	413940 <_IO_puts>
bl	4132c0 <_IO_fflush>
bl	400920 <m1roi_fail>
bl	413660 <_IO_fwrite>
bl	400948 <m1roi_open>

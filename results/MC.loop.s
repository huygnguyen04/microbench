
== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine ==
bl	40164c <_setjmp>
bl	401740 <__libc_longjmp>
bl	426340 <__ioctl>
bl	426340 <__ioctl>
bl	400be0 <loop3>
bl	426340 <__ioctl>
bl	425780 <__libc_read>
bl	426580 <syscall>
bl	4030e0 <_IO_printf>
bl	4030e0 <_IO_printf>
bl	412f40 <_IO_puts>
bl	4128c0 <_IO_fflush>
bl	400920 <m1roi_fail>
bl	412c60 <_IO_fwrite>
bl	400948 <m1roi_open>

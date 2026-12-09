
== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40160c <_setjmp>
bl	426300 <__ioctl>
bl	426300 <__ioctl>
bl	400be0 <loop3>
bl	400a60 <m1_roi_end>
bl	4007c8 <m1roi_open>


== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) ==
bl	40168c <_setjmp>
bl	426380 <__ioctl>
bl	426380 <__ioctl>
bl	400c20 <loop3>
bl	400aa0 <m1_roi_end>
bl	400808 <m1roi_open>

# ARM64 port: gcc's ARM64 backend uses a jump table only for 11 or more cases, so the
# 10-case switch became a tree of compare-and-branch (with cases 1 and 6/7 merged by
# csel) instead of the indirect branch through a jump table that x86 gcc emits (its
# threshold is 5). Use the x86 threshold so the switch is again one indirect branch.
CFLAGS+=--param case-values-threshold=5
include ../make.rules

# ARM64 port: gcc's ARM64 backend uses a jump table only for 11 or more case clusters, and
# this switch has 10 (each "case a:case b:case c:" range counts as one), so it became a
# tree of compare-and-branch instead of the indirect branch through a jump table that x86
# gcc emits (its threshold is 5). Use the x86 threshold so the switch is again one
# indirect branch (same fix as CS1).
CFLAGS+=--param case-values-threshold=5
include ../make.rules

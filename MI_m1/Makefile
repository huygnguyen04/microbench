# M1 version: keep the eight load streams scalar (gcc -O3 vectorized MI's loop into
# 16-byte loads behind a shuffle chain) and keep each load a separate 4-byte ldr
# (gcc would otherwise pair adjacent loads into ldp).
CFLAGS+=-fno-tree-vectorize --param=aarch64-ldp-policy=never
include ../make.rules

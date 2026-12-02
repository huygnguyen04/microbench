# ARM64 port: gcc -O3 vectorized the independent adds into NEON vector adds, which
# no longer tests scalar integer execution. Keep the loop scalar.
CFLAGS+=-fno-tree-vectorize
include ../make.rules

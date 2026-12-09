# M1 version: one 4-byte str per element. gcc -O3 vectorized STc's store loop into 16-byte
# NEON stores; keep it scalar, and do not let gcc pair the unrolled stores into stp.
CFLAGS+=-fno-tree-vectorize --param=aarch64-stp-policy=never
include ../make.rules

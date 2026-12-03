# ARM64 port: gcc -O3 vectorized the consecutive int stores into 16-byte NEON stores
# (str q, one per 4 elements, with a vector add making the next values), which no longer
# tests one store per element. Keep the store loop scalar.
CFLAGS+=-fno-tree-vectorize
include ../make.rules

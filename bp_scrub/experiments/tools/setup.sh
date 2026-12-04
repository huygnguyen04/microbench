#!/bin/bash
# Build the experiment binaries (runs ON the M1, in the work folder; no lock needed: builds use CPUs 0-3).
# src/ holds a copy of the repository files (m1_roi.h common.h make.rules make.config rand_c_arr.py + dirs).
set -euo pipefail
mkdir -p bin
cd src
b() {  # b DIR OUTNAME [extra make vars]
  local d=$1 o=$2; shift 2
  (cd "$d" && make -s clean && rm -f randArr.h && make -s "$@" && cp bench "../../bin/$o")
}
b CCh CCh
b CCa CCa
b CS1 CS1
b CRm CRm
b CCm CCm
b ED1 ED1
# CCh with different random data (same code, same addresses): seeds 2..4
for s in 2 3 4; do
  rm -rf CCh_s$s; cp -r CCh CCh_s$s
  echo "--len=16384 --range=2 --seed=$s" > CCh_s$s/rand_arr_args.txt
  b CCh_s$s CCh_s$s
done
# CCh identical code and data, whole image moved to a different virtual address:
#  hi: +0x10000000 (same low 28 address bits);  lo: text segment moved by 0x11040 bytes
b CCh CCh_hi CFLAGS="-O3 -DMAGIC -I../ -fno-ipa-pure-const -Wl,-Ttext-segment=0x10400000"
b CCh CCh_lo CFLAGS="-O3 -DMAGIC -I../ -fno-ipa-pure-const -Wl,-Ttext-segment=0x411040"
cd ..
for f in bin/*; do printf '%-10s loop=%s randArr=%s\n' "$(basename $f)" "$(nm $f | awk '$3=="loop"||$3=="mergeSort"{print $1}')" "$(nm $f | awk '$3=="randArr"{print $1}')"; done

#!/bin/sh
set -eu
cd "$(dirname "$0")"
CLANG=${CLANG:-/opt/homebrew/opt/llvm/bin/clang}
mkdir -p target/deploy

lean -c target/Fib.c Fib.lean

"$CLANG" --target=bpfel -mcpu=v4 -O3 -ffreestanding -DNDEBUG \
  -Dlean_dec_ref_cold=sol_panic_ -emit-llvm -c \
  -I"$(lean --print-prefix)/include" target/Fib.c -o target/Fib.bc

sbpf-linker -O3 --cpu v4 --arch=v3 --cpu-features=+allows-misaligned-mem-access \
  --llvm-args=-bpf-stack-size=4096 \
  --llvm-args=--bpf-max-stores-per-memfunc=5 \
  --llvm-args=--disable-gotox \
  --llvm-args=--disable-ldsx \
  --llvm-args=--disable-movsx \
  --llvm-args=--disable-bswap \
  --llvm-args=--disable-gotol \
  --export entrypoint \
  -o target/deploy/fib.so target/Fib.bc 2>target/sbpf-linker.log || { cat target/sbpf-linker.log; exit 1; }

echo "built target/deploy/fib.so ($(wc -c < target/deploy/fib.so | tr -d ' ') bytes)"

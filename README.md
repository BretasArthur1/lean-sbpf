# lean-sbpf

Compile a Lean 4 function to an SBPFv3 Solana program with `sbpf-linker`, then run it in Mollusk.

```
Fib.lean --(lean -c)->  Fib.c --(clang -emit-llvm)-> Fib.bc --(sbpf-linker)-> fib.so 
```

```sh
./build.sh              
cargo test     
```
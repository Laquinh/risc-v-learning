## Introduction
Small programs written in RISC-V assembly.

## How to use the repo
A file `main.s` may be compiled by running:
```sh
riscv64-linux-gnu-as -o main.o main.s
riscv64-linux-gnu-ld -o main main.o
```

It may be executed by running:
```sh
qemu-riscv64 ./main
```

A dump may be obtained by running:
```sh
riscv64-linux-gnu-objdump -D main
```

## Useful resources
* Linux syscalls for all architectures: https://gpages.juszkiewicz.com.pl/syscalls-table/syscalls.html
* `man` page for `write(2)`: https://www.man7.org/linux/man-pages/man2/write.2.html
* RISC-V cheatsheet: https://cs107e.github.io/readings/RISC-V-cheatsheet-RV32I-4-3.pdf
* Another cheatsheet: https://projectf.io/posts/riscv-cheat-sheet/#rv32-abi-registers

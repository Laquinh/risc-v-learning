	.text
	.global _start

_start:
addi a0, x0, 1
#lui a1, %hi(helloworld)
#addi a1, a1, %lo(helloworld)
la a1, helloworld
addi a2, x0, 13
addi a7, x0, 64
ecall

addi a0, x0, 0
addi a7, x0, 93
ecall

	.data
helloworld: .string "hello, world\n"

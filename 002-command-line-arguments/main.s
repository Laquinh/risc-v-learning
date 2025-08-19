	.text
	.global _start

_length:
	mv t0, a0
	li t1, 0

	loop:
		lb t2, 0(t0)
		beq t2, zero, done
		addi t0, t0, 1
		addi t1, t1, 1
		j loop
	done:
	
	mv a0, t1
	ret

_start:
	ld a0, 8(sp)
	call _length
	mv t0, a0

	li a0, 1
	ld a1, 8(sp)
	mv a2, t0
	li a7, 64
	ecall

	li a0, 1
	la a1, newline
	li a2, 1
	li a7, 64
	ecall

	li a0, 0
	li a7, 93
	ecall

	.data
newline: .string "\n"

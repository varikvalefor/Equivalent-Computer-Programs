.text
main:
	#define	namcu_s0 	s0
	li	namcu_s0,	0
main_lupe:
	addi	namcu_s0,	namcu_s0,	1
	mv	a0,	s0
	jal	isPrime
	beqz	a0,	main_lupe
	mv	a0,	namcu_s0
	jal	print
	j	main_lupe

	#undef	namcu_s0

isPrime:
	#define	namcu_a0	a0
	li	t0,	1
	bleu	namcu_a0,	t0,	isPrime_fanmo0
	li	t0,	2
	beq	namcu_a0,	t0,	isPrime_fanmo1
	andi	t0,	namcu_a0,	1
	beqz	t0,	isPrime_fanmo0
	/* DROP t0 */

	#define	curTVal_t0	t0
	li	curTVal_t0,	1
isPrime_lupe:
	addi	curTVal_t0,	curTVal_t0,	2
	mul	t1,	curTVal_t0,	curTVal_t0
	bgtu	t1,	namcu_a0,	isPrime_fanmo1

	remu	t1,	namcu_a0,	curTVal_t0
	beqz	t1,	isPrime_fanmo0
	j	isPrime_lupe
	#undef	namcu_a0
	#undef	curTVal_t0
isPrime_fanmo1:
	li	a0,	1
	ret
isPrime_fanmo0:
	li	a0,	0
	ret

print:
	#define	judri_a1	a1
	#define	tedilcu_a2	a2
	#define	judri0_a3	a3
	#define	LEN32	9	// log(2^32) / log(10)
	la	judri0_a3,	buf
	li	tedilcu_a2,	10
	addi	judri_a1,	judri0_a3,	LEN32

	beqz	a0,	print_cusku
print_lupe:
	addi	judri_a1,	judri_a1,	-1

	remu	t0,	a0,	tedilcu_a2
	addi	t0,	t0,	'0'
	sb	t0,	(judri_a1)

	divu	a0,	a0,	tedilcu_a2

	bnez	a0,	print_lupe
print_cusku:
	li	a0,	1
	li	a7,	64
	addi	t0,	judri0_a3,	LEN32 + 1
	sub	a2,	t0,	judri_a1
	ecall

	ret

.data
buf:	.ascii "XXXXXXXX\n"

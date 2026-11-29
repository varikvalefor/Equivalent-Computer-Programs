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
	#define	hexDiff_a2	a2
	#define	judri0_a3	a3
	#define	trajiDec_a4	a4
	la	judri0_a3,	buf
	addi	judri_a1,	judri0_a3,	8 - 1
	li	hexDiff_a2,	'A' - '9' - 1
	li	trajiDec_a4,	9
print_lupe:
	beqz	a0,	print_lupe_sutra0

	#define	lerfu_t1	t1
	#define	lerfuP_t1	t1
	andi	lerfuP_t1,	a0,	0xF

	ble	lerfuP_t1,	trajiDec_a4,	print_lupe_posthd
	addi	lerfuP_t1,	lerfuP_t1,	'A' - '9' - 1
print_lupe_posthd:
	addi	lerfu_t1,	lerfuP_t1,	'0'
	sb	lerfu_t1,	(judri_a1)
	#undef	lerfu_t1
	#undef	lerfuP_t1

	addi	judri_a1,	judri_a1,	-1
	srli	a0,	a0,	4
	bge	judri_a1,	judri0_a3,	print_lupe
	#undef	hexDiff_a2
	#undef	trajiDec_a4

print_cusku:
	li	a7,	64
	li	a0,	1
	la	a1,	buf
	li	a2,	8 + 1
	ecall

	ret

print_lupe_sutra0:
	li	t0,	'0'
0:
	sb	t0,	(judri_a1)
	addi	judri_a1,	judri_a1,	-1
	bge	judri_a1,	judri0_a3,	0b
	j	print_cusku
	#undef	judri_a1
	#undef	judri0_a3

.data
buf:	.ascii "XXXXXXXX\n"

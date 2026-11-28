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
	#define	curTVal_t0	t0
	li	curTVal_t0,	2
	li	t1,	1
	ble	namcu_a0,	t1,	isPrime_fanmo0
	/* DROP t1 */
isPrime_lupe:
	mul	t1,	curTVal_t0,	curTVal_t0
	bgt	t1,	namcu_a0,	isPrime_fanmo1

	rem	t1,	namcu_a0,	curTVal_t0
	beqz	t1,	isPrime_fanmo0
	addi	curTVal_t0,	curTVal_t0,	1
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
	#define	cabna_a3	a3
	#define	trajiDec_a4	a4
	la	judri_a1,	buf
	addi	judri_a1,	judri_a1,	7	# 8 - 1
	li	hexDiff_a2,	65 - 57 - 1	# AA - A9 - 1
	li	cabna_a3,	8
	li	trajiDec_a4,	9
print_lupe:
	#define	lerfu_t1	t1
	#define	lerfuP_t1	t1
	andi	lerfuP_t1,	a0,	0xF

	ble	lerfuP_t1,	trajiDec_a4,	print_lupe_posthd
	add	lerfuP_t1,	lerfuP_t1,	hexDiff_a2
print_lupe_posthd:
	addi	lerfu_t1,	lerfuP_t1,	48	# ASCII 0
	sb	lerfu_t1,	(judri_a1)
	#undef	lerfu_t1
	#undef	lerfuP_t1

	addi	judri_a1,	judri_a1,	-1
	srli	a0,	a0,	4
	addi	cabna_a3,	cabna_a3,	-1
	bnez	cabna_a3,	print_lupe

	#undef	judri_a1
	#undef	hexDiff_a2
	#undef	cabna_a3
	#undef	trajiDec_a4

	li	a7,	64
	li	a0,	1
	la	a1,	buf
	li	a2,	8 + 1
	ecall

	ret

.data
buf:	.ascii "XXXXXXXX\n"

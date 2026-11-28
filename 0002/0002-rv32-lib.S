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

buf:	.byte	9

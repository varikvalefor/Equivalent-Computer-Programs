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

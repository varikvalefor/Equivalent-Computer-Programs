// ni'o vy. goi la .varik. cu jinvi le du'u na mutce le ka ce'u jai zilsutra
// .i ku'i vy. kucli lo du'u xu kau frili cumki fa lo nu mutce le ka ce'u cmalu
.intel_syntax noprefix
.global	_start
.text

_start:
	MOV	RAX,	[cabna]
	ADD QWORD PTR	[cabna],	1
	CALL	isPrime

	CMP	RAX,	1
	JNE	_start
	MOV	RAX,	[cabna]
	DEC	RAX
	CALL	print
	JMP	_start

isPrime:
	#define NAMCU_R8	R8
	#define	CABDIV_RCX	RCX
	CMP	RAX,	1
	JLE	.fanmo0
	CMP	RAX,	2
	JE	.fanmo1
	MOV	NAMCU_R8,	RAX
	AND	AL,	1
	JZ	.fanmo0
	MOV	CABDIV_RCX,	1
.lupe:
	ADD	CABDIV_RCX,	2
	MOV	RAX,	CABDIV_RCX
	MUL	CABDIV_RCX
	CMP	RAX,	NAMCU_R8
	JG	.fanmo1

	/* DROP RAX */

	MOV	RAX,	NAMCU_R8
	DIV	CABDIV_RCX
	TEST	RDX,	RDX
	JNZ	.lupe
	#undef	NAMCU_R8
	#undef	CABDIV_RCX
.fanmo0:
	MOV	RAX,	0
	RET
.fanmo1:
	MOV	RAX,	1
	RET

print:
	MOV	RCX,	(64 / 4)
	MOV	R8,	RAX
	LEA	RDI,	buf + 15
print_lupe:
	MOV	RAX,	R8
	AND	RAX,	0xF
	CMP	RAX,	10
	JL	print_lupe_post_diff
	ADD	RAX,	'A' - '9' - 1
print_lupe_post_diff:
	ADD	RAX,	'0'
	MOV BYTE PTR	[RDI],	AL
	
	SHR	R8,	4
	DEC	RDI

	TEST	R8,	R8
	JZ	print_sutra0

	LOOP	print_lupe

print_cusku:
	MOV	RAX,	1
	MOV	RDI,	1
	LEA	RSI,	buf
	MOV	RDX,	(64 / 4) + 1
	SYSCALL

	RET

print_sutra0:
	DEC	RCX
print_sutra0_l:
	MOV BYTE PTR	[RDI],	'0'
	DEC	RDI
	LOOP	print_sutra0_l

	JMP	print_cusku

.data
cabna:	.quad 1
buf: .ascii "XXXXXXXXXXXXXXXX\n"

// ni'o vy. goi la .varik. cu jinvi le du'u na mutce le ka ce'u jai zilsutra
// .i ku'i vy. kucli lo du'u xu kau frili cumki fa lo nu mutce le ka ce'u cmalu
.intel_syntax noprefix
.global	_start
.text

_start:
	MOV	RAX,	[cabna]
	ADD QWORD PTR	[cabna],	1
	CALL	isPrime

	TEST	AL,	AL
	JZ	_start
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

	CALL	sqrt
	MOV	R9,	RAX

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
	XOR	RAX,	RAX
	RET
.fanmo1:
	MOV	RAX,	1
	RET

print:
	#define	LOG2P64DIV10	20	// log(2^64) / log(10)
	MOV	RCX,	LOG2P64DIV10
	LEA	RDI,	buf + LOG2P64DIV10
	MOV	R8,	10

	// .i li no frica ni'i zo'e joi le su'u zo'oi .0. jai sarcu
	TEST	RAX,	RAX
	JZ	print_lupe_doit
print_lupe:
	TEST	RAX,	RAX
	JZ	print_cusku
print_lupe_doit:
	DEC	RDI
	XOR	RDX,	RDX
	DIV	R8
	ADD	RDX,	'0'
	MOV BYTE PTR	[RDI],	DL
	LOOP	print_lupe
print_cusku:
	MOV	RAX,	1
	MOV	RSI,	RDI
	MOV	RDI,	RAX
	MOV	RDX,	LOG2P64DIV10 + 1
	SUB	RDX,	RCX
	SYSCALL

	RET
	#undef	LOG2P64DIV10

sqrt:
	XOR	R8,	R8
	MOV	R9,	RAX
	#define	TEFRINU_R10	R10
	MOV	TEFRINU_R10,	2
	#define	NAMCU_R11	R11
	MOV	NAMCU_R11,	R9
sqrt_lupe:
	MOV	RAX,	R9
	SUB	RAX,	R8
	CMP	RAX,	1
	JLE	sqrt_fanmo

	XOR	RDX,	RDX
	MOV	RAX,	R8
	ADD	RAX,	R9
	DIV	TEFRINU_R10
	MUL	RAX
	CMP	RAX,	NAMCU_R11
	JG	sqrt_lupe_zm
	POP	RAX
	MOV	R8,	RAX
	JMP	sqrt_lupe
sqrt_lupe_zm:
	POP	RAX
	MOV	R9,	RAX
	JMP	sqrt_lupe

sqrt_fanmo:
	MOV	RAX,	R9
	RET

.data
cabna:	.quad 1
buf: .ascii "XXXXXXXXXXXXXXXXXXXX\n"

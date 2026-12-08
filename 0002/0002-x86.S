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
	LEA	RDI,	buf
	MOV	R8,	10

	// .i li no frica ni'i zo'e joi le su'u zo'oi .0. jai sarcu
	TEST	RAX,	RAX
	JZ	print_lupe_doit
	JNZ	print_lupe_doit
print_lupe:
	TEST	RAX,	RAX
	JZ	print_cusku
print_lupe_doit:
	XOR	RDX,	RDX
	DIV	R8
	ADD	RDX,	'0'
	MOV BYTE PTR	[RDI + RCX - 1],	DL
	LOOP	print_lupe
print_cusku:
	MOV	RAX,	1
	MOV	RSI,	RDI
	ADD	RSI,	RCX
	MOV	RDI,	RAX
	MOV	RDX,	LOG2P64DIV10 + 1
	SUB	RDX,	RCX
	SYSCALL

	RET
	#undef	LOG2P64DIV10
.data
cabna:	.quad 1
buf: .ascii "XXXXXXXXXXXXXXXXXXXX\n"

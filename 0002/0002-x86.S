// ni'o vy. goi la .varik. cu jinvi le du'u na mutce le ka ce'u jai zilsutra
// .i ku'i vy. kucli lo du'u xu kau frili cumki fa lo nu mutce le ka ce'u cmalu
.intel_syntax noprefix
.global	_start
.text

_start:
	MOV	RAX,	[cabna]
	ADD QWORD PTR [cabna],	1
	CALL	isPrime

	CMP	RAX,	1
	JNE	_start
	MOV	RAX,	[cabna]
	SUB	RAX,	1
	CALL	print
	JMP	_start

isPrime:
	#define NAMCU_R8	R8
	#define	CABDIV_RCX	RCX
	CMP	RAX,	1
	JE	.fanmo0
	MOV	R8,	RAX
	MOV	CABDIV_RCX,	1
.lupe:
	INC	CABDIV_RCX
	MOV	RAX,	CABDIV_RCX
	MUL	CABDIV_RCX
	CMP	RAX,	R8
	JG	.fanmo1

	MOV	RAX,	R8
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
	MOV	R9, 'A' - '9' - 1
	LEA	RDI,	buf + 15
print_lupe:
	ADD	RAX,	'0'
	#define	DIFF_RBX	RBX
	MOV	DIFF_RBX,	R8
	AND	DIFF_RBX,	0xF
	CMP	DIFF_RBX,	10
	#undef	DIFF_RBX
	JL	print_lupe_post_diff
	ADD	RAX,	R9
print_lupe_post_diff:
	MOV BYTE PTR	[RDI],	AL
	
	SHR	R8,	4
	DEC RDI
	LOOP	print_lupe

	MOV	RAX,	1
	MOV	RDI,	1
	LEA	RSI,	buf
	MOV	RDX,	(64 / 4) + 1
	SYSCALL

	RET

.data
cabna:	.quad 1
buf: .ascii "XXXXXXXXXXXXXXXX\n"

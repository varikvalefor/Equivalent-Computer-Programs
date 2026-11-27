// ni'o vy. goi la .varik. cu jinvi le du'u na mutce le ka ce'u jai zilsutra
// .i ku'i vy. kucli lo du'u xu kau frili cumki fa lo nu mutce le ka ce'u cmalu
.intel_syntax noprefix
.global	_start
.text

_start:
	MOV	RAX,	[cabna]
	ADDQ	[cabna],	1
	CALLQ	isPrime

	CMP	RAX,	1
	JNE	_start
	MOV	RAX,	[cabna]
	SUB	RAX,	1
	CALL	print
	JMP	_start

isPrime:
	#define NAMCU_R8	R8
	MOV	R8,	RAX
	MOV	RCX,	1
.lupe:
	INC	RCX
	MOV	RAX,	RCX
	MUL	RCX
	CMP	RAX,	R8

	JG	.fanmo0
	MOV	RAX,	R8
	DIV	RCX
	TEST	RDX,	RDX
	JNZ	.lupe
	#undef	NAMCU_R8

	MOV	RAX,	0
	RET
.fanmo0:
	MOV	RAX,	1
	RET

print:
	MOV	RCX,	(64 / 4)
	MOV	R9, 65 - 57 - 1
	LEA	RDI,	buf
print_lupe:
	PUSH	RAX
	SHR	RAX,	(64 - 4)
	MOV	RBX,	RAX
	CMP	RBX,	10
	SETGE	AL
	MUL	R9	# ASCII A - ASCII 9
	ADD	RAX,	48	# ASCII 0
	ADD	RAX,	RBX
	MOV BYTE	[RDI-1],	AL
	POP	RAX
	
	SHL	RAX,	4
	INC RDI
	LOOP	print_lupe

	MOV	RAX,	1
	MOV	RDI,	1
	LEA	RSI,	buf
	MOV	RDX,	17
	SYSCALL

	RET

.data
cabna:	.quad 1
buf: .ascii "XXXXXXXXXXXXXXXX\n"

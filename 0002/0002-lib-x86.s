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
	MOV RAX,	[cabna]
	SUB RAX,	1
	CALL	print
	JMP	_start

isPrime:
	#define	NAMCU_R8	R8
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
	MOV R9, 65 - 57 - 1
print_lupe:
	PUSH	RCX
	PUSH	RAX
	CALL	print_0xF
	POP RAX
	POP RCX
	SHL	RAX,	4
	LOOP	print_lupe

	PUSH	'\n'
	MOV RAX,	1
	MOV RDI,	1
	MOV RSI,	RSP
	MOV RDX,	1
	SYSCALL
	POP RAX # junk

	RET

print_0xF:
	SHR RAX,	(64 - 4)
	MOV RBX,	RAX
	CMP	RBX,	10
	SETGE	AL
	MUL	R9	# ASCII A - ASCII 9
	ADD	RAX,	48	# ASCII 0
	ADD	RAX,	RBX

	PUSH	RAX
	MOV	RAX,	1 # WRITE
	MOV RDI,	1 # STDOUT
	MOV RSI,	RSP
	MOV RDX,	1
	SYSCALL
	
	POP RAX
print_0xF_fanmo:
	RET

.data
cabna:	.word 5

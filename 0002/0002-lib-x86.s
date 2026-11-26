// ni'o vy. goi la .varik. cu jinvi le du'u na mutce le ka ce'u jai zilsutra
// .i ku'i vy. kucli lo du'u xu kau frili cumki fa lo nu mutce le ka ce'u cmalu
.intel_syntax noprefix
.global	_start
.text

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

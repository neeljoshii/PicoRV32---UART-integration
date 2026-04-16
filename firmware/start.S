// This is free and unencumbered software released into the public domain.

#define ENABLE_RVTST
#define ENABLE_HELLO
#include "custom_ops.S"

	.section .text
	.global hello

/* --- BOOT VECTOR (0x00) --- */
reset_vec:
	j start

/* --- MAIN PROGRAM --- */
start:
	/* zero-initialize all registers */
	addi x1, zero, 0
	addi x2, zero, 0
	addi x3, zero, 0
	addi x4, zero, 0
	addi x5, zero, 0
	addi x6, zero, 0
	addi x7, zero, 0
	addi x8, zero, 0
	addi x9, zero, 0
	addi x10, zero, 0
	addi x11, zero, 0
	addi x12, zero, 0
	addi x13, zero, 0
	addi x14, zero, 0
	addi x15, zero, 0
	addi x16, zero, 0
	addi x17, zero, 0
	addi x18, zero, 0
	addi x19, zero, 0
	addi x20, zero, 0
	addi x21, zero, 0
	addi x22, zero, 0
	addi x23, zero, 0
	addi x24, zero, 0
	addi x25, zero, 0
	addi x26, zero, 0
	addi x27, zero, 0
	addi x28, zero, 0
	addi x29, zero, 0
	addi x30, zero, 0
	addi x31, zero, 0

	#ifdef ENABLE_RVTST
	#  define TEST(n) \
		.global n; \
		jal zero,n; \
		.global n ## _ret; \
		n ## _ret:
	#else
	#  define TEST(n) \
		.global n ## _ret; \
		n ## _ret:
	#endif

    // ... [Keep the rest of your run_lui / run_auipc blocks unchanged below this line!] ...

	#ifdef ENABLE_HELLO
		/* set stack pointer to 128KB top */
		lui sp,(128*1024)>>12

		/* call hello C code */
		jal ra, hello

		li t0, '1'
		beq a0, t0, run_lui

		li t0, '2'
		beq a0, t0, run_auipc

		j finish_tests

		run_lui:
			TEST(lui)       
			TEST(beq)
			TEST(bne)
			TEST(blt)
			TEST(bge)
			TEST(bltu)
			TEST(bgeu)
			TEST(lb)
			TEST(lh)
			TEST(lw)
			TEST(lbu)
			TEST(lhu)
			TEST(sb)
			TEST(sh)
			TEST(sw)
			TEST(div)
			TEST(divu)
			TEST(rem)
			TEST(remu)
			j finish_tests

		run_auipc:
			TEST(auipc)
			TEST(addi)
			TEST(slti)
			TEST(xori)
			TEST(ori)
			TEST(andi)
			TEST(slli)
			TEST(srli)
			TEST(srai)
			TEST(add)
			TEST(sub)
			TEST(sll)
			TEST(slt)
			TEST(xor)
			TEST(srl)
			TEST(sra)
			TEST(or)
			TEST(and)
			TEST(mulh)
			TEST(mulhsu)
			TEST(mulhu)
			TEST(mul)
			TEST(j)
			TEST(jal)
			TEST(jalr)
			TEST(simple)
			j finish_tests

		finish_tests:
	#endif

	/* print "DONE\n" */
	lui a0, 0x10000000>>12   
	addi a1,zero,'D'
	addi a2,zero,'O'
	addi a3,zero,'N'
	addi a4,zero,'E'
	addi a5,zero,'\n'
	sw a1,0(a0)              
	sw a2,0(a0)
	sw a3,0(a0)
	sw a4,0(a0)
	sw a5,0(a0)

	li a0, 0x20000000
	li a1, 123456789
	sw a1,0(a0)

	/* trap */
	j .
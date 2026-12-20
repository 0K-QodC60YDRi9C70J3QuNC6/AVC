	.file	"asm_bench.c"
	.text
	.p2align 4
	.type	lat_imul, @function
lat_imul:
.LFB7498:
	.cfi_startproc
	movq	%rdi, %rax
	testq	%rsi, %rsi
	jle	.L2
	xorl	%edx, %edx
	.p2align 4
	.p2align 3
.L3:
#APP
# 14 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 14 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 14 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 14 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 14 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 14 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 14 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 14 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 15 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 15 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 15 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 15 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 15 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 15 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 15 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 15 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
#NO_APP
	addq	$1, %rdx
	cmpq	%rdx, %rsi
	jne	.L3
.L2:
	ret
	.cfi_endproc
.LFE7498:
	.size	lat_imul, .-lat_imul
	.p2align 4
	.type	tp_imul, @function
tp_imul:
.LFB7499:
	.cfi_startproc
	testq	%rdi, %rdi
	jle	.L9
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	xorl	%r11d, %r11d
	movq	%rdi, %rbx
	movl	$8, %r10d
	movl	$7, %ecx
	movl	$6, %eax
	movl	$5, %esi
	movl	$4, %edi
	movl	$3, %r8d
	movl	$2, %r9d
	movl	$1, %edx
	.p2align 4
	.p2align 3
.L8:
#APP
# 25 "asm_bench.c" 1
	imul %rdx, %rdx
# 0 "" 2
# 25 "asm_bench.c" 1
	imul %r9, %r9
# 0 "" 2
# 25 "asm_bench.c" 1
	imul %r8, %r8
# 0 "" 2
# 25 "asm_bench.c" 1
	imul %rdi, %rdi
# 0 "" 2
# 25 "asm_bench.c" 1
	imul %rsi, %rsi
# 0 "" 2
# 25 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 25 "asm_bench.c" 1
	imul %rcx, %rcx
# 0 "" 2
# 25 "asm_bench.c" 1
	imul %r10, %r10
# 0 "" 2
# 26 "asm_bench.c" 1
	imul %rdx, %rdx
# 0 "" 2
# 26 "asm_bench.c" 1
	imul %r9, %r9
# 0 "" 2
# 26 "asm_bench.c" 1
	imul %r8, %r8
# 0 "" 2
# 26 "asm_bench.c" 1
	imul %rdi, %rdi
# 0 "" 2
# 26 "asm_bench.c" 1
	imul %rsi, %rsi
# 0 "" 2
# 26 "asm_bench.c" 1
	imul %rax, %rax
# 0 "" 2
# 26 "asm_bench.c" 1
	imul %rcx, %rcx
# 0 "" 2
# 26 "asm_bench.c" 1
	imul %r10, %r10
# 0 "" 2
#NO_APP
	addq	$1, %r11
	cmpq	%r11, %rbx
	jne	.L8
	xorq	%r9, %rdx
	popq	%rbx
	.cfi_def_cfa_offset 8
	xorq	%r8, %rdx
	xorq	%rdi, %rdx
	xorq	%rsi, %rdx
	xorq	%rdx, %rax
	xorq	%rcx, %rax
	xorq	%r10, %rax
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	.cfi_restore 3
	movl	$8, %eax
	ret
	.cfi_endproc
.LFE7499:
	.size	tp_imul, .-tp_imul
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"lat"
.LC1:
	.string	"tp"
.LC3:
	.string	"%s,%ld,%lu,%.9f,%lu\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB7500:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	$1000000, %ebx
	subq	$32, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	cmpl	$1, %edi
	jg	.L31
.L16:
	lfence
	rdtsc
	lfence
	salq	$32, %rdx
	orq	%rdx, %rax
	movq	%rax, %r10
.L26:
	movq	%rbx, %rsi
	movl	$3, %edi
	movq	%r10, (%rsp)
	call	lat_imul
	movq	%rax, %r9
	rdtscp
	movl	%ecx, 20(%rsp)
	salq	$32, %rdx
	orq	%rdx, %rax
	lfence
	subq	(%rsp), %rax
	movq	%rax, %r8
	js	.L21
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
.L22:
	pxor	%xmm1, %xmm1
	leaq	.LC0(%rip), %rdx
	cvtsi2sdq	%rbx, %xmm1
	mulsd	.LC2(%rip), %xmm1
	divsd	%xmm1, %xmm0
.L23:
	movq	%rbx, %rcx
	movl	$2, %edi
	movl	$1, %eax
	leaq	.LC3(%rip), %rsi
	call	__printf_chk@PLT
	xorl	%eax, %eax
	jmp	.L15
.L31:
	movl	%edi, %ecx
	movq	8(%rsi), %rdi
	movq	%rsi, (%rsp)
	movl	$10, %edx
	xorl	%esi, %esi
	movl	%ecx, 12(%rsp)
	call	__isoc23_strtol@PLT
	cmpl	$2, 12(%rsp)
	movq	(%rsp), %r8
	movq	%rax, %rbx
	jne	.L17
	testq	%rax, %rax
	jg	.L16
.L19:
	movl	$2, %eax
.L15:
	movq	24(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L32
	addq	$32, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L17:
	.cfi_restore_state
	movq	16(%r8), %rdi
	movl	$10, %edx
	xorl	%esi, %esi
	call	__isoc23_strtol@PLT
	movq	%rax, %rcx
	testq	%rbx, %rbx
	jle	.L19
	leal	-1(%rax), %eax
	cmpl	$1, %eax
	ja	.L19
	lfence
	rdtsc
	lfence
	salq	$32, %rdx
	movq	%rax, %rsi
	orq	%rdx, %rsi
	subl	$1, %ecx
	movq	%rsi, %r10
	je	.L26
	movq	%rbx, %rdi
	movq	%rsi, (%rsp)
	call	tp_imul
	movq	%rax, %r9
	rdtscp
	movl	%ecx, 20(%rsp)
	salq	$32, %rdx
	orq	%rdx, %rax
	lfence
	subq	(%rsp), %rax
	movq	%rax, %r8
	js	.L24
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
.L25:
	pxor	%xmm1, %xmm1
	leaq	.LC1(%rip), %rdx
	cvtsi2sdq	%rbx, %xmm1
	mulsd	.LC2(%rip), %xmm1
	divsd	%xmm1, %xmm0
	jmp	.L23
.L21:
	movq	%r8, %rdx
	shrq	%rax
	pxor	%xmm0, %xmm0
	andl	$1, %edx
	orq	%rdx, %rax
	cvtsi2sdq	%rax, %xmm0
	addsd	%xmm0, %xmm0
	jmp	.L22
.L24:
	movq	%r8, %rdx
	shrq	%rax
	pxor	%xmm0, %xmm0
	andl	$1, %edx
	orq	%rdx, %rax
	cvtsi2sdq	%rax, %xmm0
	addsd	%xmm0, %xmm0
	jmp	.L25
.L32:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE7500:
	.size	main, .-main
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	0
	.long	1076887552
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:

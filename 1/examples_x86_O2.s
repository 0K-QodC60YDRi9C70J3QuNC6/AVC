	.file	"assembly_examples.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	max2
	.type	max2, @function
max2:
.LFB0:
	.cfi_startproc
	cmp	edi, esi
	mov	eax, esi
	cmovge	eax, edi
	ret
	.cfi_endproc
.LFE0:
	.size	max2, .-max2
	.p2align 4
	.globl	max3
	.type	max3, @function
max3:
.LFB1:
	.cfi_startproc
	cmp	esi, edx
	mov	eax, edi
	cmovl	esi, edx
	cmp	esi, edi
	cmovge	eax, esi
	ret
	.cfi_endproc
.LFE1:
	.size	max3, .-max3
	.p2align 4
	.globl	sum
	.type	sum, @function
sum:
.LFB2:
	.cfi_startproc
	test	rsi, rsi
	jle	.L7
	lea	rdx, [rdi+rsi*8]
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L6:
	add	rax, QWORD PTR [rdi]
	add	rdi, 8
	cmp	rdi, rdx
	jne	.L6
	ret
	.p2align 4,,10
	.p2align 3
.L7:
	xor	eax, eax
	ret
	.cfi_endproc
.LFE2:
	.size	sum, .-sum
	.p2align 4
	.globl	f
	.type	f, @function
f:
.LFB3:
	.cfi_startproc
	test	rdi, rdi
	jle	.L12
	xor	eax, eax
	xor	edx, edx
	.p2align 4,,10
	.p2align 3
.L11:
	mov	rcx, rax
	imul	rcx, rax
	add	rax, 1
	add	rdx, rcx
	cmp	rdi, rax
	jne	.L11
	mov	rax, rdx
	ret
	.p2align 4,,10
	.p2align 3
.L12:
	xor	edx, edx
	mov	rax, rdx
	ret
	.cfi_endproc
.LFE3:
	.size	f, .-f
	.ident	"GCC: (Debian 12.2.0-14+deb12u1) 12.2.0"
	.section	.note.GNU-stack,"",@progbits

# threshold_if
threshold_if:
.LFB2108:
	endbr64
	movl	%edx, %ecx
	testl	%esi, %esi
	je	.L5
	movl	%esi, %esi
	xorl	%edx, %edx
	leaq	(%rdi,%rsi,4), %rsi
.L4:
	movslq	(%rdi), %rax
	cmpl	%ecx, %eax
	jge	.L3
	addq	%rax, %rdx
.L3:
	addq	$4, %rdi
	cmpq	%rsi, %rdi
	jne	.L4
	movq	%rdx, %rax
	ret
.L5:
	xorl	%edx, %edx
	movq	%rdx, %rax
	ret
.LFE2108:

# threshold_ternary
threshold_ternary:
.LFB2109:
	endbr64
	movl	%edx, %r8d
	testl	%esi, %esi
	je	.L12
	movl	%esi, %esi
	xorl	%edx, %edx
	leaq	(%rdi,%rsi,4), %rsi
.L11:
	movslq	(%rdi), %rax
	movq	%rax, %rcx
	addq	%rdx, %rax
	cmpl	%r8d, %ecx
	cmovl	%rax, %rdx
	addq	$4, %rdi
	cmpq	%rsi, %rdi
	jne	.L11
	movq	%rdx, %rax
	ret
.L12:
	xorl	%edx, %edx
	movq	%rdx, %rax
	ret
.LFE2109:

# threshold_mul
threshold_mul:
.LFB2110:
	endbr64
	movl	%edx, %ecx
	testl	%esi, %esi
	je	.L17
	movl	%esi, %esi
	xorl	%edx, %edx
	leaq	(%rdi,%rsi,4), %r8
	xorl	%esi, %esi
.L16:
	movslq	(%rdi), %rax
	cmpl	%ecx, %eax
	cmovge	%rsi, %rax
	addq	$4, %rdi
	addq	%rax, %rdx
	cmpq	%rdi, %r8
	jne	.L16
	movq	%rdx, %rax
	ret
.L17:
	xorl	%edx, %edx
	movq	%rdx, %rax
	ret
.LFE2110:

# threshold_all
threshold_all:
.LFB2111:
	endbr64
	testl	%esi, %esi
	je	.L22
	movl	%esi, %esi
	xorl	%eax, %eax
	leaq	(%rdi,%rsi,4), %rcx
.L21:
	movslq	(%rdi), %rdx
	addq	$4, %rdi
	addq	%rdx, %rax
	cmpq	%rcx, %rdi
	jne	.L21
	ret
.L22:
	xorl	%eax, %eax
	ret
.LFE2111:

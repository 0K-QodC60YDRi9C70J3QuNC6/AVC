# ascii_compare
ascii_compare:
.LFB2164:
	endbr64
	leaq	1000000(%rdi), %rcx
	xorl	%edx, %edx
.L25:
	movzbl	(%rdi), %eax
	subl	$97, %eax
	cmpb	$25, %al
	setbe	%al
	addq	$1, %rdi
	movzbl	%al, %eax
	addq	%rax, %rdx
	cmpq	%rdi, %rcx
	jne	.L25
	movq	%rdx, %rax
	ret
.LFE2164:

# ascii_table
ascii_table:
.LFB2165:
	endbr64
	leaq	1000000(%rdi), %rcx
	xorl	%eax, %eax
.L28:
	movzbl	(%rdi), %edx
	addq	$1, %rdi
	movzbl	(%rsi,%rdx), %edx
	addq	%rdx, %rax
	cmpq	%rdi, %rcx
	jne	.L28
	ret
.LFE2165:

# order_if
order_if:
.LFB2166:
	endbr64
	leaq	12000000(%rdi), %r8
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	jmp	.L33
.L36:
	addq	$12, %rdi
	addq	%rax, %rsi
	cmpq	%rdi, %r8
	je	.L35
.L33:
	movl	4(%rdi), %edx
	movl	(%rdi), %eax
	imulq	%rdx, %rax
	movl	8(%rdi), %edx
	testl	%edx, %edx
	jne	.L36
	addq	$12, %rdi
	addq	%rax, %rcx
	cmpq	%rdi, %r8
	jne	.L33
.L35:
	leaq	(%rcx,%rcx,2), %rax
	addq	%rsi, %rax
	ret
.LFE2166:

# order_split
order_split:
.LFB2167:
	endbr64
	movq	%rdx, %r9
	movq	%rdi, %rax
	movq	%rsi, %r10
	xorl	%edx, %edx
	leaq	12000000(%rdi), %rdi
	xorl	%ecx, %ecx
	jmp	.L40
.L53:
	movq	(%rax), %r8
	movl	%ecx, %esi
	addq	$12, %rax
	addl	$1, %ecx
	leaq	(%rsi,%rsi,2), %rsi
	movq	%r8, (%r10,%rsi,4)
	movl	-4(%rax), %r8d
	movl	%r8d, 8(%r10,%rsi,4)
	cmpq	%rax, %rdi
	je	.L52
.L40:
	movl	8(%rax), %esi
	testl	%esi, %esi
	jne	.L53
	movq	(%rax), %r8
	movl	%edx, %esi
	addq	$12, %rax
	addl	$1, %edx
	leaq	(%rsi,%rsi,2), %rsi
	movq	%r8, (%r9,%rsi,4)
	movl	-4(%rax), %r8d
	movl	%r8d, 8(%r9,%rsi,4)
	cmpq	%rax, %rdi
	jne	.L40
.L52:
	testl	%ecx, %ecx
	je	.L45
	leaq	(%rcx,%rcx,2), %rax
	xorl	%ecx, %ecx
	leaq	(%r10,%rax,4), %rdi
.L42:
	movl	(%r10), %eax
	movl	4(%r10), %esi
	addq	$12, %r10
	imulq	%rsi, %rax
	addq	%rax, %rcx
	cmpq	%r10, %rdi
	jne	.L42
.L41:
	testl	%edx, %edx
	je	.L37
	leaq	(%rdx,%rdx,2), %rax
	xorl	%edx, %edx
	leaq	(%r9,%rax,4), %rdi
.L44:
	movl	(%r9), %eax
	movl	4(%r9), %esi
	addq	$12, %r9
	imulq	%rsi, %rax
	addq	%rax, %rdx
	cmpq	%r9, %rdi
	jne	.L44
	leaq	(%rdx,%rdx,2), %rax
	addq	%rax, %rcx
.L37:
	movq	%rcx, %rax
	ret
.L45:
	xorl	%ecx, %ecx
	jmp	.L41
.LFE2167:

# increment_if
increment_if:
.LFB2168:
	endbr64
	leaq	8000000(%rdi), %rcx
	xorl	%edx, %edx
.L56:
	movl	(%rdi), %eax
	cmpl	$1, 4(%rdi)
	sbbl	$-1, %eax
	addq	$8, %rdi
	cltq
	addq	%rax, %rdx
	cmpq	%rcx, %rdi
	jne	.L56
	movq	%rdx, %rax
	ret
.LFE2168:

# increment_arith
increment_arith:
.LFB2169:
	endbr64
	leaq	8000000(%rdi), %rcx
	xorl	%edx, %edx
.L59:
	movl	4(%rdi), %eax
	addl	(%rdi), %eax
	addq	$8, %rdi
	cltq
	addq	%rax, %rdx
	cmpq	%rdi, %rcx
	jne	.L59
	movq	%rdx, %rax
	ret
.LFE2169:

# increment_cmov
increment_cmov:
.LFB2173:
	endbr64
	leaq	8000000(%rdi), %r8
	xorl	%edx, %edx
.L69:
	movl	(%rdi), %eax
	movl	4(%rdi), %esi
	addq	$8, %rdi
	leal	1(%rax), %ecx
	testl %esi, %esi; cmovnel %ecx, %eax
	cltq
	addq	%rax, %rdx
	cmpq	%r8, %rdi
	jne	.L69
	movq	%rdx, %rax
	ret
.LFE2173:

# zero_if
zero_if:
.LFB2170:
	endbr64
	leaq	8000000(%rdi), %rdx
	xorl	%eax, %eax
.L63:
	movl	4(%rdi), %ecx
	testl	%ecx, %ecx
	jne	.L62
	movslq	(%rdi), %rcx
	addq	%rcx, %rax
.L62:
	addq	$8, %rdi
	cmpq	%rdx, %rdi
	jne	.L63
	ret
.LFE2170:

# zero_arith
zero_arith:
.LFB2171:
	endbr64
	leaq	8000000(%rdi), %rsi
	xorl	%edx, %edx
.L66:
	movl	$1, %eax
	subl	4(%rdi), %eax
	addq	$8, %rdi
	imull	-8(%rdi), %eax
	cltq
	addq	%rax, %rdx
	cmpq	%rdi, %rsi
	jne	.L66
	movq	%rdx, %rax
	ret
.LFE2171:

# zero_cmov
zero_cmov:
.LFB2174:
	endbr64
	leaq	8000000(%rdi), %r8
	xorl	%edx, %edx
	xorl	%esi, %esi
.L72:
	movl	4(%rdi), %ecx
	movl	(%rdi), %eax
	addq	$8, %rdi
	testl %ecx, %ecx; cmovnel %esi, %eax
	cltq
	addq	%rax, %rdx
	cmpq	%r8, %rdi
	jne	.L72
	movq	%rdx, %rax
	ret
.LFE2174:

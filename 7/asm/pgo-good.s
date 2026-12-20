# hot_path
hot_path:
.LFB2135:
	endbr64
	pushq	%r13
	leaq	8000000(%rdi), %r13
	pushq	%r12
	leaq	_ZL5table(%rip), %r12
	pushq	%rbp
	xorl	%ebp, %ebp
	pushq	%rbx
	movq	%rdi, %rbx
	pushq	%rcx
	jmp	.L64
.L71:
	leal	1(%rdi), %eax
	addq	$8, %rbx
	addq	%rax, %rbp
	cmpq	%r13, %rbx
	je	.L61
.L64:
	movl	4(%rbx), %eax
	movl	(%rbx), %edi
	cmpl	$7, %eax
	ja	.L69
	testl	%eax, %eax
	je	.L71
	call	*(%r12,%rax,8)
	addq	$8, %rbx
	movl	%eax, %eax
	addq	%rax, %rbp
	cmpq	%r13, %rbx
	jne	.L64
.L61:
	popq	%rdx
	movq	%rbp, %rax
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.section	.text.unlikely
	.type	hot_path.cold, @function
hot_path.cold:
.LFSB2135:
.L69:
	call	rare_error
.LFE2135:
	.section	.text.hot

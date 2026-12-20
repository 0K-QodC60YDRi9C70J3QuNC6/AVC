# hot_path
hot_path:
.LFB2135:
	endbr64
	pushq	%r14
	movq	%rdi, %r14
	pushq	%r13
	leaq	_ZL5table(%rip), %r13
	pushq	%r12
	leaq	op7(%rip), %r12
	pushq	%rbp
	leaq	8000000(%rdi), %rbp
	pushq	%rbx
	xorl	%ebx, %ebx
	jmp	.L71
.L79:
	call	op7
	addq	$8, %r14
	movl	%eax, %eax
	addq	%rax, %rbx
	cmpq	%rbp, %r14
	je	.L66
.L71:
	movl	4(%r14), %eax
	movl	(%r14), %edi
	cmpl	$7, %eax
	ja	.L76
	testl	%eax, %eax
	je	.L78
	movq	0(%r13,%rax,8), %rax
	cmpq	%r12, %rax
	je	.L79
	call	*%rax
.L69:
	movl	%eax, %edi
	addq	$8, %r14
	addq	%rdi, %rbx
	cmpq	%rbp, %r14
	jne	.L71
.L66:
	movq	%rbx, %rax
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	ret
.L78:
	leal	1(%rdi), %eax
	jmp	.L69
	.section	.text.unlikely
	.type	hot_path.cold, @function
hot_path.cold:
.LFSB2135:
.L76:
	call	rare_error
.LFE2135:
	.section	.text.hot

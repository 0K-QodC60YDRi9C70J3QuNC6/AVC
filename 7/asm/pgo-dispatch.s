# hot_path
hot_path:
.LFB2135:
	endbr64
	pushq	%r13
	leaq	8000000(%rdi), %r13
	pushq	%r12
	xorl	%r12d, %r12d
	pushq	%rbp
	leaq	_ZL5table(%rip), %rbp
	pushq	%rbx
	movq	%rdi, %rbx
	subq	$8, %rsp
	jmp	.L59
.L64:
	leal	1(%rdi), %eax
	addq	$8, %rbx
	movl	%eax, %eax
	addq	%rax, %r12
	cmpq	%r13, %rbx
	je	.L63
.L59:
	movl	4(%rbx), %eax
	movl	(%rbx), %edi
	cmpl	$7, %eax
	ja	.L61
	testl	%eax, %eax
	je	.L64
	call	*0(%rbp,%rax,8)
	addq	$8, %rbx
	movl	%eax, %eax
	addq	%rax, %r12
	cmpq	%r13, %rbx
	jne	.L59
.L63:
	addq	$8, %rsp
	movq	%r12, %rax
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.section	.text.unlikely
	.type	hot_path.cold, @function
hot_path.cold:
.LFSB2135:
.L61:
	call	rare_error
.LFE2135:
	.text

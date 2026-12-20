# by_switch
by_switch:
.LFB2118:
	endbr64
	subq	$8, %rsp
	movq	%rdi, %rdx
	leaq	8000000(%rdi), %r8
	xorl	%esi, %esi
	leaq	.L43(%rip), %rcx
.L52:
	movl	(%rdx), %edi
	cmpl	$7, 4(%rdx)
	ja	.L41
	movl	4(%rdx), %eax
	movslq	(%rcx,%rax,4), %rax
	addq	%rcx, %rax
	notrack jmp	*%rax
	.section	.rodata
	.align 4
	.align 4
.L43:
	.long	.L50-.L43
	.long	.L49-.L43
	.long	.L48-.L43
	.long	.L47-.L43
	.long	.L46-.L43
	.long	.L45-.L43
	.long	.L44-.L43
	.long	.L42-.L43
	.text
.L44:
	call	op6
	movl	%eax, %eax
	addq	%rax, %rsi
.L51:
	addq	$8, %rdx
	cmpq	%r8, %rdx
	jne	.L52
	movq	%rsi, %rax
	addq	$8, %rsp
	ret
.L45:
	call	op5
	movl	%eax, %eax
	addq	%rax, %rsi
	jmp	.L51
.L46:
	call	op4
	movl	%eax, %eax
	addq	%rax, %rsi
	jmp	.L51
.L47:
	call	op3
	movl	%eax, %eax
	addq	%rax, %rsi
	jmp	.L51
.L48:
	call	op2
	movl	%eax, %eax
	addq	%rax, %rsi
	jmp	.L51
.L49:
	call	op1
	movl	%eax, %eax
	addq	%rax, %rsi
	jmp	.L51
.L50:
	call	op0
	movl	%eax, %eax
	addq	%rax, %rsi
	jmp	.L51
.L42:
	call	op7
	movl	%eax, %eax
	addq	%rax, %rsi
	jmp	.L51
	.section	.text.unlikely
	.type	by_switch.cold, @function
by_switch.cold:
.LFSB2118:
.L41:
	call	rare_error
.LFE2118:
	.text

# by_pointer
by_pointer:
.LFB2119:
	endbr64
	pushq	%r13
	leaq	8000000(%rdi), %r13
	pushq	%r12
	leaq	_ZL5table(%rip), %r12
	pushq	%rbp
	xorl	%ebp, %ebp
	pushq	%rbx
	movq	%rdi, %rbx
	subq	$8, %rsp
.L12:
	movl	4(%rbx), %eax
	movl	(%rbx), %edi
	addq	$8, %rbx
	call	*(%r12,%rax,8)
	movl	%eax, %eax
	addq	%rax, %rbp
	cmpq	%r13, %rbx
	jne	.L12
	addq	$8, %rsp
	movq	%rbp, %rax
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
.LFE2119:

# direct
direct:
.LFB2120:
	endbr64
	movq	%rdi, %rdx
	leaq	8000000(%rdi), %rsi
	xorl	%ecx, %ecx
.L16:
	movl	(%rdx), %edi
	addq	$8, %rdx
	call	op0
	movl	%eax, %eax
	addq	%rax, %rcx
	cmpq	%rdx, %rsi
	jne	.L16
	movq	%rcx, %rax
	ret
.LFE2120:

# inlined
inlined:
.LFB2121:
	endbr64
	leaq	8000000(%rdi), %rcx
	xorl	%eax, %eax
.L19:
	movl	(%rdi), %edx
	addq	$8, %rdi
	addl	$1, %edx
	addq	%rdx, %rax
	cmpq	%rdi, %rcx
	jne	.L19
	ret
.LFE2121:

# by_virtual
by_virtual:
.LFB2122:
	endbr64
	pushq	%r14
	pushq	%r13
	leaq	_ZNK3AddclEj(%rip), %r13
	pushq	%r12
	pushq	%rbp
	xorl	%ebp, %ebp
	pushq	%rbx
	movq	%rdi, %rbx
	leaq	8000000(%rbx), %r14
	call	_Z13get_transformv@PLT
	movq	%rax, %r12
	jmp	.L33
.L37:
	leal	1(%rsi), %eax
	addq	$8, %rbx
	movl	%eax, %eax
	addq	%rax, %rbp
	cmpq	%r14, %rbx
	je	.L36
.L33:
	movq	(%r12), %rax
	movl	(%rbx), %esi
	movq	(%rax), %rax
	cmpq	%r13, %rax
	je	.L37
	movq	%r12, %rdi
	addq	$8, %rbx
	call	*%rax
	movl	%eax, %eax
	addq	%rax, %rbp
	cmpq	%r14, %rbx
	jne	.L33
.L36:
	popq	%rbx
	movq	%rbp, %rax
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	ret
.LFE2122:

# by_final
by_final:
.LFB2123:
	endbr64
	leaq	8000000(%rdi), %rcx
	xorl	%eax, %eax
.L22:
	movl	(%rdi), %edx
	addq	$8, %rdi
	addl	$1, %edx
	addq	%rdx, %rax
	cmpq	%rdi, %rcx
	jne	.L22
	ret
.LFE2123:

# unsigned long by_template<statically::{lambda(unsigned int)#1}>(Item const*, statically::{lambda(unsigned int)#1})
_Z11by_templateIZ10staticallyEUljE_EmPK4ItemT_:
.LFB2153:
	leaq	8000000(%rdi), %rcx
	xorl	%eax, %eax
.L25:
	movl	(%rdi), %edx
	addq	$8, %rdi
	addl	$1, %edx
	addq	%rdx, %rax
	cmpq	%rdi, %rcx
	jne	.L25
	ret
.LFE2153:

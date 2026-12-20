# unsigned int classic<false>(unsigned int const*, unsigned int, unsigned int, unsigned long&)
_Z7classicILb0EEjPKjjjRm:
.LFB2222:
	endbr64
	movq	%rdi, %r8
	movl	%edx, %edi
	xorl	%edx, %edx
	jmp	.L126
.L127:
	movl	%esi, %eax
	subl	%edx, %eax
	shrl	%eax
	leal	(%rax,%rdx), %ecx
	cmpl	%edi, (%r8,%rcx,4)
	jb	.L129
	movl	%ecx, %esi
.L126:
	cmpl	%esi, %edx
	jb	.L127
	movl	%edx, %eax
	ret
.L129:
	leal	1(%rcx), %edx
	jmp	.L126
.LFE2222:

# unsigned int fixed_search<false, false>(unsigned int const*, unsigned int, unsigned int, unsigned long&)
_Z12fixed_searchILb0ELb0EEjPKjjjRm:
.LFB2223:
	endbr64
	xorl	%eax, %eax
	shrl	%esi
	movl	%edx, %ecx
	je	.L135
	xorl	%r8d, %r8d
.L136:
	leal	-1(%rax,%rsi), %edx
	cmpl	%ecx, (%rdi,%rdx,4)
	movl	%r8d, %edx
	cmovb	%esi, %edx
	addl	%edx, %eax
	shrl	%esi
	jne	.L136
	movl	%eax, %edx
	leaq	(%rdi,%rdx,4), %rdi
.L135:
	cmpl	%ecx, (%rdi)
	adcl	$0, %eax
	ret
.LFE2223:

# unsigned int fixed_search<true, false>(unsigned int const*, unsigned int, unsigned int, unsigned long&)
_Z12fixed_searchILb1ELb0EEjPKjjjRm:
.LFB2224:
	endbr64
	movl	%esi, %eax
	movq	%rdi, %rcx
	movl	%esi, %r10d
	movl	%edx, %r9d
	shrl	%eax
	je	.L144
	xorl	%edx, %edx
	xorl	%r11d, %r11d
	jmp	.L147
.L152:
	movl	%eax, %r8d
	shrl	%r8d
	leal	-1(%r8,%rdx), %edi
	leal	(%rdi,%rax), %esi
	cmpl	%r10d, %esi
	jnb	.L146
	prefetcht0	(%rcx,%rdi,4)
	prefetcht0	(%rcx,%rsi,4)
.L146:
	leal	-1(%rax,%rdx), %esi
	cmpl	%r9d, (%rcx,%rsi,4)
	cmovnb	%r11d, %eax
	addl	%eax, %edx
	movl	%r8d, %eax
.L147:
	cmpl	$1, %eax
	jne	.L152
	movl	%edx, %eax
	cmpl	%r9d, (%rcx,%rax,4)
	movl	%edx, %eax
	adcl	$0, %eax
	movl	%eax, %edx
	leaq	(%rcx,%rdx,4), %rcx
.L144:
	cmpl	%r9d, (%rcx)
	adcl	$0, %eax
	ret
.LFE2224:

# unsigned int eytzinger<false>(Node const*, unsigned int, unsigned int, unsigned long&)
_Z9eytzingerILb0EEjPK4NodejjRm:
.LFB2225:
	endbr64
	movl	%edx, %ecx
	testl	%esi, %esi
	je	.L161
	movl	%esi, %r8d
	movl	$1, %eax
	shrl	$3, %r8d
.L160:
	cmpl	%eax, %r8d
	jb	.L159
	leal	0(,%rax,8), %edx
	prefetcht0	(%rdi,%rdx,8)
.L159:
	movl	%eax, %edx
	cmpl	%ecx, (%rdi,%rdx,8)
	setb	%dl
	movzbl	%dl, %edx
	leal	(%rdx,%rax,2), %eax
	cmpl	%eax, %esi
	jnb	.L160
	movl	%eax, %edx
	xorl	$-1, %edx
	je	.L161
	rep bsfl	%edx, %edx
	leal	1(%rdx), %ecx
	shrl	%cl, %eax
	leaq	(%rdi,%rax,8), %rdi
.L161:
	movl	4(%rdi), %eax
	ret
.LFE2225:

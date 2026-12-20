# diff_if
diff_if:
.LFB2133:
	endbr64
	cmpl	%esi, %edi
	jl	.L259
	movl	%edi, %eax
	subl	%esi, %eax
	ret
.L259:
	movl	%edi, %edx
	movl	%esi, %eax
	subl	%edx, %eax
	ret
.LFE2133:

# diff_ternary
diff_ternary:
.LFB2134:
	endbr64
	movl	%esi, %edx
	movl	%edi, %eax
	subl	%edi, %edx
	subl	%esi, %eax
	cmpl	%esi, %edi
	cmovl	%edx, %eax
	ret
.LFE2134:

# diff_mask
diff_mask:
.LFB2135:
	endbr64
	subl	%esi, %edi
	movl	%edi, %eax
	movl	%edi, %edx
	sarl	$31, %eax
	shrl	$31, %edx
	xorl	%edi, %eax
	addl	%edx, %eax
	ret
.LFE2135:

# relu_if
relu_if:
.LFB2136:
	endbr64
	testl	%edi, %edi
	jns	.L279
	xorl	%eax, %eax
	ret
.L279:
	movl	%edi, %eax
	ret
.LFE2136:

# relu_ternary
relu_ternary:
.LFB2137:
	endbr64
	xorl	%eax, %eax
	testl	%edi, %edi
	cmovns	%edi, %eax
	ret
.LFE2137:

# relu_mask
relu_mask:
.LFB2138:
	endbr64
	xorl	%eax, %eax
	testl	%edi, %edi
	cmovns	%edi, %eax
	ret
.LFE2138:

# max_if
max_if:
.LFB2139:
	endbr64
	movl	%esi, %eax
	cmpl	%esi, %edi
	jg	.L296
	ret
.L296:
	movl	%edi, %eax
	ret
.LFE2139:

# max_ternary
max_ternary:
.LFB2140:
	endbr64
	cmpl	%esi, %edi
	movl	%esi, %eax
	cmovge	%edi, %eax
	ret
.LFE2140:

# max_mask
max_mask:
.LFB2141:
	endbr64
	cmpl	%esi, %edi
	movl	%esi, %eax
	cmovge	%edi, %eax
	ret
.LFE2141:

# guard_if
guard_if:
.LFB2154:
	endbr64
	testq	%rdi, %rdi
	je	.L311
	testl	%esi, %esi
	jle	.L311
	addl	%esi, (%rdi)
.L311:
	ret
.LFE2154:

# guard_goto
guard_goto:
.LFB2155:
	endbr64
	testl	%esi, %esi
	jle	.L327
	testq	%rdi, %rdi
	je	.L327
	addl	%esi, (%rdi)
.L328:
.L327:
	ret
.LFE2155:

# guard_safe
guard_safe:
.LFB2156:
	endbr64
	testq	%rdi, %rdi
	setne	%al
	testl	%esi, %esi
	setg	%cl
	andb	%cl, %al
	cmovne	%rdi, %rdx
	movzbl	%al, %eax
	negl	%eax
	andl	%esi, %eax
	addl	%eax, (%rdx)
	ret
.LFE2156:

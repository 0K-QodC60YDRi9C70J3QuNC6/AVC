# gcc -std=c17 -O2 alias.c
add_arrays:
	endbr64
	mov	r8, rdx
	test	rcx, rcx
	je	.L1
	xor	eax, eax
.L3:
	mov	edx, DWORD PTR [r8+rax*4]
	add	edx, DWORD PTR [rsi+rax*4]
	mov	DWORD PTR [rdi+rax*4], edx
	add	rax, 1
	cmp	rcx, rax
	jne	.L3
.L1:
	ret
twice:
	endbr64
	mov	rcx, rdx
	test	rdx, rdx
	je	.L9
	xor	eax, eax
.L11:
	mov	edx, DWORD PTR [rsi+rax*4]
	add	edx, edx
	mov	DWORD PTR [rdi+rax*4], edx
	add	rax, 1
	cmp	rcx, rax
	jne	.L11
.L9:
	ret
main:
	endbr64
	push	rbp
	push	rbx
	sub	rsp, 88
	movdqa	xmm0, XMMWORD PTR .LC0[rip]
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 72[rsp], rax
	xor	eax, eax
	mov	eax, 9
	mov	DWORD PTR 64[rsp], 9
	lea	rbx, 32[rsp]
	movaps	XMMWORD PTR 32[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC1[rip]
	movaps	XMMWORD PTR 48[rsp], xmm0
	movd	xmm0, eax
	mov	rax, rsp
	pshufd	xmm0, xmm0, 0
	movaps	XMMWORD PTR [rsp], xmm0
	movaps	XMMWORD PTR 16[rsp], xmm0
.L18:
	cmp	DWORD PTR [rax], 9
	jne	.L23
	add	rax, 4
	cmp	rbx, rax
	jne	.L18
	lea	rbp, 64[rsp]
	mov	rax, rbx
	mov	edx, 1
.L19:
	add	edx, edx
	add	rax, 4
	mov	DWORD PTR [rax], edx
	cmp	rax, rbp
	jne	.L19
.L20:
	mov	edx, DWORD PTR [rbx]
	mov	ecx, 32
	lea	rsi, .LC3[rip]
	xor	eax, eax
	mov	edi, 2
	add	rbx, 4
	call	__printf_chk@PLT
	cmp	rbx, rbp
	jne	.L20
	mov	edx, DWORD PTR 64[rsp]
	mov	ecx, 10
	mov	edi, 2
	xor	eax, eax
	lea	rsi, .LC3[rip]
	call	__printf_chk@PLT
	xor	eax, eax
.L16:
	mov	rdx, QWORD PTR 72[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L27
	add	rsp, 88
	pop	rbx
	pop	rbp
	ret
.L23:
	mov	eax, 1
	jmp	.L16
.L27:
	call	__stack_chk_fail@PLT
.LC0:
	.long	1
	.long	2
	.long	3
	.long	4

.LC1:
	.long	5
	.long	6
	.long	7
	.long	8

# gcc -std=c17 -O2 -DRESTRICT alias.c
add_arrays:
	endbr64
	mov	r8, rcx
	test	rcx, rcx
	je	.L1
	lea	rax, -1[rcx]
	cmp	rax, 2
	jbe	.L7
	shr	rcx, 2
	xor	eax, eax
	sal	rcx, 4
.L4:
	movdqu	xmm0, XMMWORD PTR [rsi+rax]
	movdqu	xmm1, XMMWORD PTR [rdx+rax]
	paddd	xmm0, xmm1
	movups	XMMWORD PTR [rdi+rax], xmm0
	add	rax, 16
	cmp	rax, rcx
	jne	.L4
	test	r8b, 3
	je	.L1
	mov	rax, r8
	and	rax, -4
.L6:
	mov	ecx, DWORD PTR [rsi+rax*4]
	add	ecx, DWORD PTR [rdx+rax*4]
	mov	DWORD PTR [rdi+rax*4], ecx
	add	rax, 1
	cmp	rax, r8
	jb	.L6
.L1:
	ret
.L7:
	xor	eax, eax
	jmp	.L6
twice:
	endbr64
	mov	rcx, rdx
	test	rdx, rdx
	je	.L17
	xor	eax, eax
.L19:
	mov	edx, DWORD PTR [rsi+rax*4]
	add	edx, edx
	mov	DWORD PTR [rdi+rax*4], edx
	add	rax, 1
	cmp	rcx, rax
	jne	.L19
.L17:
	ret
main:
	endbr64
	push	rbp
	push	rbx
	sub	rsp, 88
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 72[rsp], rax
	xor	eax, eax
	mov	eax, 9
	mov	DWORD PTR 32[rsp], 1
	lea	rdx, 32[rsp]
	movd	xmm0, eax
	mov	rax, rsp
	pshufd	xmm0, xmm0, 0
	movaps	XMMWORD PTR [rsp], xmm0
	movaps	XMMWORD PTR 16[rsp], xmm0
.L26:
	cmp	DWORD PTR [rax], 9
	jne	.L30
	add	rax, 4
	cmp	rax, rdx
	jne	.L26
	movdqa	xmm0, XMMWORD PTR .LC1[rip]
	mov	rbx, rax
	lea	rbp, 64[rsp]
	movups	XMMWORD PTR 36[rsp], xmm0
	movdqa	xmm0, XMMWORD PTR .LC2[rip]
	movups	XMMWORD PTR 52[rsp], xmm0
.L27:
	mov	edx, DWORD PTR [rbx]
	mov	ecx, 32
	lea	rsi, .LC3[rip]
	xor	eax, eax
	mov	edi, 2
	add	rbx, 4
	call	__printf_chk@PLT
	cmp	rbx, rbp
	jne	.L27
	mov	ecx, 10
	mov	edx, 16
	lea	rsi, .LC3[rip]
	xor	eax, eax
	mov	edi, 2
	call	__printf_chk@PLT
	xor	eax, eax
.L24:
	mov	rdx, QWORD PTR 72[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L33
	add	rsp, 88
	pop	rbx
	pop	rbp
	ret
.L30:
	mov	eax, 1
	jmp	.L24
.L33:
	call	__stack_chk_fail@PLT
.LC1:
	.long	2
	.long	4
	.long	6
	.long	8

.LC2:
	.long	10
	.long	12
	.long	14
	.long	16

# gcc -std=c17 -O3 alias.c
add_arrays:
	endbr64
	mov	r8, rdx
	mov	rdx, rcx
	test	rcx, rcx
	je	.L1
	cmp	rcx, 1
	je	.L12
	lea	rax, -4[rdi]
	mov	rcx, rax
	sub	rcx, rsi
	cmp	rcx, 8
	jbe	.L12
	sub	rax, r8
	cmp	rax, 8
	jbe	.L12
	lea	rax, -1[rdx]
	cmp	rax, 2
	jbe	.L13
	mov	rcx, rdx
	xor	eax, eax
	shr	rcx, 2
	sal	rcx, 4
.L5:
	movdqu	xmm0, XMMWORD PTR [rsi+rax]
	movdqu	xmm2, XMMWORD PTR [r8+rax]
	paddd	xmm0, xmm2
	movups	XMMWORD PTR [rdi+rax], xmm0
	add	rax, 16
	cmp	rax, rcx
	jne	.L5
	test	dl, 3
	je	.L1
	mov	rax, rdx
	and	rax, -4
	sub	rdx, rax
	cmp	rdx, 1
	je	.L7
.L4:
	movq	xmm0, QWORD PTR [rsi+rax*4]
	movq	xmm1, QWORD PTR [r8+rax*4]
	paddd	xmm0, xmm1
	movq	QWORD PTR [rdi+rax*4], xmm0
	test	dl, 1
	je	.L1
	and	rdx, -2
	add	rax, rdx
.L7:
	mov	edx, DWORD PTR [r8+rax*4]
	add	edx, DWORD PTR [rsi+rax*4]
	mov	DWORD PTR [rdi+rax*4], edx
	ret
.L12:
	xor	eax, eax
.L9:
	mov	ecx, DWORD PTR [r8+rax*4]
	add	ecx, DWORD PTR [rsi+rax*4]
	mov	DWORD PTR [rdi+rax*4], ecx
	add	rax, 1
	cmp	rdx, rax
	jne	.L9
.L1:
	ret
.L13:
	xor	eax, eax
	jmp	.L4
twice:
	endbr64
	test	rdx, rdx
	je	.L35
	cmp	rdx, 1
	je	.L46
	lea	rax, -4[rdi]
	sub	rax, rsi
	cmp	rax, 8
	jbe	.L46
	lea	rax, -1[rdx]
	cmp	rax, 2
	jbe	.L47
	mov	rcx, rdx
	xor	eax, eax
	shr	rcx, 2
	sal	rcx, 4
.L39:
	movdqu	xmm0, XMMWORD PTR [rsi+rax]
	pslld	xmm0, 1
	movups	XMMWORD PTR [rdi+rax], xmm0
	add	rax, 16
	cmp	rcx, rax
	jne	.L39
	test	dl, 3
	je	.L35
	mov	rax, rdx
	and	rax, -4
	sub	rdx, rax
	cmp	rdx, 1
	je	.L41
.L38:
	movq	xmm0, QWORD PTR [rsi+rax*4]
	pslld	xmm0, 1
	movq	QWORD PTR [rdi+rax*4], xmm0
	test	dl, 1
	je	.L35
	and	rdx, -2
	add	rax, rdx
.L41:
	mov	edx, DWORD PTR [rsi+rax*4]
	add	edx, edx
	mov	DWORD PTR [rdi+rax*4], edx
	ret
.L46:
	xor	eax, eax
.L43:
	mov	ecx, DWORD PTR [rsi+rax*4]
	add	ecx, ecx
	mov	DWORD PTR [rdi+rax*4], ecx
	add	rax, 1
	cmp	rdx, rax
	jne	.L43
.L35:
	ret
.L47:
	xor	eax, eax
	jmp	.L38

# gcc -std=c17 -O3 -DRESTRICT alias.c
add_arrays:
	endbr64
	mov	r8, rdx
	test	rcx, rcx
	je	.L1
	lea	rax, -1[rcx]
	cmp	rax, 2
	jbe	.L8
	mov	rdx, rcx
	xor	eax, eax
	shr	rdx, 2
	sal	rdx, 4
.L4:
	movdqu	xmm0, XMMWORD PTR [rsi+rax]
	movdqu	xmm2, XMMWORD PTR [r8+rax]
	paddd	xmm0, xmm2
	movups	XMMWORD PTR [rdi+rax], xmm0
	add	rax, 16
	cmp	rax, rdx
	jne	.L4
	test	cl, 3
	je	.L1
	mov	rax, rcx
	and	rax, -4
.L3:
	sub	rcx, rax
	cmp	rcx, 1
	je	.L6
	movq	xmm0, QWORD PTR [rsi+rax*4]
	movq	xmm1, QWORD PTR [r8+rax*4]
	paddd	xmm0, xmm1
	movq	QWORD PTR [rdi+rax*4], xmm0
	test	cl, 1
	je	.L1
	and	rcx, -2
	add	rax, rcx
.L6:
	mov	edx, DWORD PTR [r8+rax*4]
	add	edx, DWORD PTR [rsi+rax*4]
	mov	DWORD PTR [rdi+rax*4], edx
.L1:
	ret
.L8:
	xor	eax, eax
	jmp	.L3
twice:
	endbr64
	test	rdx, rdx
	je	.L23
	lea	rax, -1[rdx]
	cmp	rax, 2
	jbe	.L30
	mov	rcx, rdx
	xor	eax, eax
	shr	rcx, 2
	sal	rcx, 4
.L26:
	movdqu	xmm0, XMMWORD PTR [rsi+rax]
	pslld	xmm0, 1
	movups	XMMWORD PTR [rdi+rax], xmm0
	add	rax, 16
	cmp	rcx, rax
	jne	.L26
	test	dl, 3
	je	.L23
	mov	rax, rdx
	and	rax, -4
.L25:
	sub	rdx, rax
	cmp	rdx, 1
	je	.L28
	movq	xmm0, QWORD PTR [rsi+rax*4]
	pslld	xmm0, 1
	movq	QWORD PTR [rdi+rax*4], xmm0
	test	dl, 1
	je	.L23
	and	rdx, -2
	add	rax, rdx
.L28:
	mov	edx, DWORD PTR [rsi+rax*4]
	add	edx, edx
	mov	DWORD PTR [rdi+rax*4], edx
.L23:
	ret
.L30:
	xor	eax, eax
	jmp	.L25

# gcc -std=c17 -O0 optbench.c
add_arrays:
	endbr64
	push	rbp
	mov	rbp, rsp
	mov	QWORD PTR -24[rbp], rdi
	mov	QWORD PTR -32[rbp], rsi
	mov	QWORD PTR -40[rbp], rdx
	mov	QWORD PTR -48[rbp], rcx
	mov	QWORD PTR -8[rbp], 0
	jmp	.L2
.L3:
	mov	rax, QWORD PTR -8[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -32[rbp]
	add	rax, rdx
	mov	ecx, DWORD PTR [rax]
	mov	rax, QWORD PTR -8[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -40[rbp]
	add	rax, rdx
	mov	edx, DWORD PTR [rax]
	mov	rax, QWORD PTR -8[rbp]
	lea	rsi, 0[0+rax*4]
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rsi
	add	edx, ecx
	mov	DWORD PTR [rax], edx
	add	QWORD PTR -8[rbp], 1
.L2:
	mov	rax, QWORD PTR -8[rbp]
	cmp	rax, QWORD PTR -48[rbp]
	jb	.L3
	nop
	nop
	pop	rbp
	ret

# gcc -std=c17 -O1 optbench.c
add_arrays:
	endbr64
	test	rcx, rcx
	je	.L1
	mov	eax, 0
.L3:
	mov	r8d, DWORD PTR [rdx+rax*4]
	add	r8d, DWORD PTR [rsi+rax*4]
	mov	DWORD PTR [rdi+rax*4], r8d
	add	rax, 1
	cmp	rcx, rax
	jne	.L3
.L1:
	ret

# gcc -std=c17 -O2 optbench.c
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

# gcc -std=c17 -O3 optbench.c
add_arrays:
	endbr64
	mov	r8, rdx
	mov	rdx, rcx
	test	rcx, rcx
	je	.L5
	cmp	rcx, 1
	je	.L16
	lea	rax, -4[rdi]
	mov	rcx, rax
	sub	rcx, rsi
	cmp	rcx, 8
	jbe	.L16
	sub	rax, r8
	cmp	rax, 8
	jbe	.L16
	lea	rax, -1[rdx]
	cmp	rax, 2
	jbe	.L17
	mov	rcx, rdx
	xor	eax, eax
	shr	rcx, 2
	sal	rcx, 4
.L9:
	movdqu	xmm0, XMMWORD PTR [rsi+rax]
	movdqu	xmm2, XMMWORD PTR [r8+rax]
	paddd	xmm0, xmm2
	movups	XMMWORD PTR [rdi+rax], xmm0
	add	rax, 16
	cmp	rax, rcx
	jne	.L9
	test	dl, 3
	je	.L5
	mov	rax, rdx
	and	rax, -4
	sub	rdx, rax
	cmp	rdx, 1
	je	.L11
.L8:
	movq	xmm0, QWORD PTR [rsi+rax*4]
	movq	xmm1, QWORD PTR [r8+rax*4]
	paddd	xmm0, xmm1
	movq	QWORD PTR [rdi+rax*4], xmm0
	test	dl, 1
	je	.L5
	and	rdx, -2
	add	rax, rdx
.L11:
	mov	edx, DWORD PTR [r8+rax*4]
	add	edx, DWORD PTR [rsi+rax*4]
	mov	DWORD PTR [rdi+rax*4], edx
	ret
.L16:
	xor	eax, eax
.L13:
	mov	ecx, DWORD PTR [r8+rax*4]
	add	ecx, DWORD PTR [rsi+rax*4]
	mov	DWORD PTR [rdi+rax*4], ecx
	add	rax, 1
	cmp	rdx, rax
	jne	.L13
.L5:
	ret
.L17:
	xor	eax, eax
	jmp	.L8

# gcc -std=c17 -O3 -march=native optbench.c
add_arrays:
	endbr64
	test	rcx, rcx
	je	.L37
	lea	rax, -1[rcx]
	push	rbp
	mov	r8, rdi
	mov	r9, rsi
	push	rbx
	mov	r10, rdx
	mov	r11, rcx
	cmp	rax, 2
	jbe	.L18
	lea	rax, -4[rdi]
	mov	rdx, rax
	sub	rdx, rsi
	cmp	rdx, 8
	jbe	.L8
	sub	rax, r10
	cmp	rax, 8
	jbe	.L8
	mov	rbp, rcx
	shr	rbp, 2
	cmp	rcx, 19
	jbe	.L17
	lea	rdi, -5[rbp]
	mov	rax, rsi
	mov	rcx, r8
	mov	rdx, r10
	and	rdi, -4
	xor	esi, esi
	add	rdi, 4
	mov	rbx, rdi
.L10:
	vmovdqu	xmm0, XMMWORD PTR [rdx]
	prefetcht0	320[rax]
	prefetcht0	320[rdx]
	add	rsi, 4
	prefetchw	320[rcx]
	add	rax, 64
	add	rdx, 64
	add	rcx, 64
	vpaddd	xmm0, xmm0, XMMWORD PTR -64[rax]
	vmovdqu	XMMWORD PTR -64[rcx], xmm0
	vmovdqu	xmm0, XMMWORD PTR -48[rdx]
	vpaddd	xmm0, xmm0, XMMWORD PTR -48[rax]
	vmovdqu	XMMWORD PTR -48[rcx], xmm0
	vmovdqu	xmm0, XMMWORD PTR -32[rdx]
	vpaddd	xmm0, xmm0, XMMWORD PTR -32[rax]
	vmovdqu	XMMWORD PTR -32[rcx], xmm0
	vmovdqu	xmm0, XMMWORD PTR -16[rdx]
	vpaddd	xmm0, xmm0, XMMWORD PTR -16[rax]
	vmovdqu	XMMWORD PTR -16[rcx], xmm0
	cmp	rsi, rdi
	jne	.L10
.L9:
	xor	esi, esi
.L11:
	vmovdqu	xmm0, XMMWORD PTR [rdx+rsi]
	inc	rbx
	vpaddd	xmm0, xmm0, XMMWORD PTR [rax+rsi]
	vmovdqu	XMMWORD PTR [rcx+rsi], xmm0
	add	rsi, 16
	cmp	rbx, rbp
	jb	.L11
	test	r11b, 3
	je	.L35
	mov	rdx, r11
	and	rdx, -4
	lea	rax, 0[0+rdx*4]
	mov	ecx, DWORD PTR [r10+rax]
	add	ecx, DWORD PTR [r9+rax]
	mov	DWORD PTR [r8+rax], ecx
	lea	rcx, 1[rdx]
	cmp	rcx, r11
	jnb	.L35
	mov	ecx, DWORD PTR 4[r10+rax]
	add	rdx, 2
	add	ecx, DWORD PTR 4[r9+rax]
	mov	DWORD PTR 4[r8+rax], ecx
	cmp	rdx, r11
	jnb	.L35
	mov	edx, DWORD PTR 8[r10+rax]
	add	edx, DWORD PTR 8[r9+rax]
	mov	DWORD PTR 8[r8+rax], edx
.L35:
	pop	rbx
	pop	rbp
	ret
.L37:
	ret
.L18:
	xor	esi, esi
.L14:
	mov	eax, DWORD PTR [r9+rsi*4]
	add	eax, DWORD PTR [r10+rsi*4]
	mov	DWORD PTR [r8+rsi*4], eax
	inc	rsi
	cmp	rsi, r11
	jb	.L14
	pop	rbx
	pop	rbp
	ret
.L8:
	cmp	r11, 16
	jbe	.L18
	lea	rsi, -17[r11]
	lea	rcx, 76[r9]
	xor	ebx, ebx
	lea	rdx, 76[r10]
	lea	rax, 76[r8]
	and	rsi, -16
	add	rsi, 16
.L13:
	mov	edi, DWORD PTR -76[rdx]
	prefetcht0	[rcx]
	prefetcht0	[rdx]
	prefetchw	[rax]
	add	edi, DWORD PTR -76[rcx]
	add	rbx, 16
	add	rcx, 64
	add	rdx, 64
	add	rax, 64
	mov	DWORD PTR -140[rax], edi
	mov	edi, DWORD PTR -136[rdx]
	add	edi, DWORD PTR -136[rcx]
	mov	DWORD PTR -136[rax], edi
	mov	edi, DWORD PTR -132[rdx]
	add	edi, DWORD PTR -132[rcx]
	mov	DWORD PTR -132[rax], edi
	mov	edi, DWORD PTR -128[rdx]
	add	edi, DWORD PTR -128[rcx]
	mov	DWORD PTR -128[rax], edi
	mov	edi, DWORD PTR -124[rdx]
	add	edi, DWORD PTR -124[rcx]
	mov	DWORD PTR -124[rax], edi
	mov	edi, DWORD PTR -120[rdx]
	add	edi, DWORD PTR -120[rcx]
	mov	DWORD PTR -120[rax], edi
	mov	edi, DWORD PTR -116[rdx]
	add	edi, DWORD PTR -116[rcx]
	mov	DWORD PTR -116[rax], edi
	mov	edi, DWORD PTR -112[rdx]
	add	edi, DWORD PTR -112[rcx]
	mov	DWORD PTR -112[rax], edi
	mov	edi, DWORD PTR -108[rdx]
	add	edi, DWORD PTR -108[rcx]
	mov	DWORD PTR -108[rax], edi
	mov	edi, DWORD PTR -104[rdx]
	add	edi, DWORD PTR -104[rcx]
	mov	DWORD PTR -104[rax], edi
	mov	edi, DWORD PTR -100[rdx]
	add	edi, DWORD PTR -100[rcx]
	mov	DWORD PTR -100[rax], edi
	mov	edi, DWORD PTR -96[rdx]
	add	edi, DWORD PTR -96[rcx]
	mov	DWORD PTR -96[rax], edi
	mov	edi, DWORD PTR -92[rdx]
	add	edi, DWORD PTR -92[rcx]
	mov	DWORD PTR -92[rax], edi
	mov	edi, DWORD PTR -88[rdx]
	add	edi, DWORD PTR -88[rcx]
	mov	DWORD PTR -88[rax], edi
	mov	edi, DWORD PTR -84[rdx]
	add	edi, DWORD PTR -84[rcx]
	mov	DWORD PTR -84[rax], edi
	mov	edi, DWORD PTR -80[rdx]
	add	edi, DWORD PTR -80[rcx]
	mov	DWORD PTR -80[rax], edi
	cmp	rbx, rsi
	jne	.L13
	jmp	.L14
.L17:
	mov	rcx, rdi
	mov	rdx, r10
	mov	rax, rsi
	xor	ebx, ebx
	jmp	.L9

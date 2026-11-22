	.file	"matmul.cpp"
	.intel_syntax noprefix
	.text
	.section	.text._ZNK12DecimalComma16do_decimal_pointEv,"axG",@progbits,_ZNK12DecimalComma16do_decimal_pointEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNK12DecimalComma16do_decimal_pointEv
	.type	_ZNK12DecimalComma16do_decimal_pointEv, @function
_ZNK12DecimalComma16do_decimal_pointEv:
.LFB2956:
	.cfi_startproc
	mov	eax, 44
	ret
	.cfi_endproc
.LFE2956:
	.size	_ZNK12DecimalComma16do_decimal_pointEv, .-_ZNK12DecimalComma16do_decimal_pointEv
	.section	.text._ZN12DecimalCommaD2Ev,"axG",@progbits,_ZN12DecimalCommaD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN12DecimalCommaD2Ev
	.type	_ZN12DecimalCommaD2Ev, @function
_ZN12DecimalCommaD2Ev:
.LFB3650:
	.cfi_startproc
	lea	rax, _ZTV12DecimalComma[rip+16]
	mov	QWORD PTR [rdi], rax
	jmp	_ZNSt7__cxx118numpunctIcED2Ev@PLT
	.cfi_endproc
.LFE3650:
	.size	_ZN12DecimalCommaD2Ev, .-_ZN12DecimalCommaD2Ev
	.weak	_ZN12DecimalCommaD1Ev
	.set	_ZN12DecimalCommaD1Ev,_ZN12DecimalCommaD2Ev
	.section	.text._ZN12DecimalCommaD0Ev,"axG",@progbits,_ZN12DecimalCommaD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN12DecimalCommaD0Ev
	.type	_ZN12DecimalCommaD0Ev, @function
_ZN12DecimalCommaD0Ev:
.LFB3652:
	.cfi_startproc
	lea	rax, _ZTV12DecimalComma[rip+16]
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	rbx, rdi
	mov	QWORD PTR [rdi], rax
	call	_ZNSt7__cxx118numpunctIcED2Ev@PLT
	mov	rdi, rbx
	mov	esi, 24
	pop	rbx
	.cfi_def_cfa_offset 8
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE3652:
	.size	_ZN12DecimalCommaD0Ev, .-_ZN12DecimalCommaD0Ev
	.text
	.p2align 4
	.globl	_Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii
	.type	_Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii, @function
_Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii:
.LFB2957:
	.cfi_startproc
	cmp	r8d, 5
	ja	.L102
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	r9d, ecx
	mov	eax, r8d
	lea	rcx, .L9[rip]
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r15
	push	r14
	push	r13
	push	r12
	push	rbx
	movsx	rax, DWORD PTR [rcx+rax*4]
	and	rsp, -64
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	add	rax, rcx
	test	r9d, r9d
	jmp	rax
	.section	.rodata
	.align 4
	.align 4
.L9:
	.long	.L14-.L9
	.long	.L13-.L9
	.long	.L12-.L9
	.long	.L11-.L9
	.long	.L10-.L9
	.long	.L8-.L9
	.text
.L10:
	jle	.L100
	vmovq	xmm4, QWORD PTR [rsi]
	mov	rax, QWORD PTR [rdx]
	mov	r8d, r9d
	vpxor	xmm2, xmm2, xmm2
	mov	r13, QWORD PTR [rdi]
	shr	r8d, 3
	vpxor	xmm3, xmm3, xmm3
	xor	r10d, r10d
	sal	r8, 6
	mov	r15, r8
	mov	QWORD PTR -8[rsp], rax
	movsx	rax, r9d
	lea	rdi, 0[0+rax*8]
	vmovq	xmm8, rax
	vmovq	xmm9, r13
	vmovq	xmm13, rdi
	vmovq	rax, xmm4
	vmovdqa	xmm15, xmm4
	vmovdqa	xmm4, xmm8
	lea	r11, 8[rax]
	lea	r12, [rax+rdi]
	lea	eax, -1[r9]
	mov	DWORD PTR -16[rsp], eax
	mov	eax, r9d
	vmovq	xmm5, r11
	and	eax, -8
	mov	DWORD PTR -24[rsp], eax
	mov	eax, r9d
	and	eax, 7
	mov	DWORD PTR -28[rsp], eax
	dec	eax
	mov	DWORD PTR -32[rsp], eax
	.p2align 4
	.p2align 3
.L18:
	mov	rax, QWORD PTR -8[rsp]
	vmovq	rbx, xmm9
	xor	esi, esi
	xor	edi, edi
	lea	rcx, [rbx+r10*8]
	mov	r14, rsi
	mov	QWORD PTR -40[rsp], r10
	xor	r8d, r8d
	mov	ebx, edi
	vmovq	rsi, xmm15
	vmovq	xmm7, r12
	vmovq	r10, xmm13
	vmovq	r11, xmm5
	.p2align 4
	.p2align 3
.L57:
	cmp	DWORD PTR -16[rsp], 2
	lea	r13, [rax+r10]
	jbe	.L54
	cmp	rcx, r13
	lea	rdx, 8[rcx]
	setnb	dil
	cmp	rax, rdx
	setnb	dl
	or	dl, dil
	je	.L54
	mov	rdx, rax
	sub	rdx, r11
	cmp	rdx, 48
	jbe	.L54
	cmp	DWORD PTR -16[rsp], 6
	jbe	.L64
	vbroadcastsd	zmm1, QWORD PTR [rcx]
	lea	rdi, -8[r11]
	xor	edx, edx
	vmovq	r12, xmm7
	.p2align 4
	.p2align 3
.L51:
	vmovupd	zmm0, ZMMWORD PTR [rdi+rdx]
	vfmadd213pd	zmm0, zmm1, ZMMWORD PTR [rax+rdx]
	vmovupd	ZMMWORD PTR [rax+rdx], zmm0
	add	rdx, 64
	cmp	rdx, r15
	jne	.L51
	mov	eax, DWORD PTR -24[rsp]
	vmovq	xmm7, r12
	cmp	eax, r9d
	je	.L49
	cmp	DWORD PTR -32[rsp], 2
	mov	edx, DWORD PTR -28[rsp]
	jbe	.L46
	mov	DWORD PTR -20[rsp], eax
.L50:
	mov	r12, QWORD PTR -8[rsp]
	lea	rdi, [rax+r14]
	vbroadcastsd	ymm0, QWORD PTR [rcx]
	lea	rdi, [r12+rdi*8]
	vmovq	r12, xmm2
	vmovupd	ymm6, YMMWORD PTR [rdi]
	add	rax, r12
	vfmadd132pd	ymm0, ymm6, YMMWORD PTR [rsi+rax*8]
	mov	eax, edx
	and	eax, -4
	vmovupd	YMMWORD PTR [rdi], ymm0
	mov	edi, DWORD PTR -20[rsp]
	add	eax, edi
	and	edx, 3
	je	.L49
.L46:
	mov	r12, QWORD PTR -8[rsp]
	lea	edx, [rbx+rax]
	movsx	rdx, edx
	lea	rdi, [r12+rdx*8]
	vmovd	edx, xmm3
	add	edx, eax
	vmovsd	xmm6, QWORD PTR [rdi]
	movsx	rdx, edx
	vmovsd	xmm0, QWORD PTR [rsi+rdx*8]
	lea	edx, 1[rax]
	vfmadd132sd	xmm0, xmm6, QWORD PTR [rcx]
	vmovsd	QWORD PTR [rdi], xmm0
	cmp	r9d, edx
	jle	.L49
	lea	edi, [rbx+rdx]
	add	eax, 2
	movsx	rdi, edi
	lea	rdi, [r12+rdi*8]
	vmovd	r12d, xmm3
	add	edx, r12d
	vmovsd	xmm6, QWORD PTR [rdi]
	movsx	rdx, edx
	vmovsd	xmm0, QWORD PTR [rsi+rdx*8]
	vfmadd132sd	xmm0, xmm6, QWORD PTR [rcx]
	vmovsd	QWORD PTR [rdi], xmm0
	cmp	r9d, eax
	jle	.L49
	mov	r12, QWORD PTR -8[rsp]
	lea	edx, [rbx+rax]
	vmovd	edi, xmm3
	movsx	rdx, edx
	add	eax, edi
	cdqe
	vmovsd	xmm0, QWORD PTR [rsi+rax*8]
	lea	rdx, [r12+rdx*8]
	vmovsd	xmm6, QWORD PTR [rdx]
	vfmadd132sd	xmm0, xmm6, QWORD PTR [rcx]
	vmovsd	QWORD PTR [rdx], xmm0
.L49:
	vmovq	rdi, xmm4
	inc	r8d
	mov	rax, r13
	add	rcx, r10
	add	ebx, r9d
	add	r14, rdi
	cmp	r9d, r8d
	jne	.L57
	vmovd	eax, xmm3
	mov	r10, QWORD PTR -40[rsp]
	vmovq	rbx, xmm5
	vmovq	r12, xmm7
	add	eax, r9d
	vmovd	xmm3, eax
	vmovq	rax, xmm13
	add	rbx, rax
	add	r12, rax
	vmovq	rax, xmm2
	add	rax, rdi
	inc	r10
	vmovq	xmm5, rbx
	vmovq	xmm2, rax
	cmp	r10, rdi
	jne	.L18
.L99:
	vzeroupper
.L100:
	lea	rsp, -40[rbp]
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L8:
	.cfi_restore_state
	jle	.L100
	mov	r12, QWORD PTR [rdx]
	mov	r13, QWORD PTR [rsi]
	xor	r14d, r14d
	mov	rbx, QWORD PTR [rdi]
	movsx	rdi, r9d
	sal	rdi, 3
	.p2align 4
	.p2align 3
.L16:
	mov	r10, r12
	mov	rsi, r13
	xor	r11d, r11d
	.p2align 4
	.p2align 3
.L60:
	mov	rdx, r10
	mov	rcx, rbx
	xor	eax, eax
	.p2align 4
	.p2align 3
.L58:
	vmovsd	xmm0, QWORD PTR [rcx]
	vmovsd	xmm5, QWORD PTR [rdx]
	mov	r8d, eax
	inc	eax
	vfmadd132sd	xmm0, xmm5, QWORD PTR [rsi]
	add	rcx, rdi
	vmovsd	QWORD PTR [rdx], xmm0
	add	rdx, rdi
	cmp	r9d, eax
	jne	.L58
	lea	eax, 1[r11]
	add	r10, 8
	add	rsi, 8
	cmp	r11d, r8d
	je	.L59
	mov	r11d, eax
	jmp	.L60
.L14:
	jle	.L100
	mov	rbx, QWORD PTR [rdi]
	mov	r12, QWORD PTR [rdx]
	movsx	r15, r9d
	xor	edx, edx
	mov	rax, QWORD PTR [rsi]
	lea	r10, 0[0+r15*8]
	mov	rcx, r15
	mov	r13d, r8d
	mov	DWORD PTR -16[rsp], r8d
	lea	r14, [rbx+r10]
	mov	r15, r12
	mov	r12, rdx
	mov	QWORD PTR -8[rsp], rax
	mov	rsi, r14
	.p2align 4
	.p2align 3
.L22:
	mov	r11, QWORD PTR -8[rsp]
	mov	rdx, rbx
	lea	rdi, [r15+r12*8]
	mov	r8d, DWORD PTR -16[rsp]
	mov	rbx, r11
	.p2align 4
	.p2align 3
.L25:
	vmovsd	xmm1, QWORD PTR [rdi]
	mov	r11, rbx
	mov	rax, rdx
	.p2align 4
	.p2align 3
.L23:
	vmovsd	xmm0, QWORD PTR [rax]
	add	rax, 8
	vmulsd	xmm0, xmm0, QWORD PTR [r11]
	add	r11, r10
	vaddsd	xmm1, xmm1, xmm0
	vmovsd	QWORD PTR [rdi], xmm1
	cmp	rsi, rax
	jne	.L23
	lea	eax, 1[r8]
	add	rdi, 8
	add	rbx, 8
	cmp	r9d, eax
	je	.L24
	mov	r8d, eax
	jmp	.L25
.L12:
	jle	.L100
	mov	r12, QWORD PTR [rdi]
	mov	r11, QWORD PTR [rdx]
	movsx	r13, r9d
	xor	ebx, ebx
	mov	r10, QWORD PTR [rsi]
	lea	rsi, 0[0+r13*8]
	add	r12, rsi
	.p2align 4
	.p2align 3
.L20:
	mov	rdi, r12
	mov	rcx, r11
	xor	r8d, r8d
	.p2align 4
	.p2align 3
.L41:
	vmovsd	xmm1, QWORD PTR [rcx]
	mov	rax, rdi
	mov	rdx, r10
	sub	rax, rsi
	.p2align 4
	.p2align 3
.L39:
	vmovsd	xmm0, QWORD PTR [rax]
	add	rax, 8
	vmulsd	xmm0, xmm0, QWORD PTR [rdx]
	add	rdx, rsi
	vaddsd	xmm1, xmm1, xmm0
	vmovsd	QWORD PTR [rcx], xmm1
	cmp	rax, rdi
	jne	.L39
	inc	r8d
	add	rcx, rsi
	lea	rdi, [rax+rsi]
	cmp	r9d, r8d
	jne	.L41
	inc	rbx
	add	r10, 8
	add	r11, 8
	cmp	rbx, r13
	jne	.L20
	jmp	.L100
.L13:
	jle	.L100
	vmovq	xmm0, QWORD PTR [rdi]
	mov	r10, QWORD PTR [rdx]
	movsx	r12, r9d
	mov	edi, r9d
	lea	rax, 0[0+r12*8]
	mov	r15, QWORD PTR [rsi]
	vpxor	xmm4, xmm4, xmm4
	vpxor	xmm3, xmm3, xmm3
	lea	r8d, -1[r9]
	shr	edi, 3
	xor	r11d, r11d
	vmovdqa	xmm6, xmm4
	sal	rdi, 6
	vmovdqa	xmm4, xmm3
	mov	edx, r11d
	vmovq	xmm14, r12
	mov	rsi, r10
	vmovq	xmm15, r10
	mov	DWORD PTR -8[rsp], r8d
	vmovq	rbx, xmm0
	vmovdqa	xmm5, xmm0
	add	rbx, rax
	mov	QWORD PTR -16[rsp], rbx
	lea	rbx, [r10+rax]
	vmovq	xmm9, rbx
	mov	ebx, r9d
	and	ebx, -8
	vmovdqa	xmm3, xmm9
	mov	DWORD PTR -20[rsp], ebx
	lea	rbx, 8[r15]
	vmovq	xmm1, rbx
	mov	ebx, r9d
	and	ebx, 7
	mov	DWORD PTR -24[rsp], ebx
	dec	ebx
	mov	DWORD PTR -28[rsp], ebx
	.p2align 4
	.p2align 3
.L21:
	xor	r13d, r13d
	vmovq	rbx, xmm5
	vmovq	rcx, xmm6
	xor	r11d, r11d
	vmovd	xmm11, edx
	vmovq	xmm12, rax
	mov	r8d, r13d
	lea	rbx, [rbx+rcx*8]
	vmovq	rax, xmm14
	vmovq	r13, xmm15
	mov	rdx, r11
	.p2align 4
	.p2align 3
.L38:
	cmp	DWORD PTR -8[rsp], 2
	lea	rcx, 0[0+rdx*8]
	lea	r14, 8[rbx]
	jbe	.L35
	vmovq	r14, xmm1
	lea	rcx, 0[0+rdx*8]
	mov	r10, rsi
	lea	r11, [r14+rcx]
	lea	r14, 8[rbx]
	sub	r10, r11
	cmp	r10, 48
	jbe	.L35
	cmp	rsi, r14
	vmovq	r10, xmm3
	setnb	r12b
	cmp	rbx, r10
	setnb	r11b
	or	r11b, r12b
	je	.L35
	cmp	DWORD PTR -8[rsp], 6
	jbe	.L62
	vbroadcastsd	zmm2, QWORD PTR [rbx]
	add	rcx, r15
	xor	r12d, r12d
	.p2align 4
	.p2align 3
.L32:
	vmovupd	zmm0, ZMMWORD PTR [rcx+r12]
	vfmadd213pd	zmm0, zmm2, ZMMWORD PTR [rsi+r12]
	vmovupd	ZMMWORD PTR [rsi+r12], zmm0
	add	r12, 64
	cmp	rdi, r12
	jne	.L32
	mov	ecx, DWORD PTR -20[rsp]
	cmp	r9d, ecx
	je	.L105
	cmp	DWORD PTR -28[rsp], 2
	mov	r12d, DWORD PTR -24[rsp]
	jbe	.L27
	mov	r11d, ecx
.L31:
	vmovq	r10, xmm6
	vbroadcastsd	ymm10, QWORD PTR [rbx]
	add	r10, rcx
	add	rcx, rdx
	lea	r10, 0[r13+r10*8]
	vmovupd	ymm7, YMMWORD PTR [r10]
	vfmadd132pd	ymm10, ymm7, YMMWORD PTR [r15+rcx*8]
	mov	ecx, r12d
	and	ecx, -4
	add	ecx, r11d
	and	r12d, 3
	vmovupd	YMMWORD PTR [r10], ymm10
	lea	r10, [rax+rdx]
	je	.L30
.L27:
	vmovd	r10d, xmm4
	vmovsd	xmm0, QWORD PTR [rbx]
	add	r10d, ecx
	movsx	r10, r10d
	lea	r11, 0[r13+r10*8]
	lea	r10d, [r8+rcx]
	vmovsd	xmm2, QWORD PTR [r11]
	movsx	r10, r10d
	vfmadd132sd	xmm0, xmm2, QWORD PTR [r15+r10*8]
	vmovsd	QWORD PTR [r11], xmm0
	lea	r11d, 1[rcx]
	cmp	r9d, r11d
	jle	.L105
	vmovd	r10d, xmm4
	vmovsd	xmm0, QWORD PTR [rbx]
	add	ecx, 2
	add	r10d, r11d
	add	r11d, r8d
	movsx	r10, r10d
	movsx	r11, r11d
	lea	r10, 0[r13+r10*8]
	vmovsd	xmm2, QWORD PTR [r10]
	vfmadd132sd	xmm0, xmm2, QWORD PTR [r15+r11*8]
	vmovsd	QWORD PTR [r10], xmm0
	cmp	r9d, ecx
	jle	.L105
	vmovd	r10d, xmm4
	add	r10d, ecx
	add	ecx, r8d
	movsx	r10, r10d
	movsx	rcx, ecx
	lea	r10, 0[r13+r10*8]
	vmovsd	xmm0, QWORD PTR [r15+rcx*8]
	vmovsd	xmm7, QWORD PTR [r10]
	vfmadd132sd	xmm0, xmm7, QWORD PTR [rbx]
	vmovsd	QWORD PTR [r10], xmm0
.L105:
	lea	r10, [rax+rdx]
.L30:
	mov	rbx, r14
	add	r8d, r9d
	mov	rdx, r10
	cmp	QWORD PTR -16[rsp], r14
	jne	.L38
	vmovd	ebx, xmm4
	vmovq	rcx, xmm14
	vmovq	rax, xmm12
	vmovd	edx, xmm11
	add	ebx, r9d
	inc	edx
	add	QWORD PTR -16[rsp], rax
	add	rsi, rax
	vmovd	xmm4, ebx
	vmovq	rbx, xmm6
	add	rbx, rcx
	vmovq	xmm6, rbx
	vmovq	rbx, xmm3
	add	rbx, rax
	vmovq	xmm3, rbx
	cmp	r9d, edx
	jne	.L21
	jmp	.L99
.L11:
	jle	.L100
	mov	r13, QWORD PTR [rdi]
	mov	rbx, QWORD PTR [rdx]
	xor	r14d, r14d
	mov	r12, QWORD PTR [rsi]
	movsx	rsi, r9d
	sal	rsi, 3
	.p2align 4
	.p2align 3
.L19:
	mov	r10, r13
	mov	rdi, r12
	xor	r11d, r11d
	.p2align 4
	.p2align 3
.L44:
	mov	rdx, rbx
	mov	rcx, r10
	xor	eax, eax
	.p2align 4
	.p2align 3
.L42:
	vmovsd	xmm0, QWORD PTR [rcx]
	vmovsd	xmm7, QWORD PTR [rdx]
	mov	r8d, eax
	inc	eax
	vfmadd132sd	xmm0, xmm7, QWORD PTR [rdi]
	add	rcx, rsi
	vmovsd	QWORD PTR [rdx], xmm0
	add	rdx, rsi
	cmp	r9d, eax
	jne	.L42
	lea	eax, 1[r11]
	add	r10, 8
	add	rdi, rsi
	cmp	r11d, r8d
	je	.L43
	mov	r11d, eax
	jmp	.L44
	.p2align 4
	.p2align 3
.L35:
	lea	r10, [rax+rdx]
	add	rcx, r15
	mov	r11, rsi
	lea	r12, [r15+r10*8]
	.p2align 4
	.p2align 3
.L29:
	vmovsd	xmm0, QWORD PTR [rcx]
	vmovsd	xmm2, QWORD PTR [r11]
	add	rcx, 8
	add	r11, 8
	vfmadd132sd	xmm0, xmm2, QWORD PTR [rbx]
	vmovsd	QWORD PTR -8[r11], xmm0
	cmp	r12, rcx
	jne	.L29
	jmp	.L30
	.p2align 4
	.p2align 3
.L54:
	lea	rdx, -8[r11]
	vmovq	r12, xmm7
	.p2align 4
	.p2align 3
.L48:
	vmovsd	xmm0, QWORD PTR [rdx]
	vmovsd	xmm6, QWORD PTR [rax]
	add	rdx, 8
	add	rax, 8
	vfmadd132sd	xmm0, xmm6, QWORD PTR [rcx]
	vmovsd	QWORD PTR -8[rax], xmm0
	cmp	rdx, r12
	jne	.L48
	vmovq	xmm7, r12
	jmp	.L49
.L24:
	lea	eax, 1[r13]
	mov	rbx, r14
	add	rsi, r10
	add	r12, rcx
	cmp	r13d, r8d
	je	.L100
	mov	r13d, eax
	add	r14, r10
	jmp	.L22
.L59:
	lea	eax, 1[r14]
	add	rbx, 8
	add	r13, rdi
	cmp	r14d, r11d
	je	.L100
	mov	r14d, eax
	jmp	.L16
.L43:
	lea	eax, 1[r14]
	add	rbx, 8
	add	r12, 8
	cmp	r14d, r11d
	je	.L100
	mov	r14d, eax
	jmp	.L19
.L62:
	mov	r12d, r9d
	xor	r11d, r11d
	xor	ecx, ecx
	jmp	.L31
.L64:
	mov	edx, r9d
	mov	DWORD PTR -20[rsp], 0
	xor	eax, eax
	jmp	.L50
.L102:
	.cfi_def_cfa 7, 8
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	.cfi_restore 14
	.cfi_restore 15
	ret
	.cfi_endproc
.LFE2957:
	.size	_Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii, .-_Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii
	.section	.text._ZNSt6localeC2I12DecimalCommaEERKS_PT_,"axG",@progbits,_ZNSt6localeC5I12DecimalCommaEERKS_PT_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6localeC2I12DecimalCommaEERKS_PT_
	.type	_ZNSt6localeC2I12DecimalCommaEERKS_PT_, @function
_ZNSt6localeC2I12DecimalCommaEERKS_PT_:
.LFB3273:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA3273
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	mov	r13, rsi
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	mov	rbp, rdi
	mov	edi, 40
	mov	r12, rdx
	sub	rsp, 8
	.cfi_def_cfa_offset 48
.LEHB0:
	call	_Znwm@PLT
.LEHE0:
	mov	rsi, QWORD PTR 0[r13]
	mov	edx, 1
	mov	rdi, rax
	mov	rbx, rax
.LEHB1:
	call	_ZNSt6locale5_ImplC1ERKS0_m@PLT
.LEHE1:
	mov	QWORD PTR 0[rbp], rbx
	mov	rdx, r12
	lea	rsi, _ZNSt7__cxx118numpunctIcE2idE[rip]
	mov	rdi, rbx
.LEHB2:
	call	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE@PLT
.LEHE2:
	mov	rax, QWORD PTR 0[rbp]
	mov	rax, QWORD PTR 32[rax]
	mov	rdi, QWORD PTR [rax]
	test	rdi, rdi
	je	.L107
	call	_ZdaPv@PLT
	mov	rax, QWORD PTR 0[rbp]
	mov	rax, QWORD PTR 32[rax]
.L107:
	mov	QWORD PTR [rax], 0
	add	rsp, 8
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
.L114:
	.cfi_restore_state
	mov	rbp, rax
	jmp	.L108
.L115:
	mov	rdi, rax
	jmp	.L109
.L108:
	mov	rdi, rbx
	mov	esi, 40
	vzeroupper
	call	_ZdlPvm@PLT
	mov	rdi, rbp
.LEHB3:
	call	_Unwind_Resume@PLT
.LEHE3:
.L109:
	vzeroupper
	call	__cxa_begin_catch@PLT
	cmp	BYTE PTR __libc_single_threaded[rip], 0
	mov	rbx, QWORD PTR 0[rbp]
	je	.L110
	mov	eax, DWORD PTR [rbx]
	lea	edx, -1[rax]
	mov	DWORD PTR [rbx], edx
.L111:
	dec	eax
	jne	.L112
	mov	rdi, rbx
	call	_ZNSt6locale5_ImplD1Ev@PLT
	mov	esi, 40
	mov	rdi, rbx
	call	_ZdlPvm@PLT
.L112:
.LEHB4:
	call	__cxa_rethrow@PLT
.LEHE4:
.L110:
	or	eax, -1
	lock xadd	DWORD PTR [rbx], eax
	jmp	.L111
.L116:
	mov	rbx, rax
.L113:
	vzeroupper
	call	__cxa_end_catch@PLT
	mov	rdi, rbx
.LEHB5:
	call	_Unwind_Resume@PLT
.LEHE5:
	.cfi_endproc
.LFE3273:
	.globl	__gxx_personality_v0
	.section	.gcc_except_table._ZNSt6localeC2I12DecimalCommaEERKS_PT_,"aG",@progbits,_ZNSt6localeC5I12DecimalCommaEERKS_PT_,comdat
	.align 4
.LLSDA3273:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT3273-.LLSDATTD3273
.LLSDATTD3273:
	.byte	0x1
	.uleb128 .LLSDACSE3273-.LLSDACSB3273
.LLSDACSB3273:
	.uleb128 .LEHB0-.LFB3273
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB3273
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L114-.LFB3273
	.uleb128 0
	.uleb128 .LEHB2-.LFB3273
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L115-.LFB3273
	.uleb128 0x1
	.uleb128 .LEHB3-.LFB3273
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB3273
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L116-.LFB3273
	.uleb128 0
	.uleb128 .LEHB5-.LFB3273
	.uleb128 .LEHE5-.LEHB5
	.uleb128 0
	.uleb128 0
.LLSDACSE3273:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT3273:
	.section	.text._ZNSt6localeC2I12DecimalCommaEERKS_PT_,"axG",@progbits,_ZNSt6localeC5I12DecimalCommaEERKS_PT_,comdat
	.size	_ZNSt6localeC2I12DecimalCommaEERKS_PT_, .-_ZNSt6localeC2I12DecimalCommaEERKS_PT_
	.weak	_ZNSt6localeC1I12DecimalCommaEERKS_PT_
	.set	_ZNSt6localeC1I12DecimalCommaEERKS_PT_,_ZNSt6localeC2I12DecimalCommaEERKS_PT_
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"ijk"
.LC1:
	.string	"ikj"
.LC2:
	.string	"jik"
.LC3:
	.string	"jki"
.LC4:
	.string	"kij"
.LC5:
	.string	"kji"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC6:
	.string	"n;method;run;seconds;gflops;control\n"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB12:
	.section	.text.startup,"ax",@progbits
.LHOTB12:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB2958:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA2958
	lea	r10, 8[rsp]
	.cfi_def_cfa 10, 0
	lea	rcx, .LC2[rip]
	and	rsp, -32
	lea	rax, .LC3[rip]
	push	QWORD PTR -8[r10]
	vmovq	xmm1, rcx
	lea	rcx, .LC0[rip]
	push	rbp
	vpinsrq	xmm1, xmm1, rax, 1
	vmovq	xmm0, rcx
	lea	rax, .LC1[rip]
	lea	rcx, .LC4[rip]
	vpinsrq	xmm0, xmm0, rax, 1
	lea	rax, .LC5[rip]
	mov	edi, 24
	vinserti128	ymm0, ymm0, xmm1, 0x1
	mov	rbp, rsp
	.cfi_escape 0x10,0x6,0x2,0x76,0
	push	r15
	push	r14
	push	r13
	push	r12
	push	r10
	.cfi_escape 0xf,0x3,0x76,0x58,0x6
	.cfi_escape 0x10,0xf,0x2,0x76,0x78
	.cfi_escape 0x10,0xe,0x2,0x76,0x70
	.cfi_escape 0x10,0xd,0x2,0x76,0x68
	.cfi_escape 0x10,0xc,0x2,0x76,0x60
	push	rbx
	sub	rsp, 320
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
	vmovdqa	YMMWORD PTR -112[rbp], ymm0
	vmovq	xmm0, rcx
	vpinsrq	xmm0, xmm0, rax, 1
	vmovdqa	XMMWORD PTR -80[rbp], xmm0
	vzeroupper
.LEHB6:
	call	_Znwm@PLT
.LEHE6:
	xor	esi, esi
	mov	rdi, rax
	mov	rbx, rax
.LEHB7:
	call	_ZNSt7__cxx118numpunctIcEC2Em@PLT
.LEHE7:
	lea	rax, _ZTV12DecimalComma[rip+16]
	mov	QWORD PTR [rbx], rax
.LEHB8:
	call	_ZNSt6locale7classicEv@PLT
	mov	rdx, rbx
	mov	rsi, rax
	lea	rax, -176[rbp]
	mov	rdi, rax
	mov	r15, rax
	mov	QWORD PTR -296[rbp], rax
	call	_ZNSt6localeC1I12DecimalCommaEERKS_PT_
.LEHE8:
	lea	rax, -144[rbp]
	mov	rdx, r15
	lea	rsi, _ZSt4cout[rip+8]
	mov	rdi, rax
	mov	rbx, rax
	mov	QWORD PTR -304[rbp], rax
.LEHB9:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5imbueERKSt6locale@PLT
.LEHE9:
	mov	rdi, rbx
	call	_ZNSt6localeD1Ev@PLT
	mov	rdi, QWORD PTR -296[rbp]
	call	_ZNSt6localeD1Ev@PLT
	mov	edx, 36
	lea	rsi, .LC6[rip]
	lea	rdi, _ZSt4cout[rip]
.LEHB10:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rax, QWORD PTR _ZSt4cout[rip]
	lea	rcx, _ZSt4cout[rip]
	vmovdqa	xmm0, XMMWORD PTR .LC7[rip]
	mov	rax, QWORD PTR -24[rax]
	mov	QWORD PTR 8[rcx+rax], 17
	lea	rax, -224[rbp]
	mov	QWORD PTR -336[rbp], rax
	lea	rax, -208[rbp]
	vmovdqa	XMMWORD PTR -224[rbp], xmm0
	mov	QWORD PTR -288[rbp], rax
	lea	rax, -230[rbp]
	mov	QWORD PTR -320[rbp], rax
.L162:
	mov	rax, QWORD PTR -336[rbp]
	vpxor	xmm7, xmm7, xmm7
	vmovdqu	XMMWORD PTR -200[rbp], xmm7
	mov	r13d, DWORD PTR [rax]
	mov	ebx, r13d
	imul	ebx, r13d
	test	ebx, ebx
	je	.L192
	movsx	r12, ebx
	sal	r12, 3
	mov	rdi, r12
	mov	QWORD PTR -352[rbp], r12
	call	_Znwm@PLT
.LEHE10:
	lea	r14, [rax+r12]
	mov	QWORD PTR -328[rbp], rax
	mov	QWORD PTR -208[rbp], rax
	mov	QWORD PTR -192[rbp], r14
	mov	QWORD PTR [rax], 0x000000000
	lea	rdi, 8[rax]
	cmp	ebx, 1
	je	.L189
	cmp	rdi, r14
	je	.L189
	lea	rdx, -8[r12]
	xor	esi, esi
	call	memset@PLT
	vpxor	xmm7, xmm7, xmm7
	mov	QWORD PTR -200[rbp], r14
	vmovdqu	XMMWORD PTR -168[rbp], xmm7
.L129:
	mov	rdi, r12
.LEHB11:
	call	_Znwm@PLT
.LEHE11:
	lea	r14, [rax+r12]
	mov	QWORD PTR -344[rbp], rax
	mov	QWORD PTR -176[rbp], rax
	mov	QWORD PTR -160[rbp], r14
	mov	QWORD PTR [rax], 0x000000000
	lea	rdi, 8[rax]
	cmp	ebx, 1
	je	.L130
	cmp	rdi, r14
	je	.L130
	lea	rdx, -8[r12]
	xor	esi, esi
	call	memset@PLT
	vpxor	xmm0, xmm0, xmm0
	mov	QWORD PTR -168[rbp], r14
	vmovdqu	XMMWORD PTR -136[rbp], xmm0
.L132:
	mov	rdi, r12
.LEHB12:
	call	_Znwm@PLT
.LEHE12:
	mov	r14, rax
	vpbroadcastq	xmm0, rax
	lea	rax, [rax+r12]
	mov	QWORD PTR -360[rbp], rax
	mov	QWORD PTR -128[rbp], rax
	lea	rax, 8[r14]
	vmovdqa	XMMWORD PTR -144[rbp], xmm0
	mov	QWORD PTR [r14], 0x000000000
	mov	QWORD PTR -280[rbp], rax
	cmp	ebx, 1
	je	.L193
	mov	rdi, rax
	mov	rax, QWORD PTR -360[rbp]
	cmp	rdi, rax
	je	.L135
	lea	rdx, -8[r12]
	xor	esi, esi
	call	memset@PLT
.L135:
	mov	rax, QWORD PTR -360[rbp]
	mov	QWORD PTR -136[rbp], rax
	mov	QWORD PTR -280[rbp], rax
.L134:
	mov	rbx, QWORD PTR -328[rbp]
	mov	r15, QWORD PTR -344[rbp]
	add	r12, rbx
	.p2align 4
	.p2align 3
.L137:
	call	rand@PLT
	vxorpd	xmm6, xmm6, xmm6
	add	rbx, 8
	add	r15, 8
	vcvtsi2sd	xmm0, xmm6, eax
	vdivsd	xmm0, xmm0, QWORD PTR .LC9[rip]
	vmovsd	QWORD PTR -8[rbx], xmm0
	call	rand@PLT
	vxorpd	xmm6, xmm6, xmm6
	vcvtsi2sd	xmm0, xmm6, eax
	vdivsd	xmm0, xmm0, QWORD PTR .LC9[rip]
	vmovsd	QWORD PTR -8[r15], xmm0
	cmp	r12, rbx
	jne	.L137
.L125:
	lea	edx, 1[r13]
	mov	DWORD PTR -252[rbp], 0
	lea	eax, 0[0+rdx*8]
	sub	eax, edx
	cdqe
	lea	r15, [r14+rax*8]
	lea	rax, -112[rbp]
	mov	QWORD PTR -272[rbp], rax
	mov	rax, QWORD PTR -280[rbp]
	sub	rax, r14
	mov	QWORD PTR -312[rbp], rax
	.p2align 4
	.p2align 3
.L136:
	mov	r12d, 1
	jmp	.L156
	.p2align 4
	.p2align 3
.L195:
	mov	rsi, QWORD PTR -320[rbp]
	mov	edx, 1
	mov	rdi, rbx
.LEHB13:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rbx, rax
	mov	rax, QWORD PTR -272[rbp]
	mov	rsi, QWORD PTR [rax]
	test	rsi, rsi
	je	.L194
.L140:
	mov	rdi, rsi
	mov	QWORD PTR -264[rbp], rsi
	call	strlen@PLT
	mov	rdi, rbx
	mov	rsi, QWORD PTR -264[rbp]
	mov	rdx, rax
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.L141:
	mov	rax, QWORD PTR [rbx]
	mov	BYTE PTR -229[rbp], 59
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rbx+rax], 0
	je	.L142
	lea	rsi, -229[rbp]
	mov	edx, 1
	mov	rdi, rbx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rbx, rax
.L143:
	mov	esi, r12d
	mov	rdi, rbx
	call	_ZNSolsEi@PLT
	mov	rbx, rax
	mov	rax, QWORD PTR [rax]
	mov	BYTE PTR -228[rbp], 59
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rbx+rax], 0
	je	.L144
	lea	rsi, -228[rbp]
	mov	edx, 1
	mov	rdi, rbx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rbx, rax
.L145:
	vmovsd	xmm0, QWORD PTR -248[rbp]
	mov	rdi, rbx
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	mov	rbx, rax
	mov	rax, QWORD PTR [rax]
	mov	BYTE PTR -227[rbp], 59
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rbx+rax], 0
	je	.L146
	lea	rsi, -227[rbp]
	mov	edx, 1
	mov	rdi, rbx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rbx, rax
.L147:
	vxorpd	xmm4, xmm4, xmm4
	mov	rdi, rbx
	vcvtsi2sd	xmm1, xmm4, r13d
	vaddsd	xmm0, xmm1, xmm1
	vmulsd	xmm0, xmm0, xmm1
	vmulsd	xmm0, xmm0, xmm1
	vdivsd	xmm0, xmm0, QWORD PTR -248[rbp]
	vdivsd	xmm0, xmm0, QWORD PTR .LC10[rip]
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	mov	rbx, rax
	mov	rax, QWORD PTR [rax]
	mov	BYTE PTR -226[rbp], 59
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rbx+rax], 0
	je	.L148
	lea	rsi, -226[rbp]
	mov	edx, 1
	mov	rdi, rbx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rbx, rax
.L149:
	vmovsd	xmm0, QWORD PTR [r15]
	mov	rdi, rbx
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	mov	rdx, QWORD PTR [rax]
	mov	rdi, rax
	mov	BYTE PTR -225[rbp], 10
	mov	rdx, QWORD PTR -24[rdx]
	cmp	QWORD PTR 16[rax+rdx], 0
	je	.L150
	lea	rsi, -225[rbp]
	mov	edx, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	inc	r12d
	cmp	r12d, 6
	je	.L152
.L156:
	mov	rax, QWORD PTR -280[rbp]
	cmp	r14, rax
	je	.L154
	mov	rdx, QWORD PTR -312[rbp]
	xor	esi, esi
	mov	rdi, r14
	call	memset@PLT
.L154:
	call	_ZNSt6chrono3_V212steady_clock3nowEv@PLT
	mov	rsi, QWORD PTR -296[rbp]
	mov	ecx, r13d
	mov	rdi, QWORD PTR -288[rbp]
	mov	r8d, DWORD PTR -252[rbp]
	mov	rbx, rax
	mov	rdx, QWORD PTR -304[rbp]
	call	_Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii
	call	_ZNSt6chrono3_V212steady_clock3nowEv@PLT
	vxorpd	xmm2, xmm2, xmm2
	mov	esi, r13d
	sub	rax, rbx
	lea	rdi, _ZSt4cout[rip]
	vcvtsi2sd	xmm0, xmm2, rax
	vdivsd	xmm3, xmm0, QWORD PTR .LC10[rip]
	vmovsd	QWORD PTR -248[rbp], xmm3
	call	_ZNSolsEi@PLT
	mov	rbx, rax
	mov	rax, QWORD PTR [rax]
	mov	BYTE PTR -230[rbp], 59
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rbx+rax], 0
	jne	.L195
	mov	esi, 59
	mov	rdi, rbx
	call	_ZNSo3putEc@PLT
	mov	rax, QWORD PTR -272[rbp]
	mov	rsi, QWORD PTR [rax]
	test	rsi, rsi
	jne	.L140
.L194:
	mov	rax, QWORD PTR [rbx]
	mov	rdi, QWORD PTR -24[rax]
	add	rdi, rbx
	mov	esi, DWORD PTR 32[rdi]
	or	esi, 1
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@PLT
	jmp	.L141
	.p2align 4
	.p2align 3
.L150:
	mov	esi, 10
	call	_ZNSo3putEc@PLT
	inc	r12d
	cmp	r12d, 6
	jne	.L156
.L152:
	inc	DWORD PTR -252[rbp]
	add	QWORD PTR -272[rbp], 8
	mov	eax, DWORD PTR -252[rbp]
	cmp	eax, 6
	jne	.L136
	test	r14, r14
	je	.L157
	mov	rsi, QWORD PTR -352[rbp]
	mov	rdi, r14
	call	_ZdlPvm@PLT
.L157:
	mov	rax, QWORD PTR -344[rbp]
	test	rax, rax
	je	.L158
	mov	rsi, QWORD PTR -352[rbp]
	mov	rdi, rax
	call	_ZdlPvm@PLT
.L158:
	mov	rax, QWORD PTR -328[rbp]
	test	rax, rax
	je	.L159
	mov	rsi, QWORD PTR -352[rbp]
	mov	rdi, rax
	call	_ZdlPvm@PLT
	add	QWORD PTR -336[rbp], 4
	mov	rax, QWORD PTR -336[rbp]
	cmp	QWORD PTR -288[rbp], rax
	jne	.L162
.L181:
	add	rsp, 320
	xor	eax, eax
	pop	rbx
	pop	r10
	.cfi_remember_state
	.cfi_def_cfa 10, 0
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	pop	rbp
	lea	rsp, -8[r10]
	.cfi_def_cfa 7, 8
	ret
	.p2align 4
	.p2align 3
.L148:
	.cfi_restore_state
	mov	esi, 59
	mov	rdi, rbx
	call	_ZNSo3putEc@PLT
	jmp	.L149
	.p2align 4
	.p2align 3
.L146:
	mov	esi, 59
	mov	rdi, rbx
	call	_ZNSo3putEc@PLT
	jmp	.L147
	.p2align 4
	.p2align 3
.L144:
	mov	esi, 59
	mov	rdi, rbx
	call	_ZNSo3putEc@PLT
	jmp	.L145
	.p2align 4
	.p2align 3
.L142:
	mov	esi, 59
	mov	rdi, rbx
	call	_ZNSo3putEc@PLT
.LEHE13:
	jmp	.L143
.L192:
	mov	QWORD PTR -192[rbp], 0
	vmovdqa	XMMWORD PTR -208[rbp], xmm7
	mov	QWORD PTR -160[rbp], 0
	xor	r14d, r14d
	vmovdqa	XMMWORD PTR -176[rbp], xmm7
	mov	QWORD PTR -144[rbp], 0
	mov	QWORD PTR -128[rbp], 0
	mov	QWORD PTR -136[rbp], 0
	mov	QWORD PTR -344[rbp], 0
	mov	QWORD PTR -352[rbp], 0
	mov	QWORD PTR -328[rbp], 0
	mov	QWORD PTR -280[rbp], 0
	mov	QWORD PTR -360[rbp], 0
	jmp	.L125
.L159:
	add	QWORD PTR -336[rbp], 4
	mov	rax, QWORD PTR -336[rbp]
	cmp	QWORD PTR -288[rbp], rax
	jne	.L162
	jmp	.L181
.L189:
	vpxor	xmm7, xmm7, xmm7
	mov	QWORD PTR -200[rbp], rdi
	vmovdqu	XMMWORD PTR -168[rbp], xmm7
	jmp	.L129
.L130:
	vpxor	xmm0, xmm0, xmm0
	mov	QWORD PTR -168[rbp], rdi
	vmovdqu	XMMWORD PTR -136[rbp], xmm0
	jmp	.L132
.L193:
	mov	QWORD PTR -136[rbp], rax
	mov	QWORD PTR -352[rbp], 8
	jmp	.L134
.L177:
	mov	rbx, rax
	jmp	.L169
.L175:
	mov	r12, rax
	jmp	.L164
.L173:
	mov	rbx, rax
	jmp	.L163
.L174:
	mov	rbx, rax
	jmp	.L165
.L176:
	mov	rbx, rax
	jmp	.L172
	.section	.gcc_except_table,"a",@progbits
.LLSDA2958:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2958-.LLSDACSB2958
.LLSDACSB2958:
	.uleb128 .LEHB6-.LFB2958
	.uleb128 .LEHE6-.LEHB6
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB7-.LFB2958
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L175-.LFB2958
	.uleb128 0
	.uleb128 .LEHB8-.LFB2958
	.uleb128 .LEHE8-.LEHB8
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB9-.LFB2958
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L173-.LFB2958
	.uleb128 0
	.uleb128 .LEHB10-.LFB2958
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB11-.LFB2958
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L176-.LFB2958
	.uleb128 0
	.uleb128 .LEHB12-.LFB2958
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L177-.LFB2958
	.uleb128 0
	.uleb128 .LEHB13-.LFB2958
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L174-.LFB2958
	.uleb128 0
.LLSDACSE2958:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC2958
	.type	main.cold, @function
main.cold:
.LFSB2958:
.L169:
	.cfi_escape 0xf,0x3,0x76,0x58,0x6
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
	.cfi_escape 0x10,0x6,0x2,0x76,0
	.cfi_escape 0x10,0xc,0x2,0x76,0x60
	.cfi_escape 0x10,0xd,0x2,0x76,0x68
	.cfi_escape 0x10,0xe,0x2,0x76,0x70
	.cfi_escape 0x10,0xf,0x2,0x76,0x78
	mov	rdi, QWORD PTR -176[rbp]
	mov	rsi, QWORD PTR -160[rbp]
	sub	rsi, rdi
	vzeroupper
.L167:
	call	_ZdlPvm@PLT
.L168:
	mov	rdi, QWORD PTR -208[rbp]
	mov	rsi, QWORD PTR -192[rbp]
	sub	rsi, rdi
	test	rdi, rdi
	jne	.L170
	jmp	.L171
.L164:
	mov	rdi, rbx
	mov	esi, 24
	vzeroupper
	call	_ZdlPvm@PLT
	mov	rdi, r12
.LEHB14:
	call	_Unwind_Resume@PLT
.L165:
	mov	rsi, QWORD PTR -360[rbp]
	sub	rsi, r14
	test	r14, r14
	jne	.L196
	vzeroupper
.L166:
	mov	rdi, QWORD PTR -176[rbp]
	mov	rsi, QWORD PTR -160[rbp]
	sub	rsi, rdi
	test	rdi, rdi
	jne	.L167
	jmp	.L168
.L163:
	mov	rdi, QWORD PTR -296[rbp]
	vzeroupper
	call	_ZNSt6localeD1Ev@PLT
	mov	rdi, rbx
	call	_Unwind_Resume@PLT
.L172:
	mov	rdi, QWORD PTR -208[rbp]
	mov	rsi, QWORD PTR -192[rbp]
	sub	rsi, rdi
	vzeroupper
.L170:
	call	_ZdlPvm@PLT
.L171:
	mov	rdi, rbx
	call	_Unwind_Resume@PLT
.LEHE14:
.L196:
	mov	rdi, r14
	vzeroupper
	call	_ZdlPvm@PLT
	jmp	.L166
	.cfi_endproc
.LFE2958:
	.section	.gcc_except_table
.LLSDAC2958:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC2958-.LLSDACSBC2958
.LLSDACSBC2958:
	.uleb128 .LEHB14-.LCOLDB12
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
.LLSDACSEC2958:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE12:
	.section	.text.startup
.LHOTE12:
	.p2align 4
	.type	_GLOBAL__sub_I__Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii, @function
_GLOBAL__sub_I__Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii:
.LFB3661:
	.cfi_startproc
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	lea	rbx, _ZStL8__ioinit[rip]
	mov	rdi, rbx
	call	_ZNSt8ios_base4InitC1Ev@PLT
	mov	rsi, rbx
	mov	rdi, QWORD PTR _ZNSt8ios_base4InitD1Ev@GOTPCREL[rip]
	lea	rdx, __dso_handle[rip]
	pop	rbx
	.cfi_def_cfa_offset 8
	jmp	__cxa_atexit@PLT
	.cfi_endproc
.LFE3661:
	.size	_GLOBAL__sub_I__Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii, .-_GLOBAL__sub_I__Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii
	.section	.init_array,"aw"
	.align 8
	.quad	_GLOBAL__sub_I__Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii
	.weak	_ZTS12DecimalComma
	.section	.rodata._ZTS12DecimalComma,"aG",@progbits,_ZTS12DecimalComma,comdat
	.align 8
	.type	_ZTS12DecimalComma, @object
	.size	_ZTS12DecimalComma, 15
_ZTS12DecimalComma:
	.string	"12DecimalComma"
	.weak	_ZTI12DecimalComma
	.section	.data.rel.ro._ZTI12DecimalComma,"awG",@progbits,_ZTI12DecimalComma,comdat
	.align 8
	.type	_ZTI12DecimalComma, @object
	.size	_ZTI12DecimalComma, 24
_ZTI12DecimalComma:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTS12DecimalComma
	.quad	_ZTINSt7__cxx118numpunctIcEE
	.weak	_ZTV12DecimalComma
	.section	.data.rel.ro._ZTV12DecimalComma,"awG",@progbits,_ZTV12DecimalComma,comdat
	.align 8
	.type	_ZTV12DecimalComma, @object
	.size	_ZTV12DecimalComma, 72
_ZTV12DecimalComma:
	.quad	0
	.quad	_ZTI12DecimalComma
	.quad	_ZN12DecimalCommaD1Ev
	.quad	_ZN12DecimalCommaD0Ev
	.quad	_ZNK12DecimalComma16do_decimal_pointEv
	.quad	_ZNKSt7__cxx118numpunctIcE16do_thousands_sepEv
	.quad	_ZNKSt7__cxx118numpunctIcE11do_groupingEv
	.quad	_ZNKSt7__cxx118numpunctIcE11do_truenameEv
	.quad	_ZNKSt7__cxx118numpunctIcE12do_falsenameEv
	.local	_ZStL8__ioinit
	.comm	_ZStL8__ioinit,1,1
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC7:
	.long	128
	.long	256
	.long	384
	.long	512
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC9:
	.long	-4194304
	.long	1105199103
	.align 8
.LC10:
	.long	0
	.long	1104006501
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.rel.local.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align 8
	.type	DW.ref.__gxx_personality_v0, @object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.quad	__gxx_personality_v0
	.hidden	__dso_handle
	.ident	"GCC: (Debian 12.2.0-14+deb12u1) 12.2.0"
	.section	.note.GNU-stack,"",@progbits

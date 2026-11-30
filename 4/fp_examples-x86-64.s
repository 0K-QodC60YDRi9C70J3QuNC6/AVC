	.file	"fp_examples.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	f2c
	.type	f2c, @function
f2c:
.LFB996:
	.cfi_startproc
	subss	xmm0, DWORD PTR .LC0[rip]
	mulss	xmm0, DWORD PTR .LC1[rip]
	ret
	.cfi_endproc
.LFE996:
	.size	f2c, .-f2c
	.p2align 4
	.globl	sqrt_demo
	.type	sqrt_demo, @function
sqrt_demo:
.LFB997:
	.cfi_startproc
	pxor	xmm0, xmm0
	pxor	xmm1, xmm1
	cvtsi2ss	xmm0, edi
	comiss	xmm0, xmm1
	jnb	.L14
	cvttss2si	eax, xmm0
	movss	DWORD PTR [rsi], xmm0
	mov	DWORD PTR [rdx], eax
	ret
	.p2align 4,,10
	.p2align 3
.L14:
	ucomiss	xmm1, xmm0
	ja	.L10
	sqrtss	xmm0, xmm0
	cvttss2si	eax, xmm0
	movss	DWORD PTR [rsi], xmm0
	mov	DWORD PTR [rdx], eax
	ret
.L10:
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	mov	QWORD PTR 8[rsp], rdx
	mov	QWORD PTR [rsp], rsi
	call	sqrtf@PLT
	mov	rdx, QWORD PTR 8[rsp]
	mov	rsi, QWORD PTR [rsp]
	cvttss2si	eax, xmm0
	movss	DWORD PTR [rsi], xmm0
	mov	DWORD PTR [rdx], eax
	add	rsp, 24
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE997:
	.size	sqrt_demo, .-sqrt_demo
	.p2align 4
	.globl	e_const
	.type	e_const, @function
e_const:
.LFB998:
	.cfi_startproc
	movsd	xmm1, QWORD PTR .LC3[rip]
	movapd	xmm3, xmm0
	mov	eax, 1
	comisd	xmm1, xmm3
	movapd	xmm0, xmm1
	jb	.L15
	.p2align 4,,10
	.p2align 3
.L18:
	pxor	xmm2, xmm2
	cvtsi2sd	xmm2, eax
	add	eax, 1
	divsd	xmm1, xmm2
	comisd	xmm1, xmm3
	addsd	xmm0, xmm1
	jnb	.L18
.L15:
	ret
	.cfi_endproc
.LFE998:
	.size	e_const, .-e_const
	.p2align 4
	.globl	add_ld
	.type	add_ld, @function
add_ld:
.LFB999:
	.cfi_startproc
	fld	TBYTE PTR 8[rsp]
	fld	TBYTE PTR 24[rsp]
	faddp	st(1), st
	ret
	.cfi_endproc
.LFE999:
	.size	add_ld, .-add_ld
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC5:
	.string	"f2c(32)  = %.9g\n"
.LC8:
	.string	"f2c(212) = %.9g\n"
.LC10:
	.string	"f2c(-40) = %.9g\n"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC12:
	.string	"sqrt_demo(%d): dst = %.9g, idst = %d\n"
	.align 8
.LC16:
	.string	"e_const(%.0e) = %.17g (M_E = %.17g)\n"
	.section	.rodata.str1.1
.LC17:
	.string	"add_ld(1, 2) = %.21Lg\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1000:
	.cfi_startproc
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pxor	xmm0, xmm0
	mov	eax, 1
	lea	rdi, .LC5[rip]
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	lea	rbp, .LC12[rip]
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	sub	rsp, 64
	.cfi_def_cfa_offset 96
	call	printf@PLT
	mov	eax, 1
	lea	rbx, 16[rsp]
	movsd	xmm0, QWORD PTR .LC7[rip]
	lea	rdi, .LC8[rip]
	lea	r12, 28[rsp]
	call	printf@PLT
	movsd	xmm0, QWORD PTR .LC9[rip]
	mov	eax, 1
	lea	rdi, .LC10[rip]
	call	printf@PLT
	mov	rax, QWORD PTR .LC11[rip]
	mov	DWORD PTR 24[rsp], -1
	mov	QWORD PTR 16[rsp], rax
.L29:
	mov	esi, DWORD PTR [rbx]
	pxor	xmm0, xmm0
	pxor	xmm5, xmm5
	cvtsi2ss	xmm0, esi
	comiss	xmm0, xmm5
	jnb	.L44
.L25:
	cvttss2si	edx, xmm0
	mov	rdi, rbp
	mov	eax, 1
	add	rbx, 4
	cvtss2sd	xmm0, xmm0
	call	printf@PLT
	cmp	rbx, r12
	jne	.L29
	mov	rax, QWORD PTR .LC14[rip]
	lea	rbx, 32[rsp]
	lea	r12, 56[rsp]
	movapd	xmm0, XMMWORD PTR .LC13[rip]
	movsd	xmm4, QWORD PTR .LC3[rip]
	lea	rbp, .LC16[rip]
	mov	QWORD PTR 48[rsp], rax
	movaps	XMMWORD PTR 32[rsp], xmm0
.L33:
	movsd	xmm3, QWORD PTR [rbx]
	movapd	xmm1, xmm4
	movapd	xmm0, xmm4
	mov	eax, 1
	comisd	xmm4, xmm3
	jb	.L30
	.p2align 4,,10
	.p2align 3
.L32:
	pxor	xmm2, xmm2
	cvtsi2sd	xmm2, eax
	add	eax, 1
	divsd	xmm0, xmm2
	comisd	xmm0, xmm3
	addsd	xmm1, xmm0
	jnb	.L32
.L30:
	mov	rax, QWORD PTR .LC15[rip]
	movapd	xmm0, xmm3
	mov	rdi, rbp
	add	rbx, 8
	movq	xmm2, rax
	mov	eax, 3
	call	printf@PLT
	mov	rax, QWORD PTR .LC3[rip]
	cmp	r12, rbx
	movq	xmm4, rax
	jne	.L33
	fld	DWORD PTR .LC18[rip]
	lea	rdi, .LC17[rip]
	fstp	TBYTE PTR [rsp]
	mov	rax, QWORD PTR [rsp]
	mov	edx, DWORD PTR 8[rsp]
	push	rdx
	.cfi_def_cfa_offset 104
	push	rax
	.cfi_def_cfa_offset 112
	xor	eax, eax
	call	printf@PLT
	add	rsp, 80
	.cfi_def_cfa_offset 32
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L44:
	.cfi_def_cfa_offset 96
	ucomiss	xmm5, xmm0
	ja	.L42
	sqrtss	xmm0, xmm0
	jmp	.L25
.L42:
	mov	DWORD PTR [rsp], esi
	call	sqrtf@PLT
	mov	esi, DWORD PTR [rsp]
	jmp	.L25
	.cfi_endproc
.LFE1000:
	.size	main, .-main
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1107296256
	.align 4
.LC1:
	.long	1057896676
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	0
	.long	1072693248
	.align 8
.LC7:
	.long	536870912
	.long	1079574528
	.align 8
.LC9:
	.long	0
	.long	-1069285376
	.align 8
.LC11:
	.long	100
	.long	2
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC13:
	.long	-1598689907
	.long	1051772663
	.long	-2127697391
	.long	1030854553
	.section	.rodata.cst8
	.align 8
.LC14:
	.long	-1747416644
	.long	1016910514
	.align 8
.LC15:
	.long	-1961601175
	.long	1074118410
	.section	.rodata.cst4
	.align 4
.LC18:
	.long	1077936128
	.ident	"GCC: (Debian 12.2.0-14+deb12u1) 12.2.0"
	.section	.note.GNU-stack,"",@progbits

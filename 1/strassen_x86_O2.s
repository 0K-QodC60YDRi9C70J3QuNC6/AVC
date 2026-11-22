	.file	"strassen.cpp"
	.intel_syntax noprefix
	.text
	.section	.text._ZNK12DecimalComma16do_decimal_pointEv,"axG",@progbits,_ZNK12DecimalComma16do_decimal_pointEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNK12DecimalComma16do_decimal_pointEv
	.type	_ZNK12DecimalComma16do_decimal_pointEv, @function
_ZNK12DecimalComma16do_decimal_pointEv:
.LFB3348:
	.cfi_startproc
	mov	eax, 44
	ret
	.cfi_endproc
.LFE3348:
	.size	_ZNK12DecimalComma16do_decimal_pointEv, .-_ZNK12DecimalComma16do_decimal_pointEv
	.section	.text._ZN12DecimalCommaD2Ev,"axG",@progbits,_ZN12DecimalCommaD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN12DecimalCommaD2Ev
	.type	_ZN12DecimalCommaD2Ev, @function
_ZN12DecimalCommaD2Ev:
.LFB4173:
	.cfi_startproc
	lea	rax, _ZTV12DecimalComma[rip+16]
	mov	QWORD PTR [rdi], rax
	jmp	_ZNSt7__cxx118numpunctIcED2Ev@PLT
	.cfi_endproc
.LFE4173:
	.size	_ZN12DecimalCommaD2Ev, .-_ZN12DecimalCommaD2Ev
	.weak	_ZN12DecimalCommaD1Ev
	.set	_ZN12DecimalCommaD1Ev,_ZN12DecimalCommaD2Ev
	.section	.text._ZN12DecimalCommaD0Ev,"axG",@progbits,_ZN12DecimalCommaD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN12DecimalCommaD0Ev
	.type	_ZN12DecimalCommaD0Ev, @function
_ZN12DecimalCommaD0Ev:
.LFB4175:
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
.LFE4175:
	.size	_ZN12DecimalCommaD0Ev, .-_ZN12DecimalCommaD0Ev
	.text
	.p2align 4
	.globl	_Z5naiveRKSt6vectorIdSaIdEES3_i
	.type	_Z5naiveRKSt6vectorIdSaIdEES3_i, @function
_Z5naiveRKSt6vectorIdSaIdEES3_i:
.LFB3349:
	.cfi_startproc
	mov	eax, ecx
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	xmm0, xmm0
	mov	r15, rdi
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	imul	eax, ecx
	mov	r8, rsi
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	mov	r13, rdx
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	ebx, ecx
	sub	rsp, 24
	.cfi_def_cfa_offset 80
	mov	QWORD PTR 16[rdi], 0
	movups	XMMWORD PTR [rdi], xmm0
	test	eax, eax
	je	.L17
	cdqe
	mov	QWORD PTR 8[rsp], rsi
	lea	r12, 0[0+rax*8]
	mov	rdi, r12
	call	_Znwm@PLT
	mov	rdx, r12
	xor	esi, esi
	lea	r14, [rax+r12]
	mov	QWORD PTR [r15], rax
	mov	rdi, rax
	mov	rbp, rax
	mov	QWORD PTR 16[r15], r14
	call	memset@PLT
	mov	r8, QWORD PTR 8[rsp]
.L8:
	mov	QWORD PTR 8[r15], r14
	test	ebx, ebx
	jle	.L6
	mov	r14, QWORD PTR 0[r13]
	mov	r10, QWORD PTR [r8]
	movsx	r13, ebx
	xor	edx, edx
	lea	rdi, 0[0+r13*8]
	xor	r11d, r11d
	mov	rcx, r15
	mov	QWORD PTR 8[rsp], r14
	lea	r12, [r10+rdi]
	mov	rsi, r12
	.p2align 4,,10
	.p2align 3
.L10:
	mov	r9, QWORD PTR 8[rsp]
	lea	r8, 0[rbp+rdx*8]
	xor	r15d, r15d
	.p2align 4,,10
	.p2align 3
.L13:
	movsd	xmm1, QWORD PTR [r8]
	mov	r14, r9
	mov	rax, r10
	.p2align 4,,10
	.p2align 3
.L11:
	movsd	xmm0, QWORD PTR [rax]
	mulsd	xmm0, QWORD PTR [r14]
	add	rax, 8
	add	r14, rdi
	addsd	xmm1, xmm0
	movsd	QWORD PTR [r8], xmm1
	cmp	rsi, rax
	jne	.L11
	lea	eax, 1[r15]
	add	r8, 8
	add	r9, 8
	cmp	ebx, eax
	je	.L12
	mov	r15d, eax
	jmp	.L13
.L12:
	lea	eax, 1[r11]
	mov	r10, r12
	add	rsi, rdi
	add	rdx, r13
	cmp	r11d, r15d
	je	.L15
	mov	r11d, eax
	add	r12, rdi
	jmp	.L10
.L15:
	mov	r15, rcx
.L6:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rax, r15
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L17:
	.cfi_restore_state
	mov	QWORD PTR [rdi], 0
	xor	ebp, ebp
	xor	r14d, r14d
	jmp	.L8
	.cfi_endproc
.LFE3349:
	.size	_Z5naiveRKSt6vectorIdSaIdEES3_i, .-_Z5naiveRKSt6vectorIdSaIdEES3_i
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC0:
	.string	"cannot create std::vector larger than max_size()"
	.text
	.p2align 4
	.globl	_Z3addRKSt6vectorIdSaIdEES3_d
	.type	_Z3addRKSt6vectorIdSaIdEES3_d, @function
_Z3addRKSt6vectorIdSaIdEES3_d:
.LFB3359:
	.cfi_startproc
	movabs	rax, 9223372036854775800
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	mov	r14, rdx
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 24
	.cfi_def_cfa_offset 80
	mov	r13, QWORD PTR 8[rsi]
	sub	r13, QWORD PTR [rsi]
	mov	rdx, r13
	sar	rdx, 3
	cmp	rax, r13
	jb	.L27
	pxor	xmm1, xmm1
	mov	QWORD PTR 16[rdi], 0
	mov	rbp, rdi
	mov	r12, rsi
	movups	XMMWORD PTR [rdi], xmm1
	test	rdx, rdx
	je	.L28
	mov	rdi, r13
	mov	QWORD PTR 8[rsp], rdx
	movsd	QWORD PTR [rsp], xmm0
	call	_Znwm@PLT
	mov	rdx, QWORD PTR 8[rsp]
	movsd	xmm0, QWORD PTR [rsp]
	movq	xmm1, rax
	lea	r15, [rax+r13]
	lea	rdi, 8[rax]
	mov	rbx, rax
	punpcklqdq	xmm1, xmm1
	cmp	rdx, 1
	mov	QWORD PTR 16[rbp], r15
	mov	QWORD PTR [rax], 0x000000000
	movups	XMMWORD PTR 0[rbp], xmm1
	je	.L24
	cmp	r15, rdi
	je	.L21
	lea	rdx, -8[r13]
	xor	esi, esi
	call	memset@PLT
	movsd	xmm0, QWORD PTR [rsp]
.L21:
	mov	QWORD PTR 8[rbp], r15
	mov	rax, QWORD PTR 8[r12]
	mov	rdx, QWORD PTR [r12]
	mov	rcx, rax
	sub	rcx, rdx
	sar	rcx, 3
	cmp	rdx, rax
	je	.L18
	mov	rsi, QWORD PTR [r14]
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L23:
	movsd	xmm1, QWORD PTR [rsi+rax*8]
	mulsd	xmm1, xmm0
	addsd	xmm1, QWORD PTR [rdx+rax*8]
	movsd	QWORD PTR [rbx+rax*8], xmm1
	add	rax, 1
	cmp	rax, rcx
	jb	.L23
.L18:
	add	rsp, 24
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rax, rbp
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L28:
	.cfi_restore_state
	mov	QWORD PTR [rdi], 0
	xor	ebx, ebx
	xor	r15d, r15d
	jmp	.L21
	.p2align 4,,10
	.p2align 3
.L24:
	mov	r15, rdi
	jmp	.L21
.L27:
	lea	rdi, .LC0[rip]
	call	_ZSt20__throw_length_errorPKc@PLT
	.cfi_endproc
.LFE3359:
	.size	_Z3addRKSt6vectorIdSaIdEES3_d, .-_Z3addRKSt6vectorIdSaIdEES3_d
	.section	.text._ZNSt12_Vector_baseIdSaIdEED2Ev,"axG",@progbits,_ZNSt12_Vector_baseIdSaIdEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt12_Vector_baseIdSaIdEED2Ev
	.type	_ZNSt12_Vector_baseIdSaIdEED2Ev, @function
_ZNSt12_Vector_baseIdSaIdEED2Ev:
.LFB3734:
	.cfi_startproc
	mov	rax, QWORD PTR [rdi]
	test	rax, rax
	je	.L29
	mov	rsi, QWORD PTR 16[rdi]
	mov	rdi, rax
	sub	rsi, rax
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L29:
	ret
	.cfi_endproc
.LFE3734:
	.size	_ZNSt12_Vector_baseIdSaIdEED2Ev, .-_ZNSt12_Vector_baseIdSaIdEED2Ev
	.weak	_ZNSt12_Vector_baseIdSaIdEED1Ev
	.set	_ZNSt12_Vector_baseIdSaIdEED1Ev,_ZNSt12_Vector_baseIdSaIdEED2Ev
	.section	.text.unlikely,"ax",@progbits
.LCOLDB5:
	.text
.LHOTB5:
	.p2align 4
	.globl	_Z8strassenRKSt6vectorIdSaIdEES3_i
	.type	_Z8strassenRKSt6vectorIdSaIdEES3_i, @function
_Z8strassenRKSt6vectorIdSaIdEES3_i:
.LFB3360:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA3360
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12d, ecx
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	mov	rbp, rdx
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	mov	rbx, rsi
	sub	rsp, 776
	.cfi_def_cfa_offset 832
	mov	QWORD PTR 80[rsp], rdi
	cmp	ecx, 64
	jg	.L32
.LEHB0:
	call	_Z5naiveRKSt6vectorIdSaIdEES3_i
.L31:
	mov	rax, QWORD PTR 80[rsp]
	add	rsp, 776
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L32:
	.cfi_restore_state
	mov	eax, ecx
	sar	eax
	mov	DWORD PTR 40[rsp], eax
	imul	eax, eax
	cdqe
	lea	r14, 0[0+rax*8]
	mov	rdi, r14
	mov	QWORD PTR 48[rsp], r14
	call	_Znwm@PLT
.LEHE0:
	lea	r13, [rax+r14]
	lea	rdi, 8[rax]
	mov	QWORD PTR 8[rsp], rax
	mov	QWORD PTR 224[rsp], rax
	mov	QWORD PTR 240[rsp], r13
	mov	QWORD PTR [rax], 0x000000000
	cmp	r13, rdi
	je	.L36
	mov	rax, QWORD PTR 48[rsp]
	xor	esi, esi
	lea	rdx, -8[rax]
	call	memset@PLT
.L36:
	mov	r14, QWORD PTR 48[rsp]
	pxor	xmm0, xmm0
	mov	QWORD PTR 232[rsp], r13
	movups	XMMWORD PTR 264[rsp], xmm0
	mov	rdi, r14
.LEHB1:
	call	_Znwm@PLT
.LEHE1:
	lea	r13, [rax+r14]
	lea	rdi, 8[rax]
	mov	QWORD PTR 16[rsp], rax
	mov	QWORD PTR 256[rsp], rax
	mov	QWORD PTR 272[rsp], r13
	mov	QWORD PTR [rax], 0x000000000
	cmp	r13, rdi
	je	.L39
	mov	rax, QWORD PTR 48[rsp]
	xor	esi, esi
	lea	rdx, -8[rax]
	call	memset@PLT
.L39:
	mov	r14, QWORD PTR 48[rsp]
	pxor	xmm0, xmm0
	mov	QWORD PTR 264[rsp], r13
	movups	XMMWORD PTR 296[rsp], xmm0
	mov	rdi, r14
.LEHB2:
	call	_Znwm@PLT
.LEHE2:
	lea	r13, [rax+r14]
	lea	rdi, 8[rax]
	mov	QWORD PTR 24[rsp], rax
	mov	QWORD PTR 288[rsp], rax
	mov	QWORD PTR 304[rsp], r13
	mov	QWORD PTR [rax], 0x000000000
	cmp	rdi, r13
	je	.L42
	mov	rax, QWORD PTR 48[rsp]
	xor	esi, esi
	lea	rdx, -8[rax]
	call	memset@PLT
.L42:
	mov	r14, QWORD PTR 48[rsp]
	pxor	xmm0, xmm0
	mov	QWORD PTR 296[rsp], r13
	movups	XMMWORD PTR 328[rsp], xmm0
	mov	rdi, r14
.LEHB3:
	call	_Znwm@PLT
.LEHE3:
	lea	r13, [rax+r14]
	lea	rdi, 8[rax]
	mov	QWORD PTR 72[rsp], rax
	mov	QWORD PTR 320[rsp], rax
	mov	QWORD PTR 336[rsp], r13
	mov	QWORD PTR [rax], 0x000000000
	cmp	r13, rdi
	je	.L45
	mov	rax, QWORD PTR 48[rsp]
	xor	esi, esi
	lea	rdx, -8[rax]
	call	memset@PLT
.L45:
	mov	r14, QWORD PTR 48[rsp]
	pxor	xmm0, xmm0
	mov	QWORD PTR 328[rsp], r13
	movups	XMMWORD PTR 360[rsp], xmm0
	mov	rdi, r14
.LEHB4:
	call	_Znwm@PLT
.LEHE4:
	lea	r13, [rax+r14]
	lea	rdi, 8[rax]
	mov	QWORD PTR 88[rsp], rax
	mov	QWORD PTR 352[rsp], rax
	mov	QWORD PTR 368[rsp], r13
	mov	QWORD PTR [rax], 0x000000000
	cmp	rdi, r13
	je	.L48
	mov	rax, QWORD PTR 48[rsp]
	xor	esi, esi
	lea	rdx, -8[rax]
	call	memset@PLT
.L48:
	mov	r14, QWORD PTR 48[rsp]
	pxor	xmm0, xmm0
	mov	QWORD PTR 360[rsp], r13
	movups	XMMWORD PTR 392[rsp], xmm0
	mov	rdi, r14
.LEHB5:
	call	_Znwm@PLT
.LEHE5:
	lea	r13, [rax+r14]
	lea	rdi, 8[rax]
	mov	QWORD PTR 104[rsp], rax
	mov	QWORD PTR 384[rsp], rax
	mov	QWORD PTR 400[rsp], r13
	mov	QWORD PTR [rax], 0x000000000
	cmp	r13, rdi
	je	.L51
	mov	rax, QWORD PTR 48[rsp]
	xor	esi, esi
	lea	rdx, -8[rax]
	call	memset@PLT
.L51:
	mov	r14, QWORD PTR 48[rsp]
	pxor	xmm0, xmm0
	mov	QWORD PTR 392[rsp], r13
	movups	XMMWORD PTR 424[rsp], xmm0
	mov	rdi, r14
.LEHB6:
	call	_Znwm@PLT
.LEHE6:
	lea	r13, [rax+r14]
	lea	rdi, 8[rax]
	mov	QWORD PTR 112[rsp], rax
	mov	QWORD PTR 416[rsp], rax
	mov	QWORD PTR 432[rsp], r13
	mov	QWORD PTR [rax], 0x000000000
	cmp	rdi, r13
	je	.L54
	mov	rax, QWORD PTR 48[rsp]
	xor	esi, esi
	lea	rdx, -8[rax]
	call	memset@PLT
.L54:
	mov	r15, QWORD PTR 48[rsp]
	pxor	xmm0, xmm0
	mov	QWORD PTR 424[rsp], r13
	movups	XMMWORD PTR 456[rsp], xmm0
	mov	rdi, r15
.LEHB7:
	call	_Znwm@PLT
.LEHE7:
	lea	r13, [rax+r15]
	lea	rdi, 8[rax]
	mov	QWORD PTR 120[rsp], rax
	mov	QWORD PTR 448[rsp], rax
	mov	QWORD PTR 464[rsp], r13
	mov	QWORD PTR [rax], 0x000000000
	cmp	rdi, r13
	je	.L55
	mov	rax, QWORD PTR 48[rsp]
	xor	esi, esi
	lea	rdx, -8[rax]
	call	memset@PLT
.L55:
	movsx	rax, DWORD PTR 40[rsp]
	mov	QWORD PTR 456[rsp], r13
	mov	rcx, QWORD PTR [rbx]
	mov	r15, QWORD PTR 120[rsp]
	mov	DWORD PTR 128[rsp], r12d
	mov	rdx, rax
	neg	rdx
	mov	rbx, rcx
	lea	rdi, 0[0+rdx*8]
	movsx	rdx, r12d
	lea	r13, [rdi+rdx*8]
	mov	edx, eax
	mov	r14, rdi
	mov	QWORD PTR 32[rsp], rdi
	imul	edx, r12d
	neg	r14
	mov	r12, QWORD PTR 104[rsp]
	sub	rbx, rdi
	mov	QWORD PTR 96[rsp], r14
	movsx	rdx, edx
	add	rax, rdx
	lea	rsi, 0[0+rdx*8]
	mov	rdx, QWORD PTR 0[rbp]
	xor	ebp, ebp
	sal	rax, 3
	mov	QWORD PTR 152[rsp], rsi
	lea	r11, [rcx+rsi]
	mov	DWORD PTR 56[rsp], ebp
	mov	r9, rdx
	lea	r8, [rdx+rsi]
	mov	rbp, QWORD PTR 88[rsp]
	mov	QWORD PTR 160[rsp], rax
	mov	rsi, r14
	mov	r14, QWORD PTR 112[rsp]
	sub	r9, rdi
	lea	r10, [rcx+rax]
	lea	rdi, [rdx+rax]
	.p2align 4,,10
	.p2align 3
.L56:
	mov	rax, QWORD PTR 32[rsp]
	mov	QWORD PTR [rsp], rsi
	mov	QWORD PTR 64[rsp], r13
	mov	r13, QWORD PTR 72[rsp]
	add	rax, rsi
	.p2align 4,,10
	.p2align 3
.L57:
	movsd	xmm0, QWORD PTR [rcx+rax]
	mov	rsi, QWORD PTR 8[rsp]
	movsd	QWORD PTR [rsi+rax], xmm0
	mov	rsi, QWORD PTR 16[rsp]
	movsd	xmm0, QWORD PTR [rbx+rax]
	movsd	QWORD PTR [rsi+rax], xmm0
	mov	rsi, QWORD PTR 24[rsp]
	movsd	xmm0, QWORD PTR [r11+rax]
	movsd	QWORD PTR [rsi+rax], xmm0
	movsd	xmm0, QWORD PTR [r10+rax]
	mov	rsi, QWORD PTR [rsp]
	movsd	QWORD PTR 0[r13+rax], xmm0
	movsd	xmm0, QWORD PTR [rdx+rax]
	movsd	QWORD PTR 0[rbp+rax], xmm0
	movsd	xmm0, QWORD PTR [r9+rax]
	movsd	QWORD PTR [r12+rax], xmm0
	movsd	xmm0, QWORD PTR [r8+rax]
	movsd	QWORD PTR [r14+rax], xmm0
	movsd	xmm0, QWORD PTR [rdi+rax]
	movsd	QWORD PTR [r15+rax], xmm0
	add	rax, 8
	cmp	rax, rsi
	jne	.L57
	mov	rsi, QWORD PTR 32[rsp]
	mov	r13, QWORD PTR 64[rsp]
	add	DWORD PTR 56[rsp], 1
	sub	rax, rsi
	add	rcx, r13
	add	rbx, r13
	add	r11, r13
	mov	rsi, rax
	add	r10, r13
	mov	eax, DWORD PTR 56[rsp]
	add	rdx, r13
	add	r9, r13
	add	r8, r13
	add	rdi, r13
	cmp	DWORD PTR 40[rsp], eax
	jne	.L56
	mov	rcx, QWORD PTR .LC3[rip]
	lea	rax, 352[rsp]
	lea	rbx, 736[rsp]
	mov	r14, QWORD PTR 96[rsp]
	lea	rdx, 448[rsp]
	mov	rsi, rax
	mov	rdi, rbx
	mov	QWORD PTR 56[rsp], rax
	movq	xmm0, rcx
	mov	QWORD PTR 64[rsp], rdx
	mov	r12d, DWORD PTR 128[rsp]
.LEHB8:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE8:
	mov	rcx, QWORD PTR .LC3[rip]
	lea	rax, 320[rsp]
	lea	rbp, 704[rsp]
	lea	r15, 224[rsp]
	mov	rdx, rax
	mov	rdi, rbp
	mov	QWORD PTR [rsp], rax
	movq	xmm0, rcx
	mov	rsi, r15
.LEHB9:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE9:
	lea	rax, 480[rsp]
	mov	ecx, DWORD PTR 40[rsp]
	mov	rdx, rbx
	mov	rsi, rbp
	mov	rdi, rax
	mov	QWORD PTR 216[rsp], rax
.LEHB10:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE10:
	mov	rdi, QWORD PTR 704[rsp]
	test	rdi, rdi
	je	.L59
	mov	rsi, QWORD PTR 720[rsp]
	sub	rsi, rdi
	call	_ZdlPvm@PLT
.L59:
	mov	rdi, QWORD PTR 736[rsp]
	test	rdi, rdi
	je	.L60
	mov	rsi, QWORD PTR 752[rsp]
	sub	rsi, rdi
	call	_ZdlPvm@PLT
.L60:
	mov	rcx, QWORD PTR .LC3[rip]
	lea	rax, 288[rsp]
	mov	rdx, QWORD PTR [rsp]
	mov	rdi, rbx
	mov	rsi, rax
	mov	QWORD PTR 128[rsp], rax
	movq	xmm0, rcx
.LEHB11:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE11:
	lea	rax, 512[rsp]
	mov	ecx, DWORD PTR 40[rsp]
	mov	rdx, QWORD PTR 56[rsp]
	mov	rsi, rbx
	mov	rdi, rax
	mov	QWORD PTR 168[rsp], rax
.LEHB12:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE12:
	mov	rdi, QWORD PTR 736[rsp]
	test	rdi, rdi
	je	.L61
	mov	rsi, QWORD PTR 752[rsp]
	sub	rsi, rdi
	call	_ZdlPvm@PLT
.L61:
	mov	rcx, QWORD PTR .LC4[rip]
	lea	rax, 384[rsp]
	mov	rdx, QWORD PTR 64[rsp]
	mov	rdi, rbx
	mov	rsi, rax
	mov	QWORD PTR 144[rsp], rax
	movq	xmm0, rcx
.LEHB13:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE13:
	lea	rax, 544[rsp]
	mov	ecx, DWORD PTR 40[rsp]
	mov	rdx, rbx
	mov	rsi, r15
	mov	rdi, rax
	mov	QWORD PTR 176[rsp], rax
.LEHB14:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE14:
	mov	rdi, QWORD PTR 736[rsp]
	test	rdi, rdi
	je	.L62
	mov	rsi, QWORD PTR 752[rsp]
	sub	rsi, rdi
	call	_ZdlPvm@PLT
.L62:
	mov	rcx, QWORD PTR .LC4[rip]
	lea	rax, 416[rsp]
	mov	rdx, QWORD PTR 56[rsp]
	mov	rdi, rbx
	mov	rsi, rax
	mov	QWORD PTR 136[rsp], rax
	movq	xmm0, rcx
.LEHB15:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE15:
	lea	rax, 576[rsp]
	mov	ecx, DWORD PTR 40[rsp]
	mov	rsi, QWORD PTR [rsp]
	mov	rdx, rbx
	mov	rdi, rax
	mov	QWORD PTR 184[rsp], rax
.LEHB16:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE16:
	mov	rdi, QWORD PTR 736[rsp]
	test	rdi, rdi
	je	.L63
	mov	rsi, QWORD PTR 752[rsp]
	sub	rsi, rdi
	call	_ZdlPvm@PLT
.L63:
	mov	rcx, QWORD PTR .LC3[rip]
	lea	rax, 256[rsp]
	mov	rsi, r15
	mov	rdi, rbx
	mov	rdx, rax
	mov	QWORD PTR 96[rsp], rax
	movq	xmm0, rcx
.LEHB17:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE17:
	lea	rax, 608[rsp]
	mov	ecx, DWORD PTR 40[rsp]
	mov	rdx, QWORD PTR 64[rsp]
	mov	rsi, rbx
	mov	rdi, rax
	mov	QWORD PTR 192[rsp], rax
.LEHB18:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE18:
	mov	rdi, QWORD PTR 736[rsp]
	test	rdi, rdi
	je	.L64
	mov	rsi, QWORD PTR 752[rsp]
	sub	rsi, rdi
	call	_ZdlPvm@PLT
.L64:
	mov	rax, QWORD PTR .LC3[rip]
	mov	rdx, QWORD PTR 144[rsp]
	mov	rdi, rbx
	mov	rsi, QWORD PTR 56[rsp]
	movq	xmm0, rax
.LEHB19:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE19:
	mov	rax, QWORD PTR .LC4[rip]
	mov	rsi, QWORD PTR 128[rsp]
	mov	rdx, r15
	mov	rdi, rbp
	movq	xmm0, rax
.LEHB20:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE20:
	lea	rax, 640[rsp]
	mov	ecx, DWORD PTR 40[rsp]
	mov	rdx, rbx
	mov	rsi, rbp
	mov	rdi, rax
	mov	QWORD PTR 200[rsp], rax
.LEHB21:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE21:
	mov	rdi, QWORD PTR 704[rsp]
	test	rdi, rdi
	je	.L65
	mov	rsi, QWORD PTR 720[rsp]
	sub	rsi, rdi
	call	_ZdlPvm@PLT
.L65:
	mov	rdi, QWORD PTR 736[rsp]
	test	rdi, rdi
	je	.L66
	mov	rsi, QWORD PTR 752[rsp]
	sub	rsi, rdi
	call	_ZdlPvm@PLT
.L66:
	mov	rax, QWORD PTR .LC3[rip]
	mov	rdx, QWORD PTR 64[rsp]
	mov	rdi, rbx
	mov	rsi, QWORD PTR 136[rsp]
	movq	xmm0, rax
.LEHB22:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE22:
	mov	rax, QWORD PTR .LC4[rip]
	mov	rdx, QWORD PTR [rsp]
	mov	rdi, rbp
	mov	rsi, QWORD PTR 96[rsp]
	movq	xmm0, rax
.LEHB23:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE23:
	lea	rax, 672[rsp]
	mov	ecx, DWORD PTR 40[rsp]
	mov	rdx, rbx
	mov	rsi, rbp
	mov	rdi, rax
	mov	QWORD PTR 208[rsp], rax
.LEHB24:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE24:
	mov	rdi, QWORD PTR 704[rsp]
	test	rdi, rdi
	je	.L67
	mov	rsi, QWORD PTR 720[rsp]
	sub	rsi, rdi
	call	_ZdlPvm@PLT
.L67:
	mov	rdi, QWORD PTR 736[rsp]
	test	rdi, rdi
	je	.L68
	mov	rsi, QWORD PTR 752[rsp]
	sub	rsi, rdi
	call	_ZdlPvm@PLT
.L68:
	imul	r12d, r12d
	movsx	rbx, r12d
	sal	rbx, 3
	mov	rdi, rbx
.LEHB25:
	call	_Znwm@PLT
.LEHE25:
	lea	rcx, [rax+rbx]
	lea	rdi, 8[rax]
	mov	QWORD PTR [rsp], rax
	mov	QWORD PTR 56[rsp], rcx
	mov	QWORD PTR [rax], 0x000000000
	cmp	rcx, rdi
	je	.L71
	lea	rdx, -8[rbx]
	xor	esi, esi
	call	memset@PLT
.L71:
	mov	rax, QWORD PTR [rsp]
	mov	rsi, QWORD PTR 152[rsp]
	xor	r11d, r11d
	mov	rcx, QWORD PTR 160[rsp]
	mov	rbx, QWORD PTR 480[rsp]
	mov	r15, QWORD PTR 576[rsp]
	mov	rdx, QWORD PTR 608[rsp]
	mov	r8, rax
	lea	rdi, [rax+r14]
	mov	r10, QWORD PTR 672[rsp]
	add	rsi, rax
	add	rcx, rax
	mov	r12, QWORD PTR 544[rsp]
	mov	rbp, QWORD PTR 512[rsp]
	mov	r9, QWORD PTR 640[rsp]
	.p2align 4,,10
	.p2align 3
.L70:
	mov	rax, QWORD PTR 32[rsp]
	add	rax, r14
	.p2align 4,,10
	.p2align 3
.L72:
	movsd	xmm0, QWORD PTR [rbx+rax]
	addsd	xmm0, QWORD PTR [r15+rax]
	subsd	xmm0, QWORD PTR [rdx+rax]
	addsd	xmm0, QWORD PTR [r10+rax]
	movsd	QWORD PTR [r8+rax], xmm0
	movsd	xmm0, QWORD PTR [r12+rax]
	addsd	xmm0, QWORD PTR [rdx+rax]
	movsd	QWORD PTR [rdi+rax], xmm0
	movsd	xmm0, QWORD PTR 0[rbp+rax]
	addsd	xmm0, QWORD PTR [r15+rax]
	movsd	QWORD PTR [rsi+rax], xmm0
	movsd	xmm0, QWORD PTR [rbx+rax]
	subsd	xmm0, QWORD PTR 0[rbp+rax]
	addsd	xmm0, QWORD PTR [r12+rax]
	addsd	xmm0, QWORD PTR [r9+rax]
	movsd	QWORD PTR [rcx+rax], xmm0
	add	rax, 8
	cmp	r14, rax
	jne	.L72
	mov	rax, QWORD PTR 32[rsp]
	add	r11d, 1
	add	r8, r13
	add	rdi, r13
	add	rsi, r13
	add	rcx, r13
	sub	r14, rax
	cmp	DWORD PTR 40[rsp], r11d
	jne	.L70
	mov	rax, QWORD PTR 80[rsp]
	mov	rcx, QWORD PTR [rsp]
	mov	rdi, r10
	mov	QWORD PTR 32[rsp], rdx
	mov	rsi, QWORD PTR 688[rsp]
	mov	QWORD PTR 40[rsp], r9
	mov	QWORD PTR [rax], rcx
	mov	rcx, QWORD PTR 56[rsp]
	sub	rsi, r10
	mov	QWORD PTR 8[rax], rcx
	mov	QWORD PTR 16[rax], rcx
	call	_ZdlPvm@PLT
	mov	r9, QWORD PTR 40[rsp]
	mov	rsi, QWORD PTR 656[rsp]
	mov	rdi, r9
	sub	rsi, r9
	call	_ZdlPvm@PLT
	mov	rdx, QWORD PTR 32[rsp]
	mov	rsi, QWORD PTR 624[rsp]
	mov	rdi, rdx
	sub	rsi, rdx
	call	_ZdlPvm@PLT
	mov	rsi, QWORD PTR 592[rsp]
	mov	rdi, r15
	sub	rsi, r15
	call	_ZdlPvm@PLT
	mov	rsi, QWORD PTR 560[rsp]
	mov	rdi, r12
	sub	rsi, r12
	call	_ZdlPvm@PLT
	mov	rsi, QWORD PTR 528[rsp]
	mov	rdi, rbp
	sub	rsi, rbp
	call	_ZdlPvm@PLT
	mov	rsi, QWORD PTR 496[rsp]
	mov	rdi, rbx
	sub	rsi, rbx
	call	_ZdlPvm@PLT
	mov	rbx, QWORD PTR 48[rsp]
	mov	rdi, QWORD PTR 120[rsp]
	mov	rsi, rbx
	call	_ZdlPvm@PLT
	mov	rdi, QWORD PTR 112[rsp]
	mov	rsi, rbx
	call	_ZdlPvm@PLT
	mov	rdi, QWORD PTR 104[rsp]
	mov	rsi, rbx
	call	_ZdlPvm@PLT
	mov	rdi, QWORD PTR 88[rsp]
	mov	rsi, rbx
	call	_ZdlPvm@PLT
	mov	rdi, QWORD PTR 72[rsp]
	mov	rsi, rbx
	call	_ZdlPvm@PLT
	mov	rdi, QWORD PTR 24[rsp]
	mov	rsi, rbx
	call	_ZdlPvm@PLT
	mov	rdi, QWORD PTR 16[rsp]
	mov	rsi, rbx
	call	_ZdlPvm@PLT
	mov	rdi, QWORD PTR 8[rsp]
	mov	rsi, rbx
	call	_ZdlPvm@PLT
	jmp	.L31
.L107:
	mov	r12, rax
	jmp	.L74
.L123:
	mov	rbx, rax
	jmp	.L91
.L102:
	mov	rbx, rax
	lea	rax, 320[rsp]
	lea	r15, 224[rsp]
	mov	QWORD PTR [rsp], rax
	lea	rax, 288[rsp]
	mov	QWORD PTR 128[rsp], rax
	lea	rax, 256[rsp]
	mov	QWORD PTR 96[rsp], rax
	jmp	.L95
.L100:
	mov	rbx, rax
	lea	rax, 256[rsp]
	lea	r15, 224[rsp]
	mov	QWORD PTR 96[rsp], rax
	jmp	.L97
.L104:
	mov	rbx, rax
	lea	rax, 352[rsp]
	lea	r15, 224[rsp]
	mov	QWORD PTR 56[rsp], rax
	lea	rax, 320[rsp]
	mov	QWORD PTR [rsp], rax
	lea	rax, 288[rsp]
	mov	QWORD PTR 128[rsp], rax
	lea	rax, 384[rsp]
	mov	QWORD PTR 144[rsp], rax
	lea	rax, 256[rsp]
	mov	QWORD PTR 96[rsp], rax
	jmp	.L93
.L99:
	mov	rbx, rax
	lea	r15, 224[rsp]
	jmp	.L98
.L103:
	mov	rbx, rax
	lea	rax, 352[rsp]
	lea	r15, 224[rsp]
	mov	QWORD PTR 56[rsp], rax
	lea	rax, 320[rsp]
	mov	QWORD PTR [rsp], rax
	lea	rax, 288[rsp]
	mov	QWORD PTR 128[rsp], rax
	lea	rax, 256[rsp]
	mov	QWORD PTR 96[rsp], rax
	jmp	.L94
.L101:
	mov	rbx, rax
	lea	rax, 288[rsp]
	lea	r15, 224[rsp]
	mov	QWORD PTR 128[rsp], rax
	lea	rax, 256[rsp]
	mov	QWORD PTR 96[rsp], rax
	jmp	.L96
.L105:
	mov	rbx, rax
	lea	rax, 352[rsp]
	lea	r15, 224[rsp]
	mov	QWORD PTR 56[rsp], rax
	lea	rax, 320[rsp]
	mov	QWORD PTR [rsp], rax
	lea	rax, 288[rsp]
	mov	QWORD PTR 128[rsp], rax
	lea	rax, 384[rsp]
	mov	QWORD PTR 144[rsp], rax
	lea	rax, 416[rsp]
	mov	QWORD PTR 136[rsp], rax
	lea	rax, 256[rsp]
	mov	QWORD PTR 96[rsp], rax
	jmp	.L92
.L117:
	mov	r12, rax
	jmp	.L86
.L118:
	mov	r12, rax
	jmp	.L85
.L119:
	mov	rbx, rax
	jmp	.L87
.L121:
	mov	r12, rax
	jmp	.L88
.L108:
	mov	rbx, rax
	lea	rax, 320[rsp]
	lea	r15, 224[rsp]
	mov	QWORD PTR [rsp], rax
	lea	rax, 288[rsp]
	mov	QWORD PTR 128[rsp], rax
	lea	rax, 384[rsp]
	mov	QWORD PTR 144[rsp], rax
	lea	rax, 416[rsp]
	mov	QWORD PTR 136[rsp], rax
	lea	rax, 256[rsp]
	mov	QWORD PTR 96[rsp], rax
	jmp	.L76
.L110:
	mov	rbx, rax
	lea	rax, 384[rsp]
	mov	QWORD PTR 144[rsp], rax
	lea	rax, 416[rsp]
	mov	QWORD PTR 136[rsp], rax
	lea	rax, 256[rsp]
	mov	QWORD PTR 96[rsp], rax
	jmp	.L78
.L109:
	mov	rbp, rax
	jmp	.L77
.L106:
	mov	r12, rax
	jmp	.L75
.L116:
	mov	rbx, rax
	jmp	.L84
.L115:
	mov	rbp, rax
	jmp	.L83
.L122:
	mov	rbx, rax
	jmp	.L90
.L120:
	mov	r12, rax
	jmp	.L89
.L112:
	mov	rbx, rax
	lea	rax, 416[rsp]
	mov	QWORD PTR 136[rsp], rax
	lea	rax, 256[rsp]
	mov	QWORD PTR 96[rsp], rax
	jmp	.L80
.L111:
	mov	rbp, rax
	jmp	.L79
.L114:
	mov	rbx, rax
	lea	rax, 256[rsp]
	mov	QWORD PTR 96[rsp], rax
	jmp	.L82
.L113:
	mov	rbp, rax
	jmp	.L81
	.globl	__gxx_personality_v0
	.section	.gcc_except_table,"a",@progbits
.LLSDA3360:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE3360-.LLSDACSB3360
.LLSDACSB3360:
	.uleb128 .LEHB0-.LFB3360
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB3360
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L99-.LFB3360
	.uleb128 0
	.uleb128 .LEHB2-.LFB3360
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L100-.LFB3360
	.uleb128 0
	.uleb128 .LEHB3-.LFB3360
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L101-.LFB3360
	.uleb128 0
	.uleb128 .LEHB4-.LFB3360
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L102-.LFB3360
	.uleb128 0
	.uleb128 .LEHB5-.LFB3360
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L103-.LFB3360
	.uleb128 0
	.uleb128 .LEHB6-.LFB3360
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L104-.LFB3360
	.uleb128 0
	.uleb128 .LEHB7-.LFB3360
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L105-.LFB3360
	.uleb128 0
	.uleb128 .LEHB8-.LFB3360
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L108-.LFB3360
	.uleb128 0
	.uleb128 .LEHB9-.LFB3360
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L106-.LFB3360
	.uleb128 0
	.uleb128 .LEHB10-.LFB3360
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L107-.LFB3360
	.uleb128 0
	.uleb128 .LEHB11-.LFB3360
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L110-.LFB3360
	.uleb128 0
	.uleb128 .LEHB12-.LFB3360
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L109-.LFB3360
	.uleb128 0
	.uleb128 .LEHB13-.LFB3360
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L112-.LFB3360
	.uleb128 0
	.uleb128 .LEHB14-.LFB3360
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L111-.LFB3360
	.uleb128 0
	.uleb128 .LEHB15-.LFB3360
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L114-.LFB3360
	.uleb128 0
	.uleb128 .LEHB16-.LFB3360
	.uleb128 .LEHE16-.LEHB16
	.uleb128 .L113-.LFB3360
	.uleb128 0
	.uleb128 .LEHB17-.LFB3360
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L116-.LFB3360
	.uleb128 0
	.uleb128 .LEHB18-.LFB3360
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L115-.LFB3360
	.uleb128 0
	.uleb128 .LEHB19-.LFB3360
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L119-.LFB3360
	.uleb128 0
	.uleb128 .LEHB20-.LFB3360
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L117-.LFB3360
	.uleb128 0
	.uleb128 .LEHB21-.LFB3360
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L118-.LFB3360
	.uleb128 0
	.uleb128 .LEHB22-.LFB3360
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L122-.LFB3360
	.uleb128 0
	.uleb128 .LEHB23-.LFB3360
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L120-.LFB3360
	.uleb128 0
	.uleb128 .LEHB24-.LFB3360
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L121-.LFB3360
	.uleb128 0
	.uleb128 .LEHB25-.LFB3360
	.uleb128 .LEHE25-.LEHB25
	.uleb128 .L123-.LFB3360
	.uleb128 0
.LLSDACSE3360:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC3360
	.type	_Z8strassenRKSt6vectorIdSaIdEES3_i.cold, @function
_Z8strassenRKSt6vectorIdSaIdEES3_i.cold:
.LFSB3360:
.L74:
	.cfi_def_cfa_offset 832
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	mov	rdi, rbp
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L75:
	mov	rdi, rbx
	mov	rbx, r12
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	lea	rax, 288[rsp]
	mov	QWORD PTR 128[rsp], rax
	lea	rax, 384[rsp]
	mov	QWORD PTR 144[rsp], rax
	lea	rax, 416[rsp]
	mov	QWORD PTR 136[rsp], rax
	lea	rax, 256[rsp]
	mov	QWORD PTR 96[rsp], rax
	jmp	.L76
.L91:
	mov	rdi, QWORD PTR 208[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L90:
	mov	rdi, QWORD PTR 200[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L87:
	mov	rdi, QWORD PTR 192[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L84:
	mov	rdi, QWORD PTR 184[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L82:
	mov	rdi, QWORD PTR 176[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L80:
	mov	rdi, QWORD PTR 168[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L78:
	mov	rdi, QWORD PTR 216[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L76:
	mov	rdi, QWORD PTR 64[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L92:
	mov	rdi, QWORD PTR 136[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L93:
	mov	rdi, QWORD PTR 144[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L94:
	mov	rdi, QWORD PTR 56[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L95:
	mov	rdi, QWORD PTR [rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L96:
	mov	rdi, QWORD PTR 128[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L97:
	mov	rdi, QWORD PTR 96[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L98:
	mov	rdi, r15
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mov	rdi, rbx
.LEHB26:
	call	_Unwind_Resume@PLT
.LEHE26:
.L85:
	mov	rdi, rbp
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L86:
	mov	rdi, rbx
	mov	rbx, r12
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	jmp	.L87
.L88:
	mov	rdi, rbp
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L89:
	mov	rdi, rbx
	mov	rbx, r12
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	jmp	.L90
.L77:
	mov	rdi, rbx
	mov	rbx, rbp
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	lea	rax, 384[rsp]
	mov	QWORD PTR 144[rsp], rax
	lea	rax, 416[rsp]
	mov	QWORD PTR 136[rsp], rax
	lea	rax, 256[rsp]
	mov	QWORD PTR 96[rsp], rax
	jmp	.L78
.L83:
	mov	rdi, rbx
	mov	rbx, rbp
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	jmp	.L84
.L79:
	mov	rdi, rbx
	mov	rbx, rbp
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	lea	rax, 416[rsp]
	mov	QWORD PTR 136[rsp], rax
	lea	rax, 256[rsp]
	mov	QWORD PTR 96[rsp], rax
	jmp	.L80
.L81:
	mov	rdi, rbx
	mov	rbx, rbp
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	lea	rax, 256[rsp]
	mov	QWORD PTR 96[rsp], rax
	jmp	.L82
	.cfi_endproc
.LFE3360:
	.section	.gcc_except_table
.LLSDAC3360:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC3360-.LLSDACSBC3360
.LLSDACSBC3360:
	.uleb128 .LEHB26-.LCOLDB5
	.uleb128 .LEHE26-.LEHB26
	.uleb128 0
	.uleb128 0
.LLSDACSEC3360:
	.section	.text.unlikely
	.text
	.size	_Z8strassenRKSt6vectorIdSaIdEES3_i, .-_Z8strassenRKSt6vectorIdSaIdEES3_i
	.section	.text.unlikely
	.size	_Z8strassenRKSt6vectorIdSaIdEES3_i.cold, .-_Z8strassenRKSt6vectorIdSaIdEES3_i.cold
.LCOLDE5:
	.text
.LHOTE5:
	.section	.text.unlikely
.LCOLDB6:
	.text
.LHOTB6:
	.p2align 4
	.globl	_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i
	.type	_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i, @function
_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i:
.LFB3361:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA3361
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	mov	r14, rdi
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12d, ecx
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 152
	.cfi_def_cfa_offset 208
	mov	QWORD PTR 8[rsp], rsi
	mov	QWORD PTR 16[rsp], rdx
	cmp	ecx, 1
	jle	.L159
	mov	ebp, 1
	.p2align 4,,10
	.p2align 3
.L160:
	add	ebp, ebp
	cmp	r12d, ebp
	jg	.L160
	mov	r13d, ebp
	imul	r13d, ebp
	movsx	r13, r13d
	sal	r13, 3
.L162:
	mov	rdi, r13
.LEHB27:
	call	_Znwm@PLT
.LEHE27:
	mov	rdx, r13
	xor	esi, esi
	lea	r15, [rax+r13]
	mov	rdi, rax
	mov	QWORD PTR 32[rsp], rax
	mov	rbx, rax
	mov	QWORD PTR 48[rsp], rax
	mov	QWORD PTR 64[rsp], r15
	call	memset@PLT
	pxor	xmm0, xmm0
	mov	rdi, r13
	mov	QWORD PTR 56[rsp], r15
	movups	XMMWORD PTR 88[rsp], xmm0
.LEHB28:
	call	_Znwm@PLT
.LEHE28:
	lea	r8, [rax+r13]
	mov	rdx, r13
	xor	esi, esi
	mov	rdi, rax
	mov	QWORD PTR 96[rsp], r8
	mov	r15, rax
	mov	QWORD PTR 24[rsp], r8
	mov	QWORD PTR 80[rsp], rax
	mov	QWORD PTR 40[rsp], rax
	call	memset@PLT
	mov	r8, QWORD PTR 24[rsp]
	mov	QWORD PTR 88[rsp], r8
	test	r12d, r12d
	jle	.L163
	mov	rax, QWORD PTR 8[rsp]
	movsx	rdx, r12d
	movsx	r9, ebp
	mov	rcx, QWORD PTR 40[rsp]
	sal	rdx, 3
	sal	r9, 3
	xor	r8d, r8d
	mov	rdi, QWORD PTR [rax]
	mov	rax, QWORD PTR 16[rsp]
	mov	rsi, QWORD PTR [rax]
	.p2align 4,,10
	.p2align 3
.L164:
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L165:
	movsd	xmm0, QWORD PTR [rdi+rax]
	movsd	QWORD PTR [rbx+rax], xmm0
	movsd	xmm0, QWORD PTR [rsi+rax]
	movsd	QWORD PTR [rcx+rax], xmm0
	add	rax, 8
	cmp	rdx, rax
	jne	.L165
	add	r8d, 1
	add	rdi, rdx
	add	rbx, r9
	add	rsi, rdx
	add	rcx, r9
	cmp	r12d, r8d
	jne	.L164
.L163:
	lea	rax, 80[rsp]
	lea	rdi, 112[rsp]
	mov	ecx, ebp
	lea	rsi, 48[rsp]
	mov	rdx, rax
	mov	QWORD PTR 40[rsp], rdi
	mov	QWORD PTR 24[rsp], rax
	mov	QWORD PTR 16[rsp], rsi
.LEHB29:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE29:
	mov	ebx, r12d
	pxor	xmm0, xmm0
	mov	QWORD PTR 16[r14], 0
	imul	ebx, r12d
	movups	XMMWORD PTR [r14], xmm0
	test	ebx, ebx
	je	.L166
	movsx	rax, ebx
	sal	rax, 3
	mov	rdi, rax
	mov	QWORD PTR 8[rsp], rax
.LEHB30:
	call	_Znwm@PLT
.LEHE30:
	mov	rcx, rax
	movq	xmm0, rax
	mov	rax, QWORD PTR 8[rsp]
	punpcklqdq	xmm0, xmm0
	mov	QWORD PTR [rcx], 0x000000000
	lea	rdi, 8[rcx]
	lea	r8, [rcx+rax]
	movups	XMMWORD PTR [r14], xmm0
	mov	QWORD PTR 16[r14], r8
	cmp	ebx, 1
	je	.L176
	cmp	r8, rdi
	je	.L167
	mov	rdx, QWORD PTR 8[rsp]
	xor	esi, esi
	mov	QWORD PTR 24[rsp], rcx
	mov	QWORD PTR 16[rsp], r8
	sub	rdx, 8
	call	memset@PLT
	mov	r8, QWORD PTR 16[rsp]
	mov	rcx, QWORD PTR 24[rsp]
.L167:
	mov	QWORD PTR 8[r14], r8
	mov	r9, QWORD PTR 112[rsp]
	test	r12d, r12d
	jle	.L169
	movsx	r8, ebp
	movsx	rdi, r12d
	mov	rdx, rcx
	mov	rsi, r9
	sal	r8, 3
	sal	rdi, 3
	xor	ecx, ecx
	.p2align 4,,10
	.p2align 3
.L170:
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L171:
	movsd	xmm0, QWORD PTR [rsi+rax]
	movsd	QWORD PTR [rdx+rax], xmm0
	add	rax, 8
	cmp	rax, rdi
	jne	.L171
	add	ecx, 1
	add	rsi, r8
	add	rdx, rdi
	cmp	r12d, ecx
	jne	.L170
.L169:
	test	r9, r9
	je	.L172
	mov	rsi, QWORD PTR 128[rsp]
	mov	rdi, r9
	sub	rsi, r9
	call	_ZdlPvm@PLT
.L172:
	mov	rsi, r13
	mov	rdi, r15
	call	_ZdlPvm@PLT
	mov	rdi, QWORD PTR 32[rsp]
	mov	rsi, r13
	call	_ZdlPvm@PLT
	add	rsp, 152
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rax, r14
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L166:
	.cfi_restore_state
	mov	QWORD PTR [r14], 0
	xor	ecx, ecx
	xor	r8d, r8d
	mov	QWORD PTR 16[r14], 0
	jmp	.L167
.L176:
	mov	r8, rdi
	jmp	.L167
.L159:
	mov	r13d, 8
	mov	ebp, 1
	jmp	.L162
.L178:
	mov	rbx, rax
	jmp	.L174
.L177:
	mov	rbx, rax
	lea	rax, 48[rsp]
	mov	QWORD PTR 16[rsp], rax
	jmp	.L175
.L179:
	mov	rbx, rax
	jmp	.L173
	.section	.gcc_except_table
.LLSDA3361:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE3361-.LLSDACSB3361
.LLSDACSB3361:
	.uleb128 .LEHB27-.LFB3361
	.uleb128 .LEHE27-.LEHB27
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB28-.LFB3361
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L177-.LFB3361
	.uleb128 0
	.uleb128 .LEHB29-.LFB3361
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L178-.LFB3361
	.uleb128 0
	.uleb128 .LEHB30-.LFB3361
	.uleb128 .LEHE30-.LEHB30
	.uleb128 .L179-.LFB3361
	.uleb128 0
.LLSDACSE3361:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC3361
	.type	_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i.cold, @function
_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i.cold:
.LFSB3361:
.L173:
	.cfi_def_cfa_offset 208
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	mov	rdi, QWORD PTR 40[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L174:
	mov	rdi, QWORD PTR 24[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L175:
	mov	rdi, QWORD PTR 16[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mov	rdi, rbx
.LEHB31:
	call	_Unwind_Resume@PLT
.LEHE31:
	.cfi_endproc
.LFE3361:
	.section	.gcc_except_table
.LLSDAC3361:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC3361-.LLSDACSBC3361
.LLSDACSBC3361:
	.uleb128 .LEHB31-.LCOLDB6
	.uleb128 .LEHE31-.LEHB31
	.uleb128 0
	.uleb128 0
.LLSDACSEC3361:
	.section	.text.unlikely
	.text
	.size	_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i, .-_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i
	.section	.text.unlikely
	.size	_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i.cold, .-_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i.cold
.LCOLDE6:
	.text
.LHOTE6:
	.section	.text._ZNSt6localeC2I12DecimalCommaEERKS_PT_,"axG",@progbits,_ZNSt6localeC5I12DecimalCommaEERKS_PT_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6localeC2I12DecimalCommaEERKS_PT_
	.type	_ZNSt6localeC2I12DecimalCommaEERKS_PT_, @function
_ZNSt6localeC2I12DecimalCommaEERKS_PT_:
.LFB3744:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA3744
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	mov	r13, rsi
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	mov	r12, rdx
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	mov	rbp, rdi
	mov	edi, 40
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 8
	.cfi_def_cfa_offset 48
.LEHB32:
	call	_Znwm@PLT
.LEHE32:
	mov	rsi, QWORD PTR 0[r13]
	mov	edx, 1
	mov	rdi, rax
	mov	rbx, rax
.LEHB33:
	call	_ZNSt6locale5_ImplC1ERKS0_m@PLT
.LEHE33:
	mov	QWORD PTR 0[rbp], rbx
	mov	rdx, r12
	lea	rsi, _ZNSt7__cxx118numpunctIcE2idE[rip]
	mov	rdi, rbx
.LEHB34:
	call	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE@PLT
.LEHE34:
	mov	rax, QWORD PTR 0[rbp]
	mov	rax, QWORD PTR 32[rax]
	mov	rdi, QWORD PTR [rax]
	test	rdi, rdi
	je	.L190
	call	_ZdaPv@PLT
	mov	rax, QWORD PTR 0[rbp]
	mov	rax, QWORD PTR 32[rax]
.L190:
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
.L197:
	.cfi_restore_state
	mov	rbp, rax
	jmp	.L191
.L198:
	mov	rdi, rax
	jmp	.L192
.L191:
	mov	rdi, rbx
	mov	esi, 40
	call	_ZdlPvm@PLT
	mov	rdi, rbp
.LEHB35:
	call	_Unwind_Resume@PLT
.LEHE35:
.L192:
	call	__cxa_begin_catch@PLT
	cmp	BYTE PTR __libc_single_threaded[rip], 0
	mov	rbx, QWORD PTR 0[rbp]
	je	.L193
	mov	eax, DWORD PTR [rbx]
	lea	edx, -1[rax]
	mov	DWORD PTR [rbx], edx
.L194:
	sub	eax, 1
	jne	.L195
	mov	rdi, rbx
	call	_ZNSt6locale5_ImplD1Ev@PLT
	mov	esi, 40
	mov	rdi, rbx
	call	_ZdlPvm@PLT
.L195:
.LEHB36:
	call	__cxa_rethrow@PLT
.LEHE36:
.L193:
	or	eax, -1
	lock xadd	DWORD PTR [rbx], eax
	jmp	.L194
.L199:
	mov	rbx, rax
.L196:
	call	__cxa_end_catch@PLT
	mov	rdi, rbx
.LEHB37:
	call	_Unwind_Resume@PLT
.LEHE37:
	.cfi_endproc
.LFE3744:
	.section	.gcc_except_table
	.align 4
.LLSDA3744:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT3744-.LLSDATTD3744
.LLSDATTD3744:
	.byte	0x1
	.uleb128 .LLSDACSE3744-.LLSDACSB3744
.LLSDACSB3744:
	.uleb128 .LEHB32-.LFB3744
	.uleb128 .LEHE32-.LEHB32
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB33-.LFB3744
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L197-.LFB3744
	.uleb128 0
	.uleb128 .LEHB34-.LFB3744
	.uleb128 .LEHE34-.LEHB34
	.uleb128 .L198-.LFB3744
	.uleb128 0x1
	.uleb128 .LEHB35-.LFB3744
	.uleb128 .LEHE35-.LEHB35
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB36-.LFB3744
	.uleb128 .LEHE36-.LEHB36
	.uleb128 .L199-.LFB3744
	.uleb128 0
	.uleb128 .LEHB37-.LFB3744
	.uleb128 .LEHE37-.LEHB37
	.uleb128 0
	.uleb128 0
.LLSDACSE3744:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT3744:
	.section	.text._ZNSt6localeC2I12DecimalCommaEERKS_PT_,"axG",@progbits,_ZNSt6localeC5I12DecimalCommaEERKS_PT_,comdat
	.size	_ZNSt6localeC2I12DecimalCommaEERKS_PT_, .-_ZNSt6localeC2I12DecimalCommaEERKS_PT_
	.weak	_ZNSt6localeC1I12DecimalCommaEERKS_PT_
	.set	_ZNSt6localeC1I12DecimalCommaEERKS_PT_,_ZNSt6localeC2I12DecimalCommaEERKS_PT_
	.section	.rodata.str1.8
	.align 8
.LC7:
	.string	"n;method;run;seconds;gflops;maxdiff\n"
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC12:
	.string	"strassen"
.LC13:
	.string	"naive"
	.section	.text.unlikely
.LCOLDB14:
	.section	.text.startup,"ax",@progbits
.LHOTB14:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB3362:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA3362
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	edi, 24
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 264
	.cfi_def_cfa_offset 320
.LEHB38:
	call	_Znwm@PLT
.LEHE38:
	xor	esi, esi
	mov	rdi, rax
	mov	rbx, rax
.LEHB39:
	call	_ZNSt7__cxx118numpunctIcEC2Em@PLT
.LEHE39:
	lea	rax, _ZTV12DecimalComma[rip+16]
	mov	QWORD PTR [rbx], rax
.LEHB40:
	call	_ZNSt6locale7classicEv@PLT
	mov	rdx, rbx
	mov	rsi, rax
	lea	rax, 192[rsp]
	mov	rdi, rax
	mov	rbx, rax
	mov	QWORD PTR 88[rsp], rax
	call	_ZNSt6localeC1I12DecimalCommaEERKS_PT_
.LEHE40:
	lea	rax, 224[rsp]
	mov	rdx, rbx
	lea	rsi, _ZSt4cout[rip+8]
	mov	rdi, rax
	mov	QWORD PTR 32[rsp], rax
	mov	r15, rax
.LEHB41:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5imbueERKSt6locale@PLT
.LEHE41:
	mov	rdi, r15
	call	_ZNSt6localeD1Ev@PLT
	mov	rdi, rbx
	call	_ZNSt6localeD1Ev@PLT
	lea	rsi, .LC7[rip]
	lea	rdi, _ZSt4cout[rip]
.LEHB42:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movdqa	xmm0, XMMWORD PTR .LC8[rip]
	mov	rdx, QWORD PTR [rax]
	movaps	XMMWORD PTR 112[rsp], xmm0
	mov	rdx, QWORD PTR -24[rdx]
	mov	QWORD PTR 8[rax+rdx], 17
	lea	rax, 112[rsp]
	mov	QWORD PTR 56[rsp], rax
	lea	rax, 128[rsp]
	mov	QWORD PTR 16[rsp], rax
.L241:
	mov	rax, QWORD PTR 56[rsp]
	pxor	xmm0, xmm0
	movups	XMMWORD PTR 136[rsp], xmm0
	mov	r13d, DWORD PTR [rax]
	mov	ebx, r13d
	imul	ebx, r13d
	test	ebx, ebx
	je	.L277
	movsx	rax, ebx
	lea	r15, 0[0+rax*8]
	mov	rdi, r15
	mov	QWORD PTR 64[rsp], r15
	call	_Znwm@PLT
.LEHE42:
	cmp	ebx, 1
	pxor	xmm0, xmm0
	lea	rbp, [rax+r15]
	mov	QWORD PTR 72[rsp], rax
	lea	rdi, 8[rax]
	mov	QWORD PTR 128[rsp], rax
	mov	QWORD PTR 144[rsp], rbp
	mov	QWORD PTR [rax], 0x000000000
	je	.L273
	cmp	rdi, rbp
	je	.L273
	mov	rax, QWORD PTR 64[rsp]
	xor	esi, esi
	lea	rdx, -8[rax]
	call	memset@PLT
	mov	QWORD PTR 136[rsp], rbp
	pxor	xmm0, xmm0
	movups	XMMWORD PTR 168[rsp], xmm0
.L211:
	mov	r15, QWORD PTR 64[rsp]
	mov	rdi, r15
.LEHB43:
	call	_Znwm@PLT
.LEHE43:
	movq	xmm0, rax
	lea	rbp, [rax+r15]
	mov	QWORD PTR 80[rsp], rax
	lea	rdi, 8[rax]
	punpcklqdq	xmm0, xmm0
	mov	QWORD PTR 176[rsp], rbp
	mov	QWORD PTR [rax], 0x000000000
	movaps	XMMWORD PTR 160[rsp], xmm0
	cmp	ebx, 1
	je	.L278
	cmp	rbp, rdi
	je	.L214
	mov	rax, QWORD PTR 64[rsp]
	xor	esi, esi
	lea	rdx, -8[rax]
	call	memset@PLT
.L214:
	movsd	xmm5, QWORD PTR .LC9[rip]
	mov	QWORD PTR 168[rsp], rbp
	xor	ebx, ebx
	mov	rbp, QWORD PTR 64[rsp]
	mov	r12, QWORD PTR 80[rsp]
	mov	r14, QWORD PTR 72[rsp]
	movsd	QWORD PTR [rsp], xmm5
	.p2align 4,,10
	.p2align 3
.L215:
	call	rand@PLT
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, eax
	divsd	xmm0, QWORD PTR [rsp]
	movsd	QWORD PTR [r14+rbx], xmm0
	call	rand@PLT
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, eax
	divsd	xmm0, QWORD PTR [rsp]
	movsd	QWORD PTR [r12+rbx], xmm0
	add	rbx, 8
	cmp	rbx, rbp
	jne	.L215
.L207:
	lea	rax, 160[rsp]
	mov	rsi, QWORD PTR 16[rsp]
	mov	rdi, QWORD PTR 88[rsp]
	mov	ecx, r13d
	mov	rdx, rax
	mov	QWORD PTR 24[rsp], rax
.LEHB44:
	call	_Z5naiveRKSt6vectorIdSaIdEES3_i
.LEHE44:
	lea	rax, 106[rsp]
	xor	r15d, r15d
	mov	QWORD PTR 48[rsp], rax
.L216:
	lea	rax, .LC12[rip]
	test	r15d, r15d
	lea	r14, .LC13[rip]
	mov	r12d, 1
	cmovne	r14, rax
	lea	rax, 107[rsp]
	mov	QWORD PTR 40[rsp], rax
	.p2align 4,,10
	.p2align 3
.L236:
	call	_ZNSt6chrono3_V212steady_clock3nowEv@PLT
	mov	rdx, QWORD PTR 24[rsp]
	mov	rsi, QWORD PTR 16[rsp]
	mov	ecx, r13d
	mov	rdi, QWORD PTR 32[rsp]
	mov	rbx, rax
	test	r15d, r15d
	je	.L217
.LEHB45:
	call	_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i
.LEHE45:
.L218:
	call	_ZNSt6chrono3_V212steady_clock3nowEv@PLT
	pxor	xmm0, xmm0
	mov	rbp, QWORD PTR 224[rsp]
	sub	rax, rbx
	cvtsi2sd	xmm0, rax
	mov	rax, QWORD PTR 232[rsp]
	divsd	xmm0, QWORD PTR .LC10[rip]
	movsd	QWORD PTR 8[rsp], xmm0
	mov	rdx, rax
	sub	rdx, rbp
	sar	rdx, 3
	cmp	rbp, rax
	je	.L249
	mov	QWORD PTR [rsp], 0x000000000
	mov	rcx, QWORD PTR 192[rsp]
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L222:
	movsd	xmm0, QWORD PTR 0[rbp+rax*8]
	subsd	xmm0, QWORD PTR [rcx+rax*8]
	add	rax, 1
	andpd	xmm0, XMMWORD PTR .LC11[rip]
	maxsd	xmm0, QWORD PTR [rsp]
	movsd	QWORD PTR [rsp], xmm0
	cmp	rax, rdx
	jb	.L222
.L219:
	mov	esi, r13d
	lea	rdi, _ZSt4cout[rip]
.LEHB46:
	call	_ZNSolsEi@PLT
	mov	rbx, rax
	mov	rax, QWORD PTR [rax]
	mov	BYTE PTR 106[rsp], 59
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rbx+rax], 0
	je	.L223
	mov	rsi, QWORD PTR 48[rsp]
	mov	edx, 1
	mov	rdi, rbx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rbx, rax
.L224:
	mov	rdi, r14
	call	strlen@PLT
	mov	rsi, r14
	mov	rdi, rbx
	mov	rdx, rax
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rax, QWORD PTR [rbx]
	mov	BYTE PTR 107[rsp], 59
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rbx+rax], 0
	je	.L225
	mov	rsi, QWORD PTR 40[rsp]
	mov	edx, 1
	mov	rdi, rbx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rbx, rax
.L226:
	mov	esi, r12d
	mov	rdi, rbx
	call	_ZNSolsEi@PLT
	mov	rbx, rax
	mov	rax, QWORD PTR [rax]
	mov	BYTE PTR 108[rsp], 59
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rbx+rax], 0
	je	.L227
	lea	rsi, 108[rsp]
	mov	edx, 1
	mov	rdi, rbx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rbx, rax
.L228:
	movsd	xmm0, QWORD PTR 8[rsp]
	mov	rdi, rbx
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	mov	rbx, rax
	mov	rax, QWORD PTR [rax]
	mov	BYTE PTR 109[rsp], 59
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rbx+rax], 0
	je	.L229
	lea	rsi, 109[rsp]
	mov	edx, 1
	mov	rdi, rbx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rbx, rax
.L230:
	pxor	xmm1, xmm1
	mov	rdi, rbx
	cvtsi2sd	xmm1, r13d
	movapd	xmm0, xmm1
	addsd	xmm0, xmm1
	mulsd	xmm0, xmm1
	mulsd	xmm0, xmm1
	divsd	xmm0, QWORD PTR 8[rsp]
	divsd	xmm0, QWORD PTR .LC10[rip]
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	mov	rbx, rax
	mov	rax, QWORD PTR [rax]
	mov	BYTE PTR 110[rsp], 59
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rbx+rax], 0
	je	.L231
	lea	rsi, 110[rsp]
	mov	edx, 1
	mov	rdi, rbx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rbx, rax
.L232:
	movsd	xmm0, QWORD PTR [rsp]
	mov	rdi, rbx
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	mov	rdi, rax
	mov	rax, QWORD PTR [rax]
	mov	BYTE PTR 111[rsp], 10
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rdi+rax], 0
	je	.L233
	lea	rsi, 111[rsp]
	mov	edx, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.L234:
	test	rbp, rbp
	je	.L235
	mov	rsi, QWORD PTR 240[rsp]
	mov	rdi, rbp
	sub	rsi, rbp
	call	_ZdlPvm@PLT
.L235:
	add	r12d, 1
	cmp	r12d, 6
	jne	.L236
	test	r15d, r15d
	jne	.L237
	mov	r15d, 1
	jmp	.L216
	.p2align 4,,10
	.p2align 3
.L233:
	mov	esi, 10
	call	_ZNSo3putEc@PLT
	jmp	.L234
	.p2align 4,,10
	.p2align 3
.L231:
	mov	esi, 59
	mov	rdi, rbx
	call	_ZNSo3putEc@PLT
	jmp	.L232
	.p2align 4,,10
	.p2align 3
.L229:
	mov	esi, 59
	mov	rdi, rbx
	call	_ZNSo3putEc@PLT
	jmp	.L230
	.p2align 4,,10
	.p2align 3
.L227:
	mov	esi, 59
	mov	rdi, rbx
	call	_ZNSo3putEc@PLT
	jmp	.L228
	.p2align 4,,10
	.p2align 3
.L225:
	mov	esi, 59
	mov	rdi, rbx
	call	_ZNSo3putEc@PLT
	jmp	.L226
	.p2align 4,,10
	.p2align 3
.L223:
	mov	esi, 59
	mov	rdi, rbx
	call	_ZNSo3putEc@PLT
.LEHE46:
	jmp	.L224
	.p2align 4,,10
	.p2align 3
.L217:
.LEHB47:
	call	_Z5naiveRKSt6vectorIdSaIdEES3_i
.LEHE47:
	jmp	.L218
	.p2align 4,,10
	.p2align 3
.L249:
	mov	QWORD PTR [rsp], 0x000000000
	jmp	.L219
.L237:
	mov	rdi, QWORD PTR 192[rsp]
	test	rdi, rdi
	je	.L238
	mov	rsi, QWORD PTR 208[rsp]
	sub	rsi, rdi
	call	_ZdlPvm@PLT
.L238:
	mov	rax, QWORD PTR 80[rsp]
	test	rax, rax
	je	.L239
	mov	rsi, QWORD PTR 64[rsp]
	mov	rdi, rax
	call	_ZdlPvm@PLT
.L239:
	mov	rax, QWORD PTR 72[rsp]
	test	rax, rax
	je	.L240
	mov	rsi, QWORD PTR 64[rsp]
	mov	rdi, rax
	call	_ZdlPvm@PLT
.L240:
	add	QWORD PTR 56[rsp], 4
	mov	rcx, QWORD PTR 16[rsp]
	mov	rax, QWORD PTR 56[rsp]
	cmp	rax, rcx
	jne	.L241
	add	rsp, 264
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L277:
	.cfi_restore_state
	mov	QWORD PTR 144[rsp], 0
	mov	QWORD PTR 176[rsp], 0
	mov	QWORD PTR 72[rsp], 0
	mov	QWORD PTR 64[rsp], 0
	mov	QWORD PTR 80[rsp], 0
	movaps	XMMWORD PTR 128[rsp], xmm0
	movaps	XMMWORD PTR 160[rsp], xmm0
	jmp	.L207
.L273:
	mov	QWORD PTR 136[rsp], rdi
	movups	XMMWORD PTR 168[rsp], xmm0
	jmp	.L211
.L278:
	mov	QWORD PTR 168[rsp], rdi
	call	rand@PLT
	pxor	xmm0, xmm0
	movsd	xmm6, QWORD PTR .LC9[rip]
	cvtsi2sd	xmm0, eax
	mov	rax, QWORD PTR 72[rsp]
	movsd	QWORD PTR [rsp], xmm6
	divsd	xmm0, xmm6
	movsd	QWORD PTR [rax], xmm0
	call	rand@PLT
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, eax
	mov	rax, QWORD PTR 80[rsp]
	divsd	xmm0, QWORD PTR [rsp]
	movsd	QWORD PTR [rax], xmm0
	jmp	.L207
.L251:
	mov	rbx, rax
	jmp	.L247
.L250:
	mov	rbx, rax
	jmp	.L242
.L255:
	mov	rbp, rax
	jmp	.L243
.L254:
	mov	rbx, rax
	jmp	.L244
.L253:
	mov	rbx, rax
	jmp	.L245
.L252:
	mov	rbx, rax
	jmp	.L246
	.section	.gcc_except_table
.LLSDA3362:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE3362-.LLSDACSB3362
.LLSDACSB3362:
	.uleb128 .LEHB38-.LFB3362
	.uleb128 .LEHE38-.LEHB38
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB39-.LFB3362
	.uleb128 .LEHE39-.LEHB39
	.uleb128 .L255-.LFB3362
	.uleb128 0
	.uleb128 .LEHB40-.LFB3362
	.uleb128 .LEHE40-.LEHB40
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB41-.LFB3362
	.uleb128 .LEHE41-.LEHB41
	.uleb128 .L250-.LFB3362
	.uleb128 0
	.uleb128 .LEHB42-.LFB3362
	.uleb128 .LEHE42-.LEHB42
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB43-.LFB3362
	.uleb128 .LEHE43-.LEHB43
	.uleb128 .L251-.LFB3362
	.uleb128 0
	.uleb128 .LEHB44-.LFB3362
	.uleb128 .LEHE44-.LEHB44
	.uleb128 .L252-.LFB3362
	.uleb128 0
	.uleb128 .LEHB45-.LFB3362
	.uleb128 .LEHE45-.LEHB45
	.uleb128 .L253-.LFB3362
	.uleb128 0
	.uleb128 .LEHB46-.LFB3362
	.uleb128 .LEHE46-.LEHB46
	.uleb128 .L254-.LFB3362
	.uleb128 0
	.uleb128 .LEHB47-.LFB3362
	.uleb128 .LEHE47-.LEHB47
	.uleb128 .L253-.LFB3362
	.uleb128 0
.LLSDACSE3362:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC3362
	.type	main.cold, @function
main.cold:
.LFSB3362:
.L244:
	.cfi_def_cfa_offset 320
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	mov	rdi, QWORD PTR 32[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L245:
	mov	rdi, QWORD PTR 88[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L246:
	mov	rdi, QWORD PTR 24[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L247:
	mov	rdi, QWORD PTR 16[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mov	rdi, rbx
.LEHB48:
	call	_Unwind_Resume@PLT
.L242:
	mov	rdi, QWORD PTR 88[rsp]
	call	_ZNSt6localeD1Ev@PLT
	mov	rdi, rbx
	call	_Unwind_Resume@PLT
.L243:
	mov	rdi, rbx
	mov	esi, 24
	call	_ZdlPvm@PLT
	mov	rdi, rbp
	call	_Unwind_Resume@PLT
.LEHE48:
	.cfi_endproc
.LFE3362:
	.section	.gcc_except_table
.LLSDAC3362:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC3362-.LLSDACSBC3362
.LLSDACSBC3362:
	.uleb128 .LEHB48-.LCOLDB14
	.uleb128 .LEHE48-.LEHB48
	.uleb128 0
	.uleb128 0
.LLSDACSEC3362:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE14:
	.section	.text.startup
.LHOTE14:
	.p2align 4
	.type	_GLOBAL__sub_I__Z5naiveRKSt6vectorIdSaIdEES3_i, @function
_GLOBAL__sub_I__Z5naiveRKSt6vectorIdSaIdEES3_i:
.LFB4184:
	.cfi_startproc
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	lea	rbx, _ZStL8__ioinit[rip]
	mov	rdi, rbx
	call	_ZNSt8ios_base4InitC1Ev@PLT
	mov	rdi, QWORD PTR _ZNSt8ios_base4InitD1Ev@GOTPCREL[rip]
	mov	rsi, rbx
	pop	rbx
	.cfi_def_cfa_offset 8
	lea	rdx, __dso_handle[rip]
	jmp	__cxa_atexit@PLT
	.cfi_endproc
.LFE4184:
	.size	_GLOBAL__sub_I__Z5naiveRKSt6vectorIdSaIdEES3_i, .-_GLOBAL__sub_I__Z5naiveRKSt6vectorIdSaIdEES3_i
	.section	.init_array,"aw"
	.align 8
	.quad	_GLOBAL__sub_I__Z5naiveRKSt6vectorIdSaIdEES3_i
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
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	0
	.long	1072693248
	.align 8
.LC4:
	.long	0
	.long	-1074790400
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC8:
	.long	128
	.long	256
	.long	512
	.long	1024
	.section	.rodata.cst8
	.align 8
.LC9:
	.long	-4194304
	.long	1105199103
	.align 8
.LC10:
	.long	0
	.long	1104006501
	.section	.rodata.cst16
	.align 16
.LC11:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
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

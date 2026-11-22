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
	ja	.L48
	mov	rax, rdi
	mov	r9, rdx
	mov	edi, r8d
	mov	edx, r8d
	lea	r8, .L9[rip]
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movsx	rdi, DWORD PTR [r8+rdi*4]
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	add	rdi, r8
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	test	ecx, ecx
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	jmp	rdi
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
	jle	.L6
	mov	r12, QWORD PTR [r9]
	mov	r11, QWORD PTR [rsi]
	movsx	r9, ecx
	xor	r13d, r13d
	sal	r9, 3
	mov	rbx, QWORD PTR [rax]
	lea	rbp, [r11+r9]
	mov	rdi, rbp
	.p2align 4,,10
	.p2align 3
.L18:
	mov	r8, r12
	mov	rsi, rbx
	xor	r10d, r10d
	.p2align 4,,10
	.p2align 3
.L37:
	mov	rdx, r8
	mov	rax, r11
	.p2align 4,,10
	.p2align 3
.L35:
	movsd	xmm0, QWORD PTR [rsi]
	mulsd	xmm0, QWORD PTR [rax]
	add	rax, 8
	add	rdx, 8
	addsd	xmm0, QWORD PTR -8[rdx]
	movsd	QWORD PTR -8[rdx], xmm0
	cmp	rdi, rax
	jne	.L35
	lea	eax, 1[r10]
	add	r8, r9
	add	rsi, r9
	cmp	ecx, eax
	je	.L36
	mov	r10d, eax
	jmp	.L37
.L8:
	jle	.L6
	movsx	rdi, ecx
	mov	r12, QWORD PTR [r9]
	mov	rbx, QWORD PTR [rax]
	xor	r13d, r13d
	mov	rbp, QWORD PTR [rsi]
	sal	rdi, 3
	.p2align 4,,10
	.p2align 3
.L16:
	mov	r10, r12
	mov	r8, rbp
	xor	r11d, r11d
	.p2align 4,,10
	.p2align 3
.L40:
	mov	rdx, r10
	mov	rsi, rbx
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L38:
	movsd	xmm0, QWORD PTR [rsi]
	mulsd	xmm0, QWORD PTR [r8]
	mov	r9d, eax
	add	eax, 1
	addsd	xmm0, QWORD PTR [rdx]
	add	rsi, rdi
	movsd	QWORD PTR [rdx], xmm0
	add	rdx, rdi
	cmp	ecx, eax
	jne	.L38
	lea	eax, 1[r11]
	add	r10, 8
	add	r8, 8
	cmp	r11d, r9d
	je	.L39
	mov	r11d, eax
	jmp	.L40
.L14:
	jle	.L6
	mov	r8, QWORD PTR [rax]
	movsx	r13, ecx
	mov	r15, QWORD PTR [rsi]
	mov	ebp, edx
	mov	r14, QWORD PTR [r9]
	lea	r9, 0[0+r13*8]
	xor	ebx, ebx
	lea	r12, [r8+r9]
	mov	rsi, r15
	mov	rdi, r12
	.p2align 4,,10
	.p2align 3
.L22:
	mov	QWORD PTR -8[rsp], r14
	lea	r10, [r14+rbx*8]
	mov	r11, rsi
	mov	r15d, edx
	.p2align 4,,10
	.p2align 3
.L25:
	movsd	xmm1, QWORD PTR [r10]
	mov	r14, r11
	mov	rax, r8
	.p2align 4,,10
	.p2align 3
.L23:
	movsd	xmm0, QWORD PTR [rax]
	mulsd	xmm0, QWORD PTR [r14]
	add	rax, 8
	add	r14, r9
	addsd	xmm1, xmm0
	movsd	QWORD PTR [r10], xmm1
	cmp	rdi, rax
	jne	.L23
	lea	eax, 1[r15]
	add	r10, 8
	add	r11, 8
	cmp	ecx, eax
	je	.L24
	mov	r15d, eax
	jmp	.L25
.L12:
	jle	.L6
	mov	rbp, QWORD PTR [rax]
	movsx	r12, ecx
	mov	r10, QWORD PTR [rsi]
	xor	ebx, ebx
	lea	r8, 0[0+r12*8]
	mov	r11, QWORD PTR [r9]
	add	rbp, r8
	.p2align 4,,10
	.p2align 3
.L20:
	mov	rdi, rbp
	mov	rsi, r11
	xor	r9d, r9d
	.p2align 4,,10
	.p2align 3
.L31:
	mov	rax, rdi
	movsd	xmm1, QWORD PTR [rsi]
	mov	rdx, r10
	sub	rax, r8
	.p2align 4,,10
	.p2align 3
.L29:
	movsd	xmm0, QWORD PTR [rax]
	mulsd	xmm0, QWORD PTR [rdx]
	add	rax, 8
	add	rdx, r8
	addsd	xmm1, xmm0
	movsd	QWORD PTR [rsi], xmm1
	cmp	rdi, rax
	jne	.L29
	add	r9d, 1
	add	rsi, r8
	add	rdi, r8
	cmp	ecx, r9d
	jne	.L31
	add	rbx, 1
	add	r10, 8
	add	r11, 8
	cmp	r12, rbx
	jne	.L20
.L6:
	pop	rbx
	.cfi_remember_state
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
.L13:
	.cfi_restore_state
	jle	.L6
	mov	r10, QWORD PTR [rax]
	mov	rbx, QWORD PTR [rsi]
	movsx	r8, ecx
	xor	r11d, r11d
	sal	r8, 3
	mov	r9, QWORD PTR [r9]
	add	r10, r8
	add	rbx, r8
	.p2align 4,,10
	.p2align 3
.L21:
	mov	rdi, r10
	mov	rsi, rbx
	sub	rdi, r8
	.p2align 4,,10
	.p2align 3
.L28:
	mov	rdx, rsi
	mov	rax, r9
	sub	rdx, r8
	.p2align 4,,10
	.p2align 3
.L26:
	movsd	xmm0, QWORD PTR [rdi]
	mulsd	xmm0, QWORD PTR [rdx]
	add	rdx, 8
	add	rax, 8
	addsd	xmm0, QWORD PTR -8[rax]
	movsd	QWORD PTR -8[rax], xmm0
	cmp	rsi, rdx
	jne	.L26
	add	rdi, 8
	add	rsi, r8
	cmp	r10, rdi
	jne	.L28
	add	r11d, 1
	add	r10, r8
	add	r9, r8
	cmp	ecx, r11d
	jne	.L21
	jmp	.L6
.L11:
	jle	.L6
	movsx	rdi, ecx
	mov	r12, QWORD PTR [rax]
	mov	rbx, QWORD PTR [r9]
	xor	r13d, r13d
	mov	rbp, QWORD PTR [rsi]
	sal	rdi, 3
	.p2align 4,,10
	.p2align 3
.L19:
	mov	r10, r12
	mov	r8, rbp
	xor	r11d, r11d
	.p2align 4,,10
	.p2align 3
.L34:
	mov	rdx, rbx
	mov	rsi, r10
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L32:
	movsd	xmm0, QWORD PTR [rsi]
	mulsd	xmm0, QWORD PTR [r8]
	mov	r9d, eax
	add	eax, 1
	addsd	xmm0, QWORD PTR [rdx]
	add	rsi, rdi
	movsd	QWORD PTR [rdx], xmm0
	add	rdx, rdi
	cmp	ecx, eax
	jne	.L32
	lea	eax, 1[r11]
	add	r10, 8
	add	r8, rdi
	cmp	r11d, r9d
	je	.L33
	mov	r11d, eax
	jmp	.L34
.L24:
	mov	r14, QWORD PTR -8[rsp]
	lea	eax, 1[rbp]
	mov	r8, r12
	add	rdi, r9
	add	rbx, r13
	cmp	ebp, r15d
	je	.L6
	mov	ebp, eax
	add	r12, r9
	jmp	.L22
.L36:
	lea	eax, 1[r13]
	mov	r11, rbp
	add	rdi, r9
	add	rbx, 8
	cmp	r13d, r10d
	je	.L6
	mov	r13d, eax
	add	rbp, r9
	jmp	.L18
.L39:
	lea	eax, 1[r13]
	add	rbx, 8
	add	rbp, rdi
	cmp	r13d, r11d
	je	.L6
	mov	r13d, eax
	jmp	.L16
.L33:
	lea	eax, 1[r13]
	add	rbx, 8
	add	rbp, 8
	cmp	r13d, r11d
	je	.L6
	mov	r13d, eax
	jmp	.L19
.L48:
	.cfi_def_cfa_offset 8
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
	je	.L52
	call	_ZdaPv@PLT
	mov	rax, QWORD PTR 0[rbp]
	mov	rax, QWORD PTR 32[rax]
.L52:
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
.L59:
	.cfi_restore_state
	mov	rbp, rax
	jmp	.L53
.L60:
	mov	rdi, rax
	jmp	.L54
.L53:
	mov	rdi, rbx
	mov	esi, 40
	call	_ZdlPvm@PLT
	mov	rdi, rbp
.LEHB3:
	call	_Unwind_Resume@PLT
.LEHE3:
.L54:
	call	__cxa_begin_catch@PLT
	cmp	BYTE PTR __libc_single_threaded[rip], 0
	mov	rbx, QWORD PTR 0[rbp]
	je	.L55
	mov	eax, DWORD PTR [rbx]
	lea	edx, -1[rax]
	mov	DWORD PTR [rbx], edx
.L56:
	sub	eax, 1
	jne	.L57
	mov	rdi, rbx
	call	_ZNSt6locale5_ImplD1Ev@PLT
	mov	esi, 40
	mov	rdi, rbx
	call	_ZdlPvm@PLT
.L57:
.LEHB4:
	call	__cxa_rethrow@PLT
.LEHE4:
.L55:
	or	eax, -1
	lock xadd	DWORD PTR [rbx], eax
	jmp	.L56
.L61:
	mov	rbx, rax
.L58:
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
	.uleb128 .L59-.LFB3273
	.uleb128 0
	.uleb128 .LEHB2-.LFB3273
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L60-.LFB3273
	.uleb128 0x1
	.uleb128 .LEHB3-.LFB3273
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB3273
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L61-.LFB3273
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
	.section	.text._ZNSt12_Vector_baseIdSaIdEED2Ev,"axG",@progbits,_ZNSt12_Vector_baseIdSaIdEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt12_Vector_baseIdSaIdEED2Ev
	.type	_ZNSt12_Vector_baseIdSaIdEED2Ev, @function
_ZNSt12_Vector_baseIdSaIdEED2Ev:
.LFB3433:
	.cfi_startproc
	mov	rax, QWORD PTR [rdi]
	test	rax, rax
	je	.L67
	mov	rsi, QWORD PTR 16[rdi]
	mov	rdi, rax
	sub	rsi, rax
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L67:
	ret
	.cfi_endproc
.LFE3433:
	.size	_ZNSt12_Vector_baseIdSaIdEED2Ev, .-_ZNSt12_Vector_baseIdSaIdEED2Ev
	.weak	_ZNSt12_Vector_baseIdSaIdEED1Ev
	.set	_ZNSt12_Vector_baseIdSaIdEED1Ev,_ZNSt12_Vector_baseIdSaIdEED2Ev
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
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	lea	rax, .LC1[rip]
	mov	edi, 24
	lea	rcx, .LC0[rip]
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	xmm4, rax
	movq	xmm0, rcx
	lea	rax, .LC3[rip]
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	punpcklqdq	xmm0, xmm4
	movq	xmm5, rax
	lea	rcx, .LC2[rip]
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	lea	rax, .LC5[rip]
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	xmm6, rax
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 296
	.cfi_def_cfa_offset 352
	movaps	XMMWORD PTR 240[rsp], xmm0
	movq	xmm0, rcx
	lea	rcx, .LC4[rip]
	punpcklqdq	xmm0, xmm5
	movaps	XMMWORD PTR 256[rsp], xmm0
	movq	xmm0, rcx
	punpcklqdq	xmm0, xmm6
	movaps	XMMWORD PTR 272[rsp], xmm0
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
	lea	rax, 176[rsp]
	mov	rdi, rax
	mov	rbx, rax
	mov	QWORD PTR 48[rsp], rax
	call	_ZNSt6localeC1I12DecimalCommaEERKS_PT_
.LEHE8:
	lea	rax, 208[rsp]
	mov	rdx, rbx
	lea	rsi, _ZSt4cout[rip+8]
	mov	rdi, rax
	mov	QWORD PTR 56[rsp], rax
	mov	r15, rax
.LEHB9:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5imbueERKSt6locale@PLT
.LEHE9:
	mov	rdi, r15
	call	_ZNSt6localeD1Ev@PLT
	mov	rdi, rbx
	call	_ZNSt6localeD1Ev@PLT
	lea	rsi, .LC6[rip]
	lea	rdi, _ZSt4cout[rip]
.LEHB10:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movdqa	xmm0, XMMWORD PTR .LC7[rip]
	mov	rdx, QWORD PTR [rax]
	movaps	XMMWORD PTR 128[rsp], xmm0
	mov	rdx, QWORD PTR -24[rdx]
	mov	QWORD PTR 8[rax+rdx], 17
	lea	rax, 128[rsp]
	mov	QWORD PTR 80[rsp], rax
	lea	rax, 144[rsp]
	mov	QWORD PTR 40[rsp], rax
	lea	rax, 122[rsp]
	mov	QWORD PTR 72[rsp], rax
.L105:
	mov	rax, QWORD PTR 80[rsp]
	pxor	xmm3, xmm3
	movups	XMMWORD PTR 152[rsp], xmm3
	mov	r12d, DWORD PTR [rax]
	mov	ebx, r12d
	imul	ebx, r12d
	test	ebx, ebx
	je	.L132
	movsx	rbp, ebx
	sal	rbp, 3
	mov	rdi, rbp
	mov	QWORD PTR 88[rsp], rbp
	call	_Znwm@PLT
.LEHE10:
	lea	r13, [rax+rbp]
	mov	QWORD PTR 96[rsp], rax
	lea	rdi, 8[rax]
	mov	QWORD PTR 144[rsp], rax
	mov	QWORD PTR 160[rsp], r13
	mov	QWORD PTR [rax], 0x000000000
	cmp	ebx, 1
	je	.L72
	cmp	rdi, r13
	je	.L133
	lea	rdx, -8[rbp]
	xor	esi, esi
	call	memset@PLT
	mov	QWORD PTR 152[rsp], r13
	pxor	xmm4, xmm4
	movups	XMMWORD PTR 184[rsp], xmm4
.L75:
	mov	rdi, rbp
.LEHB11:
	call	_Znwm@PLT
.LEHE11:
	lea	r13, [rax+rbp]
	mov	QWORD PTR 104[rsp], rax
	lea	rdi, 8[rax]
	mov	QWORD PTR 176[rsp], rax
	mov	QWORD PTR 192[rsp], r13
	mov	QWORD PTR [rax], 0x000000000
	cmp	ebx, 1
	je	.L76
	cmp	r13, rdi
	je	.L131
	lea	rdx, -8[rbp]
	xor	esi, esi
	call	memset@PLT
.L131:
	mov	QWORD PTR 184[rsp], r13
	pxor	xmm0, xmm0
	movups	XMMWORD PTR 216[rsp], xmm0
.L78:
	mov	rdi, rbp
.LEHB12:
	call	_Znwm@PLT
.LEHE12:
	movq	xmm0, rax
	lea	r14, [rax+rbp]
	lea	rdi, 8[rax]
	mov	r13, rax
	punpcklqdq	xmm0, xmm0
	mov	QWORD PTR 224[rsp], r14
	mov	QWORD PTR [rax], 0x000000000
	mov	QWORD PTR 32[rsp], rdi
	movaps	XMMWORD PTR 208[rsp], xmm0
	cmp	ebx, 1
	je	.L111
	cmp	rdi, r14
	je	.L80
	lea	rdx, -8[rbp]
	xor	esi, esi
	call	memset@PLT
.L80:
	mov	QWORD PTR 32[rsp], r14
.L79:
	mov	rax, QWORD PTR 96[rsp]
	mov	QWORD PTR 216[rsp], r14
	mov	r14, QWORD PTR 104[rsp]
	mov	rbx, rax
	add	rbp, rax
	.p2align 4,,10
	.p2align 3
.L82:
	call	rand@PLT
	pxor	xmm0, xmm0
	add	rbx, 8
	add	r14, 8
	cvtsi2sd	xmm0, eax
	divsd	xmm0, QWORD PTR .LC9[rip]
	movsd	QWORD PTR -8[rbx], xmm0
	call	rand@PLT
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, eax
	divsd	xmm0, QWORD PTR .LC9[rip]
	movsd	QWORD PTR -8[r14], xmm0
	cmp	rbp, rbx
	jne	.L82
.L71:
	lea	edx, 1[r12]
	mov	DWORD PTR 20[rsp], 0
	lea	r14, 240[rsp]
	lea	eax, 0[0+rdx*8]
	sub	eax, edx
	cdqe
	lea	r15, 0[r13+rax*8]
	mov	rax, QWORD PTR 32[rsp]
	sub	rax, r13
	mov	QWORD PTR 64[rsp], rax
	.p2align 4,,10
	.p2align 3
.L81:
	mov	ebp, 1
	jmp	.L101
	.p2align 4,,10
	.p2align 3
.L135:
	mov	rsi, QWORD PTR 72[rsp]
	mov	edx, 1
	mov	rdi, rbx
.LEHB13:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rsi, QWORD PTR [r14]
	mov	rbx, rax
	test	rsi, rsi
	je	.L134
.L85:
	mov	rdi, rsi
	mov	QWORD PTR 24[rsp], rsi
	call	strlen@PLT
	mov	rsi, QWORD PTR 24[rsp]
	mov	rdi, rbx
	mov	rdx, rax
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.L86:
	mov	rax, QWORD PTR [rbx]
	mov	BYTE PTR 123[rsp], 59
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rbx+rax], 0
	je	.L87
	lea	rsi, 123[rsp]
	mov	edx, 1
	mov	rdi, rbx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rbx, rax
.L88:
	mov	esi, ebp
	mov	rdi, rbx
	call	_ZNSolsEi@PLT
	mov	rbx, rax
	mov	rax, QWORD PTR [rax]
	mov	BYTE PTR 124[rsp], 59
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rbx+rax], 0
	je	.L89
	lea	rsi, 124[rsp]
	mov	edx, 1
	mov	rdi, rbx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rbx, rax
.L90:
	movsd	xmm0, QWORD PTR 8[rsp]
	mov	rdi, rbx
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	mov	rbx, rax
	mov	rax, QWORD PTR [rax]
	mov	BYTE PTR 125[rsp], 59
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rbx+rax], 0
	je	.L91
	lea	rsi, 125[rsp]
	mov	edx, 1
	mov	rdi, rbx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rbx, rax
.L92:
	pxor	xmm1, xmm1
	mov	rdi, rbx
	cvtsi2sd	xmm1, r12d
	movapd	xmm0, xmm1
	addsd	xmm0, xmm1
	mulsd	xmm0, xmm1
	mulsd	xmm0, xmm1
	divsd	xmm0, QWORD PTR 8[rsp]
	divsd	xmm0, QWORD PTR .LC10[rip]
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	mov	rbx, rax
	mov	rax, QWORD PTR [rax]
	mov	BYTE PTR 126[rsp], 59
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rbx+rax], 0
	je	.L93
	lea	rsi, 126[rsp]
	mov	edx, 1
	mov	rdi, rbx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	mov	rbx, rax
.L94:
	movsd	xmm0, QWORD PTR [r15]
	mov	rdi, rbx
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	mov	rdi, rax
	mov	rax, QWORD PTR [rax]
	mov	BYTE PTR 127[rsp], 10
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rdi+rax], 0
	je	.L95
	lea	rsi, 127[rsp]
	mov	edx, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	add	ebp, 1
	cmp	ebp, 6
	je	.L97
.L101:
	mov	rax, QWORD PTR 32[rsp]
	cmp	r13, rax
	je	.L99
	mov	rdx, QWORD PTR 64[rsp]
	xor	esi, esi
	mov	rdi, r13
	call	memset@PLT
.L99:
	call	_ZNSt6chrono3_V212steady_clock3nowEv@PLT
	mov	rsi, QWORD PTR 48[rsp]
	mov	rdi, QWORD PTR 40[rsp]
	mov	ecx, r12d
	mov	r8d, DWORD PTR 20[rsp]
	mov	rdx, QWORD PTR 56[rsp]
	mov	rbx, rax
	call	_Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii
	call	_ZNSt6chrono3_V212steady_clock3nowEv@PLT
	pxor	xmm0, xmm0
	mov	esi, r12d
	lea	rdi, _ZSt4cout[rip]
	sub	rax, rbx
	cvtsi2sd	xmm0, rax
	divsd	xmm0, QWORD PTR .LC10[rip]
	movsd	QWORD PTR 8[rsp], xmm0
	call	_ZNSolsEi@PLT
	mov	rbx, rax
	mov	rax, QWORD PTR [rax]
	mov	BYTE PTR 122[rsp], 59
	mov	rax, QWORD PTR -24[rax]
	cmp	QWORD PTR 16[rbx+rax], 0
	jne	.L135
	mov	esi, 59
	mov	rdi, rbx
	call	_ZNSo3putEc@PLT
	mov	rsi, QWORD PTR [r14]
	test	rsi, rsi
	jne	.L85
.L134:
	mov	rax, QWORD PTR [rbx]
	mov	rdi, QWORD PTR -24[rax]
	add	rdi, rbx
	mov	esi, DWORD PTR 32[rdi]
	or	esi, 1
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@PLT
	jmp	.L86
	.p2align 4,,10
	.p2align 3
.L95:
	mov	esi, 10
	call	_ZNSo3putEc@PLT
	add	ebp, 1
	cmp	ebp, 6
	jne	.L101
.L97:
	add	DWORD PTR 20[rsp], 1
	mov	eax, DWORD PTR 20[rsp]
	add	r14, 8
	cmp	eax, 6
	jne	.L81
	test	r13, r13
	je	.L102
	mov	rsi, QWORD PTR 88[rsp]
	mov	rdi, r13
	call	_ZdlPvm@PLT
.L102:
	mov	rax, QWORD PTR 104[rsp]
	test	rax, rax
	je	.L103
	mov	rsi, QWORD PTR 88[rsp]
	mov	rdi, rax
	call	_ZdlPvm@PLT
.L103:
	mov	rax, QWORD PTR 96[rsp]
	test	rax, rax
	je	.L104
	mov	rsi, QWORD PTR 88[rsp]
	mov	rdi, rax
	call	_ZdlPvm@PLT
.L104:
	add	QWORD PTR 80[rsp], 4
	mov	rcx, QWORD PTR 40[rsp]
	mov	rax, QWORD PTR 80[rsp]
	cmp	rax, rcx
	jne	.L105
	add	rsp, 296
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
	.p2align 4,,10
	.p2align 3
.L93:
	.cfi_restore_state
	mov	esi, 59
	mov	rdi, rbx
	call	_ZNSo3putEc@PLT
	jmp	.L94
	.p2align 4,,10
	.p2align 3
.L91:
	mov	esi, 59
	mov	rdi, rbx
	call	_ZNSo3putEc@PLT
	jmp	.L92
	.p2align 4,,10
	.p2align 3
.L89:
	mov	esi, 59
	mov	rdi, rbx
	call	_ZNSo3putEc@PLT
	jmp	.L90
	.p2align 4,,10
	.p2align 3
.L87:
	mov	esi, 59
	mov	rdi, rbx
	call	_ZNSo3putEc@PLT
.LEHE13:
	jmp	.L88
.L132:
	mov	QWORD PTR 160[rsp], 0
	xor	r13d, r13d
	mov	QWORD PTR 192[rsp], 0
	mov	QWORD PTR 208[rsp], 0
	mov	QWORD PTR 224[rsp], 0
	mov	QWORD PTR 216[rsp], 0
	mov	QWORD PTR 96[rsp], 0
	mov	QWORD PTR 32[rsp], 0
	mov	QWORD PTR 104[rsp], 0
	mov	QWORD PTR 88[rsp], 0
	movaps	XMMWORD PTR 144[rsp], xmm3
	movaps	XMMWORD PTR 176[rsp], xmm3
	jmp	.L71
.L72:
	pxor	xmm7, xmm7
	mov	QWORD PTR 152[rsp], rdi
	movups	XMMWORD PTR 184[rsp], xmm7
	jmp	.L75
.L76:
	pxor	xmm0, xmm0
	mov	QWORD PTR 184[rsp], rdi
	movups	XMMWORD PTR 216[rsp], xmm0
	jmp	.L78
.L111:
	mov	QWORD PTR 88[rsp], 8
	mov	r14, QWORD PTR 32[rsp]
	jmp	.L79
.L133:
	pxor	xmm5, xmm5
	mov	QWORD PTR 152[rsp], rdi
	movups	XMMWORD PTR 184[rsp], xmm5
	jmp	.L75
.L116:
	mov	rbp, rax
	jmp	.L107
.L113:
	mov	rbx, rax
	jmp	.L110
.L115:
	mov	rbx, rax
	jmp	.L108
.L114:
	mov	rbx, rax
	jmp	.L109
.L112:
	mov	rbx, rax
	jmp	.L106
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
	.uleb128 .L116-.LFB2958
	.uleb128 0
	.uleb128 .LEHB8-.LFB2958
	.uleb128 .LEHE8-.LEHB8
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB9-.LFB2958
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L112-.LFB2958
	.uleb128 0
	.uleb128 .LEHB10-.LFB2958
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB11-.LFB2958
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L113-.LFB2958
	.uleb128 0
	.uleb128 .LEHB12-.LFB2958
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L114-.LFB2958
	.uleb128 0
	.uleb128 .LEHB13-.LFB2958
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L115-.LFB2958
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
.L107:
	.cfi_def_cfa_offset 352
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	mov	rdi, rbx
	mov	esi, 24
	call	_ZdlPvm@PLT
	mov	rdi, rbp
.LEHB14:
	call	_Unwind_Resume@PLT
.L108:
	mov	rdi, QWORD PTR 56[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L109:
	mov	rdi, QWORD PTR 48[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L110:
	mov	rdi, QWORD PTR 40[rsp]
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mov	rdi, rbx
	call	_Unwind_Resume@PLT
.L106:
	mov	rdi, QWORD PTR 48[rsp]
	call	_ZNSt6localeD1Ev@PLT
	mov	rdi, rbx
	call	_Unwind_Resume@PLT
.LEHE14:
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
	mov	rdi, QWORD PTR _ZNSt8ios_base4InitD1Ev@GOTPCREL[rip]
	mov	rsi, rbx
	pop	rbx
	.cfi_def_cfa_offset 8
	lea	rdx, __dso_handle[rip]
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

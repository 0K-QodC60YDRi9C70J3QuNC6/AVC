	.file	"fma_demo.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	mul_add
	.type	mul_add, @function
mul_add:
.LFB14:
	.cfi_startproc
	vfmadd132ss	xmm0, xmm2, xmm1
	ret
	.cfi_endproc
.LFE14:
	.size	mul_add, .-mul_add
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC3:
	.string	"a*b+c = %.17g (%a)\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB15:
	.cfi_startproc
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	lea	rdi, .LC3[rip]
	mov	eax, 2
	vmovss	xmm0, DWORD PTR .LC0[rip]
	vmovss	DWORD PTR 4[rsp], xmm0
	vmovss	xmm0, DWORD PTR .LC1[rip]
	vmovss	DWORD PTR 8[rsp], xmm0
	vmovss	xmm0, DWORD PTR .LC2[rip]
	vmovss	DWORD PTR 12[rsp], xmm0
	vmovss	xmm2, DWORD PTR 12[rsp]
	vmovss	xmm1, DWORD PTR 8[rsp]
	vmovss	xmm0, DWORD PTR 4[rsp]
	call	mul_add
	vcvtss2sd	xmm1, xmm0, xmm0
	vmovsd	xmm0, xmm1, xmm1
	call	printf@PLT
	xor	eax, eax
	add	rsp, 24
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE15:
	.size	main, .-main
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC0:
	.long	1065353217
	.align 4
.LC1:
	.long	1065353214
	.align 4
.LC2:
	.long	-1082130432
	.ident	"GCC: (Debian 12.2.0-14+deb12u1) 12.2.0"
	.section	.note.GNU-stack,"",@progbits

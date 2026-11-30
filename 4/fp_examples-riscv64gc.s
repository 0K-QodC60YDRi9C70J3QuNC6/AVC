	.file	"fp_examples.cpp"
	.option pic
	.attribute arch, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zifencei2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.align	1
	.globl	f2c
	.type	f2c, @function
f2c:
.LFB988:
	.cfi_startproc
	flw	fa4,.LC0,a5
	fsub.s	fa0,fa0,fa4
	flw	fa5,.LC1,a5
	fmul.s	fa0,fa0,fa5
	ret
	.cfi_endproc
.LFE988:
	.size	f2c, .-f2c
	.align	1
	.globl	sqrt_demo
	.type	sqrt_demo, @function
sqrt_demo:
.LFB989:
	.cfi_startproc
	fcvt.s.w	fa0,a0
	fmv.w.x	fa5,zero
	fge.s	a5,fa0,fa5
	bne	a5,zero,.L14
	fcvt.w.s a5,fa0,rtz
	fsw	fa0,0(a1)
	sw	a5,0(a2)
	ret
.L14:
	frflags	a4
	flt.s	a5,fa0,fa5
	fsflags a4
	bne	a5,zero,.L10
	fsqrt.s	fa0,fa0
	fcvt.w.s a5,fa0,rtz
	fsw	fa0,0(a1)
	sw	a5,0(a2)
	ret
.L10:
	addi	sp,sp,-32
	.cfi_def_cfa_offset 32
	sd	ra,24(sp)
	.cfi_offset 1, -8
	sd	a2,8(sp)
	sd	a1,0(sp)
	call	sqrtf@plt
	ld	a1,0(sp)
	ld	a2,8(sp)
	fcvt.w.s a5,fa0,rtz
	ld	ra,24(sp)
	.cfi_restore 1
	fsw	fa0,0(a1)
	sw	a5,0(a2)
	addi	sp,sp,32
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE989:
	.size	sqrt_demo, .-sqrt_demo
	.align	1
	.globl	e_const
	.type	e_const, @function
e_const:
.LFB990:
	.cfi_startproc
	fmv.d	fa3,fa0
	fld	fa4,.LC2,a5
	fmv.d	fa5,fa4
	fle.d	a4,fa3,fa4
	fmv.d	fa0,fa4
	li	a5,1
	beq	a4,zero,.L15
.L18:
	fcvt.d.w	fa4,a5
	addiw	a5,a5,1
	fdiv.d	fa5,fa5,fa4
	fle.d	a4,fa3,fa5
	fadd.d	fa0,fa0,fa5
	bne	a4,zero,.L18
.L15:
	ret
	.cfi_endproc
.LFE990:
	.size	e_const, .-e_const
	.globl	__addtf3
	.align	1
	.globl	add_ld
	.type	add_ld, @function
add_ld:
.LFB991:
	.cfi_startproc
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sd	ra,8(sp)
	.cfi_offset 1, -8
	call	__addtf3@plt
	ld	ra,8(sp)
	.cfi_restore 1
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE991:
	.size	add_ld, .-add_ld
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align	3
.LC3:
	.string	"f2c(32)  = %.9g\n"
	.align	3
.LC5:
	.string	"f2c(212) = %.9g\n"
	.align	3
.LC7:
	.string	"f2c(-40) = %.9g\n"
	.align	3
.LC8:
	.string	"sqrt_demo(%d): dst = %.9g, idst = %d\n"
	.align	3
.LC13:
	.string	"e_const(%.0e) = %.17g (M_E = %.17g)\n"
	.align	3
.LC15:
	.string	"add_ld(1, 2) = %.21Lg\n"
	.section	.text.startup,"ax",@progbits
	.align	1
	.globl	main
	.type	main, @function
main:
.LFB992:
	.cfi_startproc
	addi	sp,sp,-112
	.cfi_def_cfa_offset 112
	mv	a1,zero
	lla	a0,.LC3
	sd	ra,104(sp)
	sd	s0,96(sp)
	sd	s1,88(sp)
	sd	s2,80(sp)
	fsd	fs0,72(sp)
	fsd	fs1,64(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	.cfi_offset 9, -24
	.cfi_offset 18, -32
	.cfi_offset 40, -40
	.cfi_offset 41, -48
	call	printf@plt
	ld	a1,.LC4
	lla	a0,.LC5
	call	printf@plt
	ld	a1,.LC6
	lla	a0,.LC7
	call	printf@plt
	li	a5,1
	slli	a5,a5,33
	addi	a5,a5,100
	fmv.w.x	fs0,zero
	sd	a5,24(sp)
	li	a5,-1
	sw	a5,32(sp)
	addi	s0,sp,24
	addi	s2,sp,36
	lla	s1,.LC8
.L30:
	lw	a1,0(s0)
	fcvt.s.w	fa0,a1
	fge.s	a5,fa0,fs0
	frflags	a3
	flt.s	a4,fa0,fs0
	fsflags a3
	bne	a5,zero,.L45
.L26:
	fcvt.d.s	fa5,fa0
	fcvt.w.s a3,fa0,rtz
	addi	s0,s0,4
	fmv.x.d	a2,fa5
	mv	a0,s1
	sext.w	a3,a3
	call	printf@plt
	bne	s0,s2,.L30
	fld	fa3,.LC9,a5
	fld	fa4,.LC10,a5
	fld	fa5,.LC11,a5
	fsd	fa3,40(sp)
	fsd	fa4,48(sp)
	fsd	fa5,56(sp)
	addi	s0,sp,40
	addi	s2,sp,64
	fld	fs0,.LC2,a5
	fld	fs1,.LC12,a5
	lla	s1,.LC13
.L34:
	fld	fa2,0(s0)
	fmv.d	fa3,fs0
	fmv.d	fa5,fs0
	fle.d	a4,fa2,fs0
	li	a5,1
	beq	a4,zero,.L31
.L33:
	fcvt.d.w	fa4,a5
	addiw	a5,a5,1
	fdiv.d	fa5,fa5,fa4
	fle.d	a4,fa2,fa5
	fadd.d	fa3,fa3,fa5
	bne	a4,zero,.L33
.L31:
	fmv.x.d	a3,fs1
	fmv.x.d	a2,fa3
	fmv.x.d	a1,fa2
	addi	s0,s0,8
	mv	a0,s1
	call	printf@plt
	bne	s2,s0,.L34
	lla	a5,.LC14
	ld	a2,0(a5)
	ld	a3,8(a5)
	lla	a0,.LC15
	call	printf@plt
	ld	ra,104(sp)
	.cfi_remember_state
	.cfi_restore 1
	ld	s0,96(sp)
	.cfi_restore 8
	ld	s1,88(sp)
	.cfi_restore 9
	ld	s2,80(sp)
	.cfi_restore 18
	fld	fs0,72(sp)
	.cfi_restore 40
	fld	fs1,64(sp)
	.cfi_restore 41
	li	a0,0
	addi	sp,sp,112
	.cfi_def_cfa_offset 0
	jr	ra
.L45:
	.cfi_restore_state
	bne	a4,zero,.L43
	fsqrt.s	fa0,fa0
	j	.L26
.L43:
	sd	a1,8(sp)
	call	sqrtf@plt
	ld	a1,8(sp)
	j	.L26
	.cfi_endproc
.LFE992:
	.size	main, .-main
	.section	.rodata.cst4,"aM",@progbits,4
	.align	2
.LC0:
	.word	1107296256
	.align	2
.LC1:
	.word	1057896676
	.section	.rodata.cst8,"aM",@progbits,8
	.align	3
.LC2:
	.word	0
	.word	1072693248
	.align	3
.LC4:
	.word	536870912
	.word	1079574528
	.align	3
.LC6:
	.word	0
	.word	-1069285376
	.align	3
.LC9:
	.word	-1598689907
	.word	1051772663
	.align	3
.LC10:
	.word	-2127697391
	.word	1030854553
	.align	3
.LC11:
	.word	-1747416644
	.word	1016910514
	.align	3
.LC12:
	.word	-1961601175
	.word	1074118410
	.section	.rodata.cst16,"aM",@progbits,16
	.align	4
.LC14:
	.word	0
	.word	0
	.word	0
	.word	1073774592
	.ident	"GCC: (Debian 12.2.0-13) 12.2.0"
	.section	.note.GNU-stack,"",@progbits

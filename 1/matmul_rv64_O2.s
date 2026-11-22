	.file	"matmul.cpp"
	.option pic
	.attribute arch, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zifencei2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.section	.text._ZNK12DecimalComma16do_decimal_pointEv,"axG",@progbits,_ZNK12DecimalComma16do_decimal_pointEv,comdat
	.align	1
	.weak	_ZNK12DecimalComma16do_decimal_pointEv
	.type	_ZNK12DecimalComma16do_decimal_pointEv, @function
_ZNK12DecimalComma16do_decimal_pointEv:
.LFB2954:
	.cfi_startproc
	li	a0,44
	ret
	.cfi_endproc
.LFE2954:
	.size	_ZNK12DecimalComma16do_decimal_pointEv, .-_ZNK12DecimalComma16do_decimal_pointEv
	.section	.text._ZN12DecimalCommaD2Ev,"axG",@progbits,_ZN12DecimalCommaD5Ev,comdat
	.align	1
	.weak	_ZN12DecimalCommaD2Ev
	.type	_ZN12DecimalCommaD2Ev, @function
_ZN12DecimalCommaD2Ev:
.LFB3648:
	.cfi_startproc
	lla	a5,_ZTV12DecimalComma+16
	sd	a5,0(a0)
	tail	_ZNSt7__cxx118numpunctIcED2Ev@plt
	.cfi_endproc
.LFE3648:
	.size	_ZN12DecimalCommaD2Ev, .-_ZN12DecimalCommaD2Ev
	.weak	_ZN12DecimalCommaD1Ev
	.set	_ZN12DecimalCommaD1Ev,_ZN12DecimalCommaD2Ev
	.section	.text._ZN12DecimalCommaD0Ev,"axG",@progbits,_ZN12DecimalCommaD5Ev,comdat
	.align	1
	.weak	_ZN12DecimalCommaD0Ev
	.type	_ZN12DecimalCommaD0Ev, @function
_ZN12DecimalCommaD0Ev:
.LFB3650:
	.cfi_startproc
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sd	s0,0(sp)
	sd	ra,8(sp)
	.cfi_offset 8, -16
	.cfi_offset 1, -8
	lla	a5,_ZTV12DecimalComma+16
	sd	a5,0(a0)
	mv	s0,a0
	call	_ZNSt7__cxx118numpunctIcED2Ev@plt
	mv	a0,s0
	ld	s0,0(sp)
	.cfi_restore 8
	ld	ra,8(sp)
	.cfi_restore 1
	li	a1,24
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	tail	_ZdlPvm@plt
	.cfi_endproc
.LFE3650:
	.size	_ZN12DecimalCommaD0Ev, .-_ZN12DecimalCommaD0Ev
	.text
	.align	1
	.globl	_Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii
	.type	_Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii, @function
_Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii:
.LFB2955:
	.cfi_startproc
	li	a5,5
	bgtu	a4,a5,.L6
	lla	a6,.L9
	slli	a5,a4,2
	add	a5,a5,a6
	lw	a5,0(a5)
	add	a5,a5,a6
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L9:
	.word	.L14-.L9
	.word	.L13-.L9
	.word	.L12-.L9
	.word	.L11-.L9
	.word	.L10-.L9
	.word	.L8-.L9
	.text
.L12:
	ble	a3,zero,.L6
	ld	t4,0(a0)
	ld	a7,0(a1)
	ld	t1,0(a2)
	slli	a0,a3,3
	add	t4,t4,a0
	li	t3,0
.L20:
	mv	a1,t4
	mv	a2,t1
	li	a6,0
.L31:
	fld	fa5,0(a2)
	sub	a5,a1,a0
	mv	a4,a7
.L29:
	fld	fa3,0(a5)
	fld	fa4,0(a4)
	addi	a5,a5,8
	add	a4,a4,a0
	fmadd.d	fa5,fa3,fa4,fa5
	fsd	fa5,0(a2)
	bne	a1,a5,.L29
	addiw	a6,a6,1
	add	a2,a2,a0
	add	a1,a1,a0
	bne	a3,a6,.L31
	addi	t3,t3,1
	addi	a7,a7,8
	addi	t1,t1,8
	bne	a3,t3,.L20
.L6:
	ret
.L10:
	ble	a3,zero,.L6
	ld	t4,0(a2)
	ld	a7,0(a1)
	ld	t1,0(a0)
	slli	a6,a3,3
	add	t4,t4,a6
	li	t3,0
.L18:
	mv	a2,t4
	mv	a1,t1
	li	a0,0
.L37:
	sub	a5,a2,a6
	mv	a4,a7
.L35:
	fld	fa3,0(a4)
	fld	fa4,0(a5)
	fld	fa5,0(a1)
	addi	a5,a5,8
	addi	a4,a4,8
	fmadd.d	fa5,fa5,fa3,fa4
	fsd	fa5,-8(a5)
	bne	a2,a5,.L35
	addiw	a5,a0,1
	add	a1,a1,a6
	add	a2,a2,a6
	beq	a3,a5,.L36
	mv	a0,a5
	j	.L37
.L8:
	ble	a3,zero,.L6
	ld	t6,0(a2)
	ld	t3,0(a0)
	ld	t4,0(a1)
	li	t5,0
	slli	a1,a3,3
.L16:
	mv	a7,t6
	mv	a0,t4
	li	t1,0
.L40:
	mv	a4,a7
	mv	a2,t3
	li	a5,0
.L38:
	fld	fa5,0(a2)
	fld	fa4,0(a4)
	fld	fa3,0(a0)
	mv	a6,a5
	addiw	a5,a5,1
	fmadd.d	fa5,fa5,fa3,fa4
	add	a2,a2,a1
	fsd	fa5,0(a4)
	add	a4,a4,a1
	bne	a3,a5,.L38
	addiw	a5,t1,1
	addi	a7,a7,8
	addi	a0,a0,8
	beq	t1,a6,.L39
	mv	t1,a5
	j	.L40
.L14:
	ble	a3,zero,.L6
	ld	t3,0(a0)
	ld	t0,0(a1)
	slli	a0,a3,3
	ld	t4,0(a2)
	add	t6,t3,a0
	mv	a6,t6
	mv	t5,a4
.L22:
	mv	a7,t0
	mv	a1,t4
	mv	t1,a4
.L25:
	fld	fa5,0(a1)
	mv	a2,a7
	mv	a5,t3
.L23:
	fld	fa3,0(a5)
	fld	fa4,0(a2)
	addi	a5,a5,8
	add	a2,a2,a0
	fmadd.d	fa5,fa3,fa4,fa5
	fsd	fa5,0(a1)
	bne	a6,a5,.L23
	addiw	a5,t1,1
	addi	a1,a1,8
	addi	a7,a7,8
	beq	a3,a5,.L24
	mv	t1,a5
	j	.L25
.L13:
	ble	a3,zero,.L6
	ld	t1,0(a2)
	ld	a7,0(a0)
	slli	a6,a3,3
	add	t4,t1,a6
	ld	t5,0(a1)
	add	a7,a7,a6
	mv	a1,t4
	li	t3,0
.L21:
	mv	a0,t5
	sub	a2,a7,a6
.L28:
	mv	a5,t1
	mv	a4,a0
.L26:
	fld	fa3,0(a4)
	fld	fa4,0(a5)
	fld	fa5,0(a2)
	addi	a5,a5,8
	addi	a4,a4,8
	fmadd.d	fa5,fa5,fa3,fa4
	fsd	fa5,-8(a5)
	bne	a1,a5,.L26
	addi	a2,a2,8
	add	a0,a0,a6
	bne	a7,a2,.L28
	addiw	t3,t3,1
	add	a7,a7,a6
	mv	t1,t4
	add	a1,a1,a6
	beq	a3,t3,.L6
	add	t4,t4,a6
	j	.L21
.L11:
	ble	a3,zero,.L6
	ld	t6,0(a0)
	ld	t3,0(a2)
	ld	t4,0(a1)
	li	t5,0
	slli	a1,a3,3
.L19:
	mv	a7,t6
	mv	a0,t4
	li	t1,0
.L34:
	mv	a4,t3
	mv	a2,a7
	li	a5,0
.L32:
	fld	fa5,0(a2)
	fld	fa4,0(a4)
	fld	fa3,0(a0)
	mv	a6,a5
	addiw	a5,a5,1
	fmadd.d	fa5,fa5,fa3,fa4
	add	a2,a2,a1
	fsd	fa5,0(a4)
	add	a4,a4,a1
	bne	a3,a5,.L32
	addiw	a5,t1,1
	addi	a7,a7,8
	add	a0,a0,a1
	beq	t1,a6,.L33
	mv	t1,a5
	j	.L34
.L24:
	addiw	a5,t5,1
	mv	t3,t6
	add	a6,a6,a0
	add	t4,t4,a0
	beq	t5,t1,.L6
	mv	t5,a5
	add	t6,t6,a0
	j	.L22
.L33:
	addiw	a5,t5,1
	addi	t3,t3,8
	addi	t4,t4,8
	beq	t5,t1,.L6
	mv	t5,a5
	j	.L19
.L36:
	addiw	a5,t3,1
	add	a7,a7,a6
	addi	t1,t1,8
	beq	t3,a0,.L6
	mv	t3,a5
	j	.L18
.L39:
	addiw	a5,t5,1
	addi	t3,t3,8
	add	t4,t4,a1
	beq	t5,t1,.L6
	mv	t5,a5
	j	.L16
	.cfi_endproc
.LFE2955:
	.size	_Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii, .-_Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii
	.section	.text._ZNSt6localeC2I12DecimalCommaEERKS_PT_,"axG",@progbits,_ZNSt6localeC5I12DecimalCommaEERKS_PT_,comdat
	.align	1
	.weak	_ZNSt6localeC2I12DecimalCommaEERKS_PT_
	.type	_ZNSt6localeC2I12DecimalCommaEERKS_PT_, @function
_ZNSt6localeC2I12DecimalCommaEERKS_PT_:
.LFB3271:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA3271
	addi	sp,sp,-32
	.cfi_def_cfa_offset 32
	sd	s0,16(sp)
	.cfi_offset 8, -16
	mv	s0,a0
	li	a0,40
	sd	s1,8(sp)
	sd	s2,0(sp)
	.cfi_offset 9, -24
	.cfi_offset 18, -32
	mv	s1,a1
	mv	s2,a2
	sd	ra,24(sp)
	.cfi_offset 1, -8
.LEHB0:
	call	_Znwm@plt
.LEHE0:
	ld	a1,0(s1)
	li	a2,1
	mv	s1,a0
.LEHB1:
	call	_ZNSt6locale5_ImplC1ERKS0_m@plt
.LEHE1:
	sd	s1,0(s0)
	mv	a2,s2
	la	a1,_ZNSt7__cxx118numpunctIcE2idE
	mv	a0,s1
.LEHB2:
	call	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE@plt
.LEHE2:
	ld	a5,0(s0)
	ld	a5,32(a5)
	ld	a0,0(a5)
	beq	a0,zero,.L48
	call	_ZdaPv@plt
	ld	a5,0(s0)
	ld	a5,32(a5)
.L48:
	ld	ra,24(sp)
	.cfi_remember_state
	.cfi_restore 1
	ld	s0,16(sp)
	.cfi_restore 8
	sd	zero,0(a5)
	ld	s1,8(sp)
	.cfi_restore 9
	ld	s2,0(sp)
	.cfi_restore 18
	addi	sp,sp,32
	.cfi_def_cfa_offset 0
	jr	ra
.L55:
	.cfi_restore_state
	mv	s0,a0
	li	a1,40
	mv	a0,s1
	call	_ZdlPvm@plt
	mv	a0,s0
.LEHB3:
	call	_Unwind_Resume@plt
.LEHE3:
.L56:
	call	__cxa_begin_catch@plt
	la	a5,__libc_single_threaded
	lbu	a5,0(a5)
	ld	s0,0(s0)
	beq	a5,zero,.L51
	lw	a5,0(s0)
	addiw	a4,a5,-1
	sw	a4,0(s0)
.L52:
	li	a4,1
	bne	a5,a4,.L53
	mv	a0,s0
	call	_ZNSt6locale5_ImplD1Ev@plt
	li	a1,40
	mv	a0,s0
	call	_ZdlPvm@plt
.L53:
.LEHB4:
	call	__cxa_rethrow@plt
.LEHE4:
.L51:
	li	a1,-1
	mv	a0,s0
	call	_ZN9__gnu_cxx18__exchange_and_addEPVii@plt
	mv	a5,a0
	j	.L52
.L57:
	mv	s0,a0
	call	__cxa_end_catch@plt
	mv	a0,s0
.LEHB5:
	call	_Unwind_Resume@plt
.LEHE5:
	.cfi_endproc
.LFE3271:
	.globl	__gxx_personality_v0
	.section	.gcc_except_table._ZNSt6localeC2I12DecimalCommaEERKS_PT_,"aG",@progbits,_ZNSt6localeC5I12DecimalCommaEERKS_PT_,comdat
	.align	2
.LLSDA3271:
	.byte	0xff
	.byte	0x9b
	.byte	0x59
	.byte	0x3
	.byte	0x4e
	.4byte	.LEHB0-.LFB3271
	.4byte	.LEHE0-.LEHB0
	.4byte	0
	.byte	0
	.4byte	.LEHB1-.LFB3271
	.4byte	.LEHE1-.LEHB1
	.4byte	.L55-.LFB3271
	.byte	0
	.4byte	.LEHB2-.LFB3271
	.4byte	.LEHE2-.LEHB2
	.4byte	.L56-.LFB3271
	.byte	0x1
	.4byte	.LEHB3-.LFB3271
	.4byte	.LEHE3-.LEHB3
	.4byte	0
	.byte	0
	.4byte	.LEHB4-.LFB3271
	.4byte	.LEHE4-.LEHB4
	.4byte	.L57-.LFB3271
	.byte	0
	.4byte	.LEHB5-.LFB3271
	.4byte	.LEHE5-.LEHB5
	.4byte	0
	.byte	0
	.byte	0x1
	.byte	0
	.align	2
	.4byte	0

	.section	.text._ZNSt6localeC2I12DecimalCommaEERKS_PT_,"axG",@progbits,_ZNSt6localeC5I12DecimalCommaEERKS_PT_,comdat
	.size	_ZNSt6localeC2I12DecimalCommaEERKS_PT_, .-_ZNSt6localeC2I12DecimalCommaEERKS_PT_
	.weak	_ZNSt6localeC1I12DecimalCommaEERKS_PT_
	.set	_ZNSt6localeC1I12DecimalCommaEERKS_PT_,_ZNSt6localeC2I12DecimalCommaEERKS_PT_
	.section	.text._ZNSt12_Vector_baseIdSaIdEED2Ev,"axG",@progbits,_ZNSt12_Vector_baseIdSaIdEED5Ev,comdat
	.align	1
	.weak	_ZNSt12_Vector_baseIdSaIdEED2Ev
	.type	_ZNSt12_Vector_baseIdSaIdEED2Ev, @function
_ZNSt12_Vector_baseIdSaIdEED2Ev:
.LFB3431:
	.cfi_startproc
	mv	a5,a0
	ld	a0,0(a0)
	beq	a0,zero,.L63
	ld	a1,16(a5)
	sub	a1,a1,a0
	tail	_ZdlPvm@plt
.L63:
	ret
	.cfi_endproc
.LFE3431:
	.size	_ZNSt12_Vector_baseIdSaIdEED2Ev, .-_ZNSt12_Vector_baseIdSaIdEED2Ev
	.weak	_ZNSt12_Vector_baseIdSaIdEED1Ev
	.set	_ZNSt12_Vector_baseIdSaIdEED1Ev,_ZNSt12_Vector_baseIdSaIdEED2Ev
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align	3
.LC9:
	.string	"n;method;run;seconds;gflops;control\n"
	.section	.text.startup,"ax",@progbits
	.align	1
	.globl	main
	.type	main, @function
main:
.LFB2956:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA2956
	lla	a5,.LANCHOR0
	ld	a1,8(a5)
	ld	a2,16(a5)
	ld	a3,24(a5)
	ld	a4,32(a5)
	ld	a0,0(a5)
	ld	a5,40(a5)
	addi	sp,sp,-384
	.cfi_def_cfa_offset 384
	sd	a1,200(sp)
	sd	ra,376(sp)
	sd	s0,368(sp)
	sd	s1,360(sp)
	sd	a2,208(sp)
	sd	a3,216(sp)
	sd	a4,224(sp)
	sd	a5,232(sp)
	sd	s2,352(sp)
	sd	s3,344(sp)
	sd	s4,336(sp)
	sd	s5,328(sp)
	sd	s6,320(sp)
	sd	s7,312(sp)
	sd	s8,304(sp)
	sd	s9,296(sp)
	sd	s10,288(sp)
	sd	s11,280(sp)
	fsd	fs0,264(sp)
	fsd	fs1,256(sp)
	fsd	fs2,248(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	.cfi_offset 9, -24
	.cfi_offset 18, -32
	.cfi_offset 19, -40
	.cfi_offset 20, -48
	.cfi_offset 21, -56
	.cfi_offset 22, -64
	.cfi_offset 23, -72
	.cfi_offset 24, -80
	.cfi_offset 25, -88
	.cfi_offset 26, -96
	.cfi_offset 27, -104
	.cfi_offset 40, -120
	.cfi_offset 41, -128
	.cfi_offset 50, -136
	sd	a0,192(sp)
.LEHB6:
	call	_ZNSt6locale7classicEv@plt
	mv	s1,a0
	li	a0,24
	call	_Znwm@plt
.LEHE6:
	li	a1,0
	mv	s0,a0
.LEHB7:
	call	_ZNSt7__cxx118numpunctIcEC2Em@plt
.LEHE7:
	addi	s9,sp,144
	lla	a5,_ZTV12DecimalComma+16
	mv	a2,s0
	sd	a5,0(s0)
	mv	a1,s1
	addi	a5,sp,168
	mv	a0,s9
	mv	s0,a5
	sd	a5,0(sp)
.LEHB8:
	call	_ZNSt6localeC1I12DecimalCommaEERKS_PT_
.LEHE8:
	la	a1,_ZSt4cout
	mv	a2,s9
	addi	a1,a1,8
	mv	a0,s0
.LEHB9:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5imbueERKSt6locale@plt
.LEHE9:
	mv	a0,s0
	call	_ZNSt6localeD1Ev@plt
	mv	a0,s9
	call	_ZNSt6localeD1Ev@plt
	lla	a1,.LC9
	la	a0,_ZSt4cout
.LEHB10:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@plt
	ld	a2,0(a0)
	li	a5,1
	slli	a3,a5,40
	slli	a5,a5,41
	addi	a5,a5,384
	ld	a2,-24(a2)
	sd	a5,112(sp)
	addi	a5,sp,104
	sd	a5,64(sp)
	fld	fs2,.LC10,a5
	fld	fs1,.LC11,a5
	addi	a5,sp,98
	add	a4,a0,a2
	addi	a3,a3,128
	li	a2,17
	sd	a5,48(sp)
	addi	a5,sp,99
	sd	a2,8(a4)
	sd	a3,104(sp)
	addi	s10,sp,120
	sd	a5,56(sp)
.L101:
	ld	a5,64(sp)
	sd	zero,128(sp)
	sd	zero,136(sp)
	lw	s2,0(a5)
	mulw	s0,s2,s2
	beq	s0,zero,.L128
	slli	s1,s0,3
	mv	a0,s1
	call	_Znwm@plt
.LEHE10:
	add	s3,a0,s1
	sd	a0,80(sp)
	sd	a0,120(sp)
	sd	zero,0(a0)
	sd	s3,136(sp)
	li	a5,1
	sd	s1,72(sp)
	addi	a0,a0,8
	beq	s0,a5,.L124
	beq	a0,s3,.L124
	addi	a2,s1,-8
	li	a1,0
	call	memset@plt
	sd	s3,128(sp)
	sd	zero,152(sp)
	sd	zero,160(sp)
.L71:
	mv	a0,s1
.LEHB11:
	call	_Znwm@plt
.LEHE11:
	add	s3,a0,s1
	sd	a0,88(sp)
	sd	a0,144(sp)
	sd	zero,0(a0)
	sd	s3,160(sp)
	li	a5,1
	addi	a0,a0,8
	beq	s0,a5,.L72
	beq	s3,a0,.L127
	addi	a2,s1,-8
	li	a1,0
	call	memset@plt
.L127:
	sd	s3,152(sp)
	sd	zero,176(sp)
	sd	zero,184(sp)
.L74:
	mv	a0,s1
.LEHB12:
	call	_Znwm@plt
.LEHE12:
	add	s4,a0,s1
	sd	a0,168(sp)
	sd	s4,184(sp)
	sd	zero,0(a0)
	li	a5,1
	mv	s3,a0
	addi	s8,a0,8
	beq	s0,a5,.L107
	beq	s8,s4,.L76
	addi	a2,s1,-8
	li	a1,0
	mv	a0,s8
	call	memset@plt
.L76:
	mv	s8,s4
.L75:
	ld	a5,80(sp)
	ld	s0,88(sp)
	sd	s4,176(sp)
	add	s1,a5,s1
	mv	s4,a5
.L78:
	call	rand@plt
	fcvt.d.w	fa5,a0
	addi	s4,s4,8
	addi	s0,s0,8
	fdiv.d	fa5,fa5,fs2
	fsd	fa5,-8(s4)
	call	rand@plt
	fcvt.d.w	fa5,a0
	fdiv.d	fa5,fa5,fs2
	fsd	fa5,-8(s0)
	bne	s1,s4,.L78
.L67:
	addiw	a5,s2,1
	slliw	s7,a5,3
	subw	s7,s7,a5
	sub	a5,s8,s3
	slli	s7,s7,3
	sd	a5,8(sp)
	addi	a5,sp,100
	add	s7,s3,s7
	addi	s5,sp,192
	li	s4,0
	sd	a5,40(sp)
.L77:
	addi	a5,sp,101
	sd	a5,16(sp)
	addi	a5,sp,102
	sd	a5,24(sp)
	addi	a5,sp,103
	li	s1,1
	la	s6,_ZSt4cout
	sd	a5,32(sp)
.L97:
	beq	s8,s3,.L95
	ld	a2,8(sp)
	li	a1,0
	mv	a0,s3
	call	memset@plt
.L95:
	call	_ZNSt6chrono3_V212steady_clock3nowEv@plt
	ld	a2,0(sp)
	mv	a1,s9
	mv	s0,a0
	mv	a4,s4
	mv	a3,s2
	mv	a0,s10
	call	_Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii
	call	_ZNSt6chrono3_V212steady_clock3nowEv@plt
	sub	a0,a0,s0
	fcvt.d.l	fs0,a0
	mv	a1,s2
	mv	a0,s6
	fdiv.d	fs0,fs0,fs1
.LEHB13:
	call	_ZNSolsEi@plt
	ld	a5,0(a0)
	li	a4,59
	sb	a4,98(sp)
	ld	a5,-24(a5)
	mv	s0,a0
	add	a5,a0,a5
	ld	a5,16(a5)
	beq	a5,zero,.L79
	ld	a1,48(sp)
	li	a2,1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt
	ld	s11,0(s5)
	mv	s0,a0
	beq	s11,zero,.L129
.L81:
	mv	a0,s11
	call	strlen@plt
	mv	a2,a0
	mv	a1,s11
	mv	a0,s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt
.L82:
	ld	a5,0(s0)
	li	a4,59
	sb	a4,99(sp)
	ld	a5,-24(a5)
	add	a5,s0,a5
	ld	a5,16(a5)
	beq	a5,zero,.L83
	ld	a1,56(sp)
	li	a2,1
	mv	a0,s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt
	mv	s0,a0
.L84:
	mv	a1,s1
	mv	a0,s0
	call	_ZNSolsEi@plt
	ld	a5,0(a0)
	li	a4,59
	sb	a4,100(sp)
	ld	a5,-24(a5)
	mv	s0,a0
	add	a5,a0,a5
	ld	a5,16(a5)
	beq	a5,zero,.L85
	ld	a1,40(sp)
	li	a2,1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt
	mv	s0,a0
.L86:
	fmv.d	fa0,fs0
	mv	a0,s0
	call	_ZNSo9_M_insertIdEERSoT_@plt
	ld	a5,0(a0)
	li	a4,59
	sb	a4,101(sp)
	ld	a5,-24(a5)
	mv	s0,a0
	add	a5,a0,a5
	ld	a5,16(a5)
	beq	a5,zero,.L87
	ld	a1,16(sp)
	li	a2,1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt
	mv	s0,a0
.L88:
	fcvt.d.w	fa5,s2
	mv	a0,s0
	fadd.d	fa0,fa5,fa5
	fmul.d	fa0,fa0,fa5
	fmul.d	fa0,fa0,fa5
	fdiv.d	fa0,fa0,fs0
	fdiv.d	fa0,fa0,fs1
	call	_ZNSo9_M_insertIdEERSoT_@plt
	ld	a5,0(a0)
	li	a4,59
	sb	a4,102(sp)
	ld	a5,-24(a5)
	mv	s0,a0
	add	a5,a0,a5
	ld	a5,16(a5)
	beq	a5,zero,.L89
	ld	a1,24(sp)
	li	a2,1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt
	mv	s0,a0
.L90:
	fld	fa0,0(s7)
	mv	a0,s0
	call	_ZNSo9_M_insertIdEERSoT_@plt
	ld	a4,0(a0)
	li	a3,10
	sb	a3,103(sp)
	ld	a4,-24(a4)
	add	a5,a0,a4
	ld	a5,16(a5)
	beq	a5,zero,.L91
	ld	a1,32(sp)
	li	a2,1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt
.L92:
	addiw	s1,s1,1
	li	a5,6
	bne	s1,a5,.L97
	addiw	s4,s4,1
	addi	s5,s5,8
	bne	s4,s1,.L77
	beq	s3,zero,.L98
	ld	a1,72(sp)
	mv	a0,s3
	call	_ZdlPvm@plt
.L98:
	ld	a5,88(sp)
	beq	a5,zero,.L99
	ld	a1,72(sp)
	mv	a0,a5
	call	_ZdlPvm@plt
.L99:
	ld	a5,80(sp)
	beq	a5,zero,.L100
	ld	a1,72(sp)
	mv	a0,a5
	call	_ZdlPvm@plt
.L100:
	ld	a5,64(sp)
	addi	a5,a5,4
	sd	a5,64(sp)
	bne	s10,a5,.L101
	ld	ra,376(sp)
	.cfi_remember_state
	.cfi_restore 1
	ld	s0,368(sp)
	.cfi_restore 8
	ld	s1,360(sp)
	.cfi_restore 9
	ld	s2,352(sp)
	.cfi_restore 18
	ld	s3,344(sp)
	.cfi_restore 19
	ld	s4,336(sp)
	.cfi_restore 20
	ld	s5,328(sp)
	.cfi_restore 21
	ld	s6,320(sp)
	.cfi_restore 22
	ld	s7,312(sp)
	.cfi_restore 23
	ld	s8,304(sp)
	.cfi_restore 24
	ld	s9,296(sp)
	.cfi_restore 25
	ld	s10,288(sp)
	.cfi_restore 26
	ld	s11,280(sp)
	.cfi_restore 27
	fld	fs0,264(sp)
	.cfi_restore 40
	fld	fs1,256(sp)
	.cfi_restore 41
	fld	fs2,248(sp)
	.cfi_restore 50
	li	a0,0
	addi	sp,sp,384
	.cfi_def_cfa_offset 0
	jr	ra
.L91:
	.cfi_restore_state
	li	a1,10
	call	_ZNSo3putEc@plt
	j	.L92
.L89:
	li	a1,59
	call	_ZNSo3putEc@plt
	j	.L90
.L87:
	li	a1,59
	call	_ZNSo3putEc@plt
	j	.L88
.L85:
	li	a1,59
	call	_ZNSo3putEc@plt
	j	.L86
.L83:
	li	a1,59
	mv	a0,s0
	call	_ZNSo3putEc@plt
	j	.L84
.L79:
	li	a1,59
	call	_ZNSo3putEc@plt
	ld	s11,0(s5)
	bne	s11,zero,.L81
.L129:
	ld	a5,0(s0)
	ld	a0,-24(a5)
	add	a0,s0,a0
	lw	a1,32(a0)
	ori	a1,a1,1
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@plt
.LEHE13:
	j	.L82
.L128:
	sd	zero,120(sp)
	sd	zero,144(sp)
	sd	zero,160(sp)
	sd	zero,152(sp)
	sd	zero,168(sp)
	sd	zero,184(sp)
	sd	zero,176(sp)
	sd	zero,72(sp)
	li	s8,0
	sd	zero,88(sp)
	sd	zero,80(sp)
	li	s3,0
	j	.L67
.L124:
	sd	a0,128(sp)
	sd	zero,152(sp)
	sd	zero,160(sp)
	j	.L71
.L72:
	sd	a0,152(sp)
	sd	zero,176(sp)
	sd	zero,184(sp)
	j	.L74
.L107:
	li	a5,8
	mv	s4,s8
	sd	a5,72(sp)
	j	.L75
.L110:
	mv	s0,a0
	j	.L105
.L112:
	mv	s1,a0
	li	a1,24
	mv	a0,s0
	call	_ZdlPvm@plt
	mv	a0,s1
.LEHB14:
	call	_Unwind_Resume@plt
.L108:
	mv	s0,a0
	mv	a0,s9
	call	_ZNSt6localeD1Ev@plt
	mv	a0,s0
	call	_Unwind_Resume@plt
.L109:
	mv	s0,a0
	j	.L106
.L111:
	mv	s0,a0
	ld	a0,0(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L105:
	mv	a0,s9
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L106:
	mv	a0,s10
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mv	a0,s0
	call	_Unwind_Resume@plt
.LEHE14:
	.cfi_endproc
.LFE2956:
	.section	.gcc_except_table,"a",@progbits
.LLSDA2956:
	.byte	0xff
	.byte	0xff
	.byte	0x3
	.byte	0x75
	.4byte	.LEHB6-.LFB2956
	.4byte	.LEHE6-.LEHB6
	.4byte	0
	.byte	0
	.4byte	.LEHB7-.LFB2956
	.4byte	.LEHE7-.LEHB7
	.4byte	.L112-.LFB2956
	.byte	0
	.4byte	.LEHB8-.LFB2956
	.4byte	.LEHE8-.LEHB8
	.4byte	0
	.byte	0
	.4byte	.LEHB9-.LFB2956
	.4byte	.LEHE9-.LEHB9
	.4byte	.L108-.LFB2956
	.byte	0
	.4byte	.LEHB10-.LFB2956
	.4byte	.LEHE10-.LEHB10
	.4byte	0
	.byte	0
	.4byte	.LEHB11-.LFB2956
	.4byte	.LEHE11-.LEHB11
	.4byte	.L109-.LFB2956
	.byte	0
	.4byte	.LEHB12-.LFB2956
	.4byte	.LEHE12-.LEHB12
	.4byte	.L110-.LFB2956
	.byte	0
	.4byte	.LEHB13-.LFB2956
	.4byte	.LEHE13-.LEHB13
	.4byte	.L111-.LFB2956
	.byte	0
	.4byte	.LEHB14-.LFB2956
	.4byte	.LEHE14-.LEHB14
	.4byte	0
	.byte	0
	.section	.text.startup
	.size	main, .-main
	.align	1
	.type	_GLOBAL__sub_I__Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii, @function
_GLOBAL__sub_I__Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii:
.LFB3659:
	.cfi_startproc
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sd	s0,0(sp)
	.cfi_offset 8, -16
	lla	s0,.LANCHOR1
	mv	a0,s0
	sd	ra,8(sp)
	.cfi_offset 1, -8
	call	_ZNSt8ios_base4InitC1Ev@plt
	mv	a1,s0
	ld	s0,0(sp)
	.cfi_restore 8
	ld	ra,8(sp)
	.cfi_restore 1
	lla	a2,__dso_handle
	la	a0,_ZNSt8ios_base4InitD1Ev
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	tail	__cxa_atexit@plt
	.cfi_endproc
.LFE3659:
	.size	_GLOBAL__sub_I__Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii, .-_GLOBAL__sub_I__Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii
	.section	.init_array,"aw"
	.align	3
	.dword	_GLOBAL__sub_I__Z8multiplyRKSt6vectorIdSaIdEES3_RS1_ii
	.section	.rodata.str1.8
	.align	3
.LC0:
	.string	"ijk"
	.align	3
.LC1:
	.string	"ikj"
	.align	3
.LC2:
	.string	"jik"
	.align	3
.LC3:
	.string	"jki"
	.align	3
.LC4:
	.string	"kij"
	.align	3
.LC5:
	.string	"kji"
	.weak	_ZTS12DecimalComma
	.section	.rodata._ZTS12DecimalComma,"aG",@progbits,_ZTS12DecimalComma,comdat
	.align	3
	.type	_ZTS12DecimalComma, @object
	.size	_ZTS12DecimalComma, 15
_ZTS12DecimalComma:
	.string	"12DecimalComma"
	.weak	_ZTI12DecimalComma
	.section	.data.rel.ro._ZTI12DecimalComma,"awG",@progbits,_ZTI12DecimalComma,comdat
	.align	3
	.type	_ZTI12DecimalComma, @object
	.size	_ZTI12DecimalComma, 24
_ZTI12DecimalComma:
	.dword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.dword	_ZTS12DecimalComma
	.dword	_ZTINSt7__cxx118numpunctIcEE
	.weak	_ZTV12DecimalComma
	.section	.data.rel.ro._ZTV12DecimalComma,"awG",@progbits,_ZTV12DecimalComma,comdat
	.align	3
	.type	_ZTV12DecimalComma, @object
	.size	_ZTV12DecimalComma, 72
_ZTV12DecimalComma:
	.dword	0
	.dword	_ZTI12DecimalComma
	.dword	_ZN12DecimalCommaD1Ev
	.dword	_ZN12DecimalCommaD0Ev
	.dword	_ZNK12DecimalComma16do_decimal_pointEv
	.dword	_ZNKSt7__cxx118numpunctIcE16do_thousands_sepEv
	.dword	_ZNKSt7__cxx118numpunctIcE11do_groupingEv
	.dword	_ZNKSt7__cxx118numpunctIcE11do_truenameEv
	.dword	_ZNKSt7__cxx118numpunctIcE12do_falsenameEv
	.section	.rodata.cst8,"aM",@progbits,8
	.align	3
.LC10:
	.word	-4194304
	.word	1105199103
	.align	3
.LC11:
	.word	0
	.word	1104006501
	.data
	.align	3
	.set	.LANCHOR0,. + 0
.LC8:
	.dword	.LC0
	.dword	.LC1
	.dword	.LC2
	.dword	.LC3
	.dword	.LC4
	.dword	.LC5
	.bss
	.align	3
	.set	.LANCHOR1,. + 0
	.type	_ZStL8__ioinit, @object
	.size	_ZStL8__ioinit, 1
_ZStL8__ioinit:
	.zero	1
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.rel.local.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align	3
	.type	DW.ref.__gxx_personality_v0, @object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.dword	__gxx_personality_v0
	.hidden	__dso_handle
	.ident	"GCC: (Debian 12.2.0-13) 12.2.0"
	.section	.note.GNU-stack,"",@progbits

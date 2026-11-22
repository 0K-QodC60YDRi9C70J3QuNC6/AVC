	.file	"strassen.cpp"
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
.LFB3340:
	.cfi_startproc
	li	a0,44
	ret
	.cfi_endproc
.LFE3340:
	.size	_ZNK12DecimalComma16do_decimal_pointEv, .-_ZNK12DecimalComma16do_decimal_pointEv
	.section	.text._ZN12DecimalCommaD2Ev,"axG",@progbits,_ZN12DecimalCommaD5Ev,comdat
	.align	1
	.weak	_ZN12DecimalCommaD2Ev
	.type	_ZN12DecimalCommaD2Ev, @function
_ZN12DecimalCommaD2Ev:
.LFB4165:
	.cfi_startproc
	lla	a5,_ZTV12DecimalComma+16
	sd	a5,0(a0)
	tail	_ZNSt7__cxx118numpunctIcED2Ev@plt
	.cfi_endproc
.LFE4165:
	.size	_ZN12DecimalCommaD2Ev, .-_ZN12DecimalCommaD2Ev
	.weak	_ZN12DecimalCommaD1Ev
	.set	_ZN12DecimalCommaD1Ev,_ZN12DecimalCommaD2Ev
	.section	.text._ZN12DecimalCommaD0Ev,"axG",@progbits,_ZN12DecimalCommaD5Ev,comdat
	.align	1
	.weak	_ZN12DecimalCommaD0Ev
	.type	_ZN12DecimalCommaD0Ev, @function
_ZN12DecimalCommaD0Ev:
.LFB4167:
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
.LFE4167:
	.size	_ZN12DecimalCommaD0Ev, .-_ZN12DecimalCommaD0Ev
	.text
	.align	1
	.globl	_Z5naiveRKSt6vectorIdSaIdEES3_i
	.type	_Z5naiveRKSt6vectorIdSaIdEES3_i, @function
_Z5naiveRKSt6vectorIdSaIdEES3_i:
.LFB3341:
	.cfi_startproc
	mulw	a5,a3,a3
	addi	sp,sp,-64
	.cfi_def_cfa_offset 64
	sd	s0,48(sp)
	sd	s1,40(sp)
	sd	s2,32(sp)
	sd	s3,24(sp)
	sd	s4,16(sp)
	sd	s5,8(sp)
	sd	ra,56(sp)
	sd	s6,0(sp)
	.cfi_offset 8, -16
	.cfi_offset 9, -24
	.cfi_offset 18, -32
	.cfi_offset 19, -40
	.cfi_offset 20, -48
	.cfi_offset 21, -56
	.cfi_offset 1, -8
	.cfi_offset 22, -64
	sd	zero,0(a0)
	sd	zero,8(a0)
	sd	zero,16(a0)
	mv	s0,a3
	mv	s1,a0
	mv	s3,a1
	mv	s2,a2
	li	s5,0
	li	s4,0
	beq	a5,zero,.L8
	slli	s6,a5,3
	mv	a0,s6
	call	_Znwm@plt
	add	s4,a0,s6
	sd	a0,0(s1)
	sd	s4,16(s1)
	mv	a2,s6
	li	a1,0
	mv	s5,a0
	call	memset@plt
.L8:
	sd	s4,8(s1)
	ble	s0,zero,.L6
	ld	a7,0(s3)
	slli	a2,s0,3
	ld	t5,0(s2)
	add	t4,a7,a2
	mv	a1,t4
	mv	t1,s5
	li	t3,0
.L10:
	mv	a0,t5
	mv	a3,t1
	li	a6,0
.L13:
	fld	fa5,0(a3)
	mv	a4,a0
	mv	a5,a7
.L11:
	fld	fa3,0(a5)
	fld	fa4,0(a4)
	addi	a5,a5,8
	add	a4,a4,a2
	fmadd.d	fa5,fa3,fa4,fa5
	fsd	fa5,0(a3)
	bne	a1,a5,.L11
	addiw	a5,a6,1
	addi	a3,a3,8
	addi	a0,a0,8
	beq	s0,a5,.L12
	mv	a6,a5
	j	.L13
.L12:
	addiw	a5,t3,1
	mv	a7,t4
	add	a1,a1,a2
	add	t1,t1,a2
	beq	t3,a6,.L6
	mv	t3,a5
	add	t4,t4,a2
	j	.L10
.L6:
	ld	ra,56(sp)
	.cfi_restore 1
	ld	s0,48(sp)
	.cfi_restore 8
	ld	s2,32(sp)
	.cfi_restore 18
	ld	s3,24(sp)
	.cfi_restore 19
	ld	s4,16(sp)
	.cfi_restore 20
	ld	s5,8(sp)
	.cfi_restore 21
	ld	s6,0(sp)
	.cfi_restore 22
	mv	a0,s1
	ld	s1,40(sp)
	.cfi_restore 9
	addi	sp,sp,64
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE3341:
	.size	_Z5naiveRKSt6vectorIdSaIdEES3_i, .-_Z5naiveRKSt6vectorIdSaIdEES3_i
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align	3
.LC1:
	.string	"cannot create std::vector larger than max_size()"
	.text
	.align	1
	.globl	_Z3addRKSt6vectorIdSaIdEES3_d
	.type	_Z3addRKSt6vectorIdSaIdEES3_d, @function
_Z3addRKSt6vectorIdSaIdEES3_d:
.LFB3351:
	.cfi_startproc
	addi	sp,sp,-80
	.cfi_def_cfa_offset 80
	ld	a5,0(a1)
	sd	s3,40(sp)
	.cfi_offset 19, -40
	ld	s3,8(a1)
	sd	ra,72(sp)
	sd	s0,64(sp)
	sub	s3,s3,a5
	li	a5,-15
	sd	s1,56(sp)
	sd	s2,48(sp)
	sd	s4,32(sp)
	sd	s5,24(sp)
	sd	s6,16(sp)
	fsd	fs0,8(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	.cfi_offset 9, -24
	.cfi_offset 18, -32
	.cfi_offset 20, -48
	.cfi_offset 21, -56
	.cfi_offset 22, -64
	.cfi_offset 40, -72
	srli	a5,a5,1
	bgtu	s3,a5,.L25
	srai	s6,s3,3
	sd	zero,0(a0)
	sd	zero,8(a0)
	sd	zero,16(a0)
	fmv.d	fs0,fa0
	mv	s2,a1
	mv	s1,a0
	mv	s4,a2
	li	s0,0
	li	s5,0
	beq	s6,zero,.L19
	mv	a0,s3
	call	_Znwm@plt
	add	s5,a0,s3
	sd	a0,0(s1)
	sd	zero,0(a0)
	sd	s5,16(s1)
	li	a5,1
	mv	s0,a0
	addi	a0,a0,8
	beq	s6,a5,.L22
	beq	s5,a0,.L19
	addi	a2,s3,-8
	li	a1,0
	call	memset@plt
.L19:
	sd	s5,8(s1)
	ld	a5,8(s2)
	ld	a4,0(s2)
	sub	a1,a5,a4
	srai	a1,a1,3
	beq	a4,a5,.L16
	ld	a2,0(s4)
	mv	a5,s0
	li	a3,0
.L21:
	fld	fa5,0(a2)
	fld	fa4,0(a4)
	addi	a5,a5,8
	addi	a3,a3,1
	fmadd.d	fa5,fa5,fs0,fa4
	addi	a4,a4,8
	addi	a2,a2,8
	fsd	fa5,-8(a5)
	bltu	a3,a1,.L21
.L16:
	ld	ra,72(sp)
	.cfi_remember_state
	.cfi_restore 1
	ld	s0,64(sp)
	.cfi_restore 8
	ld	s2,48(sp)
	.cfi_restore 18
	ld	s3,40(sp)
	.cfi_restore 19
	ld	s4,32(sp)
	.cfi_restore 20
	ld	s5,24(sp)
	.cfi_restore 21
	ld	s6,16(sp)
	.cfi_restore 22
	fld	fs0,8(sp)
	.cfi_restore 40
	mv	a0,s1
	ld	s1,56(sp)
	.cfi_restore 9
	addi	sp,sp,80
	.cfi_def_cfa_offset 0
	jr	ra
.L22:
	.cfi_restore_state
	mv	s5,a0
	j	.L19
.L25:
	lla	a0,.LC1
	call	_ZSt20__throw_length_errorPKc@plt
	.cfi_endproc
.LFE3351:
	.size	_Z3addRKSt6vectorIdSaIdEES3_d, .-_Z3addRKSt6vectorIdSaIdEES3_d
	.section	.text._ZNSt12_Vector_baseIdSaIdEED2Ev,"axG",@progbits,_ZNSt12_Vector_baseIdSaIdEED5Ev,comdat
	.align	1
	.weak	_ZNSt12_Vector_baseIdSaIdEED2Ev
	.type	_ZNSt12_Vector_baseIdSaIdEED2Ev, @function
_ZNSt12_Vector_baseIdSaIdEED2Ev:
.LFB3726:
	.cfi_startproc
	mv	a5,a0
	ld	a0,0(a0)
	beq	a0,zero,.L26
	ld	a1,16(a5)
	sub	a1,a1,a0
	tail	_ZdlPvm@plt
.L26:
	ret
	.cfi_endproc
.LFE3726:
	.size	_ZNSt12_Vector_baseIdSaIdEED2Ev, .-_ZNSt12_Vector_baseIdSaIdEED2Ev
	.weak	_ZNSt12_Vector_baseIdSaIdEED1Ev
	.set	_ZNSt12_Vector_baseIdSaIdEED1Ev,_ZNSt12_Vector_baseIdSaIdEED2Ev
	.text
	.align	1
	.globl	_Z8strassenRKSt6vectorIdSaIdEES3_i
	.type	_Z8strassenRKSt6vectorIdSaIdEES3_i, @function
_Z8strassenRKSt6vectorIdSaIdEES3_i:
.LFB3352:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA3352
	addi	sp,sp,-704
	.cfi_def_cfa_offset 704
	sd	ra,696(sp)
	sd	s0,688(sp)
	sd	s1,680(sp)
	sd	s2,672(sp)
	sd	s3,664(sp)
	sd	s4,656(sp)
	sd	s5,648(sp)
	sd	s6,640(sp)
	sd	s7,632(sp)
	sd	s8,624(sp)
	sd	s9,616(sp)
	sd	s10,608(sp)
	sd	s11,600(sp)
	fsd	fs0,584(sp)
	fsd	fs1,576(sp)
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
	li	a5,64
	sd	a0,16(sp)
	sd	a1,8(sp)
	bgt	a3,a5,.L29
.LEHB0:
	call	_Z5naiveRKSt6vectorIdSaIdEES3_i
.L28:
	ld	ra,696(sp)
	.cfi_remember_state
	.cfi_restore 1
	ld	s0,688(sp)
	.cfi_restore 8
	ld	a0,16(sp)
	ld	s1,680(sp)
	.cfi_restore 9
	ld	s2,672(sp)
	.cfi_restore 18
	ld	s3,664(sp)
	.cfi_restore 19
	ld	s4,656(sp)
	.cfi_restore 20
	ld	s5,648(sp)
	.cfi_restore 21
	ld	s6,640(sp)
	.cfi_restore 22
	ld	s7,632(sp)
	.cfi_restore 23
	ld	s8,624(sp)
	.cfi_restore 24
	ld	s9,616(sp)
	.cfi_restore 25
	ld	s10,608(sp)
	.cfi_restore 26
	ld	s11,600(sp)
	.cfi_restore 27
	fld	fs0,584(sp)
	.cfi_restore 40
	fld	fs1,576(sp)
	.cfi_restore 41
	addi	sp,sp,704
	.cfi_def_cfa_offset 0
	jr	ra
.L29:
	.cfi_restore_state
	sraiw	s0,a3,1
	mulw	a5,s0,s0
	srai	a4,a3,1
	mv	s11,a3
	mv	s9,a2
	sd	a4,0(sp)
	slli	s10,a5,3
	mv	a0,s10
	call	_Znwm@plt
.LEHE0:
	add	s2,a0,s10
	mv	s1,a0
	sd	a0,168(sp)
	sd	zero,0(a0)
	sd	s2,184(sp)
	addi	a0,a0,8
	beq	s2,a0,.L33
	addi	a2,s10,-8
	li	a1,0
	call	memset@plt
.L33:
	mv	a0,s10
	sd	s2,176(sp)
	sd	zero,200(sp)
	sd	zero,208(sp)
.LEHB1:
	call	_Znwm@plt
.LEHE1:
	add	s3,a0,s10
	mv	s2,a0
	sd	a0,192(sp)
	sd	zero,0(a0)
	sd	s3,208(sp)
	addi	a0,a0,8
	beq	s3,a0,.L36
	addi	a2,s10,-8
	li	a1,0
	call	memset@plt
.L36:
	mv	a0,s10
	sd	s3,200(sp)
	sd	zero,224(sp)
	sd	zero,232(sp)
.LEHB2:
	call	_Znwm@plt
.LEHE2:
	add	s4,a0,s10
	mv	s3,a0
	sd	a0,216(sp)
	sd	zero,0(a0)
	sd	s4,232(sp)
	addi	a0,a0,8
	beq	a0,s4,.L39
	addi	a2,s10,-8
	li	a1,0
	call	memset@plt
.L39:
	mv	a0,s10
	sd	s4,224(sp)
	sd	zero,248(sp)
	sd	zero,256(sp)
.LEHB3:
	call	_Znwm@plt
.LEHE3:
	add	s5,a0,s10
	mv	s4,a0
	sd	a0,240(sp)
	sd	zero,0(a0)
	sd	s5,256(sp)
	addi	a0,a0,8
	beq	s5,a0,.L42
	addi	a2,s10,-8
	li	a1,0
	call	memset@plt
.L42:
	mv	a0,s10
	sd	s5,248(sp)
	sd	zero,272(sp)
	sd	zero,280(sp)
.LEHB4:
	call	_Znwm@plt
.LEHE4:
	add	s6,a0,s10
	mv	s5,a0
	sd	a0,264(sp)
	sd	zero,0(a0)
	sd	s6,280(sp)
	addi	a0,a0,8
	beq	a0,s6,.L45
	addi	a2,s10,-8
	li	a1,0
	call	memset@plt
.L45:
	mv	a0,s10
	sd	s6,272(sp)
	sd	zero,296(sp)
	sd	zero,304(sp)
.LEHB5:
	call	_Znwm@plt
.LEHE5:
	add	s7,a0,s10
	mv	s6,a0
	sd	a0,288(sp)
	sd	zero,0(a0)
	sd	s7,304(sp)
	addi	a0,a0,8
	beq	s7,a0,.L48
	addi	a2,s10,-8
	li	a1,0
	call	memset@plt
.L48:
	mv	a0,s10
	sd	s7,296(sp)
	sd	zero,320(sp)
	sd	zero,328(sp)
.LEHB6:
	call	_Znwm@plt
.LEHE6:
	add	s8,a0,s10
	mv	s7,a0
	sd	a0,312(sp)
	sd	zero,0(a0)
	sd	s8,328(sp)
	addi	a0,a0,8
	beq	a0,s8,.L51
	addi	a2,s10,-8
	li	a1,0
	call	memset@plt
.L51:
	mv	a0,s10
	sd	s8,320(sp)
	sd	zero,344(sp)
	sd	zero,352(sp)
.LEHB7:
	call	_Znwm@plt
.LEHE7:
	add	a5,a0,s10
	mv	s8,a0
	sd	a0,336(sp)
	sd	zero,0(a0)
	sd	a5,352(sp)
	addi	a0,a0,8
	beq	a0,a5,.L52
	addi	a2,s10,-8
	li	a1,0
	sd	a5,24(sp)
	call	memset@plt
	ld	a5,24(sp)
.L52:
	mulw	a4,s0,s11
	ld	a3,8(sp)
	ld	t5,0(s9)
	sd	a5,344(sp)
	ld	t6,0(a3)
	srai	a3,s11,1
	slli	s0,a3,3
	slli	s9,s11,3
	add	t3,s0,t6
	mv	t4,t5
	slli	a5,a4,3
	li	t1,0
	li	a7,0
	sd	a5,96(sp)
	mv	a6,a5
.L53:
	sub	a4,t3,s0
	add	a1,t6,a6
	add	a2,t5,a6
	mv	a5,t1
	mv	a3,t4
.L54:
	fld	fa5,0(a4)
	add	t0,s1,a5
	add	a0,a4,s0
	fsd	fa5,0(t0)
	fld	fa5,0(a0)
	add	a0,s2,a5
	add	t0,s3,a5
	fsd	fa5,0(a0)
	fld	fa5,0(a1)
	add	a0,a1,s0
	add	t2,s4,a5
	fsd	fa5,0(t0)
	fld	fa5,0(a0)
	add	t0,s5,a5
	add	a0,a3,s0
	fsd	fa5,0(t2)
	fld	fa5,0(a3)
	add	ra,s6,a5
	add	t2,s7,a5
	fsd	fa5,0(t0)
	fld	fa5,0(a0)
	add	t0,a2,s0
	add	a0,s8,a5
	fsd	fa5,0(ra)
	fld	fa5,0(a2)
	addi	a4,a4,8
	addi	a1,a1,8
	fsd	fa5,0(t2)
	fld	fa5,0(t0)
	addi	a3,a3,8
	addi	a2,a2,8
	fsd	fa5,0(a0)
	addi	a5,a5,8
	bne	a4,t3,.L54
	ld	a5,0(sp)
	addiw	a7,a7,1
	add	t4,t4,s9
	add	t1,t1,s0
	add	t3,a4,s9
	add	a6,a6,s9
	bne	a5,a7,.L53
	fld	fs0,.LC2,a5
	fmv.d	fa0,fs0
	addi	a5,sp,528
	addi	a4,sp,168
	addi	a2,sp,240
	mv	a1,a4
	mv	a0,a5
	sd	a2,40(sp)
	sd	a4,32(sp)
	sd	a5,24(sp)
.LEHB8:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE8:
	fmv.d	fa0,fs0
	addi	a5,sp,552
	addi	a4,sp,264
	addi	a2,sp,336
	mv	a1,a4
	mv	a0,a5
	sd	a2,56(sp)
	sd	a4,48(sp)
	sd	a5,8(sp)
.LEHB9:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE9:
	ld	a3,0(sp)
	ld	a2,8(sp)
	ld	a1,24(sp)
	addi	a5,sp,360
	mv	a0,a5
	sd	a5,104(sp)
.LEHB10:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE10:
	ld	a0,552(sp)
	beq	a0,zero,.L56
	ld	a1,568(sp)
	sub	a1,a1,a0
	call	_ZdlPvm@plt
.L56:
	ld	a0,528(sp)
	beq	a0,zero,.L57
	ld	a1,544(sp)
	sub	a1,a1,a0
	call	_ZdlPvm@plt
.L57:
	fmv.d	fa0,fs0
	ld	a2,40(sp)
	ld	a0,8(sp)
	addi	a5,sp,216
	mv	a1,a5
	sd	a5,72(sp)
.LEHB11:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE11:
	ld	a3,0(sp)
	ld	a2,48(sp)
	ld	a1,8(sp)
	addi	a5,sp,384
	mv	a0,a5
	sd	a5,112(sp)
.LEHB12:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE12:
	ld	a0,552(sp)
	beq	a0,zero,.L58
	ld	a1,568(sp)
	sub	a1,a1,a0
	call	_ZdlPvm@plt
.L58:
	fld	fs1,.LC3,a5
	fmv.d	fa0,fs1
	ld	a2,56(sp)
	ld	a0,8(sp)
	addi	a5,sp,288
	mv	a1,a5
	sd	a5,88(sp)
.LEHB13:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE13:
	ld	a3,0(sp)
	ld	a2,8(sp)
	ld	a1,32(sp)
	addi	a5,sp,408
	mv	a0,a5
	sd	a5,120(sp)
.LEHB14:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE14:
	ld	a0,552(sp)
	beq	a0,zero,.L59
	ld	a1,568(sp)
	sub	a1,a1,a0
	call	_ZdlPvm@plt
.L59:
	fmv.d	fa0,fs1
	ld	a2,48(sp)
	ld	a0,8(sp)
	addi	a5,sp,312
	mv	a1,a5
	sd	a5,80(sp)
.LEHB15:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE15:
	ld	a3,0(sp)
	ld	a2,8(sp)
	ld	a1,40(sp)
	addi	a5,sp,432
	mv	a0,a5
	sd	a5,128(sp)
.LEHB16:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE16:
	ld	a0,552(sp)
	beq	a0,zero,.L60
	ld	a1,568(sp)
	sub	a1,a1,a0
	call	_ZdlPvm@plt
.L60:
	fmv.d	fa0,fs0
	ld	a1,32(sp)
	ld	a0,8(sp)
	addi	a5,sp,192
	mv	a2,a5
	sd	a5,64(sp)
.LEHB17:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE17:
	ld	a3,0(sp)
	ld	a2,56(sp)
	ld	a1,8(sp)
	addi	a5,sp,456
	mv	a0,a5
	sd	a5,136(sp)
.LEHB18:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE18:
	ld	a0,552(sp)
	beq	a0,zero,.L61
	ld	a1,568(sp)
	sub	a1,a1,a0
	call	_ZdlPvm@plt
.L61:
	fmv.d	fa0,fs1
	ld	a2,32(sp)
	ld	a1,72(sp)
	ld	a0,24(sp)
.LEHB19:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE19:
	fmv.d	fa0,fs0
	ld	a2,88(sp)
	ld	a1,48(sp)
	ld	a0,8(sp)
.LEHB20:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE20:
	ld	a3,0(sp)
	ld	a2,8(sp)
	ld	a1,24(sp)
	addi	a5,sp,480
	mv	a0,a5
	sd	a5,144(sp)
.LEHB21:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE21:
	ld	a0,552(sp)
	beq	a0,zero,.L62
	ld	a1,568(sp)
	sub	a1,a1,a0
	call	_ZdlPvm@plt
.L62:
	ld	a0,528(sp)
	beq	a0,zero,.L63
	ld	a1,544(sp)
	sub	a1,a1,a0
	call	_ZdlPvm@plt
.L63:
	fmv.d	fa0,fs1
	ld	a2,40(sp)
	ld	a1,64(sp)
	ld	a0,24(sp)
.LEHB22:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE22:
	fmv.d	fa0,fs0
	ld	a2,56(sp)
	ld	a1,80(sp)
	ld	a0,8(sp)
.LEHB23:
	call	_Z3addRKSt6vectorIdSaIdEES3_d
.LEHE23:
	ld	a3,0(sp)
	ld	a2,8(sp)
	ld	a1,24(sp)
	addi	a5,sp,504
	mv	a0,a5
	sd	a5,152(sp)
.LEHB24:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE24:
	ld	a0,552(sp)
	beq	a0,zero,.L64
	ld	a1,568(sp)
	sub	a1,a1,a0
	call	_ZdlPvm@plt
.L64:
	ld	a0,528(sp)
	beq	a0,zero,.L65
	ld	a1,544(sp)
	sub	a1,a1,a0
	call	_ZdlPvm@plt
.L65:
	mulw	s11,s11,s11
	slli	s11,s11,3
	mv	a0,s11
.LEHB25:
	call	_Znwm@plt
.LEHE25:
	mv	a5,a0
	add	a3,a0,s11
	sd	zero,0(a0)
	addi	a0,a0,8
	beq	a3,a0,.L68
	addi	a2,s11,-8
	li	a1,0
	sd	a5,24(sp)
	sd	a3,8(sp)
	call	memset@plt
	ld	a3,8(sp)
	ld	a5,24(sp)
.L68:
	ld	a4,360(sp)
	ld	a2,432(sp)
	ld	a6,456(sp)
	ld	a7,408(sp)
	ld	t1,384(sp)
	sd	s10,64(sp)
	ld	a0,504(sp)
	ld	s11,480(sp)
	ld	s10,96(sp)
	sd	s3,88(sp)
	sd	s4,104(sp)
	sd	s5,112(sp)
	sd	s6,120(sp)
	mv	ra,s7
	sd	a4,48(sp)
	sd	a2,40(sp)
	sd	a6,32(sp)
	sd	a7,24(sp)
	sd	t1,8(sp)
	mv	t2,a5
	add	t0,a4,s0
	li	t6,0
	li	a1,0
	sd	a3,56(sp)
	sd	s1,72(sp)
	sd	s2,80(sp)
	mv	s3,t1
	mv	s4,a7
	mv	s5,a6
	mv	s6,a2
	mv	s7,a4
.L67:
	add	a4,s7,t6
	add	t3,s6,t6
	add	t1,s5,t6
	add	t5,a0,t6
	add	a7,s4,t6
	add	a6,s3,t6
	add	a2,t2,s10
	add	t4,s11,t6
	mv	a3,t2
.L69:
	fld	fa2,0(t3)
	fld	fa5,0(a4)
	fld	fa3,0(t1)
	fld	fa4,0(t5)
	fadd.d	fa5,fa5,fa2
	add	s2,a3,s0
	addi	a3,a3,8
	addi	a7,a7,8
	addi	t1,t1,8
	addi	a6,a6,8
	addi	t3,t3,8
	fsub.d	fa5,fa5,fa3
	add	s1,a2,s0
	addi	a2,a2,8
	addi	a4,a4,8
	addi	t4,t4,8
	addi	t5,t5,8
	fadd.d	fa5,fa5,fa4
	fsd	fa5,-8(a3)
	fld	fa4,-8(t1)
	fld	fa5,-8(a7)
	fadd.d	fa5,fa5,fa4
	fsd	fa5,0(s2)
	fld	fa4,-8(t3)
	fld	fa5,-8(a6)
	fadd.d	fa5,fa5,fa4
	fsd	fa5,-8(a2)
	fld	fa5,-8(a4)
	fld	fa2,-8(a6)
	fld	fa3,-8(a7)
	fld	fa4,-8(t4)
	fsub.d	fa5,fa5,fa2
	fadd.d	fa5,fa5,fa3
	fadd.d	fa5,fa5,fa4
	fsd	fa5,0(s1)
	bne	t0,a4,.L69
	ld	a4,0(sp)
	addiw	a1,a1,1
	add	t2,t2,s9
	add	t0,t0,s0
	add	t6,t6,s0
	bne	a4,a1,.L67
	ld	a4,16(sp)
	ld	a3,56(sp)
	ld	s10,64(sp)
	sd	a5,0(a4)
	sd	a3,8(a4)
	sd	a3,16(a4)
	ld	s1,72(sp)
	ld	s2,80(sp)
	ld	s3,88(sp)
	ld	s4,104(sp)
	ld	s5,112(sp)
	ld	s6,120(sp)
	mv	s7,ra
	beq	a0,zero,.L71
	ld	a1,520(sp)
	sub	a1,a1,a0
	call	_ZdlPvm@plt
.L71:
	beq	s11,zero,.L72
	ld	a1,496(sp)
	mv	a0,s11
	sub	a1,a1,s11
	call	_ZdlPvm@plt
.L72:
	ld	a5,32(sp)
	beq	a5,zero,.L73
	ld	a1,472(sp)
	mv	a0,a5
	sub	a1,a1,a5
	call	_ZdlPvm@plt
.L73:
	ld	a5,40(sp)
	beq	a5,zero,.L74
	ld	a1,448(sp)
	mv	a0,a5
	sub	a1,a1,a5
	call	_ZdlPvm@plt
.L74:
	ld	a5,24(sp)
	beq	a5,zero,.L75
	ld	a1,424(sp)
	mv	a0,a5
	sub	a1,a1,a5
	call	_ZdlPvm@plt
.L75:
	ld	a5,8(sp)
	beq	a5,zero,.L76
	ld	a1,400(sp)
	mv	a0,a5
	sub	a1,a1,a5
	call	_ZdlPvm@plt
.L76:
	ld	a5,48(sp)
	beq	a5,zero,.L77
	ld	a1,376(sp)
	mv	a0,a5
	sub	a1,a1,a5
	call	_ZdlPvm@plt
.L77:
	mv	a1,s10
	mv	a0,s8
	call	_ZdlPvm@plt
	mv	a1,s10
	mv	a0,s7
	call	_ZdlPvm@plt
	mv	a1,s10
	mv	a0,s6
	call	_ZdlPvm@plt
	mv	a1,s10
	mv	a0,s5
	call	_ZdlPvm@plt
	mv	a1,s10
	mv	a0,s4
	call	_ZdlPvm@plt
	mv	a1,s10
	mv	a0,s3
	call	_ZdlPvm@plt
	mv	a1,s10
	mv	a0,s2
	call	_ZdlPvm@plt
	mv	a1,s10
	mv	a0,s1
	call	_ZdlPvm@plt
	j	.L28
.L127:
	mv	s0,a0
	ld	a0,152(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L94:
	ld	a0,144(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L91:
	ld	a0,136(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L88:
	ld	a0,128(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L86:
	ld	a0,120(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L84:
	ld	a0,112(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L82:
	ld	a0,104(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L80:
	ld	a0,56(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L96:
	ld	a0,80(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L97:
	ld	a0,88(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L98:
	ld	a0,48(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L99:
	ld	a0,40(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L100:
	ld	a0,72(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L101:
	ld	a0,64(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L102:
	ld	a0,32(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mv	a0,s0
.LEHB26:
	call	_Unwind_Resume@plt
.LEHE26:
.L124:
	mv	s0,a0
	j	.L93
.L125:
	mv	s0,a0
	ld	a0,8(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L93:
	ld	a0,24(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	j	.L94
.L120:
	mv	s0,a0
	j	.L88
.L119:
	mv	s0,a0
	ld	a0,8(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	j	.L88
.L123:
	mv	s0,a0
	j	.L91
.L121:
	mv	s0,a0
	j	.L90
.L122:
	mv	s0,a0
	ld	a0,8(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L90:
	ld	a0,24(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	j	.L91
.L126:
	mv	s0,a0
	j	.L94
.L114:
	mv	s0,a0
	j	.L183
.L113:
	mv	s0,a0
	ld	a0,8(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L183:
	addi	a5,sp,288
	sd	a5,88(sp)
	addi	a5,sp,312
	sd	a5,80(sp)
	addi	a5,sp,192
	sd	a5,64(sp)
	j	.L82
.L116:
	addi	a5,sp,312
	sd	a5,80(sp)
	addi	a5,sp,192
	mv	s0,a0
	sd	a5,64(sp)
	j	.L84
.L115:
	mv	s0,a0
	ld	a0,8(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	addi	a5,sp,312
	sd	a5,80(sp)
	addi	a5,sp,192
	sd	a5,64(sp)
	j	.L84
.L110:
	mv	s0,a0
	j	.L79
.L111:
	mv	s0,a0
	ld	a0,8(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L79:
	ld	a0,24(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L184:
	addi	a5,sp,216
	sd	a5,72(sp)
	addi	a5,sp,288
	sd	a5,88(sp)
	addi	a5,sp,312
	sd	a5,80(sp)
	addi	a5,sp,192
	sd	a5,64(sp)
	j	.L80
.L118:
	addi	a5,sp,192
	mv	s0,a0
	sd	a5,64(sp)
	j	.L86
.L117:
	mv	s0,a0
	ld	a0,8(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	addi	a5,sp,192
	sd	a5,64(sp)
	j	.L86
.L103:
	addi	a5,sp,168
	mv	s0,a0
	sd	a5,32(sp)
	j	.L102
.L104:
	addi	a5,sp,168
	sd	a5,32(sp)
	addi	a5,sp,192
	mv	s0,a0
	sd	a5,64(sp)
	j	.L101
.L105:
	addi	a5,sp,168
	sd	a5,32(sp)
	addi	a5,sp,216
	sd	a5,72(sp)
	addi	a5,sp,192
	mv	s0,a0
	sd	a5,64(sp)
	j	.L100
.L106:
	addi	a5,sp,240
	sd	a5,40(sp)
	addi	a5,sp,168
	sd	a5,32(sp)
	addi	a5,sp,216
	sd	a5,72(sp)
	addi	a5,sp,192
	mv	s0,a0
	sd	a5,64(sp)
	j	.L99
.L107:
	addi	a5,sp,240
	sd	a5,40(sp)
	addi	a5,sp,168
	sd	a5,32(sp)
	addi	a5,sp,264
	sd	a5,48(sp)
	addi	a5,sp,216
	sd	a5,72(sp)
	addi	a5,sp,192
	mv	s0,a0
	sd	a5,64(sp)
	j	.L98
.L108:
	addi	a5,sp,240
	sd	a5,40(sp)
	addi	a5,sp,168
	sd	a5,32(sp)
	addi	a5,sp,264
	sd	a5,48(sp)
	addi	a5,sp,216
	sd	a5,72(sp)
	addi	a5,sp,288
	sd	a5,88(sp)
	addi	a5,sp,192
	mv	s0,a0
	sd	a5,64(sp)
	j	.L97
.L109:
	addi	a5,sp,240
	sd	a5,40(sp)
	addi	a5,sp,168
	sd	a5,32(sp)
	addi	a5,sp,264
	sd	a5,48(sp)
	addi	a5,sp,216
	sd	a5,72(sp)
	addi	a5,sp,288
	sd	a5,88(sp)
	addi	a5,sp,312
	sd	a5,80(sp)
	addi	a5,sp,192
	mv	s0,a0
	sd	a5,64(sp)
	j	.L96
.L112:
	addi	a5,sp,336
	sd	a5,56(sp)
	addi	a5,sp,264
	mv	s0,a0
	sd	a5,48(sp)
	j	.L184
	.cfi_endproc
.LFE3352:
	.globl	__gxx_personality_v0
	.section	.gcc_except_table,"a",@progbits
.LLSDA3352:
	.byte	0xff
	.byte	0xff
	.byte	0x3
	.byte	0xdf,0x2
	.4byte	.LEHB0-.LFB3352
	.4byte	.LEHE0-.LEHB0
	.4byte	0
	.byte	0
	.4byte	.LEHB1-.LFB3352
	.4byte	.LEHE1-.LEHB1
	.4byte	.L103-.LFB3352
	.byte	0
	.4byte	.LEHB2-.LFB3352
	.4byte	.LEHE2-.LEHB2
	.4byte	.L104-.LFB3352
	.byte	0
	.4byte	.LEHB3-.LFB3352
	.4byte	.LEHE3-.LEHB3
	.4byte	.L105-.LFB3352
	.byte	0
	.4byte	.LEHB4-.LFB3352
	.4byte	.LEHE4-.LEHB4
	.4byte	.L106-.LFB3352
	.byte	0
	.4byte	.LEHB5-.LFB3352
	.4byte	.LEHE5-.LEHB5
	.4byte	.L107-.LFB3352
	.byte	0
	.4byte	.LEHB6-.LFB3352
	.4byte	.LEHE6-.LEHB6
	.4byte	.L108-.LFB3352
	.byte	0
	.4byte	.LEHB7-.LFB3352
	.4byte	.LEHE7-.LEHB7
	.4byte	.L109-.LFB3352
	.byte	0
	.4byte	.LEHB8-.LFB3352
	.4byte	.LEHE8-.LEHB8
	.4byte	.L112-.LFB3352
	.byte	0
	.4byte	.LEHB9-.LFB3352
	.4byte	.LEHE9-.LEHB9
	.4byte	.L110-.LFB3352
	.byte	0
	.4byte	.LEHB10-.LFB3352
	.4byte	.LEHE10-.LEHB10
	.4byte	.L111-.LFB3352
	.byte	0
	.4byte	.LEHB11-.LFB3352
	.4byte	.LEHE11-.LEHB11
	.4byte	.L114-.LFB3352
	.byte	0
	.4byte	.LEHB12-.LFB3352
	.4byte	.LEHE12-.LEHB12
	.4byte	.L113-.LFB3352
	.byte	0
	.4byte	.LEHB13-.LFB3352
	.4byte	.LEHE13-.LEHB13
	.4byte	.L116-.LFB3352
	.byte	0
	.4byte	.LEHB14-.LFB3352
	.4byte	.LEHE14-.LEHB14
	.4byte	.L115-.LFB3352
	.byte	0
	.4byte	.LEHB15-.LFB3352
	.4byte	.LEHE15-.LEHB15
	.4byte	.L118-.LFB3352
	.byte	0
	.4byte	.LEHB16-.LFB3352
	.4byte	.LEHE16-.LEHB16
	.4byte	.L117-.LFB3352
	.byte	0
	.4byte	.LEHB17-.LFB3352
	.4byte	.LEHE17-.LEHB17
	.4byte	.L120-.LFB3352
	.byte	0
	.4byte	.LEHB18-.LFB3352
	.4byte	.LEHE18-.LEHB18
	.4byte	.L119-.LFB3352
	.byte	0
	.4byte	.LEHB19-.LFB3352
	.4byte	.LEHE19-.LEHB19
	.4byte	.L123-.LFB3352
	.byte	0
	.4byte	.LEHB20-.LFB3352
	.4byte	.LEHE20-.LEHB20
	.4byte	.L121-.LFB3352
	.byte	0
	.4byte	.LEHB21-.LFB3352
	.4byte	.LEHE21-.LEHB21
	.4byte	.L122-.LFB3352
	.byte	0
	.4byte	.LEHB22-.LFB3352
	.4byte	.LEHE22-.LEHB22
	.4byte	.L126-.LFB3352
	.byte	0
	.4byte	.LEHB23-.LFB3352
	.4byte	.LEHE23-.LEHB23
	.4byte	.L124-.LFB3352
	.byte	0
	.4byte	.LEHB24-.LFB3352
	.4byte	.LEHE24-.LEHB24
	.4byte	.L125-.LFB3352
	.byte	0
	.4byte	.LEHB25-.LFB3352
	.4byte	.LEHE25-.LEHB25
	.4byte	.L127-.LFB3352
	.byte	0
	.4byte	.LEHB26-.LFB3352
	.4byte	.LEHE26-.LEHB26
	.4byte	0
	.byte	0
	.text
	.size	_Z8strassenRKSt6vectorIdSaIdEES3_i, .-_Z8strassenRKSt6vectorIdSaIdEES3_i
	.align	1
	.globl	_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i
	.type	_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i, @function
_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i:
.LFB3353:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA3353
	addi	sp,sp,-176
	.cfi_def_cfa_offset 176
	sd	s0,160(sp)
	sd	s2,144(sp)
	sd	s7,104(sp)
	sd	s8,96(sp)
	sd	ra,168(sp)
	sd	s1,152(sp)
	sd	s3,136(sp)
	sd	s4,128(sp)
	sd	s5,120(sp)
	sd	s6,112(sp)
	sd	s9,88(sp)
	sd	s10,80(sp)
	.cfi_offset 8, -16
	.cfi_offset 18, -32
	.cfi_offset 23, -72
	.cfi_offset 24, -80
	.cfi_offset 1, -8
	.cfi_offset 9, -24
	.cfi_offset 19, -40
	.cfi_offset 20, -48
	.cfi_offset 21, -56
	.cfi_offset 22, -64
	.cfi_offset 25, -88
	.cfi_offset 26, -96
	li	a5,1
	mv	s0,a3
	mv	s2,a0
	mv	s8,a1
	mv	s7,a2
	ble	a3,a5,.L186
	li	s5,1
.L187:
	slliw	s5,s5,1
	bgt	s0,s5,.L187
	mulw	s1,s5,s5
	slli	s1,s1,3
.L189:
	mv	a0,s1
.LEHB27:
	call	_Znwm@plt
.LEHE27:
	add	s4,a0,s1
	mv	a2,s1
	li	a1,0
	mv	s3,a0
	sd	a0,8(sp)
	sd	s4,24(sp)
	call	memset@plt
	mv	a0,s1
	mv	s6,s3
	sd	s4,16(sp)
	sd	zero,40(sp)
	sd	zero,48(sp)
.LEHB28:
	call	_Znwm@plt
.LEHE28:
	add	s9,a0,s1
	mv	a2,s1
	li	a1,0
	mv	s4,a0
	sd	a0,32(sp)
	sd	s9,48(sp)
	call	memset@plt
	sd	s9,40(sp)
	mv	a0,s4
	ble	s0,zero,.L190
	ld	a6,0(s8)
	ld	a7,0(s7)
	slli	a3,s0,3
	slli	t3,s5,3
	add	a6,a6,a3
	li	t1,0
.L191:
	sub	a5,a6,a3
	mv	a1,a0
	mv	a2,a7
	mv	a4,s6
.L192:
	fld	fa5,0(a5)
	addi	a1,a1,8
	addi	a5,a5,8
	fsd	fa5,0(a4)
	fld	fa5,0(a2)
	addi	a4,a4,8
	addi	a2,a2,8
	fsd	fa5,-8(a1)
	bne	a5,a6,.L192
	addiw	t1,t1,1
	add	s6,s6,t3
	add	a7,a7,a3
	add	a0,a0,t3
	add	a6,a6,a3
	bne	s0,t1,.L191
.L190:
	addi	s10,sp,56
	addi	s8,sp,32
	addi	s6,sp,8
	mv	a3,s5
	mv	a2,s8
	mv	a1,s6
	mv	a0,s10
.LEHB29:
	call	_Z8strassenRKSt6vectorIdSaIdEES3_i
.LEHE29:
	mulw	s7,s0,s0
	sd	zero,0(s2)
	sd	zero,8(s2)
	sd	zero,16(s2)
	beq	s7,zero,.L193
	slli	s9,s7,3
	mv	a0,s9
.LEHB30:
	call	_Znwm@plt
.LEHE30:
	add	s8,a0,s9
	sd	a0,0(s2)
	sd	zero,0(a0)
	sd	s8,16(s2)
	li	a5,1
	mv	s6,a0
	addi	a0,a0,8
	beq	s7,a5,.L203
	beq	s8,a0,.L194
	addi	a2,s9,-8
	li	a1,0
	call	memset@plt
.L194:
	sd	s8,8(s2)
	ld	a0,56(sp)
	ble	s0,zero,.L196
	slli	a7,s0,3
	mv	a2,s6
	slli	s5,s5,3
	add	a3,a0,a7
	li	a6,0
.L197:
	sub	a5,a3,a7
	mv	a4,a2
.L198:
	fld	fa5,0(a5)
	addi	a5,a5,8
	addi	a4,a4,8
	fsd	fa5,-8(a4)
	bne	a3,a5,.L198
	addiw	a6,a6,1
	add	a2,a2,a7
	add	a3,a3,s5
	bne	s0,a6,.L197
.L196:
	beq	a0,zero,.L199
	ld	a1,72(sp)
	sub	a1,a1,a0
	call	_ZdlPvm@plt
.L199:
	mv	a1,s1
	mv	a0,s4
	call	_ZdlPvm@plt
	mv	a0,s3
	mv	a1,s1
	call	_ZdlPvm@plt
	ld	ra,168(sp)
	.cfi_remember_state
	.cfi_restore 1
	ld	s0,160(sp)
	.cfi_restore 8
	ld	s1,152(sp)
	.cfi_restore 9
	ld	s3,136(sp)
	.cfi_restore 19
	ld	s4,128(sp)
	.cfi_restore 20
	ld	s5,120(sp)
	.cfi_restore 21
	ld	s6,112(sp)
	.cfi_restore 22
	ld	s7,104(sp)
	.cfi_restore 23
	ld	s8,96(sp)
	.cfi_restore 24
	ld	s9,88(sp)
	.cfi_restore 25
	ld	s10,80(sp)
	.cfi_restore 26
	mv	a0,s2
	ld	s2,144(sp)
	.cfi_restore 18
	addi	sp,sp,176
	.cfi_def_cfa_offset 0
	jr	ra
.L193:
	.cfi_restore_state
	sd	zero,0(s2)
	sd	zero,16(s2)
	li	s6,0
	li	s8,0
	j	.L194
.L203:
	mv	s8,a0
	j	.L194
.L186:
	li	s1,8
	li	s5,1
	j	.L189
.L205:
	mv	s0,a0
	j	.L201
.L204:
	mv	s0,a0
	addi	s6,sp,8
	j	.L202
.L206:
	mv	s0,a0
	mv	a0,s10
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L201:
	mv	a0,s8
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L202:
	mv	a0,s6
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mv	a0,s0
.LEHB31:
	call	_Unwind_Resume@plt
.LEHE31:
	.cfi_endproc
.LFE3353:
	.section	.gcc_except_table
.LLSDA3353:
	.byte	0xff
	.byte	0xff
	.byte	0x3
	.byte	0x41
	.4byte	.LEHB27-.LFB3353
	.4byte	.LEHE27-.LEHB27
	.4byte	0
	.byte	0
	.4byte	.LEHB28-.LFB3353
	.4byte	.LEHE28-.LEHB28
	.4byte	.L204-.LFB3353
	.byte	0
	.4byte	.LEHB29-.LFB3353
	.4byte	.LEHE29-.LEHB29
	.4byte	.L205-.LFB3353
	.byte	0
	.4byte	.LEHB30-.LFB3353
	.4byte	.LEHE30-.LEHB30
	.4byte	.L206-.LFB3353
	.byte	0
	.4byte	.LEHB31-.LFB3353
	.4byte	.LEHE31-.LEHB31
	.4byte	0
	.byte	0
	.text
	.size	_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i, .-_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i
	.section	.text._ZNSt6localeC2I12DecimalCommaEERKS_PT_,"axG",@progbits,_ZNSt6localeC5I12DecimalCommaEERKS_PT_,comdat
	.align	1
	.weak	_ZNSt6localeC2I12DecimalCommaEERKS_PT_
	.type	_ZNSt6localeC2I12DecimalCommaEERKS_PT_, @function
_ZNSt6localeC2I12DecimalCommaEERKS_PT_:
.LFB3736:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA3736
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
.LEHB32:
	call	_Znwm@plt
.LEHE32:
	ld	a1,0(s1)
	li	a2,1
	mv	s1,a0
.LEHB33:
	call	_ZNSt6locale5_ImplC1ERKS0_m@plt
.LEHE33:
	sd	s1,0(s0)
	mv	a2,s2
	la	a1,_ZNSt7__cxx118numpunctIcE2idE
	mv	a0,s1
.LEHB34:
	call	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE@plt
.LEHE34:
	ld	a5,0(s0)
	ld	a5,32(a5)
	ld	a0,0(a5)
	beq	a0,zero,.L217
	call	_ZdaPv@plt
	ld	a5,0(s0)
	ld	a5,32(a5)
.L217:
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
.L224:
	.cfi_restore_state
	mv	s0,a0
	li	a1,40
	mv	a0,s1
	call	_ZdlPvm@plt
	mv	a0,s0
.LEHB35:
	call	_Unwind_Resume@plt
.LEHE35:
.L225:
	call	__cxa_begin_catch@plt
	la	a5,__libc_single_threaded
	lbu	a5,0(a5)
	ld	s0,0(s0)
	beq	a5,zero,.L220
	lw	a5,0(s0)
	addiw	a4,a5,-1
	sw	a4,0(s0)
.L221:
	li	a4,1
	bne	a5,a4,.L222
	mv	a0,s0
	call	_ZNSt6locale5_ImplD1Ev@plt
	li	a1,40
	mv	a0,s0
	call	_ZdlPvm@plt
.L222:
.LEHB36:
	call	__cxa_rethrow@plt
.LEHE36:
.L220:
	li	a1,-1
	mv	a0,s0
	call	_ZN9__gnu_cxx18__exchange_and_addEPVii@plt
	mv	a5,a0
	j	.L221
.L226:
	mv	s0,a0
	call	__cxa_end_catch@plt
	mv	a0,s0
.LEHB37:
	call	_Unwind_Resume@plt
.LEHE37:
	.cfi_endproc
.LFE3736:
	.section	.gcc_except_table
	.align	2
.LLSDA3736:
	.byte	0xff
	.byte	0x9b
	.byte	0x59
	.byte	0x3
	.byte	0x4e
	.4byte	.LEHB32-.LFB3736
	.4byte	.LEHE32-.LEHB32
	.4byte	0
	.byte	0
	.4byte	.LEHB33-.LFB3736
	.4byte	.LEHE33-.LEHB33
	.4byte	.L224-.LFB3736
	.byte	0
	.4byte	.LEHB34-.LFB3736
	.4byte	.LEHE34-.LEHB34
	.4byte	.L225-.LFB3736
	.byte	0x1
	.4byte	.LEHB35-.LFB3736
	.4byte	.LEHE35-.LEHB35
	.4byte	0
	.byte	0
	.4byte	.LEHB36-.LFB3736
	.4byte	.LEHE36-.LEHB36
	.4byte	.L226-.LFB3736
	.byte	0
	.4byte	.LEHB37-.LFB3736
	.4byte	.LEHE37-.LEHB37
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
	.section	.rodata.str1.8
	.align	3
.LC4:
	.string	"n;method;run;seconds;gflops;maxdiff\n"
	.align	3
.LC7:
	.string	"strassen"
	.align	3
.LC8:
	.string	"naive"
	.section	.text.startup,"ax",@progbits
	.align	1
	.globl	main
	.type	main, @function
main:
.LFB3354:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA3354
	addi	sp,sp,-336
	.cfi_def_cfa_offset 336
	sd	ra,328(sp)
	sd	s0,320(sp)
	sd	s1,312(sp)
	sd	s2,304(sp)
	sd	s3,296(sp)
	sd	s4,288(sp)
	sd	s5,280(sp)
	sd	s6,272(sp)
	sd	s7,264(sp)
	sd	s8,256(sp)
	sd	s9,248(sp)
	sd	s10,240(sp)
	sd	s11,232(sp)
	fsd	fs0,216(sp)
	fsd	fs1,208(sp)
	fsd	fs2,200(sp)
	fsd	fs3,192(sp)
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
	.cfi_offset 51, -144
.LEHB38:
	call	_ZNSt6locale7classicEv@plt
	mv	s1,a0
	li	a0,24
	call	_Znwm@plt
.LEHE38:
	li	a1,0
	mv	s0,a0
.LEHB39:
	call	_ZNSt7__cxx118numpunctIcEC2Em@plt
.LEHE39:
	addi	a5,sp,144
	mv	a1,s1
	mv	a0,a5
	sd	a5,56(sp)
	mv	s1,a5
	lla	a5,_ZTV12DecimalComma+16
	mv	a2,s0
	sd	a5,0(s0)
.LEHB40:
	call	_ZNSt6localeC1I12DecimalCommaEERKS_PT_
.LEHE40:
	addi	s8,sp,168
	la	a1,_ZSt4cout
	mv	a2,s1
	addi	a1,a1,8
	mv	a0,s8
.LEHB41:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5imbueERKSt6locale@plt
.LEHE41:
	mv	a0,s8
	call	_ZNSt6localeD1Ev@plt
	mv	a0,s1
	call	_ZNSt6localeD1Ev@plt
	lla	a1,.LC4
	la	a0,_ZSt4cout
.LEHB42:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@plt
	ld	a3,0(a0)
	li	a5,1
	slli	a4,a5,40
	slli	a5,a5,42
	ld	a3,-24(a3)
	addi	a5,a5,512
	sd	a5,88(sp)
	addi	a5,sp,80
	sd	a5,32(sp)
	fld	fs2,.LC5,a5
	fld	fs1,.LC6,a5
	add	a0,a0,a3
	addi	a4,a4,128
	li	a3,17
	addi	a5,sp,74
	sd	a3,8(a0)
	sd	a4,80(sp)
	addi	s6,sp,96
	addi	s7,sp,120
	sd	a5,24(sp)
.L269:
	ld	a5,32(sp)
	sd	zero,104(sp)
	sd	zero,112(sp)
	lw	s3,0(a5)
	mulw	s0,s3,s3
	beq	s0,zero,.L308
	slli	s1,s0,3
	mv	a0,s1
	sd	s1,40(sp)
	call	_Znwm@plt
.LEHE42:
	add	s1,a0,s1
	sd	a0,96(sp)
	sd	zero,0(a0)
	sd	s1,112(sp)
	li	a5,1
	mv	s11,a0
	addi	a0,a0,8
	beq	s0,a5,.L235
	beq	a0,s1,.L307
	ld	a5,40(sp)
	li	a1,0
	addi	a2,a5,-8
	call	memset@plt
.L307:
	sd	s1,104(sp)
	sd	zero,128(sp)
	sd	zero,136(sp)
.L238:
	ld	s2,40(sp)
	mv	a0,s2
.LEHB43:
	call	_Znwm@plt
.LEHE43:
	mv	a3,s2
	add	s2,a0,s2
	sd	a0,48(sp)
	sd	a0,120(sp)
	sd	zero,0(a0)
	sd	s2,136(sp)
	li	a5,1
	addi	a0,a0,8
	beq	s0,a5,.L276
	beq	s2,a0,.L239
	addi	a2,a3,-8
	li	a1,0
	call	memset@plt
.L239:
	ld	s0,48(sp)
	sd	s2,128(sp)
	mv	s2,s11
.L241:
	call	rand@plt
	fcvt.d.w	fa5,a0
	addi	s2,s2,8
	addi	s0,s0,8
	fdiv.d	fa5,fa5,fs2
	fsd	fa5,-8(s2)
	call	rand@plt
	fcvt.d.w	fa5,a0
	fdiv.d	fa5,fa5,fs2
	fsd	fa5,-8(s0)
	bne	s2,s1,.L241
.L234:
	ld	a0,56(sp)
	mv	a3,s3
	mv	a2,s7
	mv	a1,s6
.LEHB44:
	call	_Z5naiveRKSt6vectorIdSaIdEES3_i
.LEHE44:
	addi	a5,sp,75
	sd	a5,8(sp)
	addi	a5,sp,76
	li	s5,0
	sd	a5,16(sp)
.L242:
	lla	s4,.LC8
	beq	s5,zero,.L265
	lla	s4,.LC7
.L265:
	addi	a5,sp,79
	li	s2,1
	addi	s10,sp,77
	addi	s9,sp,78
	sd	a5,0(sp)
.L262:
	call	_ZNSt6chrono3_V212steady_clock3nowEv@plt
	mv	s0,a0
	mv	a3,s3
	mv	a2,s7
	mv	a1,s6
	mv	a0,s8
	beq	s5,zero,.L243
.LEHB45:
	call	_Z17multiply_strassenRKSt6vectorIdSaIdEES3_i
.LEHE45:
.L244:
	call	_ZNSt6chrono3_V212steady_clock3nowEv@plt
	ld	a5,176(sp)
	ld	s1,168(sp)
	sub	a0,a0,s0
	fcvt.d.l	fs3,a0
	sub	a1,a5,s1
	srai	a1,a1,3
	fdiv.d	fs3,fs3,fs1
	beq	s1,a5,.L278
	ld	a3,144(sp)
	fmv.d.x	fs0,zero
	mv	a4,s1
	li	a5,0
.L248:
	fld	fa5,0(a4)
	fld	fa4,0(a3)
	fsub.d	fa5,fa5,fa4
	fabs.d	fa5,fa5
	fgt.d	a2,fa5,fs0
	beq	a2,zero,.L246
	fmv.d	fs0,fa5
.L246:
	addi	a5,a5,1
	addi	a4,a4,8
	addi	a3,a3,8
	bltu	a5,a1,.L248
.L245:
	mv	a1,s3
	la	a0,_ZSt4cout
.LEHB46:
	call	_ZNSolsEi@plt
	ld	a5,0(a0)
	li	a4,59
	sb	a4,74(sp)
	ld	a5,-24(a5)
	mv	s0,a0
	add	a5,a0,a5
	ld	a5,16(a5)
	beq	a5,zero,.L249
	ld	a1,24(sp)
	li	a2,1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt
	mv	s0,a0
.L250:
	mv	a0,s4
	call	strlen@plt
	mv	a2,a0
	mv	a1,s4
	mv	a0,s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt
	ld	a5,0(s0)
	li	a4,59
	sb	a4,75(sp)
	ld	a5,-24(a5)
	add	a5,s0,a5
	ld	a5,16(a5)
	beq	a5,zero,.L251
	ld	a1,8(sp)
	li	a2,1
	mv	a0,s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt
	mv	s0,a0
.L252:
	mv	a1,s2
	mv	a0,s0
	call	_ZNSolsEi@plt
	ld	a5,0(a0)
	li	a4,59
	sb	a4,76(sp)
	ld	a5,-24(a5)
	mv	s0,a0
	add	a5,a0,a5
	ld	a5,16(a5)
	beq	a5,zero,.L253
	ld	a1,16(sp)
	li	a2,1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt
	mv	s0,a0
.L254:
	fmv.d	fa0,fs3
	mv	a0,s0
	call	_ZNSo9_M_insertIdEERSoT_@plt
	ld	a5,0(a0)
	li	a4,59
	sb	a4,77(sp)
	ld	a5,-24(a5)
	mv	s0,a0
	add	a5,a0,a5
	ld	a5,16(a5)
	beq	a5,zero,.L255
	li	a2,1
	mv	a1,s10
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt
	mv	s0,a0
.L256:
	fcvt.d.w	fa5,s3
	mv	a0,s0
	fadd.d	fa0,fa5,fa5
	fmul.d	fa0,fa0,fa5
	fmul.d	fa0,fa0,fa5
	fdiv.d	fa0,fa0,fs3
	fdiv.d	fa0,fa0,fs1
	call	_ZNSo9_M_insertIdEERSoT_@plt
	ld	a5,0(a0)
	li	a4,59
	sb	a4,78(sp)
	ld	a5,-24(a5)
	mv	s0,a0
	add	a5,a0,a5
	ld	a5,16(a5)
	beq	a5,zero,.L257
	li	a2,1
	mv	a1,s9
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt
	mv	s0,a0
.L258:
	fmv.d	fa0,fs0
	mv	a0,s0
	call	_ZNSo9_M_insertIdEERSoT_@plt
	ld	a4,0(a0)
	li	a3,10
	sb	a3,79(sp)
	ld	a4,-24(a4)
	add	a5,a0,a4
	ld	a5,16(a5)
	beq	a5,zero,.L259
	ld	a1,0(sp)
	li	a2,1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@plt
.L260:
	beq	s1,zero,.L261
	ld	a1,184(sp)
	mv	a0,s1
	sub	a1,a1,s1
	call	_ZdlPvm@plt
.L261:
	addiw	s2,s2,1
	li	a5,6
	bne	s2,a5,.L262
	bne	s5,zero,.L263
	li	s5,1
	j	.L242
.L259:
	li	a1,10
	call	_ZNSo3putEc@plt
	j	.L260
.L257:
	li	a1,59
	call	_ZNSo3putEc@plt
	j	.L258
.L255:
	li	a1,59
	call	_ZNSo3putEc@plt
	j	.L256
.L253:
	li	a1,59
	call	_ZNSo3putEc@plt
	j	.L254
.L251:
	li	a1,59
	mv	a0,s0
	call	_ZNSo3putEc@plt
	j	.L252
.L249:
	li	a1,59
	call	_ZNSo3putEc@plt
.LEHE46:
	j	.L250
.L243:
.LEHB47:
	call	_Z5naiveRKSt6vectorIdSaIdEES3_i
.LEHE47:
	j	.L244
.L278:
	fmv.d.x	fs0,zero
	j	.L245
.L263:
	ld	a0,144(sp)
	beq	a0,zero,.L266
	ld	a1,160(sp)
	sub	a1,a1,a0
	call	_ZdlPvm@plt
.L266:
	ld	a5,48(sp)
	beq	a5,zero,.L267
	ld	a1,40(sp)
	mv	a0,a5
	call	_ZdlPvm@plt
.L267:
	beq	s11,zero,.L268
	ld	a1,40(sp)
	mv	a0,s11
	call	_ZdlPvm@plt
.L268:
	ld	a5,32(sp)
	addi	a5,a5,4
	sd	a5,32(sp)
	bne	s6,a5,.L269
	ld	ra,328(sp)
	.cfi_remember_state
	.cfi_restore 1
	ld	s0,320(sp)
	.cfi_restore 8
	ld	s1,312(sp)
	.cfi_restore 9
	ld	s2,304(sp)
	.cfi_restore 18
	ld	s3,296(sp)
	.cfi_restore 19
	ld	s4,288(sp)
	.cfi_restore 20
	ld	s5,280(sp)
	.cfi_restore 21
	ld	s6,272(sp)
	.cfi_restore 22
	ld	s7,264(sp)
	.cfi_restore 23
	ld	s8,256(sp)
	.cfi_restore 24
	ld	s9,248(sp)
	.cfi_restore 25
	ld	s10,240(sp)
	.cfi_restore 26
	ld	s11,232(sp)
	.cfi_restore 27
	fld	fs0,216(sp)
	.cfi_restore 40
	fld	fs1,208(sp)
	.cfi_restore 41
	fld	fs2,200(sp)
	.cfi_restore 50
	fld	fs3,192(sp)
	.cfi_restore 51
	li	a0,0
	addi	sp,sp,336
	.cfi_def_cfa_offset 0
	jr	ra
.L308:
	.cfi_restore_state
	sd	zero,96(sp)
	sd	zero,120(sp)
	sd	zero,136(sp)
	sd	zero,128(sp)
	sd	zero,40(sp)
	sd	zero,48(sp)
	li	s11,0
	j	.L234
.L235:
	sd	a0,104(sp)
	sd	zero,128(sp)
	sd	zero,136(sp)
	j	.L238
.L276:
	mv	s2,a0
	j	.L239
.L284:
	mv	s1,a0
	li	a1,24
	mv	a0,s0
	call	_ZdlPvm@plt
	mv	a0,s1
.LEHB48:
	call	_Unwind_Resume@plt
.L283:
	mv	s0,a0
	mv	a0,s8
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L273:
	ld	a0,56(sp)
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L274:
	mv	a0,s7
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
.L275:
	mv	a0,s6
	call	_ZNSt12_Vector_baseIdSaIdEED2Ev
	mv	a0,s0
	call	_Unwind_Resume@plt
.L279:
	mv	s0,a0
	ld	a0,56(sp)
	call	_ZNSt6localeD1Ev@plt
	mv	a0,s0
	call	_Unwind_Resume@plt
.LEHE48:
.L280:
	mv	s0,a0
	j	.L275
.L282:
	mv	s0,a0
	j	.L273
.L281:
	mv	s0,a0
	j	.L274
	.cfi_endproc
.LFE3354:
	.section	.gcc_except_table
.LLSDA3354:
	.byte	0xff
	.byte	0xff
	.byte	0x3
	.byte	0x8f,0x1
	.4byte	.LEHB38-.LFB3354
	.4byte	.LEHE38-.LEHB38
	.4byte	0
	.byte	0
	.4byte	.LEHB39-.LFB3354
	.4byte	.LEHE39-.LEHB39
	.4byte	.L284-.LFB3354
	.byte	0
	.4byte	.LEHB40-.LFB3354
	.4byte	.LEHE40-.LEHB40
	.4byte	0
	.byte	0
	.4byte	.LEHB41-.LFB3354
	.4byte	.LEHE41-.LEHB41
	.4byte	.L279-.LFB3354
	.byte	0
	.4byte	.LEHB42-.LFB3354
	.4byte	.LEHE42-.LEHB42
	.4byte	0
	.byte	0
	.4byte	.LEHB43-.LFB3354
	.4byte	.LEHE43-.LEHB43
	.4byte	.L280-.LFB3354
	.byte	0
	.4byte	.LEHB44-.LFB3354
	.4byte	.LEHE44-.LEHB44
	.4byte	.L281-.LFB3354
	.byte	0
	.4byte	.LEHB45-.LFB3354
	.4byte	.LEHE45-.LEHB45
	.4byte	.L282-.LFB3354
	.byte	0
	.4byte	.LEHB46-.LFB3354
	.4byte	.LEHE46-.LEHB46
	.4byte	.L283-.LFB3354
	.byte	0
	.4byte	.LEHB47-.LFB3354
	.4byte	.LEHE47-.LEHB47
	.4byte	.L282-.LFB3354
	.byte	0
	.4byte	.LEHB48-.LFB3354
	.4byte	.LEHE48-.LEHB48
	.4byte	0
	.byte	0
	.section	.text.startup
	.size	main, .-main
	.align	1
	.type	_GLOBAL__sub_I__Z5naiveRKSt6vectorIdSaIdEES3_i, @function
_GLOBAL__sub_I__Z5naiveRKSt6vectorIdSaIdEES3_i:
.LFB4176:
	.cfi_startproc
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	sd	s0,0(sp)
	.cfi_offset 8, -16
	lla	s0,.LANCHOR0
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
.LFE4176:
	.size	_GLOBAL__sub_I__Z5naiveRKSt6vectorIdSaIdEES3_i, .-_GLOBAL__sub_I__Z5naiveRKSt6vectorIdSaIdEES3_i
	.section	.init_array,"aw"
	.align	3
	.dword	_GLOBAL__sub_I__Z5naiveRKSt6vectorIdSaIdEES3_i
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
.LC2:
	.word	0
	.word	1072693248
	.align	3
.LC3:
	.word	0
	.word	-1074790400
	.align	3
.LC5:
	.word	-4194304
	.word	1105199103
	.align	3
.LC6:
	.word	0
	.word	1104006501
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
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

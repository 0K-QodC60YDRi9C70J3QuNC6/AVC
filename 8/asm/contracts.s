# g++ -std=c++23 -O2 contracts/half.cpp
plain:
	endbr64
	mov	eax, edi
	shr	eax, 31
	add	eax, edi
	sar	eax
	ret
half:
	endbr64
	mov	eax, edi
	sar	eax
	ret
main:
	endbr64
	sub	rsp, 24
	mov	DWORD PTR 12[rsp], -1
	mov	edx, DWORD PTR 12[rsp]
	cmp	edi, 1
	jg	.L8
	sar	edx
	lea	rsi, .LC1[rip]
	mov	edi, 2
	xor	eax, eax
	mov	ecx, edx
	call	__printf_chk@PLT
.L6:
	xor	eax, eax
	add	rsp, 24
	ret
.L8:
	mov	eax, edx
	mov	ecx, 2
	mov	edi, 2
	cdq
	lea	rsi, .LC0[rip]
	idiv	ecx
	mov	edx, eax
	xor	eax, eax
	call	__printf_chk@PLT
	jmp	.L6

# gcc -std=c17 -O2 contracts/switch.c
checked:
	endbr64
	mov	eax, 11
	test	edi, edi
	je	.L1
	cmp	edi, 1
	mov	eax, 22
	mov	edx, -1
	cmovne	eax, edx
.L1:
	ret
unchecked:
	endbr64
	cmp	edi, 1
	sbb	eax, eax
	and	eax, -11
	add	eax, 22
	ret

# gcc -std=c17 -O2 contracts/aligned.c
store:
	endbr64
	mov	DWORD PTR [rdi], 42
	ret
promised:
	endbr64
	jmp	store

# gcc -std=c17 -O0 ub/overflow.c
f:
	endbr64
	push	rbp
	mov	rbp, rsp
	mov	DWORD PTR -4[rbp], edi
	mov	eax, 1
	pop	rbp
	ret

# gcc -std=c17 -O2 ub/overflow.c
f:
	endbr64
	mov	eax, 1
	ret
main:
	endbr64
	sub	rsp, 8
	mov	edx, 1
	mov	edi, 2
	xor	eax, eax
	lea	rsi, .LC0[rip]
	call	__printf_chk@PLT
	xor	eax, eax
	add	rsp, 8
	ret

# gcc -std=c17 -O0 ub/negative.c
g:
	endbr64
	push	rbp
	mov	rbp, rsp
	mov	DWORD PTR -4[rbp], edi
	mov	eax, DWORD PTR -4[rbp]
	sal	eax, 8
	pop	rbp
	ret

# gcc -std=c17 -O2 ub/negative.c
g:
	endbr64
	mov	eax, edi
	sal	eax, 8
	ret
main:
	endbr64
	sub	rsp, 8
	mov	edx, -256
	mov	edi, 2
	xor	eax, eax
	lea	rsi, .LC0[rip]
	call	__printf_chk@PLT
	xor	eax, eax
	add	rsp, 8
	ret

# gcc -std=c17 -O0 ub/width.c
h:
	endbr64
	push	rbp
	mov	rbp, rsp
	mov	QWORD PTR -8[rbp], rdi
	mov	eax, 0
	pop	rbp
	ret

# gcc -std=c17 -O2 ub/width.c
h:
	endbr64
	xor	eax, eax
	ret
main:
	endbr64
	sub	rsp, 8
	xor	edx, edx
	lea	rsi, .LC0[rip]
	xor	eax, eax
	mov	edi, 2
	call	__printf_chk@PLT
	xor	eax, eax
	add	rsp, 8
	ret

# gcc -std=c17 -O0 ub/null.c
read_first:
	endbr64
	push	rbp
	mov	rbp, rsp
	mov	QWORD PTR -24[rbp], rdi
	mov	rax, QWORD PTR -24[rbp]
	mov	eax, DWORD PTR [rax]
	mov	DWORD PTR -4[rbp], eax
	cmp	QWORD PTR -24[rbp], 0
	jne	.L2
	mov	eax, -1
	jmp	.L3
.L2:
	mov	eax, DWORD PTR -4[rbp]
.L3:
	pop	rbp
	ret

# gcc -std=c17 -O2 ub/null.c
read_first:
	endbr64
	mov	eax, DWORD PTR [rdi]
	ret
main:
	endbr64
	mov	eax, DWORD PTR ds:0
	ud2

# gcc -std=c17 -O0 ub/bounds.c
contains:
	endbr64
	push	rbp
	mov	rbp, rsp
	mov	DWORD PTR -20[rbp], edi
	mov	DWORD PTR -4[rbp], 0
	jmp	.L2
.L5:
	mov	eax, DWORD PTR -4[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, elements[rip]
	mov	eax, DWORD PTR [rdx+rax]
	cmp	DWORD PTR -20[rbp], eax
	jne	.L3
	mov	eax, 1
	jmp	.L4
.L3:
	add	DWORD PTR -4[rbp], 1
.L2:
	cmp	DWORD PTR -4[rbp], 10
	jle	.L5
	mov	eax, 0
.L4:
	pop	rbp
	ret

# gcc -std=c17 -O2 ub/bounds.c
contains:
	endbr64
	mov	eax, 1
	ret
main:
	endbr64
	sub	rsp, 8
	mov	edx, 1
	mov	edi, 2
	xor	eax, eax
	lea	rsi, .LC0[rip]
	call	__printf_chk@PLT
	xor	eax, eax
	add	rsp, 8
	ret

# gcc -std=c17 -O0 ub/alias.c
foo:
	endbr64
	push	rbp
	mov	rbp, rsp
	mov	QWORD PTR -8[rbp], rdi
	mov	QWORD PTR -16[rbp], rsi
	mov	rax, QWORD PTR -8[rbp]
	mov	DWORD PTR [rax], 5
	mov	rax, QWORD PTR -16[rbp]
	mov	WORD PTR [rax], 10
	mov	rax, QWORD PTR -8[rbp]
	mov	eax, DWORD PTR [rax]
	pop	rbp
	ret

# gcc -std=c17 -O2 ub/alias.c
foo:
	endbr64
	mov	eax, 10
	mov	DWORD PTR [rdi], 5
	mov	WORD PTR [rsi], ax
	mov	eax, 5
	ret
main:
	endbr64
	sub	rsp, 8
	mov	edx, 5
	mov	edi, 2
	xor	eax, eax
	lea	rsi, .LC0[rip]
	call	__printf_chk@PLT
	xor	eax, eax
	add	rsp, 8
	ret

# gcc -std=c17 -O0 ub/local.c
read_local:
	endbr64
	push	rbp
	mov	rbp, rsp
	mov	eax, DWORD PTR -4[rbp]
	pop	rbp
	ret

# gcc -std=c17 -O2 ub/local.c
read_local:
	endbr64
	xor	eax, eax
	ret
main:
	endbr64
	sub	rsp, 8
	xor	edx, edx
	lea	rsi, .LC0[rip]
	xor	eax, eax
	mov	edi, 2
	call	__printf_chk@PLT
	xor	eax, eax
	add	rsp, 8
	ret

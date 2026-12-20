# gcc -std=c17 -O0 memory/heap.c
main:
	endbr64
	push	rbp
	mov	rbp, rsp
	sub	rsp, 16
	mov	edi, 16
	call	malloc@PLT
	mov	QWORD PTR -8[rbp], rax
	cmp	QWORD PTR -8[rbp], 0
	jne	.L2
	mov	eax, 2
	jmp	.L3
.L2:
	mov	rax, QWORD PTR -8[rbp]
	add	rax, 24
	mov	BYTE PTR [rax], 7
	mov	rax, QWORD PTR -8[rbp]
	mov	rdi, rax
	call	free@PLT
	mov	eax, 0
.L3:
	leave
	ret

# gcc -std=c17 -O1 memory/heap.c
main:
	endbr64
	mov	eax, 0
	ret

# gcc -std=c17 -O1 memory/stack.c
main:
	endbr64
	mov	eax, 0
	ret

# gcc -std=c17 -O1 memory/leak.c
main:
	endbr64
	mov	eax, 0
	ret
# clang -O1 -fsanitize=memory memory/uninit.c
main:
	xor	eax, eax
	ret
.Lfunc_end0:

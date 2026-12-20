# gcc -std=c17 -O2 inline.c
plain_sum:
	endbr64
	lea	rax, [rdi+rsi]
	ret
asm_sum:
	endbr64
	mov	rax, rdi
	add rax, rsi
	ret
intrinsic_sum:
	endbr64
	sub	rsp, 24
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 8[rsp], rax
	lea	rax, [rdi+rsi]
	mov	QWORD PTR [rsp], rax
	mov	rdx, QWORD PTR 8[rsp]
	sub	rdx, QWORD PTR fs:40
	jne	.L24
	add	rsp, 24
	ret
.L24:
	call	__stack_chk_fail@PLT
plain_const:
	endbr64
	mov	eax, 42
	ret
asm_const:
	endbr64
	mov	edx, 25
	mov	eax, 17
	add rax, rdx
	ret
intrinsic_const:
	endbr64
	sub	rsp, 24
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 8[rsp], rax
	xor	eax, eax
	mov	QWORD PTR [rsp], 42
	mov	rax, QWORD PTR 8[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L30
	mov	eax, 42
	add	rsp, 24
	ret
.L30:
	call	__stack_chk_fail@PLT
empty:
	endbr64
	test	edi, edi
	je	.L2
	xor	eax, eax
	test	dil, 1
	je	.L3
	mov	eax, 1
	cmp	edi, 1
	je	.L2
.L3:
	add	eax, 2
	cmp	edi, eax
	jne	.L3
.L2:
	xor	eax, eax
	ret
dependent:
	endbr64
	test	edi, edi
	je	.L17
	xor	edx, edx
	xor	eax, eax
	lea	rcx, next[rip]
.L16:
	add	edx, 1
	mov	eax, DWORD PTR [rcx+rax*4]
	cmp	edi, edx
	jne	.L16
	ret
.L17:
	xor	eax, eax
	ret
plain_pair:
	endbr64
	rdtsc
	mov	esi, eax
	mov	ecx, edx
	rdtsc
	sal	rdx, 32
	mov	eax, eax
	sal	rcx, 32
	or	rdx, rax
	or	rcx, rsi
	mov	rax, rdx
	sub	rax, rcx
	ret
volatile_pair:
	endbr64
	rdtsc
	mov	ecx, edx
	mov	esi, eax
	rdtsc
	sal	rdx, 32
	mov	eax, eax
	sal	rcx, 32
	or	rdx, rax
	or	rcx, rsi
	mov	rax, rdx
	sub	rax, rcx
	ret
without_memory:
	endbr64
	rdtsc
	xor	eax, eax
	ret
with_memory:
	endbr64
	mov	ecx, DWORD PTR [rdi]
	rdtsc
	mov	eax, DWORD PTR [rdi]
	sub	eax, ecx
	ret

# clang -std=c17 -O2 inline.c
plain_pair:
	xor	eax, eax
	ret
.Lfunc_end6:
volatile_pair:
	rdtsc
	mov	ecx, edx
	mov	esi, eax
	rdtsc
	mov	eax, eax
	sub	rax, rsi
	sub	edx, ecx
	shl	rdx, 32
	add	rax, rdx
	ret
.Lfunc_end7:
without_memory:
	mov	ecx, dword ptr [rdi]
	rdtsc
	mov	eax, dword ptr [rdi]
	sub	eax, ecx
	ret
.Lfunc_end8:
with_memory:
	mov	ecx, dword ptr [rdi]
	rdtsc
	mov	eax, dword ptr [rdi]
	sub	eax, ecx
	ret
.Lfunc_end9:

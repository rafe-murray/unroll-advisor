movq	(%rbx), %rdi
vmovss	-12(%r14,%r15,4), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovss	-8(%r14,%r15,4), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovss	-4(%r14,%r15,4), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovss	(%r14,%r15,4), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addq	$4, %r15
addl	$4, %r12d
cmpq	$2160, %r15
je	LBB0_46
movl	%r12d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-64(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r15d, %eax
jne	LBB0_45
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_45

movq	(%r13), %rdi
movq	-64(%rbp), %r12
vmovss	-12(%r12,%rbx,4), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovss	-8(%r12,%rbx,4), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovss	-4(%r12,%rbx,4), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovss	(%r12,%rbx,4), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %rbx
addl	$8, %r15d
movl	-104(%rbp), %eax
addl	$8, %eax
cmpq	$2160, %rbx
je	LBB0_48
movl	%eax, -104(%rbp)
movl	%eax, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-80(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%ebx, %eax
jne	LBB0_45
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
movl	%r15d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-88(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
movq	%rax, -96(%rbp)
movq	(%r13), %rdi
movq	-64(%rbp), %r12
vmovss	-28(%r12,%rbx,4), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovss	-24(%r12,%rbx,4), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovss	-20(%r12,%rbx,4), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovss	-16(%r12,%rbx,4), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
cmpl	%ebx, -96(%rbp)
jne	LBB0_47
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_47

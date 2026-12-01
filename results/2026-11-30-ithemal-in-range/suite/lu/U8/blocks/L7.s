movq	(%r14), %rdi
movq	-64(%rbp), %r15
vmovsd	-24(%r15,%rbx,8), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-16(%r15,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-8(%r15,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovq	(%r15,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %rbx
addl	$8, %r12d
movl	-52(%rbp), %eax
addl	$8, %eax
cmpq	$2000, %rbx
je	LBB0_70
movl	%eax, -52(%rbp)
movl	%eax, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-72(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%ebx, %eax
jne	LBB0_67
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movl	%r12d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-80(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
movq	%rax, -88(%rbp)
movq	(%r14), %rdi
movq	-64(%rbp), %r15
vmovsd	-56(%r15,%rbx,8), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-48(%r15,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-40(%r15,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-32(%r15,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
cmpl	%ebx, -88(%rbp)
jne	LBB0_69
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_69

movq	(%r12), %rdi
vmovss	-12(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovss	-8(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovss	-4(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovss	(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addq	$64, %rbx
movq	-160(%rbp), %rdx
addq	$16, %rdx
movq	-168(%rbp), %rcx
addq	$16, %rcx
movq	-80(%rbp), %rdi
addq	$16, %rdi
movq	-88(%rbp), %rsi
addq	$16, %rsi
cmpq	$8640, %rbx
je	LBB0_52
movq	%r12, %r14
movq	%rdx, -160(%rbp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, -152(%rbp)
movq	%rcx, -168(%rbp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, -144(%rbp)
movq	%rdi, -80(%rbp)
movq	%rdi, %rdx
mulxq	%rax, %r12, %r12
movq	%rsi, -88(%rbp)
movq	%rsi, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$4, %eax
addl	-64(%rbp), %eax
cmpl	%ebx, %eax
jne	LBB0_45
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %r12
leaq	(%r12,%r12,4), %r12
shlq	$4, %r12
addq	$-16, %r12
movq	(%r14), %rdi
vmovss	-60(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
leaq	L_.str.5(%rip), %r15
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovss	-56(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovss	-52(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovss	-48(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
addl	-64(%rbp), %r12d
cmpl	%ebx, %r12d
movq	%r14, %r12
jne	LBB0_47
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-144(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r15
shlq	$4, %r15
addq	$-32, %r15
movq	(%r12), %rdi
vmovss	-44(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovss	-40(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovss	-36(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovss	-32(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addl	-64(%rbp), %r15d
cmpl	%ebx, %r15d
jne	LBB0_49
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	-152(%rbp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r15
shlq	$4, %r15
addq	$-48, %r15
movq	(%r12), %rdi
vmovss	-28(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovss	-24(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovss	-20(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovss	-16(%r13,%rbx), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addl	-64(%rbp), %r15d
cmpl	%ebx, %r15d
jne	LBB0_51
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_51

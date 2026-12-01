movq	(%r14), %rdi
movq	-56(%rbp), %r13
movl	-12(%r13,%r15,4), %edx
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r14), %rdi
movl	-8(%r13,%r15,4), %edx
movq	%r12, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r14), %rdi
movl	-4(%r13,%r15,4), %edx
movq	%r12, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r14), %rdi
movl	(%r13,%r15,4), %edx
movq	%r12, %rsi
xorl	%eax, %eax
callq	_fprintf
addq	$8, %r15
addl	$8, %ebx
movl	-88(%rbp), %eax
addl	$8, %eax
cmpq	$2800, %r15
je	LBB0_25
movl	%eax, -88(%rbp)
movl	%eax, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-72(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r15d, %eax
jne	LBB0_22
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
movl	%ebx, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
movq	%rax, -80(%rbp)
movq	(%r14), %rdi
movq	-56(%rbp), %r13
movl	-28(%r13,%r15,4), %edx
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r14), %rdi
movl	-24(%r13,%r15,4), %edx
movq	%r12, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r14), %rdi
movl	-20(%r13,%r15,4), %edx
movq	%r12, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r14), %rdi
movl	-16(%r13,%r15,4), %edx
movq	%r12, %rsi
xorl	%eax, %eax
callq	_fprintf
cmpl	%r15d, -80(%rbp)
jne	LBB0_24
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_24

movq	(%r13), %rdi
vmovsd	-24(%rbx,%r12), %xmm0
leaq	L_.str.5(%rip), %r14
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-16(%rbx,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-8(%rbx,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	(%rbx,%r12), %xmm0
movq	%r14, %rsi
movb	$1, %al
callq	_fprintf
addq	$64, %r12
movl	-44(%rbp), %eax
addl	$-8, %eax
movl	-60(%rbp), %edx
addl	$8, %edx
movl	-64(%rbp), %esi
addl	$-8, %esi
movl	-56(%rbp), %r14d
addl	$8, %r14d
cmpq	$16056, %r12
movl	%eax, %ecx
je	LBB0_34
movl	%r14d, -56(%rbp)
movzwl	%r14w, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %eax
movl	%esi, -64(%rbp)
addw	%si, %ax
movl	%ecx, -44(%rbp)
jne	LBB0_31
movq	(%r13), %rsi
movl	$10, %edi
movl	%edx, %r14d
callq	_fputc
movl	%r14d, %edx
movl	-44(%rbp), %ecx
movl	%edx, -60(%rbp)
movzwl	%dx, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %r14d
addl	%ecx, %r14d
movq	(%r13), %rdi
vmovsd	-56(%rbx,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-48(%rbx,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-40(%rbx,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-32(%rbx,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
testw	%r14w, %r14w
jne	LBB0_33
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_33

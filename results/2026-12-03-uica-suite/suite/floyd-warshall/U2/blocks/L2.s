movq	___stderrp@GOTPCREL(%rip), %r13
movq	(%r13), %rdi
movl	-4(%r12,%r14,4), %edx
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r13), %rdi
movl	(%r12,%r14,4), %edx
movq	%rbx, %rsi
xorl	%eax, %eax
callq	_fprintf
addq	$2, %r14
addl	$2, %r15d
cmpq	$2800, %r14
je	LBB0_22
movl	%r15d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r14d, %eax
jne	LBB0_21
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_21

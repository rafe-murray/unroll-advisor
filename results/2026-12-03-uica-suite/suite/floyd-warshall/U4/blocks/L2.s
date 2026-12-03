movq	(%r15), %rdi
movl	-12(%r12,%rbx,4), %edx
movq	%r14, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r15), %rdi
movl	-8(%r12,%rbx,4), %edx
movq	%r14, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r15), %rdi
movl	-4(%r12,%rbx,4), %edx
movq	%r14, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r15), %rdi
movl	(%r12,%rbx,4), %edx
movq	%r14, %rsi
xorl	%eax, %eax
callq	_fprintf
addq	$4, %rbx
addl	$4, %r13d
cmpq	$2800, %rbx
je	LBB0_23
movl	%r13d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%ebx, %eax
jne	LBB0_22
movq	(%r15), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_22

movq	___stderrp@GOTPCREL(%rip), %r13
movq	(%r13), %rdi
vmovsd	-24(%rbx,%r12,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-16(%rbx,%r12,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-8(%rbx,%r12,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	(%rbx,%r12,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %r12
addl	$8, %r14d
movl	-64(%rbp), %eax
addl	$8, %eax
movl	%eax, -64(%rbp)
movl	%eax, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-56(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r12d, %eax
jne	LBB0_34
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	___stderrp@GOTPCREL(%rip), %r13
movq	(%r13), %rdi
vmovsd	-56(%rbx,%r12,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-48(%rbx,%r12,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-40(%rbx,%r12,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-32(%rbx,%r12,8), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
cmpq	$1296, %r12
je	LBB0_38
movl	%r14d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r12d, %eax
jne	LBB0_37
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_37

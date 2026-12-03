movq	___stderrp@GOTPCREL(%rip), %r12
movq	(%r12), %rdi
vmovsd	-24(%r14,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-16(%r14,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-8(%r14,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovq	(%r14,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addq	$8, %rbx
addl	$8, %r15d
movl	-44(%rbp), %eax
addl	$8, %eax
movl	%eax, -44(%rbp)
movl	%eax, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-56(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%ebx, %eax
jne	LBB0_45
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	___stderrp@GOTPCREL(%rip), %r12
movq	(%r12), %rdi
vmovsd	-56(%r14,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-48(%r14,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-40(%r14,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovq	-32(%r14,%rbx,8), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
cmpq	$1096, %rbx
je	LBB0_49
movl	%r15d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-80(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%ebx, %eax
jne	LBB0_48
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_48

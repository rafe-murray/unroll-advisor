movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-56(%rbp), %r12
vmovsd	-8(%r12,%r15,8), %xmm0
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovq	(%r12,%r15,8), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addq	$2, %r15
addl	$2, %r13d
cmpq	$160, %r15
je	LBB1_33
movl	%r13d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-48(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r15d, %eax
jne	LBB1_32
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB1_32

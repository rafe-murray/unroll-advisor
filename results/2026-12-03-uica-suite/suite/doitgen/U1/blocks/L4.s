movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovq	(%rbx,%r13,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
incq	%r13
incl	%r15d
cmpq	$160, %r13
je	LBB1_37
movl	%r15d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
leal	(%r12,%rax,4), %eax
cmpl	%r13d, %eax
jne	LBB1_36
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB1_36

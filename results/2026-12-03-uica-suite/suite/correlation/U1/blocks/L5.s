movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	(%r13,%r14,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
incq	%r14
incl	%ebx
cmpq	$1200, %r14
je	LBB0_45
movl	%ebx, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-56(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%r14d, %eax
jne	LBB0_44
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_44

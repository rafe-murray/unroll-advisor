movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-24(%rbx,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-16(%rbx,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-8(%rbx,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	(%rbx,%r12), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
addq	$32, %r12
movl	-80(%rbp), %ecx
addl	$-4, %ecx
movl	-44(%rbp), %eax
addl	$4, %eax
cmpq	$16024, %r12
je	LBB0_32
movl	%ecx, -80(%rbp)
movl	%eax, -44(%rbp)
movzwl	%ax, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %eax
addw	%cx, %ax
jne	LBB0_31
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_31

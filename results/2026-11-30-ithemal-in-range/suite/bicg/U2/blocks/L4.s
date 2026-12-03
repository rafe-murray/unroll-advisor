movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-8(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	(%r14,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
addq	$16, %rbx
movl	-56(%rbp), %ecx
addl	$-2, %ecx
movl	-44(%rbp), %eax
addl	$2, %eax
cmpq	$15208, %rbx
je	LBB0_17
movl	%ecx, -56(%rbp)
movl	%eax, -44(%rbp)
movzwl	%ax, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %eax
addw	%cx, %ax
jne	LBB0_16
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_16

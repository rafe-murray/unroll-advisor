movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovq	16800(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
decl	%r13d
movl	-44(%rbp), %eax
incl	%eax
addq	$8, %rbx
je	LBB0_24
movl	%eax, -44(%rbp)
movzwl	%ax, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %eax
addw	%r13w, %ax
jne	LBB0_23
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_23

movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movq	-48(%rbp), %rax
vmovsd	16000(%rax,%rcx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	-64(%rbp), %rcx
decl	%r14d
movl	-80(%rbp), %eax
incl	%eax
addq	$8, %rcx
je	LBB0_34
movl	%eax, -80(%rbp)
movzwl	%ax, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %eax
addw	%r14w, %ax
movq	%rcx, -64(%rbp)
jne	LBB0_33
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-64(%rbp), %rcx
jmp	LBB0_33

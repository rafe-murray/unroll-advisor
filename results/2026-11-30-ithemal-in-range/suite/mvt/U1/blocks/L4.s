movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	16000(%r15,%rcx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	-48(%rbp), %rcx
decl	%ebx
movl	-56(%rbp), %eax
incl	%eax
addq	$8, %rcx
je	LBB0_34
movl	%eax, -56(%rbp)
movzwl	%ax, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %eax
addw	%bx, %ax
movq	%rcx, -48(%rbp)
jne	LBB0_33
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	-48(%rbp), %rcx
jmp	LBB0_33

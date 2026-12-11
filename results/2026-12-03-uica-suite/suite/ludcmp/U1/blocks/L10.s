movq	(%r13), %rdi
movq	-56(%rbp), %rax
vmovq	16000(%rax,%r15), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
decl	%ebx
incl	%r14d
addq	$8, %r15
je	LBB0_66
movzwl	%r14w, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %eax
addw	%bx, %ax
jne	LBB0_65
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_65

movq	(%r15), %rdi
vmovsd	16000(%r14,%r13), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
decl	%ebx
incl	%r12d
addq	$8, %r13
je	LBB0_25
movzwl	%r12w, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %eax
addw	%bx, %ax
jne	LBB0_24
movq	(%r15), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_24

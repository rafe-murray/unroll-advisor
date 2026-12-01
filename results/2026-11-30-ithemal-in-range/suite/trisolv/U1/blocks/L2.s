decl	%ebx
incl	%r13d
addq	$8, %r12
je	LBB0_28
movzwl	%r13w, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %r15d
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	16000(%r14,%r12), %xmm0
leaq	L_.str.4(%rip), %rsi
movb	$1, %al
callq	_fprintf
addw	%bx, %r15w
jne	LBB0_27
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_27

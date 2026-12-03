movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	(%r14,%r12), %xmm0
leaq	L_.str.4(%rip), %r15
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
addq	$16, %r12
addl	$-2, %ebx
addl	$2, %r13d
cmpq	$16008, %r12
movq	%r15, %rcx
je	LBB0_34
movzwl	%r13w, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %r15d
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-8(%r14,%r12), %xmm0
movq	%rcx, %rsi
movb	$1, %al
callq	_fprintf
addw	%bx, %r15w
jne	LBB0_33
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_33

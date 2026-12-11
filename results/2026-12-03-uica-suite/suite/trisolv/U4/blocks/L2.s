movq	___stderrp@GOTPCREL(%rip), %r12
movq	(%r12), %rdi
vmovsd	-16(%r14,%r13), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-8(%r14,%r13), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	(%r14,%r13), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addq	$32, %r13
addl	$-4, %r15d
movl	-44(%rbp), %eax
addl	$4, %eax
cmpq	$16024, %r13
movl	%eax, %r12d
je	LBB0_36
movl	%r12d, -44(%rbp)
movzwl	%r12w, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %r12d
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-24(%r14,%r13), %xmm0
movq	%rbx, %rsi
movb	$1, %al
callq	_fprintf
addw	%r15w, %r12w
jne	LBB0_35
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_35

movq	___stderrp@GOTPCREL(%rip), %r12
movq	(%r12), %rdi
vmovsd	-16(%r14,%r15), %xmm0
leaq	L_.str.4(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	-8(%r14,%r15), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r12), %rdi
vmovsd	(%r14,%r15), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addq	$64, %r15
movl	-60(%rbp), %ebx
addl	$-8, %ebx
movl	-44(%rbp), %eax
addl	$8, %eax
movl	-64(%rbp), %edx
addl	$-8, %edx
movl	-56(%rbp), %r12d
addl	$8, %r12d
cmpq	$16056, %r15
je	LBB0_38
movl	%eax, -44(%rbp)
movl	%r12d, -56(%rbp)
movzwl	%r12w, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
movq	%r13, %rsi
leal	(%rax,%rax,4), %r13d
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-56(%r14,%r15), %xmm0
movb	$1, %al
movl	%edx, %r12d
callq	_fprintf
movl	%r12d, -64(%rbp)
addw	%r12w, %r13w
jne	LBB0_35
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movzwl	-44(%rbp), %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %r13d
movl	%ebx, -60(%rbp)
addl	%ebx, %r13d
movq	___stderrp@GOTPCREL(%rip), %rbx
movq	(%rbx), %rdi
vmovsd	-48(%r14,%r15), %xmm0
leaq	L_.str.4(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-40(%r14,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-32(%r14,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%rbx), %rdi
vmovsd	-24(%r14,%r15), %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
testw	%r13w, %r13w
jne	LBB0_37
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_37

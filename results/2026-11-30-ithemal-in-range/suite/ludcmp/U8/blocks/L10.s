movq	(%r14), %rdi
vmovsd	-24(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-16(%r15,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	-8(%r15,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r14), %rdi
vmovsd	(%r15,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
addq	$64, %rbx
movl	-64(%rbp), %ecx
addl	$-8, %ecx
movl	-52(%rbp), %eax
addl	$8, %eax
movl	-72(%rbp), %esi
addl	$-8, %esi
movl	-80(%rbp), %r13d
addl	$8, %r13d
cmpq	$16056, %rbx
movq	%r15, %r14
movl	%eax, %r15d
je	LBB0_94
movl	%r13d, -80(%rbp)
movzwl	%r13w, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %eax
movl	%esi, -72(%rbp)
addw	%si, %ax
jne	LBB0_91
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
movl	%ecx, %r14d
callq	_fputc
movl	%r14d, %ecx
movl	%ecx, -64(%rbp)
movl	%r15d, -52(%rbp)
movzwl	%r15w, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %r14d
addl	%ecx, %r14d
movq	___stderrp@GOTPCREL(%rip), %r13
movq	(%r13), %rdi
movq	-96(%rbp), %r15
vmovsd	-56(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-48(%r15,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-40(%r15,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovsd	-32(%r15,%rbx), %xmm0
movq	%r13, %rsi
movb	$1, %al
callq	_fprintf
testw	%r14w, %r14w
movq	___stderrp@GOTPCREL(%rip), %r14
jne	LBB0_93
movq	(%r14), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_93

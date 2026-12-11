movq	___stderrp@GOTPCREL(%rip), %r13
movq	(%r13), %rdi
vmovsd	-24(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-16(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-8(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovq	(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
addq	$64, %rbx
movl	-44(%rbp), %eax
addl	$-8, %eax
movl	-56(%rbp), %ecx
addl	$8, %ecx
movl	-60(%rbp), %edx
addl	$-8, %edx
movl	-64(%rbp), %r13d
addl	$8, %r13d
movl	%ecx, -56(%rbp)
movl	%eax, -44(%rbp)
movl	%r13d, -64(%rbp)
movzwl	%r13w, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %eax
movl	%edx, -60(%rbp)
addw	%dx, %ax
jne	LBB0_25
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
movq	___stderrp@GOTPCREL(%rip), %r13
movq	(%r13), %rdi
vmovsd	-56(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-48(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-40(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-32(%r15,%rbx), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
cmpq	$16824, %rbx
je	LBB0_29
movzwl	-56(%rbp), %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %eax
addl	-44(%rbp), %eax
testw	%ax, %ax
jne	LBB0_28
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_28

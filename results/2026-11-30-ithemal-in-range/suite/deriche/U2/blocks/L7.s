movq	___stderrp@GOTPCREL(%rip), %r13
movq	(%r13), %rdi
vmovss	-4(%r14,%rbx,4), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovss	(%r14,%rbx,4), %xmm0
vcvtss2sd	%xmm0, %xmm0, %xmm0
movq	%r12, %rsi
movb	$1, %al
callq	_fprintf
addq	$2, %rbx
addl	$2, %r15d
cmpq	$2160, %rbx
je	LBB0_51
movl	%r15d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
movq	-64(%rbp), %rcx
leal	(%rcx,%rax,4), %eax
cmpl	%ebx, %eax
jne	LBB0_50
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_50

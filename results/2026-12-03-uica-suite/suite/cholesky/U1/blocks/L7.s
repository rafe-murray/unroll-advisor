movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
vmovq	(%r13,%rbx,8), %xmm0
leaq	L_.str.5(%rip), %rsi
movb	$1, %al
callq	_fprintf
incq	%rbx
incl	%r14d
cmpq	%rbx, %r15
je	LBB0_52
movl	%r14d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
leal	(%r12,%rax,4), %eax
cmpl	%ebx, %eax
jne	LBB0_51
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_51

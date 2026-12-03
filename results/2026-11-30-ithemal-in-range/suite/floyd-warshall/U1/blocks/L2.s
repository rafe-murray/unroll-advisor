movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movl	(%r12,%r15,4), %edx
leaq	L_.str.5(%rip), %rsi
xorl	%eax, %eax
callq	_fprintf
incq	%r15
incl	%r14d
cmpq	$2800, %r15
je	LBB0_21
movl	%r14d, %eax
movl	$3435973837, %ecx
imulq	%rcx, %rax
shrq	$36, %rax
leal	(%rax,%rax,4), %eax
leal	(%r13,%rax,4), %eax
cmpl	%r15d, %eax
jne	LBB0_20
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_20

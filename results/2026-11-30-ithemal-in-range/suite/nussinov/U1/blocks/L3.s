movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rdi
movl	(%r13,%r15,4), %edx
leaq	L_.str.5(%rip), %rsi
xorl	%eax, %eax
callq	_fprintf
leaq	(%r12,%r15), %rax
incq	%rax
incq	%r15
cmpq	$2500, %rax
je	LBB0_19
leal	(%r14,%r15), %eax
imull	$-858993459, %eax, %eax
addl	$429496728, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_18
movq	___stderrp@GOTPCREL(%rip), %rax
movq	(%rax), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_18

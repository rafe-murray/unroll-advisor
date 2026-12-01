incl	%r14d
movq	(%r12), %rdi
movl	28(%r15,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
addq	$16, %rbx
incl	%r14d
cmpq	$2500, %rbx
je	LBB0_95
movq	%rbx, %r13
movq	%r15, %rbx
imull	$-858993459, %r14d, %r15d
leal	429496728(%r15), %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_64
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
movq	(%r12), %rdi
movq	%rbx, %rax
movq	%r13, %rbx
movl	-32(%rax,%r13,4), %edx
leaq	L_.str.5(%rip), %r13
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
addl	$-429496731, %r15d
rorxl	$2, %r15d, %eax
cmpl	$214748364, %eax
ja	LBB0_66
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movq	-88(%rbp), %r15
movl	-28(%r15,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_68
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	-24(%r15,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_70
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	-20(%r15,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_72
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	-16(%r15,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_74
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	-12(%r15,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_76
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	-8(%r15,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_78
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	-4(%r15,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_80
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	(%r15,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_82
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	4(%r15,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_84
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	8(%r15,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_86
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	12(%r15,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_88
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	16(%r15,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_90
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	20(%r15,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_92
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
incl	%r14d
movq	(%r12), %rdi
movl	24(%r15,%rbx,4), %edx
movq	%r13, %rsi
xorl	%eax, %eax
callq	_fprintf
imull	$-858993459, %r14d, %eax
addl	$-429496731, %eax
rorxl	$2, %eax, %eax
cmpl	$214748364, %eax
ja	LBB0_94
movq	(%r12), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_94

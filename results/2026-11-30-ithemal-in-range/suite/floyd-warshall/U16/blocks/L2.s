movq	(%r13), %rdi
movl	-12(%r14,%r15), %edx
movq	%rbx, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r13), %rdi
movl	-8(%r14,%r15), %edx
movq	%rbx, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r13), %rdi
movl	-4(%r14,%r15), %edx
movq	%rbx, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r13), %rdi
movl	(%r14,%r15), %edx
movq	%rbx, %rsi
xorl	%eax, %eax
callq	_fprintf
addq	$64, %r15
movq	24(%rsp), %rdx
addq	$16, %rdx
movq	160(%rsp), %rcx
addq	$16, %rcx
movq	192(%rsp), %rdi
addq	$16, %rdi
movq	128(%rsp), %rsi
addq	$16, %rsi
cmpq	$11200, %r15
je	LBB0_29
movq	%r13, %rbx
movq	%rdx, 24(%rsp)
movabsq	$-3689348814741910323, %rax
mulxq	%rax, %rdx, %rdx
movq	%rdx, 16(%rsp)
movq	%rcx, 160(%rsp)
movq	%rcx, %rdx
mulxq	%rax, %rcx, %rcx
movq	%rcx, 120(%rsp)
movq	%rdi, 192(%rsp)
movq	%rdi, %rdx
mulxq	%rax, %r13, %r13
movq	%rsi, 128(%rsp)
movq	%rsi, %rdx
mulxq	%rax, %rax, %rax
shrl	$4, %eax
leal	(%rax,%rax,4), %eax
shll	$4, %eax
addl	32(%rsp), %eax
cmpl	%r15d, %eax
jne	LBB0_22
movq	(%rbx), %rsi
movl	$10, %edi
callq	_fputc
shrq	$4, %r13
leaq	(%r13,%r13,4), %r13
shlq	$4, %r13
addq	$-16, %r13
movq	(%rbx), %rdi
movl	-60(%r14,%r15), %edx
leaq	L_.str.5(%rip), %r12
movq	%r12, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%rbx), %rdi
movl	-56(%r14,%r15), %edx
movq	%r12, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%rbx), %rdi
movl	-52(%r14,%r15), %edx
movq	%r12, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%rbx), %rdi
movl	-48(%r14,%r15), %edx
movq	%r12, %rsi
xorl	%eax, %eax
callq	_fprintf
addl	32(%rsp), %r13d
cmpl	%r15d, %r13d
movq	%rbx, %r13
jne	LBB0_24
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
movq	120(%rsp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r12
shlq	$4, %r12
addq	$-32, %r12
movq	(%r13), %rdi
movl	-44(%r14,%r15), %edx
leaq	L_.str.5(%rip), %rbx
movq	%rbx, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r13), %rdi
movl	-40(%r14,%r15), %edx
movq	%rbx, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r13), %rdi
movl	-36(%r14,%r15), %edx
movq	%rbx, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r13), %rdi
movl	-32(%r14,%r15), %edx
movq	%rbx, %rsi
xorl	%eax, %eax
callq	_fprintf
addl	32(%rsp), %r12d
cmpl	%r15d, %r12d
jne	LBB0_26
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
movq	16(%rsp), %rax
shrq	$4, %rax
leaq	(%rax,%rax,4), %r12
shlq	$4, %r12
addq	$-48, %r12
movq	(%r13), %rdi
movl	-28(%r14,%r15), %edx
movq	%rbx, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r13), %rdi
movl	-24(%r14,%r15), %edx
movq	%rbx, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r13), %rdi
movl	-20(%r14,%r15), %edx
movq	%rbx, %rsi
xorl	%eax, %eax
callq	_fprintf
movq	(%r13), %rdi
movl	-16(%r14,%r15), %edx
movq	%rbx, %rsi
xorl	%eax, %eax
callq	_fprintf
addl	32(%rsp), %r12d
cmpl	%r15d, %r12d
jne	LBB0_28
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_28

movq	(%r13), %rdi
vmovsd	-24(%r14,%r12), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-16(%r14,%r12), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-8(%r14,%r12), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	(%r14,%r12), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
addq	$64, %r12
movl	-16072(%rbp), %eax
addl	$-8, %eax
movl	-16056(%rbp), %edx
addl	$8, %edx
movl	-16080(%rbp), %esi
addl	$-8, %esi
movl	-16088(%rbp), %ebx
addl	$8, %ebx
cmpq	$16056, %r12
movl	%eax, %ecx
je	LBB0_38
movl	%ebx, -16088(%rbp)
movzwl	%bx, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %eax
movl	%esi, -16080(%rbp)
addw	%si, %ax
movl	%ecx, -16072(%rbp)
jne	LBB0_35
movq	(%r13), %rsi
movl	$10, %edi
movl	%edx, %ebx
callq	_fputc
movl	%ebx, %edx
movl	-16072(%rbp), %ecx
movl	%edx, -16056(%rbp)
movzwl	%dx, %eax
imull	$52429, %eax, %eax
shrl	$18, %eax
andl	$-4, %eax
leal	(%rax,%rax,4), %ebx
addl	%ecx, %ebx
movq	(%r13), %rdi
vmovsd	-56(%r14,%r12), %xmm0
leaq	L_.str.5(%rip), %r15
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-48(%r14,%r12), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-40(%r14,%r12), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
movq	(%r13), %rdi
vmovsd	-32(%r14,%r12), %xmm0
movq	%r15, %rsi
movb	$1, %al
callq	_fprintf
testw	%bx, %bx
jne	LBB0_37
movq	(%r13), %rsi
movl	$10, %edi
callq	_fputc
jmp	LBB0_37

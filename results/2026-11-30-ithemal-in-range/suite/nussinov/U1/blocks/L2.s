movl	%r14d, %eax
movl	(%r15), %r14d
addl	(%rcx,%r12,4), %r14d
cmpl	%r14d, %eax
cmovgl	%eax, %r14d
movl	%r14d, (%r8,%r13,4)
incq	%r12
addq	$10000, %r15
cmpq	%r12, %r11
jne	LBB0_9

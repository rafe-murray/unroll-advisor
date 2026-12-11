movl	(%r12), %eax
addl	-4(%rcx,%r10,4), %eax
cmpl	%eax, %r15d
cmovgl	%r15d, %eax
movl	%eax, (%r8,%r13,4)
movl	10000(%r12), %r15d
addl	(%rcx,%r10,4), %r15d
addq	$2, %r10
cmpl	%r15d, %eax
cmovgl	%eax, %r15d
movl	%r15d, (%r8,%r13,4)
addq	$20000, %r12
cmpq	%r10, %r13
jne	LBB0_13

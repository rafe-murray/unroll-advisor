vmovupd	(%r9,%rax,8), %ymm0
vmovupd	%ymm0, (%rcx,%rax,8)
addq	$4, %rax
cmpq	%rax, %r14
jne	LBB0_23

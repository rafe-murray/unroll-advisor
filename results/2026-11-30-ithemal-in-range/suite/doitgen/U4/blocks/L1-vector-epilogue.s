vmovupd	(%r9,%rdx,8), %ymm0
vmovupd	%ymm0, (%rcx,%rdx,8)
addq	$4, %rdx
cmpq	%rdx, %r15
jne	LBB0_27

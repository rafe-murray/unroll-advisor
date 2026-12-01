vmulpd	(%r8,%rdx,8), %ymm6, %ymm7
vmovupd	%ymm7, (%r8,%rdx,8)
addq	$4, %rdx
cmpq	%rdx, %r9
jne	LBB0_26

vmulpd	(%r10,%rdx,8), %ymm9, %ymm10
vmovupd	%ymm10, (%r10,%rdx,8)
addq	$4, %rdx
cmpq	%rdx, %rsi
jne	LBB0_28

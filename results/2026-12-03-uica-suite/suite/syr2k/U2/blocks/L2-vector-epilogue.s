vmulpd	(%r9,%rdx,8), %ymm9, %ymm10
vmovupd	%ymm10, (%r9,%rdx,8)
addq	$4, %rdx
cmpq	%rdx, %rdi
jne	LBB0_26

vmulpd	(%rdi,%rdx,8), %ymm9, %ymm10
vmovupd	%ymm10, (%rdi,%rdx,8)
addq	$4, %rdx
cmpq	%rdx, %r8
jne	LBB0_24

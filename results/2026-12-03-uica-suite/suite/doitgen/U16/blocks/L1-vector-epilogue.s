vmovupd	(%r9,%rdx,8), %ymm0
vmovupd	%ymm0, (%r12,%rdx,8)
addq	$4, %rdx
cmpq	%rdx, %rax
jne	LBB0_27

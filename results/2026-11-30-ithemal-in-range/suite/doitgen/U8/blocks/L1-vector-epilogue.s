vmovupd	(%r9,%rdx,8), %ymm0
vmovupd	%ymm0, (%rax,%rdx,8)
addq	$4, %rdx
cmpq	%rdx, %r12
jne	LBB0_27

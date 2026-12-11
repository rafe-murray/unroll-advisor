vpermpd	$27, (%rsi), %ymm1
vfmadd213pd	(%r14,%rdx,8), %ymm0, %ymm1
vmovupd	%ymm1, -16048(%rbp,%rdx,8)
addq	$4, %rdx
addq	$-32, %rsi
cmpq	%rdx, %rax
jne	LBB0_14

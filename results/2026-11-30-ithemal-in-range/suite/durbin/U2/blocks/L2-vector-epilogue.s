vpermpd	$27, (%rsi), %ymm1
vfmadd213pd	(%r14,%rcx,8), %ymm0, %ymm1
vmovupd	%ymm1, -16048(%rbp,%rcx,8)
addq	$4, %rcx
addq	$-32, %rsi
cmpq	%rcx, %rdx
jne	LBB0_23

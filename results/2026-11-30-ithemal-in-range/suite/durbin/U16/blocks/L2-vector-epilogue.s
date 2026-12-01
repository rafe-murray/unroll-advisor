vpermpd	$27, (%rdi), %ymm1
vfmadd213pd	(%r14,%rdx,8), %ymm0, %ymm1
vmovupd	%ymm1, -16048(%rbp,%rdx,8)
addq	$4, %rdx
addq	$-32, %rdi
cmpq	%rdx, %rsi
jne	LBB0_25

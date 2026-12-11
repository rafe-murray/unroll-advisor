vpermpd	$27, (%rdi), %ymm1
vfmadd213pd	(%r14,%rsi,8), %ymm0, %ymm1
vmovupd	%ymm1, -16048(%rbp,%rsi,8)
addq	$4, %rsi
addq	$-32, %rdi
cmpq	%rsi, %rcx
jne	LBB0_25

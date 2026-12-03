vpermpd	$27, (%rsi), %ymm1
vpermpd	$27, -32(%rsi), %ymm2
vpermpd	$27, -64(%rsi), %ymm3
vpermpd	$27, -96(%rsi), %ymm4
vfmadd213pd	(%r14,%rdi,8), %ymm0, %ymm1
vfmadd213pd	32(%r14,%rdi,8), %ymm0, %ymm2
vfmadd213pd	64(%r14,%rdi,8), %ymm0, %ymm3
vfmadd213pd	96(%r14,%rdi,8), %ymm0, %ymm4
vmovupd	%ymm1, -16048(%rbp,%rdi,8)
vmovupd	%ymm2, -16016(%rbp,%rdi,8)
vmovupd	%ymm3, -15984(%rbp,%rdi,8)
vmovupd	%ymm4, -15952(%rbp,%rdi,8)
addq	$16, %rdi
addq	$-128, %rsi
cmpq	%rdi, %rdx
jne	LBB0_10

vmovsd	-8(%rax,%rdx,8), %xmm1
vmovsd	(%rax,%rdx,8), %xmm2
vfnmadd231sd	(%r15,%rdx,8), %xmm1, %xmm0
vfnmadd231sd	8(%r15,%rdx,8), %xmm2, %xmm0
addq	$2, %rdx
cmpq	%rdx, %rsi
jne	LBB0_68

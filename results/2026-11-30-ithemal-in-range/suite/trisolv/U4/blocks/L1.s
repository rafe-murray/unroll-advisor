vmovsd	-24(%rax,%rdx,8), %xmm1
vfnmadd231sd	(%r14,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%r12,8)
vmovsd	-16(%rax,%rdx,8), %xmm1
vfnmadd132sd	8(%r14,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%r12,8)
vmovsd	-8(%rax,%rdx,8), %xmm2
vfnmadd132sd	16(%r14,%rdx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r14,%r12,8)
vmovsd	(%rax,%rdx,8), %xmm0
vfnmadd132sd	24(%r14,%rdx,8), %xmm2, %xmm0
vmovsd	%xmm0, (%r14,%r12,8)
addq	$4, %rdx
cmpq	%rdx, %rsi
jne	LBB0_25

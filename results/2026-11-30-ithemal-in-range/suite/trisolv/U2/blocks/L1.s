vmovsd	-8(%rax,%rcx,8), %xmm1
vmovapd	%xmm0, %xmm2
vfnmadd231sd	(%r14,%rcx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r14,%r12,8)
vmovsd	(%rax,%rcx,8), %xmm0
vfnmadd132sd	8(%r14,%rcx,8), %xmm2, %xmm0
vmovsd	%xmm0, (%r14,%r12,8)
addq	$2, %rcx
cmpq	%rcx, %rdx
jne	LBB0_24

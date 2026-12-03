vmovsd	-24(%rax,%rcx,8), %xmm1
vfmadd231sd	-24(%r12,%rcx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	-16(%rax,%rcx,8), %xmm1
vfmadd132sd	-16(%r12,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	-8(%rax,%rcx,8), %xmm2
vfmadd132sd	-8(%r12,%rcx,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r14,%rbx,8)
vmovsd	(%rax,%rcx,8), %xmm0
vfmadd132sd	(%r12,%rcx,8), %xmm2, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
addq	$4, %rcx
cmpq	$2003, %rcx
jne	LBB0_6

vmovsd	-8(%rax,%rcx,8), %xmm1
vfmadd231sd	-8(%r12,%rcx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	(%rax,%rcx,8), %xmm1
vfmadd231sd	(%r12,%rcx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
addq	$2, %rcx
cmpq	$2001, %rcx
jne	LBB0_6

vmovsd	(%r13,%rbx,8), %xmm0
vmovsd	-8(%rax,%rcx,8), %xmm1
vfmadd213sd	-8(%r14,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, -8(%r14,%rcx,8)
vmovsd	-8(%rax,%rcx,8), %xmm0
vmovsd	-8(%r12,%rcx,8), %xmm1
vfmadd213sd	(%r15,%rbx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vmovsd	(%r13,%rbx,8), %xmm0
vmovsd	(%rax,%rcx,8), %xmm1
vfmadd213sd	(%r14,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rcx,8)
vmovsd	(%rax,%rcx,8), %xmm0
vmovsd	(%r12,%rcx,8), %xmm1
vfmadd213sd	(%r15,%rbx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
addq	$2, %rcx
cmpq	$1901, %rcx
jne	LBB0_9

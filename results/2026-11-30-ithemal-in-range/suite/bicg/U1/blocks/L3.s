vmovsd	(%r13,%rbx,8), %xmm0
vmovsd	(%rax,%rcx,8), %xmm1
vfmadd213sd	(%r14,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rcx,8)
vmovsd	(%rax,%rcx,8), %xmm0
vmovsd	(%r12,%rcx,8), %xmm1
vfmadd213sd	(%r15,%rbx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
incq	%rcx
cmpq	$1900, %rcx
jne	LBB0_10

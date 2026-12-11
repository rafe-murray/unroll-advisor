vmovsd	(%rax,%rdx,8), %xmm2
vmovsd	(%r12,%rdx,8), %xmm3
vfmadd213sd	(%r15,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r15,%rbx,8)
vmovsd	(%rcx,%rdx,8), %xmm3
vmovsd	(%r12,%rdx,8), %xmm2
vfmadd213sd	(%r13,%rbx,8), %xmm3, %xmm2
vmovsd	%xmm2, (%r13,%rbx,8)
incq	%rdx
cmpq	$1300, %rdx
jne	LBB0_9

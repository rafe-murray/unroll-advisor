vmovsd	-40(%rcx,%rdx,8), %xmm0
vmovsd	(%r12,%rbx,8), %xmm1
vfmadd213sd	-40(%r15,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, -40(%r15,%rdx,8)
vmovsd	-32(%rcx,%rdx,8), %xmm0
vmovsd	(%r12,%rbx,8), %xmm1
vfmadd213sd	-32(%r15,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, -32(%r15,%rdx,8)
vmovsd	-24(%rcx,%rdx,8), %xmm0
vmovsd	(%r12,%rbx,8), %xmm1
vfmadd213sd	-24(%r15,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, -24(%r15,%rdx,8)
vmovsd	-16(%rcx,%rdx,8), %xmm0
vmovsd	(%r12,%rbx,8), %xmm1
vfmadd213sd	-16(%r15,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, -16(%r15,%rdx,8)
vmovsd	-8(%rcx,%rdx,8), %xmm0
vmovsd	(%r12,%rbx,8), %xmm1
vfmadd213sd	-8(%r15,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, -8(%r15,%rdx,8)
vmovsd	(%rcx,%rdx,8), %xmm0
vmovsd	(%r12,%rbx,8), %xmm1
vfmadd213sd	(%r15,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rdx,8)
addq	$6, %rdx
cmpq	$2105, %rdx
jne	LBB0_14

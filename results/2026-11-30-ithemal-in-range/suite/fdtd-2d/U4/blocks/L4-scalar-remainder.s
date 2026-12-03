vmovsd	-8(%r12,%rcx,8), %xmm4
vsubsd	-16(%r12,%rcx,8), %xmm4, %xmm4
vfmadd213sd	(%rbx,%rcx,8), %xmm0, %xmm4
vmovsd	%xmm4, (%rbx,%rcx,8)
vmovsd	(%r12,%rcx,8), %xmm4
vsubsd	-8(%r12,%rcx,8), %xmm4, %xmm4
vfmadd213sd	8(%rbx,%rcx,8), %xmm0, %xmm4
vmovsd	%xmm4, 8(%rbx,%rcx,8)
vmovsd	8(%r12,%rcx,8), %xmm4
vsubsd	(%r12,%rcx,8), %xmm4, %xmm4
vfmadd213sd	16(%rbx,%rcx,8), %xmm0, %xmm4
vmovsd	%xmm4, 16(%rbx,%rcx,8)
vmovsd	16(%r12,%rcx,8), %xmm4
vsubsd	8(%r12,%rcx,8), %xmm4, %xmm4
vfmadd213sd	24(%rbx,%rcx,8), %xmm0, %xmm4
vmovsd	%xmm4, 24(%rbx,%rcx,8)
addq	$4, %rcx
cmpq	$1200, %rcx
jne	LBB0_31

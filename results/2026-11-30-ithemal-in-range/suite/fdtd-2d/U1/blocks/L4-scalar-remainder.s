vmovsd	-8(%r12,%r8,8), %xmm4
vsubsd	-16(%r12,%r8,8), %xmm4, %xmm4
vfmadd213sd	(%rbx,%r8,8), %xmm0, %xmm4
vmovsd	%xmm4, (%rbx,%r8,8)
vmovsd	(%r12,%r8,8), %xmm4
vsubsd	-8(%r12,%r8,8), %xmm4, %xmm4
vfmadd213sd	8(%rbx,%r8,8), %xmm0, %xmm4
vmovsd	%xmm4, 8(%rbx,%r8,8)
vmovsd	8(%r12,%r8,8), %xmm4
vsubsd	(%r12,%r8,8), %xmm4, %xmm4
vfmadd213sd	16(%rbx,%r8,8), %xmm0, %xmm4
vmovsd	%xmm4, 16(%rbx,%r8,8)
vmovsd	16(%r12,%r8,8), %xmm4
vsubsd	8(%r12,%r8,8), %xmm4, %xmm4
vfmadd213sd	24(%rbx,%r8,8), %xmm0, %xmm4
vmovsd	%xmm4, 24(%rbx,%r8,8)
addq	$4, %r8
cmpq	$1200, %r8
jne	LBB0_26

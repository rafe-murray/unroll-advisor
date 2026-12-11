vmovsd	-8(%r12,%rdi,8), %xmm4
vsubsd	-16(%r12,%rdi,8), %xmm4, %xmm4
vfmadd213sd	(%rbx,%rdi,8), %xmm0, %xmm4
vmovsd	%xmm4, (%rbx,%rdi,8)
vmovsd	(%r12,%rdi,8), %xmm4
vsubsd	-8(%r12,%rdi,8), %xmm4, %xmm4
vfmadd213sd	8(%rbx,%rdi,8), %xmm0, %xmm4
vmovsd	%xmm4, 8(%rbx,%rdi,8)
vmovsd	8(%r12,%rdi,8), %xmm4
vsubsd	(%r12,%rdi,8), %xmm4, %xmm4
vfmadd213sd	16(%rbx,%rdi,8), %xmm0, %xmm4
vmovsd	%xmm4, 16(%rbx,%rdi,8)
vmovsd	16(%r12,%rdi,8), %xmm4
vsubsd	8(%r12,%rdi,8), %xmm4, %xmm4
vfmadd213sd	24(%rbx,%rdi,8), %xmm0, %xmm4
vmovsd	%xmm4, 24(%rbx,%rdi,8)
addq	$4, %rdi
cmpq	$1200, %rdi
jne	LBB0_27

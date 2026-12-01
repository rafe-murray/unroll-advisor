vmulsd	(%rbx,%r10,8), %xmm1, %xmm7
vmovsd	-24000(%r15), %xmm8
vfmadd213sd	(%r8,%rdi,8), %xmm7, %xmm8
vmovsd	%xmm8, (%r8,%rdi,8)
vmulsd	(%rbx,%r10,8), %xmm1, %xmm7
vmovsd	-16000(%r15), %xmm8
vfmadd213sd	8(%r8,%rdi,8), %xmm7, %xmm8
vmovsd	%xmm8, 8(%r8,%rdi,8)
vmulsd	(%rbx,%r10,8), %xmm1, %xmm7
vmovsd	-8000(%r15), %xmm8
vfmadd213sd	16(%r8,%rdi,8), %xmm7, %xmm8
vmovsd	%xmm8, 16(%r8,%rdi,8)
vmulsd	(%rbx,%r10,8), %xmm1, %xmm7
vmovsd	(%r15), %xmm8
vfmadd213sd	24(%r8,%rdi,8), %xmm7, %xmm8
vmovsd	%xmm8, 24(%r8,%rdi,8)
addq	$4, %rdi
addq	$32000, %r15
cmpq	%rdi, %rsi
jne	LBB0_49

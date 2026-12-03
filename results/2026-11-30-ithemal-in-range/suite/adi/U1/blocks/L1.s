vmovsd	-8(%rdx,%r8,8), %xmm8
vfmadd132sd	%xmm0, %xmm1, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, (%rdx,%r8,8)
vmulsd	-8(%rdi), %xmm3, %xmm9
vfmadd231sd	-16(%rdi), %xmm4, %xmm9
vfmadd231sd	(%rdi), %xmm4, %xmm9
vfmadd231sd	-8(%rcx,%r8,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, (%rcx,%r8,8)
incq	%r8
addq	$8000, %rdi
cmpq	$998, %r8
jne	LBB0_8

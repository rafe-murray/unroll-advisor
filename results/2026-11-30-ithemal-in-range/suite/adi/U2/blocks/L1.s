vmovsd	-16(%rdx,%r14,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -8(%rdx,%r14,8)
vmulsd	-8008(%r10), %xmm3, %xmm9
vfmadd231sd	-8016(%r10), %xmm4, %xmm9
vfmadd231sd	-8000(%r10), %xmm4, %xmm9
vfmadd231sd	-16(%r9,%r14,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -8(%r9,%r14,8)
vmovsd	-8(%rdx,%r14,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, (%rdx,%r14,8)
vmulsd	-8(%r10), %xmm3, %xmm9
vfmadd231sd	-16(%r10), %xmm4, %xmm9
vfmadd231sd	(%r10), %xmm4, %xmm9
vfmadd231sd	-8(%r9,%r14,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, (%r9,%r14,8)
addq	$2, %r14
addq	$16000, %r10
cmpq	$998, %r14
jne	LBB0_8

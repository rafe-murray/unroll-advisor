vmovsd	-32(%rdx,%rbx,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -24(%rdx,%rbx,8)
vmulsd	-24008(%r10), %xmm3, %xmm9
vfmadd231sd	-24016(%r10), %xmm4, %xmm9
vfmadd231sd	-24000(%r10), %xmm4, %xmm9
vfmadd231sd	-32(%r9,%rbx,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -24(%r9,%rbx,8)
vmovsd	-24(%rdx,%rbx,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -16(%rdx,%rbx,8)
vmulsd	-16008(%r10), %xmm3, %xmm9
vfmadd231sd	-16016(%r10), %xmm4, %xmm9
vfmadd231sd	-16000(%r10), %xmm4, %xmm9
vfmadd231sd	-24(%r9,%rbx,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -16(%r9,%rbx,8)
cmpq	$996, %rbx
je	LBB0_14
vmovsd	-16(%rdx,%rbx,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -8(%rdx,%rbx,8)
vmulsd	-8008(%r10), %xmm3, %xmm9
vfmadd231sd	-8016(%r10), %xmm4, %xmm9
vfmadd231sd	-8000(%r10), %xmm4, %xmm9
vfmadd231sd	-16(%r9,%rbx,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -8(%r9,%rbx,8)
vmovsd	-8(%rdx,%rbx,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, (%rdx,%rbx,8)
vmulsd	-8(%r10), %xmm3, %xmm9
vfmadd231sd	-16(%r10), %xmm4, %xmm9
vfmadd231sd	(%r10), %xmm4, %xmm9
vfmadd231sd	-8(%r9,%rbx,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, (%r9,%rbx,8)
addq	$4, %rbx
addq	$32000, %r10
jmp	LBB0_9

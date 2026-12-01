vmovsd	-64(%rcx,%r14,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -56(%rcx,%r14,8)
vmulsd	-56008(%rbx), %xmm3, %xmm9
vfmadd231sd	-56016(%rbx), %xmm4, %xmm9
vfmadd231sd	-56000(%rbx), %xmm4, %xmm9
vfmadd231sd	-64(%r13,%r14,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -56(%r13,%r14,8)
vmovsd	-56(%rcx,%r14,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -48(%rcx,%r14,8)
vmulsd	-48008(%rbx), %xmm3, %xmm9
vfmadd231sd	-48016(%rbx), %xmm4, %xmm9
vfmadd231sd	-48000(%rbx), %xmm4, %xmm9
vfmadd231sd	-56(%r13,%r14,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -48(%r13,%r14,8)
vmovsd	-48(%rcx,%r14,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -40(%rcx,%r14,8)
vmulsd	-40008(%rbx), %xmm3, %xmm9
vfmadd231sd	-40016(%rbx), %xmm4, %xmm9
vfmadd231sd	-40000(%rbx), %xmm4, %xmm9
vfmadd231sd	-48(%r13,%r14,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -40(%r13,%r14,8)
vmovsd	-40(%rcx,%r14,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -32(%rcx,%r14,8)
vmulsd	-32008(%rbx), %xmm3, %xmm9
vfmadd231sd	-32016(%rbx), %xmm4, %xmm9
vfmadd231sd	-32000(%rbx), %xmm4, %xmm9
vfmadd231sd	-40(%r13,%r14,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -32(%r13,%r14,8)
vmovsd	-32(%rcx,%r14,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -24(%rcx,%r14,8)
vmulsd	-24008(%rbx), %xmm3, %xmm9
vfmadd231sd	-24016(%rbx), %xmm4, %xmm9
vfmadd231sd	-24000(%rbx), %xmm4, %xmm9
vfmadd231sd	-32(%r13,%r14,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -24(%r13,%r14,8)
vmovsd	-24(%rcx,%r14,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -16(%rcx,%r14,8)
vmulsd	-16008(%rbx), %xmm3, %xmm9
vfmadd231sd	-16016(%rbx), %xmm4, %xmm9
vfmadd231sd	-16000(%rbx), %xmm4, %xmm9
vfmadd231sd	-24(%r13,%r14,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -16(%r13,%r14,8)
cmpq	$992, %r14
je	LBB0_14
vmovsd	-16(%rcx,%r14,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -8(%rcx,%r14,8)
vmulsd	-8008(%rbx), %xmm3, %xmm9
vfmadd231sd	-8016(%rbx), %xmm4, %xmm9
vfmadd231sd	-8000(%rbx), %xmm4, %xmm9
vfmadd231sd	-16(%r13,%r14,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -8(%r13,%r14,8)
vmovsd	-8(%rcx,%r14,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, (%rcx,%r14,8)
vmulsd	-8(%rbx), %xmm3, %xmm9
vfmadd231sd	-16(%rbx), %xmm4, %xmm9
vfmadd231sd	(%rbx), %xmm4, %xmm9
vfmadd231sd	-8(%r13,%r14,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, (%r13,%r14,8)
addq	$8, %r14
addq	$64000, %rbx
jmp	LBB0_9

vmovsd	-128(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -120(%rdx,%r13,8)
vmulsd	-120008(%r15), %xmm3, %xmm9
vfmadd231sd	-120016(%r15), %xmm4, %xmm9
vfmadd231sd	-120000(%r15), %xmm4, %xmm9
vfmadd231sd	-128(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -120(%r8,%r13,8)
vmovsd	-120(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -112(%rdx,%r13,8)
vmulsd	-112008(%r15), %xmm3, %xmm9
vfmadd231sd	-112016(%r15), %xmm4, %xmm9
vfmadd231sd	-112000(%r15), %xmm4, %xmm9
vfmadd231sd	-120(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -112(%r8,%r13,8)
vmovsd	-112(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -104(%rdx,%r13,8)
vmulsd	-104008(%r15), %xmm3, %xmm9
vfmadd231sd	-104016(%r15), %xmm4, %xmm9
vfmadd231sd	-104000(%r15), %xmm4, %xmm9
vfmadd231sd	-112(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -104(%r8,%r13,8)
vmovsd	-104(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -96(%rdx,%r13,8)
vmulsd	-96008(%r15), %xmm3, %xmm9
vfmadd231sd	-96016(%r15), %xmm4, %xmm9
vfmadd231sd	-96000(%r15), %xmm4, %xmm9
vfmadd231sd	-104(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -96(%r8,%r13,8)
vmovsd	-96(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -88(%rdx,%r13,8)
vmulsd	-88008(%r15), %xmm3, %xmm9
vfmadd231sd	-88016(%r15), %xmm4, %xmm9
vfmadd231sd	-88000(%r15), %xmm4, %xmm9
vfmadd231sd	-96(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -88(%r8,%r13,8)
vmovsd	-88(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -80(%rdx,%r13,8)
vmulsd	-80008(%r15), %xmm3, %xmm9
vfmadd231sd	-80016(%r15), %xmm4, %xmm9
vfmadd231sd	-80000(%r15), %xmm4, %xmm9
vfmadd231sd	-88(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -80(%r8,%r13,8)
cmpq	$992, %r13
je	LBB0_14
vmovsd	-80(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -72(%rdx,%r13,8)
vmulsd	-72008(%r15), %xmm3, %xmm9
vfmadd231sd	-72016(%r15), %xmm4, %xmm9
vfmadd231sd	-72000(%r15), %xmm4, %xmm9
vfmadd231sd	-80(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -72(%r8,%r13,8)
vmovsd	-72(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -64(%rdx,%r13,8)
vmulsd	-64008(%r15), %xmm3, %xmm9
vfmadd231sd	-64016(%r15), %xmm4, %xmm9
vfmadd231sd	-64000(%r15), %xmm4, %xmm9
vfmadd231sd	-72(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -64(%r8,%r13,8)
vmovsd	-64(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -56(%rdx,%r13,8)
vmulsd	-56008(%r15), %xmm3, %xmm9
vfmadd231sd	-56016(%r15), %xmm4, %xmm9
vfmadd231sd	-56000(%r15), %xmm4, %xmm9
vfmadd231sd	-64(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -56(%r8,%r13,8)
vmovsd	-56(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -48(%rdx,%r13,8)
vmulsd	-48008(%r15), %xmm3, %xmm9
vfmadd231sd	-48016(%r15), %xmm4, %xmm9
vfmadd231sd	-48000(%r15), %xmm4, %xmm9
vfmadd231sd	-56(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -48(%r8,%r13,8)
vmovsd	-48(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -40(%rdx,%r13,8)
vmulsd	-40008(%r15), %xmm3, %xmm9
vfmadd231sd	-40016(%r15), %xmm4, %xmm9
vfmadd231sd	-40000(%r15), %xmm4, %xmm9
vfmadd231sd	-48(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -40(%r8,%r13,8)
vmovsd	-40(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -32(%rdx,%r13,8)
vmulsd	-32008(%r15), %xmm3, %xmm9
vfmadd231sd	-32016(%r15), %xmm4, %xmm9
vfmadd231sd	-32000(%r15), %xmm4, %xmm9
vfmadd231sd	-40(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -32(%r8,%r13,8)
vmovsd	-32(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -24(%rdx,%r13,8)
vmulsd	-24008(%r15), %xmm3, %xmm9
vfmadd231sd	-24016(%r15), %xmm4, %xmm9
vfmadd231sd	-24000(%r15), %xmm4, %xmm9
vfmadd231sd	-32(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -24(%r8,%r13,8)
vmovsd	-24(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -16(%rdx,%r13,8)
vmulsd	-16008(%r15), %xmm3, %xmm9
vfmadd231sd	-16016(%r15), %xmm4, %xmm9
vfmadd231sd	-16000(%r15), %xmm4, %xmm9
vfmadd231sd	-24(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -16(%r8,%r13,8)
vmovsd	-16(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, -8(%rdx,%r13,8)
vmulsd	-8008(%r15), %xmm3, %xmm9
vfmadd231sd	-8016(%r15), %xmm4, %xmm9
vfmadd231sd	-8000(%r15), %xmm4, %xmm9
vfmadd231sd	-16(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -8(%r8,%r13,8)
vmovsd	-8(%rdx,%r13,8), %xmm8
vfmadd132sd	%xmm1, %xmm0, %xmm8
vdivsd	%xmm8, %xmm2, %xmm9
vmovsd	%xmm9, (%rdx,%r13,8)
vmulsd	-8(%r15), %xmm3, %xmm9
vfmadd231sd	-16(%r15), %xmm4, %xmm9
vfmadd231sd	(%r15), %xmm4, %xmm9
vfmadd231sd	-8(%r8,%r13,8), %xmm2, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, (%r8,%r13,8)
addq	$16, %r13
addq	$128000, %r15
jmp	LBB0_9

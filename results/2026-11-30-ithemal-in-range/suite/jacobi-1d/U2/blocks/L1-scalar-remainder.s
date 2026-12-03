vmovsd	(%rbx,%rdx,8), %xmm2
vaddsd	8(%rbx,%rdx,8), %xmm2, %xmm2
vaddsd	16(%rbx,%rdx,8), %xmm2, %xmm2
vmulsd	%xmm1, %xmm2, %xmm2
vmovsd	%xmm2, 8(%r14,%rdx,8)
vmovsd	8(%rbx,%rdx,8), %xmm2
vaddsd	16(%rbx,%rdx,8), %xmm2, %xmm2
vaddsd	24(%rbx,%rdx,8), %xmm2, %xmm2
vmulsd	%xmm1, %xmm2, %xmm2
vmovsd	%xmm2, 16(%r14,%rdx,8)
vmovsd	16(%rbx,%rdx,8), %xmm2
vaddsd	24(%rbx,%rdx,8), %xmm2, %xmm2
vaddsd	32(%rbx,%rdx,8), %xmm2, %xmm2
vmulsd	%xmm1, %xmm2, %xmm2
vmovsd	%xmm2, 24(%r14,%rdx,8)
vmovsd	24(%rbx,%rdx,8), %xmm2
vaddsd	32(%rbx,%rdx,8), %xmm2, %xmm2
vaddsd	40(%rbx,%rdx,8), %xmm2, %xmm2
vmulsd	%xmm1, %xmm2, %xmm2
vmovsd	%xmm2, 32(%r14,%rdx,8)
addq	$4, %rdx
cmpq	$1998, %rdx
jne	LBB0_13

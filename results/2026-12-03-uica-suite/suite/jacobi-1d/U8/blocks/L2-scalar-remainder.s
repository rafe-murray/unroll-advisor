vmovsd	(%r15,%rdx,8), %xmm2
vaddsd	8(%r15,%rdx,8), %xmm2, %xmm2
vaddsd	16(%r15,%rdx,8), %xmm2, %xmm2
vmulsd	%xmm1, %xmm2, %xmm2
vmovsd	%xmm2, 8(%rbx,%rdx,8)
vmovsd	8(%r15,%rdx,8), %xmm2
vaddsd	16(%r15,%rdx,8), %xmm2, %xmm2
vaddsd	24(%r15,%rdx,8), %xmm2, %xmm2
vmulsd	%xmm1, %xmm2, %xmm2
vmovsd	%xmm2, 16(%rbx,%rdx,8)
vmovsd	16(%r15,%rdx,8), %xmm2
vaddsd	24(%r15,%rdx,8), %xmm2, %xmm2
vaddsd	32(%r15,%rdx,8), %xmm2, %xmm2
vmulsd	%xmm1, %xmm2, %xmm2
vmovsd	%xmm2, 24(%rbx,%rdx,8)
vmovsd	24(%r15,%rdx,8), %xmm2
vaddsd	32(%r15,%rdx,8), %xmm2, %xmm2
vaddsd	40(%r15,%rdx,8), %xmm2, %xmm2
vmulsd	%xmm1, %xmm2, %xmm2
vmovsd	%xmm2, 32(%rbx,%rdx,8)
addq	$4, %rdx
cmpq	$1998, %rdx
jne	LBB0_24

vmovsd	-24(%rdx,%rsi,8), %xmm2
vmovsd	-16(%rdx,%rsi,8), %xmm3
vsubsd	-24(%r15,%rsi,8), %xmm2, %xmm2
vmovsd	%xmm2, -24(%rdx,%rsi,8)
vmulsd	-24(%r12,%rsi,8), %xmm0, %xmm4
vdivsd	%xmm4, %xmm2, %xmm2
vmovsd	%xmm2, -24(%rdx,%rsi,8)
vsubsd	-16(%r15,%rsi,8), %xmm3, %xmm2
vmovsd	%xmm2, -16(%rdx,%rsi,8)
vmulsd	-16(%r12,%rsi,8), %xmm0, %xmm3
vdivsd	%xmm3, %xmm2, %xmm2
vmovsd	%xmm2, -16(%rdx,%rsi,8)
vmovsd	-8(%rdx,%rsi,8), %xmm2
vsubsd	-8(%r15,%rsi,8), %xmm2, %xmm2
vmovsd	%xmm2, -8(%rdx,%rsi,8)
vmulsd	-8(%r12,%rsi,8), %xmm0, %xmm3
vdivsd	%xmm3, %xmm2, %xmm2
vmovsd	%xmm2, -8(%rdx,%rsi,8)
vmovsd	(%rdx,%rsi,8), %xmm2
vsubsd	(%r15,%rsi,8), %xmm2, %xmm2
vmovsd	%xmm2, (%rdx,%rsi,8)
vmulsd	(%r12,%rsi,8), %xmm0, %xmm3
vdivsd	%xmm3, %xmm2, %xmm2
vmovsd	%xmm2, (%rdx,%rsi,8)
addq	$4, %rsi
cmpq	$1203, %rsi
jne	LBB0_19

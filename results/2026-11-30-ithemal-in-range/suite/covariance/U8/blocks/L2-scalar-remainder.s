vmovsd	-56(%rdx,%rsi,8), %xmm0
vmovsd	-48(%rdx,%rsi,8), %xmm1
vsubsd	-56(%r15,%rsi,8), %xmm0, %xmm0
vmovsd	%xmm0, -56(%rdx,%rsi,8)
vsubsd	-48(%r15,%rsi,8), %xmm1, %xmm0
vmovsd	%xmm0, -48(%rdx,%rsi,8)
vmovsd	-40(%rdx,%rsi,8), %xmm0
vsubsd	-40(%r15,%rsi,8), %xmm0, %xmm0
vmovsd	%xmm0, -40(%rdx,%rsi,8)
vmovsd	-32(%rdx,%rsi,8), %xmm0
vsubsd	-32(%r15,%rsi,8), %xmm0, %xmm0
vmovsd	%xmm0, -32(%rdx,%rsi,8)
vmovsd	-24(%rdx,%rsi,8), %xmm0
vsubsd	-24(%r15,%rsi,8), %xmm0, %xmm0
vmovsd	%xmm0, -24(%rdx,%rsi,8)
vmovsd	-16(%rdx,%rsi,8), %xmm0
vsubsd	-16(%r15,%rsi,8), %xmm0, %xmm0
vmovsd	%xmm0, -16(%rdx,%rsi,8)
vmovsd	-8(%rdx,%rsi,8), %xmm0
vsubsd	-8(%r15,%rsi,8), %xmm0, %xmm0
vmovsd	%xmm0, -8(%rdx,%rsi,8)
vmovsd	(%rdx,%rsi,8), %xmm0
vsubsd	(%r15,%rsi,8), %xmm0, %xmm0
vmovsd	%xmm0, (%rdx,%rsi,8)
addq	$8, %rsi
cmpq	$1207, %rsi
jne	LBB0_15

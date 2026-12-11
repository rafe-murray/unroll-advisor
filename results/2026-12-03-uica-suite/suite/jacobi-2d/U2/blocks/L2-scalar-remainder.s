vmovsd	-8(%r9,%r10,8), %xmm3
vaddsd	-16(%r9,%r10,8), %xmm3, %xmm3
vaddsd	(%r9,%r10,8), %xmm3, %xmm3
vaddsd	10392(%r9,%r10,8), %xmm3, %xmm3
vaddsd	-10408(%r9,%r10,8), %xmm3, %xmm3
vmulsd	%xmm0, %xmm3, %xmm3
vmovsd	%xmm3, (%r8,%r10,8)
vmovsd	(%r9,%r10,8), %xmm3
vaddsd	-8(%r9,%r10,8), %xmm3, %xmm3
vaddsd	8(%r9,%r10,8), %xmm3, %xmm3
vaddsd	10400(%r9,%r10,8), %xmm3, %xmm3
vaddsd	-10400(%r9,%r10,8), %xmm3, %xmm3
vmulsd	%xmm0, %xmm3, %xmm3
vmovsd	%xmm3, 8(%r8,%r10,8)
addq	$2, %r10
cmpq	$2599, %r10
jne	LBB0_25

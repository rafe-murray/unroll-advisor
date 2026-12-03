vmovsd	-56(%rsi,%rdi,8), %xmm0
vmovsd	-48(%rsi,%rdi,8), %xmm1
vsubsd	-56(%r12,%rdi,8), %xmm0, %xmm0
vmovsd	%xmm0, -56(%rsi,%rdi,8)
vsubsd	-48(%r12,%rdi,8), %xmm1, %xmm0
vmovsd	%xmm0, -48(%rsi,%rdi,8)
vmovsd	-40(%rsi,%rdi,8), %xmm0
vsubsd	-40(%r12,%rdi,8), %xmm0, %xmm0
vmovsd	%xmm0, -40(%rsi,%rdi,8)
vmovsd	-32(%rsi,%rdi,8), %xmm0
vsubsd	-32(%r12,%rdi,8), %xmm0, %xmm0
vmovsd	%xmm0, -32(%rsi,%rdi,8)
vmovsd	-24(%rsi,%rdi,8), %xmm0
vsubsd	-24(%r12,%rdi,8), %xmm0, %xmm0
vmovsd	%xmm0, -24(%rsi,%rdi,8)
vmovsd	-16(%rsi,%rdi,8), %xmm0
vsubsd	-16(%r12,%rdi,8), %xmm0, %xmm0
vmovsd	%xmm0, -16(%rsi,%rdi,8)
vmovsd	-8(%rsi,%rdi,8), %xmm0
vsubsd	-8(%r12,%rdi,8), %xmm0, %xmm0
vmovsd	%xmm0, -8(%rsi,%rdi,8)
vmovsd	(%rsi,%rdi,8), %xmm0
vsubsd	(%r12,%rdi,8), %xmm0, %xmm0
vmovsd	%xmm0, (%rsi,%rdi,8)
addq	$8, %rdi
cmpq	$1207, %rdi
jne	LBB0_16

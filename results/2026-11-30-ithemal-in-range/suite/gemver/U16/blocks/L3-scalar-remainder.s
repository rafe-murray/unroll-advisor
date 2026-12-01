vmovsd	-56(%r14,%rax,8), %xmm0
vmovsd	-48(%r14,%rax,8), %xmm1
vaddsd	-56(%rdi,%rax,8), %xmm0, %xmm0
vmovsd	%xmm0, -56(%r14,%rax,8)
vaddsd	-48(%rdi,%rax,8), %xmm1, %xmm0
vmovsd	%xmm0, -48(%r14,%rax,8)
vmovsd	-40(%r14,%rax,8), %xmm0
vaddsd	-40(%rdi,%rax,8), %xmm0, %xmm0
vmovsd	%xmm0, -40(%r14,%rax,8)
vmovsd	-32(%r14,%rax,8), %xmm0
vaddsd	-32(%rdi,%rax,8), %xmm0, %xmm0
vmovsd	%xmm0, -32(%r14,%rax,8)
vmovsd	-24(%r14,%rax,8), %xmm0
vaddsd	-24(%rdi,%rax,8), %xmm0, %xmm0
vmovsd	%xmm0, -24(%r14,%rax,8)
vmovsd	-16(%r14,%rax,8), %xmm0
vaddsd	-16(%rdi,%rax,8), %xmm0, %xmm0
vmovsd	%xmm0, -16(%r14,%rax,8)
vmovsd	-8(%r14,%rax,8), %xmm0
vaddsd	-8(%rdi,%rax,8), %xmm0, %xmm0
vmovsd	%xmm0, -8(%r14,%rax,8)
vmovsd	(%r14,%rax,8), %xmm0
vaddsd	(%rdi,%rax,8), %xmm0, %xmm0
vmovsd	%xmm0, (%r14,%rax,8)
addq	$8, %rax
cmpq	$2007, %rax
jne	LBB0_22

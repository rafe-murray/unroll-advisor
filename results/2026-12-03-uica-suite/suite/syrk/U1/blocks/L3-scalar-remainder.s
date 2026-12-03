vmulsd	(%r10,%r13,8), %xmm1, %xmm7
vmovsd	-24000(%rcx), %xmm8
vfmadd213sd	(%rsi,%r12,8), %xmm7, %xmm8
vmovsd	%xmm8, (%rsi,%r12,8)
vmulsd	(%r10,%r13,8), %xmm1, %xmm7
vmovsd	-16000(%rcx), %xmm8
vfmadd213sd	8(%rsi,%r12,8), %xmm7, %xmm8
vmovsd	%xmm8, 8(%rsi,%r12,8)
vmulsd	(%r10,%r13,8), %xmm1, %xmm7
vmovsd	-8000(%rcx), %xmm8
vfmadd213sd	16(%rsi,%r12,8), %xmm7, %xmm8
vmovsd	%xmm8, 16(%rsi,%r12,8)
vmulsd	(%r10,%r13,8), %xmm1, %xmm7
vmovsd	(%rcx), %xmm8
vfmadd213sd	24(%rsi,%r12,8), %xmm7, %xmm8
vmovsd	%xmm8, 24(%rsi,%r12,8)
addq	$4, %r12
addq	$32000, %rcx
cmpq	%r12, %rdx
jne	LBB0_42

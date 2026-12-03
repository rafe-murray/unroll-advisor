vmovsd	8(%rsi,%r10), %xmm4
vmovsd	115208(%rsi,%r10), %xmm5
vfmadd231sd	%xmm0, %xmm4, %xmm5
vaddsd	-115192(%rsi,%r10), %xmm5, %xmm5
vmovsd	968(%rsi,%r10), %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm6
vaddsd	-952(%rsi,%r10), %xmm6, %xmm6
vmulsd	%xmm1, %xmm6, %xmm6
vmovsd	16(%rsi,%r10), %xmm7
vfmadd231sd	%xmm5, %xmm1, %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm7
vaddsd	(%rsi,%r10), %xmm7, %xmm5
vfmadd213sd	%xmm6, %xmm1, %xmm5
vaddsd	%xmm5, %xmm4, %xmm4
vmovsd	%xmm4, -8(%rdx,%r10)
vmovsd	16(%rsi,%r10), %xmm4
vmovsd	115216(%rsi,%r10), %xmm5
vfmadd231sd	%xmm0, %xmm4, %xmm5
vaddsd	-115184(%rsi,%r10), %xmm5, %xmm5
vmovsd	976(%rsi,%r10), %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm6
vaddsd	-944(%rsi,%r10), %xmm6, %xmm6
vmulsd	%xmm1, %xmm6, %xmm6
vmovsd	24(%rsi,%r10), %xmm7
vfmadd231sd	%xmm5, %xmm1, %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm7
vaddsd	8(%rsi,%r10), %xmm7, %xmm5
vfmadd213sd	%xmm6, %xmm1, %xmm5
vaddsd	%xmm5, %xmm4, %xmm4
vmovsd	%xmm4, (%rdx,%r10)
addq	$-16, %r12
addq	$16, %rsi
addq	$16, %rdx
cmpq	%r12, %r10
jne	LBB0_25

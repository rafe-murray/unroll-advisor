vmovsd	8(%r12,%rsi), %xmm4
vmovsd	115208(%r12,%rsi), %xmm5
vfmadd231sd	%xmm0, %xmm4, %xmm5
vaddsd	-115192(%r12,%rsi), %xmm5, %xmm5
vmovsd	968(%r12,%rsi), %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm6
vaddsd	-952(%r12,%rsi), %xmm6, %xmm6
vmulsd	%xmm1, %xmm6, %xmm6
vmovsd	16(%r12,%rsi), %xmm7
vfmadd231sd	%xmm5, %xmm1, %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm7
vaddsd	(%r12,%rsi), %xmm7, %xmm5
vfmadd213sd	%xmm6, %xmm1, %xmm5
vaddsd	%xmm5, %xmm4, %xmm4
vmovsd	%xmm4, -8(%r8,%rsi)
vmovsd	16(%r12,%rsi), %xmm4
vmovsd	115216(%r12,%rsi), %xmm5
vfmadd231sd	%xmm0, %xmm4, %xmm5
vaddsd	-115184(%r12,%rsi), %xmm5, %xmm5
vmovsd	976(%r12,%rsi), %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm6
vaddsd	-944(%r12,%rsi), %xmm6, %xmm6
vmulsd	%xmm1, %xmm6, %xmm6
vmovsd	24(%r12,%rsi), %xmm7
vfmadd231sd	%xmm5, %xmm1, %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm7
vaddsd	8(%r12,%rsi), %xmm7, %xmm5
vfmadd213sd	%xmm6, %xmm1, %xmm5
vaddsd	%xmm5, %xmm4, %xmm4
vmovsd	%xmm4, (%r8,%rsi)
addq	$-16, %rdi
addq	$16, %r12
addq	$16, %r8
cmpq	%rdi, %rsi
jne	LBB0_28

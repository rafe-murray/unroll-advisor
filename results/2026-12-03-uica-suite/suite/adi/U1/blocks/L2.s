vmovsd	7992(%r10,%rdi,8), %xmm8
vmovsd	(%r8), %xmm9
vfmadd213sd	7992(%r12,%rdi,8), %xmm8, %xmm9
vmovsd	%xmm9, -8000(%r8)
addq	$-8000, %r8
decq	%rdi
cmpq	$1, %rdi
ja	LBB0_12

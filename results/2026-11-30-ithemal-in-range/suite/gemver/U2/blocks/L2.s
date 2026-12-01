vmulsd	(%rdi), %xmm0, %xmm2
vfmadd231sd	-8(%r12,%rsi,8), %xmm2, %xmm1
vmovsd	%xmm1, (%r14,%rcx,8)
vmulsd	16000(%rdi), %xmm0, %xmm2
vfmadd231sd	(%r12,%rsi,8), %xmm2, %xmm1
vmovsd	%xmm1, (%r14,%rcx,8)
addq	$32000, %rdi
addq	$2, %rsi
cmpq	$2001, %rsi
jne	LBB0_13

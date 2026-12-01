vmovsd	(%rdi), %xmm1
vfmadd231sd	-8(%r13,%rsi,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r15,%rcx,8)
vmovsd	16000(%rdi), %xmm1
vfmadd231sd	(%r13,%rsi,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r15,%rcx,8)
addq	$32000, %rdi
addq	$2, %rsi
cmpq	$2001, %rsi
jne	LBB0_12

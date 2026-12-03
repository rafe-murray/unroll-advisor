vmovsd	-8(%rcx,%rsi,8), %xmm1
vfmadd231sd	-8(%r14,%rsi,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r12,%r13,8)
vmovsd	(%rcx,%rsi,8), %xmm1
vfmadd231sd	(%r14,%rsi,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r12,%r13,8)
addq	$2, %rsi
cmpq	$2101, %rsi
jne	LBB0_10

vmovsd	-24(%rcx,%rsi,8), %xmm1
vfmadd231sd	-24(%r14,%rsi,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r12,%r13,8)
vmovsd	-16(%rcx,%rsi,8), %xmm1
vfmadd132sd	-16(%r14,%rsi,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r12,%r13,8)
vmovsd	-8(%rcx,%rsi,8), %xmm2
vfmadd132sd	-8(%r14,%rsi,8), %xmm1, %xmm2
vmovsd	%xmm2, (%r12,%r13,8)
vmovsd	(%rcx,%rsi,8), %xmm0
vfmadd132sd	(%r14,%rsi,8), %xmm2, %xmm0
vmovsd	%xmm0, (%r12,%r13,8)
addq	$4, %rsi
cmpq	$2103, %rsi
jne	LBB0_10

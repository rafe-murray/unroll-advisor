vmovsd	(%rcx,%rsi,8), %xmm1
vfmadd231sd	(%r14,%rsi,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r12,%r13,8)
incq	%rsi
cmpq	$2100, %rsi
jne	LBB0_10

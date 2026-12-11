vmovsd	(%rcx), %xmm1
vfmadd231sd	(%r14,%rsi,8), %xmm1, %xmm0
incq	%rsi
addq	$-8, %rcx
cmpq	%rsi, %r13
jne	LBB0_4

vmovsd	(%rax,%rsi,8), %xmm1
vmovsd	8(%rax,%rsi,8), %xmm2
vfnmadd231sd	8(%r14,%rsi,8), %xmm1, %xmm0
vfnmadd231sd	16(%r14,%rsi,8), %xmm2, %xmm0
addq	$2, %rsi
cmpq	$1999, %rsi
jne	LBB0_78

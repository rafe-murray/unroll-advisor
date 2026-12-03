vmovsd	(%r8), %xmm1
vfmadd231sd	(%r13,%r9,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r15,%rsi,8)
incq	%r9
addq	$16000, %r8
cmpq	$2000, %r9
jne	LBB0_16

vmovsd	(%rbx), %xmm3
vfmadd231sd	(%r14), %xmm3, %xmm2
vmovsd	%xmm2, (%r9,%r12,8)
addq	$9600, %r14
addq	$8000, %rbx
decq	%r15
jne	LBB0_18

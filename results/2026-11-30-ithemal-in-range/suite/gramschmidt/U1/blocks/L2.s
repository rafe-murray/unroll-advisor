vmovsd	(%r8,%r14), %xmm3
vfmadd231sd	%xmm3, %xmm3, %xmm2
addq	$9600, %r14
cmpq	$9600000, %r14
jne	LBB0_10

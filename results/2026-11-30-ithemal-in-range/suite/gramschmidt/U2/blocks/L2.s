vmovsd	(%r9,%r14), %xmm3
vfmadd213sd	%xmm2, %xmm3, %xmm3
vmovsd	9600(%r9,%r14), %xmm2
vfmadd213sd	%xmm3, %xmm2, %xmm2
addq	$19200, %r14
cmpq	$9600000, %r14
jne	LBB0_10

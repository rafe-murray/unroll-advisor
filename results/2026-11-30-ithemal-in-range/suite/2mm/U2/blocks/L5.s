vmovsd	-8(%rax,%r10,8), %xmm2
vfmadd231sd	(%r9), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%r8,8)
vmovsd	(%rax,%r10,8), %xmm2
vfmadd231sd	9600(%r9), %xmm2, %xmm1
vmovsd	%xmm1, (%rdx,%r8,8)
addq	$2, %r10
addq	$19200, %r9
cmpq	$900, %r10
jne	LBB0_29

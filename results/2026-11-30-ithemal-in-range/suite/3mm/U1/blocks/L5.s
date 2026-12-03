vmovsd	(%rcx,%r10,8), %xmm1
vfmadd231sd	(%r9), %xmm1, %xmm0
vmovsd	%xmm0, (%rdx,%r8,8)
incq	%r10
addq	$8800, %r9
cmpq	$1200, %r10
jne	LBB0_37

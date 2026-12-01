leal	(%rbx,%rdi), %r9d
vcvtsi2sd	%r9d, %xmm31, %xmm23
vmulsd	%xmm0, %xmm23, %xmm23
vdivsd	%xmm1, %xmm23, %xmm23
vmovsd	%xmm23, -32(%r14,%r8)
vmovsd	%xmm23, -32(%r13,%r8)
leal	-1(%rbx,%rdi), %r9d
vcvtsi2sd	%r9d, %xmm31, %xmm23
vmulsd	%xmm0, %xmm23, %xmm23
vdivsd	%xmm1, %xmm23, %xmm23
vmovsd	%xmm23, -24(%r14,%r8)
vmovsd	%xmm23, -24(%r13,%r8)
leal	-2(%rbx,%rdi), %r9d
vcvtsi2sd	%r9d, %xmm31, %xmm23
vmulsd	%xmm0, %xmm23, %xmm23
vdivsd	%xmm1, %xmm23, %xmm23
vmovsd	%xmm23, -16(%r14,%r8)
vmovsd	%xmm23, -16(%r13,%r8)
leal	-3(%rbx,%rdi), %r9d
vcvtsi2sd	%r9d, %xmm31, %xmm23
vmulsd	%xmm0, %xmm23, %xmm23
vdivsd	%xmm1, %xmm23, %xmm23
vmovsd	%xmm23, -8(%r14,%r8)
vmovsd	%xmm23, -8(%r13,%r8)
leal	-4(%rbx,%rdi), %r9d
vcvtsi2sd	%r9d, %xmm31, %xmm23
vmulsd	%xmm0, %xmm23, %xmm23
vdivsd	%xmm1, %xmm23, %xmm23
vmovsd	%xmm23, (%r14,%r8)
vmovsd	%xmm23, (%r13,%r8)
addq	$40, %r8
addq	$-5, %rdi
jne	LBB0_4

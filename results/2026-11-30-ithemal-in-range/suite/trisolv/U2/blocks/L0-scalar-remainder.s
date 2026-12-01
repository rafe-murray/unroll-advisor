vcvtsi2sd	%r10d, %xmm31, %xmm14
vdivsd	%xmm0, %xmm14, %xmm14
vmovsd	%xmm14, (%r9,%rdx,8)
incq	%rdx
addl	$-2, %r10d
cmpq	%rdx, %rcx
jne	LBB0_17

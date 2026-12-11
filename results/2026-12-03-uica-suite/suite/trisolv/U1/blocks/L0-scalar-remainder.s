vcvtsi2sd	%r10d, %xmm31, %xmm10
vdivsd	%xmm0, %xmm10, %xmm10
vmovsd	%xmm10, (%r8,%r9,8)
incq	%r9
addl	$-2, %r10d
cmpq	%r9, %rcx
jne	LBB0_13

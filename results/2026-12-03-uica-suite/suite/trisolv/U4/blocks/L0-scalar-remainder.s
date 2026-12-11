vcvtsi2sd	%r11d, %xmm31, %xmm23
vdivsd	%xmm0, %xmm23, %xmm23
vmovsd	%xmm23, (%r10,%r9,8)
incq	%r9
addl	$-2, %r11d
cmpq	%r9, %rdx
jne	LBB0_18

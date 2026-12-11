vcvtsi2sd	%r15d, %xmm0, %xmm23
vdivsd	%xmm0, %xmm23, %xmm23
vmovsd	%xmm23, (%r10,%r11,8)
incq	%r11
addl	$-2, %r15d
cmpq	%r11, %rdx
jne	LBB0_18

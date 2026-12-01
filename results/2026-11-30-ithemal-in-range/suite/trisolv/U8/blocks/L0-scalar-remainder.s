vcvtsi2sd	%r11d, %xmm11, %xmm15
vdivsd	%xmm0, %xmm15, %xmm15
vmovsd	%xmm15, (%r10,%r9,8)
incq	%r9
addl	$-2, %r11d
cmpq	%r9, %rdx
jne	LBB0_18

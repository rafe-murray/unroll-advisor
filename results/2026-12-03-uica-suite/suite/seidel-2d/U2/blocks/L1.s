vaddsd	%xmm1, %xmm6, %xmm7
vmovsd	-16024(%rdx,%rsi), %xmm1
vmovsd	-16016(%rdx,%rsi), %xmm8
vaddsd	%xmm6, %xmm1, %xmm6
vaddsd	%xmm1, %xmm7, %xmm7
vaddsd	%xmm7, %xmm5, %xmm5
vaddsd	%xmm5, %xmm4, %xmm4
vmovsd	-24(%rdx,%rsi), %xmm5
vaddsd	%xmm4, %xmm5, %xmm4
vaddsd	%xmm4, %xmm2, %xmm2
vaddsd	%xmm2, %xmm3, %xmm4
vmovsd	15976(%rdx,%rsi), %xmm2
vaddsd	%xmm4, %xmm2, %xmm4
vdivsd	%xmm0, %xmm4, %xmm4
vmovsd	%xmm4, -32(%rdx,%rsi)
vaddsd	%xmm6, %xmm8, %xmm6
vaddsd	%xmm6, %xmm4, %xmm4
vaddsd	%xmm4, %xmm5, %xmm5
vmovsd	-16(%rdx,%rsi), %xmm4
vaddsd	%xmm5, %xmm4, %xmm5
vaddsd	%xmm5, %xmm3, %xmm5
vmovsd	15984(%rdx,%rsi), %xmm3
vaddsd	%xmm5, %xmm2, %xmm5
vaddsd	%xmm5, %xmm3, %xmm5
vdivsd	%xmm0, %xmm5, %xmm5
vmovsd	%xmm5, -24(%rdx,%rsi)
vmovapd	%xmm8, %xmm6
addq	$16, %rsi
jne	LBB0_8

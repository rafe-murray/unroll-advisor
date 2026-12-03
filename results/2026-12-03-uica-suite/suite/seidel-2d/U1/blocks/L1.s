vmovapd	%xmm1, %xmm7
vmovapd	%xmm4, %xmm1
vaddsd	%xmm7, %xmm4, %xmm7
vmovsd	-16016(%rcx,%rdx,8), %xmm4
vaddsd	%xmm4, %xmm7, %xmm7
vaddsd	%xmm7, %xmm5, %xmm5
vaddsd	%xmm5, %xmm2, %xmm5
vmovsd	-16(%rcx,%rdx,8), %xmm2
vaddsd	%xmm5, %xmm2, %xmm5
vaddsd	%xmm5, %xmm6, %xmm5
vmovapd	%xmm3, %xmm6
vmovsd	15984(%rcx,%rdx,8), %xmm3
vaddsd	%xmm5, %xmm6, %xmm5
vaddsd	%xmm5, %xmm3, %xmm5
vdivsd	%xmm0, %xmm5, %xmm5
vmovsd	%xmm5, -24(%rcx,%rdx,8)
incq	%rdx
jne	LBB0_7

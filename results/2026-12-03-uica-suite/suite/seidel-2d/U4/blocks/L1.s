vaddsd	%xmm2, %xmm1, %xmm8
vmovsd	-16056(%rdx,%rsi,8), %xmm2
vmovsd	-16048(%rdx,%rsi,8), %xmm5
vaddsd	%xmm2, %xmm8, %xmm8
vaddsd	%xmm7, %xmm8, %xmm7
vaddsd	%xmm7, %xmm6, %xmm6
vmovsd	-56(%rdx,%rsi,8), %xmm7
vaddsd	%xmm6, %xmm7, %xmm6
vaddsd	%xmm6, %xmm3, %xmm3
vaddsd	%xmm3, %xmm4, %xmm6
vmovsd	15944(%rdx,%rsi,8), %xmm3
vaddsd	%xmm6, %xmm3, %xmm6
vdivsd	%xmm0, %xmm6, %xmm6
vmovsd	%xmm6, -64(%rdx,%rsi,8)
vaddsd	%xmm1, %xmm2, %xmm1
vaddsd	%xmm5, %xmm1, %xmm1
vaddsd	%xmm1, %xmm6, %xmm1
vaddsd	%xmm1, %xmm7, %xmm1
vmovsd	-48(%rdx,%rsi,8), %xmm6
vaddsd	%xmm1, %xmm6, %xmm1
vaddsd	%xmm1, %xmm4, %xmm1
vmovsd	15952(%rdx,%rsi,8), %xmm4
vaddsd	%xmm1, %xmm3, %xmm1
vaddsd	%xmm1, %xmm4, %xmm1
vdivsd	%xmm0, %xmm1, %xmm7
vmovsd	%xmm7, -56(%rdx,%rsi,8)
testq	%rsi, %rsi
je	LBB0_10
vaddsd	%xmm2, %xmm5, %xmm8
vmovsd	-16040(%rdx,%rsi,8), %xmm2
vmovsd	-16032(%rdx,%rsi,8), %xmm1
vaddsd	%xmm2, %xmm8, %xmm8
vaddsd	%xmm7, %xmm8, %xmm7
vaddsd	%xmm7, %xmm6, %xmm6
vmovsd	-40(%rdx,%rsi,8), %xmm7
vaddsd	%xmm6, %xmm7, %xmm6
vaddsd	%xmm6, %xmm3, %xmm3
vaddsd	%xmm3, %xmm4, %xmm6
vmovsd	15960(%rdx,%rsi,8), %xmm3
vaddsd	%xmm6, %xmm3, %xmm6
vdivsd	%xmm0, %xmm6, %xmm6
vmovsd	%xmm6, -48(%rdx,%rsi,8)
vaddsd	%xmm5, %xmm2, %xmm5
vaddsd	%xmm1, %xmm5, %xmm5
vaddsd	%xmm5, %xmm6, %xmm5
vaddsd	%xmm5, %xmm7, %xmm5
vmovsd	-32(%rdx,%rsi,8), %xmm6
vaddsd	%xmm5, %xmm6, %xmm5
vaddsd	%xmm5, %xmm4, %xmm5
vmovsd	15968(%rdx,%rsi,8), %xmm4
vaddsd	%xmm5, %xmm3, %xmm5
vaddsd	%xmm5, %xmm4, %xmm5
vdivsd	%xmm0, %xmm5, %xmm7
vmovsd	%xmm7, -40(%rdx,%rsi,8)
addq	$4, %rsi
jmp	LBB0_8

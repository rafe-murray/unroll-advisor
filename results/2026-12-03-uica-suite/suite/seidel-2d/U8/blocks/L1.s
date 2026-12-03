vmovsd	-16120(%rdx,%rsi,8), %xmm7
vmovsd	-16112(%rdx,%rsi,8), %xmm8
vaddsd	%xmm2, %xmm1, %xmm2
vaddsd	%xmm7, %xmm2, %xmm2
vaddsd	%xmm2, %xmm6, %xmm2
vaddsd	%xmm2, %xmm5, %xmm2
vmovsd	-120(%rdx,%rsi,8), %xmm5
vaddsd	%xmm2, %xmm5, %xmm2
vaddsd	%xmm2, %xmm3, %xmm2
vaddsd	%xmm2, %xmm4, %xmm2
vmovsd	15880(%rdx,%rsi,8), %xmm3
vaddsd	%xmm2, %xmm3, %xmm2
vdivsd	%xmm0, %xmm2, %xmm2
vmovsd	%xmm2, -128(%rdx,%rsi,8)
vaddsd	%xmm1, %xmm7, %xmm1
vaddsd	%xmm1, %xmm8, %xmm1
vaddsd	%xmm1, %xmm2, %xmm1
vaddsd	%xmm1, %xmm5, %xmm1
vmovsd	-112(%rdx,%rsi,8), %xmm2
vaddsd	%xmm1, %xmm2, %xmm1
vaddsd	%xmm1, %xmm4, %xmm1
vaddsd	%xmm1, %xmm3, %xmm1
vmovsd	15888(%rdx,%rsi,8), %xmm4
vaddsd	%xmm1, %xmm4, %xmm1
vdivsd	%xmm0, %xmm1, %xmm1
vmovsd	%xmm1, -120(%rdx,%rsi,8)
vaddsd	%xmm7, %xmm8, %xmm5
vmovsd	-16104(%rdx,%rsi,8), %xmm6
vaddsd	%xmm6, %xmm5, %xmm5
vaddsd	%xmm5, %xmm1, %xmm1
vaddsd	%xmm1, %xmm2, %xmm1
vmovsd	-104(%rdx,%rsi,8), %xmm2
vaddsd	%xmm1, %xmm2, %xmm1
vaddsd	%xmm1, %xmm3, %xmm1
vaddsd	%xmm1, %xmm4, %xmm1
vmovsd	15896(%rdx,%rsi,8), %xmm3
vaddsd	%xmm1, %xmm3, %xmm1
vdivsd	%xmm0, %xmm1, %xmm1
vmovsd	%xmm1, -112(%rdx,%rsi,8)
vaddsd	%xmm6, %xmm8, %xmm5
vmovsd	-16096(%rdx,%rsi,8), %xmm7
vaddsd	%xmm7, %xmm5, %xmm5
vaddsd	%xmm5, %xmm1, %xmm1
vaddsd	%xmm1, %xmm2, %xmm1
vmovsd	-96(%rdx,%rsi,8), %xmm2
vaddsd	%xmm1, %xmm2, %xmm1
vaddsd	%xmm1, %xmm4, %xmm1
vaddsd	%xmm1, %xmm3, %xmm1
vmovsd	15904(%rdx,%rsi,8), %xmm8
vaddsd	%xmm1, %xmm8, %xmm1
vdivsd	%xmm0, %xmm1, %xmm4
vmovsd	%xmm4, -104(%rdx,%rsi,8)
vaddsd	%xmm6, %xmm7, %xmm5
vmovsd	-16088(%rdx,%rsi,8), %xmm1
vaddsd	%xmm1, %xmm5, %xmm5
vaddsd	%xmm5, %xmm4, %xmm4
vaddsd	%xmm4, %xmm2, %xmm2
vmovsd	-88(%rdx,%rsi,8), %xmm5
vaddsd	%xmm2, %xmm5, %xmm2
vaddsd	%xmm2, %xmm3, %xmm2
vaddsd	%xmm2, %xmm8, %xmm2
vmovsd	15912(%rdx,%rsi,8), %xmm3
vaddsd	%xmm2, %xmm3, %xmm2
vdivsd	%xmm0, %xmm2, %xmm2
vmovsd	%xmm2, -96(%rdx,%rsi,8)
vaddsd	%xmm7, %xmm1, %xmm6
vmovsd	-16080(%rdx,%rsi,8), %xmm4
vaddsd	%xmm4, %xmm6, %xmm6
vaddsd	%xmm6, %xmm2, %xmm2
vaddsd	%xmm2, %xmm5, %xmm2
vmovsd	-80(%rdx,%rsi,8), %xmm5
vaddsd	%xmm2, %xmm5, %xmm2
vaddsd	%xmm2, %xmm8, %xmm2
vmovsd	15920(%rdx,%rsi,8), %xmm6
vaddsd	%xmm2, %xmm3, %xmm2
vaddsd	%xmm2, %xmm6, %xmm2
vdivsd	%xmm0, %xmm2, %xmm7
vmovsd	%xmm7, -88(%rdx,%rsi,8)
testq	%rsi, %rsi
je	LBB0_10
vaddsd	%xmm1, %xmm4, %xmm8
vmovsd	-16072(%rdx,%rsi,8), %xmm2
vmovsd	-16064(%rdx,%rsi,8), %xmm1
vaddsd	%xmm2, %xmm8, %xmm8
vaddsd	%xmm7, %xmm8, %xmm7
vaddsd	%xmm7, %xmm5, %xmm5
vmovsd	-72(%rdx,%rsi,8), %xmm7
vaddsd	%xmm5, %xmm7, %xmm5
vaddsd	%xmm5, %xmm3, %xmm3
vaddsd	%xmm3, %xmm6, %xmm5
vmovsd	15928(%rdx,%rsi,8), %xmm3
vaddsd	%xmm5, %xmm3, %xmm5
vdivsd	%xmm0, %xmm5, %xmm5
vmovsd	%xmm5, -80(%rdx,%rsi,8)
vaddsd	%xmm4, %xmm2, %xmm4
vaddsd	%xmm1, %xmm4, %xmm4
vaddsd	%xmm4, %xmm5, %xmm4
vaddsd	%xmm4, %xmm7, %xmm4
vmovsd	-64(%rdx,%rsi,8), %xmm5
vaddsd	%xmm4, %xmm5, %xmm4
vaddsd	%xmm4, %xmm6, %xmm6
vmovsd	15936(%rdx,%rsi,8), %xmm4
vaddsd	%xmm6, %xmm3, %xmm6
vaddsd	%xmm6, %xmm4, %xmm6
vdivsd	%xmm0, %xmm6, %xmm6
vmovsd	%xmm6, -72(%rdx,%rsi,8)
addq	$8, %rsi
jmp	LBB0_8

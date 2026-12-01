vmovdqa	%xmm9, %xmm10
vmulss	%xmm4, %xmm8, %xmm8
vfmadd231ss	%xmm5, %xmm7, %xmm8
vfmadd231ss	%xmm0, %xmm9, %xmm8
vfmadd213ss	%xmm8, %xmm1, %xmm6
vmovss	%xmm6, 4(%rcx,%rsi,4)
vmovss	4(%rdx,%rsi,4), %xmm8
vmulss	%xmm4, %xmm7, %xmm9
vfmadd231ss	%xmm5, %xmm8, %xmm9
vfmadd231ss	%xmm0, %xmm6, %xmm9
vfmadd231ss	%xmm10, %xmm1, %xmm9
vmovss	%xmm9, (%rcx,%rsi,4)
vmovss	(%rdx,%rsi,4), %xmm7
addq	$-2, %rsi
cmpq	$-2, %rsi
jne	LBB0_12

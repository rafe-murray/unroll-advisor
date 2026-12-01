vmovdqa	%xmm7, %xmm8
vmulss	%xmm4, %xmm6, %xmm6
vfmadd231ss	%xmm5, %xmm3, %xmm6
vfmadd231ss	%xmm0, %xmm7, %xmm6
vfmadd213ss	%xmm6, %xmm1, %xmm2
vmovss	%xmm2, 8640(%rsi,%r8)
vmovss	8640(%rdi,%r8), %xmm6
vmulss	%xmm4, %xmm3, %xmm7
vfmadd231ss	%xmm5, %xmm6, %xmm7
vfmadd231ss	%xmm0, %xmm2, %xmm7
vfmadd231ss	%xmm8, %xmm1, %xmm7
vmovss	%xmm7, (%rsi,%r8)
vmovss	(%rdi,%r8), %xmm3
addq	$-17280, %r8
cmpq	$-17280, %r8
jne	LBB0_31

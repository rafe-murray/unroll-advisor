vmovdqa	%xmm7, %xmm8
vmulss	%xmm2, %xmm6, %xmm7
vmovaps	%xmm5, %xmm6
vfmadd231ss	%xmm3, %xmm5, %xmm7
vfmadd231ss	%xmm0, %xmm8, %xmm7
vfmadd132ss	%xmm1, %xmm7, %xmm4
vmovss	%xmm4, (%rsi,%r8)
vmovss	(%rdi,%r8), %xmm5
addq	$-8640, %r8
vmovaps	%xmm4, %xmm7
vmovaps	%xmm8, %xmm4
cmpq	$-8640, %r8
jne	LBB0_36

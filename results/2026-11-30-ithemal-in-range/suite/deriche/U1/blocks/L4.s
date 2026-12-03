vmovdqa	%xmm8, %xmm9
vmulss	%xmm4, %xmm7, %xmm7
vfmadd231ss	(%rsi,%r8), %xmm5, %xmm7
vfmadd231ss	%xmm0, %xmm8, %xmm7
vfmadd132ss	%xmm1, %xmm7, %xmm6
vmovss	%xmm6, (%rdi,%r8)
vmovss	(%rsi,%r8), %xmm7
addq	$8640, %r8
vmovaps	%xmm6, %xmm8
vmovdqa	%xmm9, %xmm6
cmpq	$35389440, %r8
jne	LBB0_28

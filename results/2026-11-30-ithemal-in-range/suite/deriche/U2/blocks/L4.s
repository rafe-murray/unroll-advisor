vmovdqa	%xmm7, %xmm9
vmulss	%xmm2, %xmm8, %xmm7
vfmadd231ss	(%rdi,%r8), %xmm3, %xmm7
vfmadd231ss	%xmm0, %xmm9, %xmm7
vfmadd213ss	%xmm7, %xmm1, %xmm6
vmovss	%xmm6, (%rsi,%r8)
vmulss	(%rdi,%r8), %xmm2, %xmm7
vfmadd231ss	8640(%rdi,%r8), %xmm3, %xmm7
vfmadd231ss	%xmm0, %xmm6, %xmm7
vfmadd231ss	%xmm9, %xmm1, %xmm7
vmovss	%xmm7, 8640(%rsi,%r8)
vmovd	8640(%rdi,%r8), %xmm8
addq	$17280, %r8
cmpq	$35389440, %r8
jne	LBB0_27

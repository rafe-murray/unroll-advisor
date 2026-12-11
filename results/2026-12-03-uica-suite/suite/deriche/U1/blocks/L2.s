vmovaps	%xmm9, %xmm10
vmulss	%xmm2, %xmm8, %xmm9
vmovdqa	%xmm7, %xmm8
vfmadd231ss	%xmm3, %xmm7, %xmm9
vfmadd231ss	%xmm0, %xmm10, %xmm9
vfmadd132ss	%xmm1, %xmm9, %xmm6
vmovss	%xmm6, (%rcx,%rsi,4)
vmovss	(%rdx,%rsi,4), %xmm7
vmovaps	%xmm6, %xmm9
vmovaps	%xmm10, %xmm6
addq	$-1, %rsi
jb	LBB0_14

vmulss	%xmm2, %xmm9, %xmm9
vfmadd231ss	%xmm3, %xmm8, %xmm9
vfmadd231ss	%xmm0, %xmm6, %xmm9
vfmadd231ss	%xmm7, %xmm1, %xmm9
vmovss	%xmm9, 28(%rcx,%rsi,4)
vmovss	28(%rdx,%rsi,4), %xmm7
vmulss	%xmm2, %xmm8, %xmm8
vfmadd231ss	%xmm3, %xmm7, %xmm8
vfmadd231ss	%xmm0, %xmm9, %xmm8
vfmadd231ss	%xmm6, %xmm1, %xmm8
vmovss	%xmm8, 24(%rcx,%rsi,4)
vmovss	24(%rdx,%rsi,4), %xmm6
vmulss	%xmm2, %xmm7, %xmm7
vfmadd231ss	%xmm3, %xmm6, %xmm7
vfmadd231ss	%xmm0, %xmm8, %xmm7
vfmadd231ss	%xmm9, %xmm1, %xmm7
vmovss	%xmm7, 20(%rcx,%rsi,4)
vmovss	20(%rdx,%rsi,4), %xmm9
vmulss	%xmm2, %xmm6, %xmm6
vfmadd231ss	%xmm3, %xmm9, %xmm6
vfmadd231ss	%xmm0, %xmm7, %xmm6
vfmadd231ss	%xmm8, %xmm1, %xmm6
vmovss	%xmm6, 16(%rcx,%rsi,4)
vmovss	16(%rdx,%rsi,4), %xmm8
vmulss	%xmm2, %xmm9, %xmm9
vfmadd231ss	%xmm3, %xmm8, %xmm9
vfmadd231ss	%xmm0, %xmm6, %xmm9
vfmadd231ss	%xmm7, %xmm1, %xmm9
vmovss	%xmm9, 12(%rcx,%rsi,4)
vmovss	12(%rdx,%rsi,4), %xmm7
vmulss	%xmm2, %xmm8, %xmm8
vfmadd231ss	%xmm3, %xmm7, %xmm8
vfmadd231ss	%xmm0, %xmm9, %xmm8
vfmadd231ss	%xmm6, %xmm1, %xmm8
vmovss	%xmm8, 8(%rcx,%rsi,4)
vmovss	8(%rdx,%rsi,4), %xmm6
vmulss	%xmm2, %xmm7, %xmm7
vfmadd231ss	%xmm3, %xmm6, %xmm7
vfmadd231ss	%xmm0, %xmm8, %xmm7
vfmadd231ss	%xmm9, %xmm1, %xmm7
vmovss	%xmm7, 4(%rcx,%rsi,4)
vmovss	4(%rdx,%rsi,4), %xmm9
vmulss	%xmm2, %xmm6, %xmm6
vfmadd231ss	%xmm3, %xmm9, %xmm6
vfmadd231ss	%xmm0, %xmm7, %xmm6
vfmadd231ss	%xmm8, %xmm1, %xmm6
vmovss	%xmm6, (%rcx,%rsi,4)
vmovd	(%rdx,%rsi,4), %xmm8
addq	$-8, %rsi
cmpq	$-8, %rsi
jne	LBB0_11

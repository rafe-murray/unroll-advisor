vmulss	%xmm2, %xmm9, %xmm9
vfmadd231ss	%xmm3, %xmm8, %xmm9
vfmadd231ss	%xmm0, %xmm6, %xmm9
vfmadd231ss	%xmm7, %xmm1, %xmm9
vmovss	%xmm9, (%rcx,%rsi,4)
vmovss	(%rax,%rsi,4), %xmm7
vmulss	%xmm2, %xmm8, %xmm8
vfmadd231ss	%xmm3, %xmm7, %xmm8
vfmadd231ss	%xmm0, %xmm9, %xmm8
vfmadd231ss	%xmm6, %xmm1, %xmm8
vmovss	%xmm8, -4(%rcx,%rsi,4)
vmovss	-4(%rax,%rsi,4), %xmm6
vmulss	%xmm2, %xmm7, %xmm7
vfmadd231ss	%xmm3, %xmm6, %xmm7
vfmadd231ss	%xmm0, %xmm8, %xmm7
vfmadd231ss	%xmm9, %xmm1, %xmm7
vmovss	%xmm7, -8(%rcx,%rsi,4)
vmovss	-8(%rax,%rsi,4), %xmm9
vmulss	%xmm2, %xmm6, %xmm6
vfmadd231ss	%xmm3, %xmm9, %xmm6
vfmadd231ss	%xmm0, %xmm7, %xmm6
vfmadd231ss	%xmm8, %xmm1, %xmm6
vmovss	%xmm6, -12(%rcx,%rsi,4)
vmovss	-12(%rax,%rsi,4), %xmm8
vmulss	%xmm2, %xmm9, %xmm9
vfmadd231ss	%xmm3, %xmm8, %xmm9
vfmadd231ss	%xmm0, %xmm6, %xmm9
vfmadd231ss	%xmm7, %xmm1, %xmm9
vmovss	%xmm9, -16(%rcx,%rsi,4)
vmovss	-16(%rax,%rsi,4), %xmm7
vmulss	%xmm2, %xmm8, %xmm8
vfmadd231ss	%xmm3, %xmm7, %xmm8
vfmadd231ss	%xmm0, %xmm9, %xmm8
vfmadd231ss	%xmm6, %xmm1, %xmm8
vmovss	%xmm8, -20(%rcx,%rsi,4)
vmovss	-20(%rax,%rsi,4), %xmm6
vmulss	%xmm2, %xmm7, %xmm7
vfmadd231ss	%xmm3, %xmm6, %xmm7
vfmadd231ss	%xmm0, %xmm8, %xmm7
vfmadd231ss	%xmm9, %xmm1, %xmm7
vmovss	%xmm7, -24(%rcx,%rsi,4)
vmovss	-24(%rax,%rsi,4), %xmm9
vmulss	%xmm2, %xmm6, %xmm6
vfmadd231ss	%xmm3, %xmm9, %xmm6
vfmadd231ss	%xmm0, %xmm7, %xmm6
vfmadd231ss	%xmm8, %xmm1, %xmm6
vmovss	%xmm6, -28(%rcx,%rsi,4)
vmovss	-28(%rax,%rsi,4), %xmm8
vmulss	%xmm2, %xmm9, %xmm9
vfmadd231ss	%xmm3, %xmm8, %xmm9
vfmadd231ss	%xmm0, %xmm6, %xmm9
vfmadd231ss	%xmm7, %xmm1, %xmm9
vmovss	%xmm9, -32(%rcx,%rsi,4)
vmovss	-32(%rax,%rsi,4), %xmm7
vmulss	%xmm2, %xmm8, %xmm8
vfmadd231ss	%xmm3, %xmm7, %xmm8
vfmadd231ss	%xmm0, %xmm9, %xmm8
vfmadd231ss	%xmm6, %xmm1, %xmm8
vmovss	%xmm8, -36(%rcx,%rsi,4)
vmovss	-36(%rax,%rsi,4), %xmm6
vmulss	%xmm2, %xmm7, %xmm7
vfmadd231ss	%xmm3, %xmm6, %xmm7
vfmadd231ss	%xmm0, %xmm8, %xmm7
vfmadd231ss	%xmm9, %xmm1, %xmm7
vmovss	%xmm7, -40(%rcx,%rsi,4)
vmovss	-40(%rax,%rsi,4), %xmm9
vmulss	%xmm2, %xmm6, %xmm6
vfmadd231ss	%xmm3, %xmm9, %xmm6
vfmadd231ss	%xmm0, %xmm7, %xmm6
vfmadd231ss	%xmm8, %xmm1, %xmm6
vmovss	%xmm6, -44(%rcx,%rsi,4)
vmovss	-44(%rax,%rsi,4), %xmm8
vmulss	%xmm2, %xmm9, %xmm9
vfmadd231ss	%xmm3, %xmm8, %xmm9
vfmadd231ss	%xmm0, %xmm6, %xmm9
vfmadd231ss	%xmm7, %xmm1, %xmm9
vmovss	%xmm9, -48(%rcx,%rsi,4)
vmovss	-48(%rax,%rsi,4), %xmm7
vmulss	%xmm2, %xmm8, %xmm8
vfmadd231ss	%xmm3, %xmm7, %xmm8
vfmadd231ss	%xmm0, %xmm9, %xmm8
vfmadd231ss	%xmm6, %xmm1, %xmm8
vmovss	%xmm8, -52(%rcx,%rsi,4)
vmovss	-52(%rax,%rsi,4), %xmm6
vmulss	%xmm2, %xmm7, %xmm7
vfmadd231ss	%xmm3, %xmm6, %xmm7
vfmadd231ss	%xmm0, %xmm8, %xmm7
vfmadd231ss	%xmm9, %xmm1, %xmm7
vmovss	%xmm7, -56(%rcx,%rsi,4)
vmovss	-56(%rax,%rsi,4), %xmm9
vmulss	%xmm2, %xmm6, %xmm6
vfmadd231ss	%xmm3, %xmm9, %xmm6
vfmadd231ss	%xmm0, %xmm7, %xmm6
vfmadd231ss	%xmm8, %xmm1, %xmm6
vmovss	%xmm6, -60(%rcx,%rsi,4)
vmovd	-60(%rax,%rsi,4), %xmm8
addq	$-16, %rsi
cmpq	$-2160, %rsi
jne	LBB0_11

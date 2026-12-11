vmulss	%xmm4, %xmm8, %xmm8
vfmadd231ss	(%rdi,%r8), %xmm5, %xmm8
vfmadd231ss	%xmm0, %xmm6, %xmm8
vfmadd231ss	%xmm7, %xmm1, %xmm8
vmovss	%xmm8, (%rsi,%r8)
vmulss	(%rdi,%r8), %xmm4, %xmm7
vfmadd231ss	8640(%rdi,%r8), %xmm5, %xmm7
vfmadd231ss	%xmm0, %xmm8, %xmm7
vfmadd231ss	%xmm6, %xmm1, %xmm7
vmovss	%xmm7, 8640(%rsi,%r8)
vmulss	8640(%rdi,%r8), %xmm4, %xmm6
vfmadd231ss	17280(%rdi,%r8), %xmm5, %xmm6
vfmadd231ss	%xmm0, %xmm7, %xmm6
vfmadd231ss	%xmm8, %xmm1, %xmm6
vmovss	%xmm6, 17280(%rsi,%r8)
vmulss	17280(%rdi,%r8), %xmm4, %xmm8
vfmadd231ss	25920(%rdi,%r8), %xmm5, %xmm8
vfmadd231ss	%xmm0, %xmm6, %xmm8
vfmadd231ss	%xmm7, %xmm1, %xmm8
vmovss	%xmm8, 25920(%rsi,%r8)
vmulss	25920(%rdi,%r8), %xmm4, %xmm7
vfmadd231ss	34560(%rdi,%r8), %xmm5, %xmm7
vfmadd231ss	%xmm0, %xmm8, %xmm7
vfmadd231ss	%xmm6, %xmm1, %xmm7
vmovss	%xmm7, 34560(%rsi,%r8)
vmulss	34560(%rdi,%r8), %xmm4, %xmm6
vfmadd231ss	43200(%rdi,%r8), %xmm5, %xmm6
vfmadd231ss	%xmm0, %xmm7, %xmm6
vfmadd231ss	%xmm8, %xmm1, %xmm6
vmovss	%xmm6, 43200(%rsi,%r8)
vmulss	43200(%rdi,%r8), %xmm4, %xmm8
vfmadd231ss	51840(%rdi,%r8), %xmm5, %xmm8
vfmadd231ss	%xmm0, %xmm6, %xmm8
vfmadd231ss	%xmm7, %xmm1, %xmm8
vmovss	%xmm8, 51840(%rsi,%r8)
vmulss	51840(%rdi,%r8), %xmm4, %xmm7
vfmadd231ss	60480(%rdi,%r8), %xmm5, %xmm7
vfmadd231ss	%xmm0, %xmm8, %xmm7
vfmadd231ss	%xmm6, %xmm1, %xmm7
vmovss	%xmm7, 60480(%rsi,%r8)
vmulss	60480(%rdi,%r8), %xmm4, %xmm6
vfmadd231ss	69120(%rdi,%r8), %xmm5, %xmm6
vfmadd231ss	%xmm0, %xmm7, %xmm6
vfmadd231ss	%xmm8, %xmm1, %xmm6
vmovss	%xmm6, 69120(%rsi,%r8)
vmulss	69120(%rdi,%r8), %xmm4, %xmm8
vfmadd231ss	77760(%rdi,%r8), %xmm5, %xmm8
vfmadd231ss	%xmm0, %xmm6, %xmm8
vfmadd231ss	%xmm7, %xmm1, %xmm8
vmovss	%xmm8, 77760(%rsi,%r8)
vmulss	77760(%rdi,%r8), %xmm4, %xmm7
vfmadd231ss	86400(%rdi,%r8), %xmm5, %xmm7
vfmadd231ss	%xmm0, %xmm8, %xmm7
vfmadd231ss	%xmm6, %xmm1, %xmm7
vmovss	%xmm7, 86400(%rsi,%r8)
vmulss	86400(%rdi,%r8), %xmm4, %xmm6
vfmadd231ss	95040(%rdi,%r8), %xmm5, %xmm6
vfmadd231ss	%xmm0, %xmm7, %xmm6
vfmadd231ss	%xmm8, %xmm1, %xmm6
vmovss	%xmm6, 95040(%rsi,%r8)
vmulss	95040(%rdi,%r8), %xmm4, %xmm8
vfmadd231ss	103680(%rdi,%r8), %xmm5, %xmm8
vfmadd231ss	%xmm0, %xmm6, %xmm8
vfmadd231ss	%xmm7, %xmm1, %xmm8
vmovss	%xmm8, 103680(%rsi,%r8)
vmulss	103680(%rdi,%r8), %xmm4, %xmm9
vfmadd231ss	112320(%rdi,%r8), %xmm5, %xmm9
vfmadd231ss	%xmm0, %xmm8, %xmm9
vfmadd231ss	%xmm6, %xmm1, %xmm9
vmovss	%xmm9, 112320(%rsi,%r8)
vmulss	112320(%rdi,%r8), %xmm4, %xmm7
vfmadd231ss	120960(%rdi,%r8), %xmm5, %xmm7
vfmadd231ss	%xmm0, %xmm9, %xmm7
vfmadd231ss	%xmm8, %xmm1, %xmm7
vmovss	%xmm7, 120960(%rsi,%r8)
vmulss	120960(%rdi,%r8), %xmm4, %xmm6
vfmadd231ss	129600(%rdi,%r8), %xmm5, %xmm6
vfmadd231ss	%xmm0, %xmm7, %xmm6
vfmadd231ss	%xmm9, %xmm1, %xmm6
vmovss	%xmm6, 129600(%rsi,%r8)
vmovd	129600(%rdi,%r8), %xmm8
addq	$138240, %r8
cmpq	$35389440, %r8
jne	LBB0_24

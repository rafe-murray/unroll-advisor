vmulss	%xmm2, %xmm7, %xmm7
vfmadd231ss	%xmm3, %xmm6, %xmm7
vfmadd231ss	%xmm0, %xmm4, %xmm7
vfmadd231ss	%xmm5, %xmm1, %xmm7
vmovss	%xmm7, 60480(%rsi,%r8)
vmovss	60480(%rdi,%r8), %xmm5
vmulss	%xmm2, %xmm6, %xmm6
vfmadd231ss	%xmm3, %xmm5, %xmm6
vfmadd231ss	%xmm0, %xmm7, %xmm6
vfmadd231ss	%xmm4, %xmm1, %xmm6
vmovss	%xmm6, 51840(%rsi,%r8)
vmovss	51840(%rdi,%r8), %xmm4
vmulss	%xmm2, %xmm5, %xmm5
vfmadd231ss	%xmm3, %xmm4, %xmm5
vfmadd231ss	%xmm0, %xmm6, %xmm5
vfmadd231ss	%xmm7, %xmm1, %xmm5
vmovss	%xmm5, 43200(%rsi,%r8)
vmovss	43200(%rdi,%r8), %xmm7
vmulss	%xmm2, %xmm4, %xmm4
vfmadd231ss	%xmm3, %xmm7, %xmm4
vfmadd231ss	%xmm0, %xmm5, %xmm4
vfmadd231ss	%xmm6, %xmm1, %xmm4
vmovss	%xmm4, 34560(%rsi,%r8)
vmovss	34560(%rdi,%r8), %xmm6
vmulss	%xmm2, %xmm7, %xmm7
vfmadd231ss	%xmm3, %xmm6, %xmm7
vfmadd231ss	%xmm0, %xmm4, %xmm7
vfmadd231ss	%xmm5, %xmm1, %xmm7
vmovss	%xmm7, 25920(%rsi,%r8)
vmovss	25920(%rdi,%r8), %xmm5
vmulss	%xmm2, %xmm6, %xmm6
vfmadd231ss	%xmm3, %xmm5, %xmm6
vfmadd231ss	%xmm0, %xmm7, %xmm6
vfmadd231ss	%xmm4, %xmm1, %xmm6
vmovss	%xmm6, 17280(%rsi,%r8)
vmovss	17280(%rdi,%r8), %xmm4
vmulss	%xmm2, %xmm5, %xmm5
vfmadd231ss	%xmm3, %xmm4, %xmm5
vfmadd231ss	%xmm0, %xmm6, %xmm5
vfmadd231ss	%xmm7, %xmm1, %xmm5
vmovss	%xmm5, 8640(%rsi,%r8)
vmovss	8640(%rdi,%r8), %xmm7
vmulss	%xmm2, %xmm4, %xmm4
vfmadd231ss	%xmm3, %xmm7, %xmm4
vfmadd231ss	%xmm0, %xmm5, %xmm4
vfmadd231ss	%xmm6, %xmm1, %xmm4
vmovss	%xmm4, (%rsi,%r8)
vmovd	(%rdi,%r8), %xmm6
addq	$-69120, %r8
cmpq	$-69120, %r8
jne	LBB0_28

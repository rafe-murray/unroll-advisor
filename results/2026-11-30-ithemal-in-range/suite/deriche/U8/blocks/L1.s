vmulss	%xmm4, %xmm6, %xmm6
vfmadd231ss	-28(%rax,%rdx,4), %xmm5, %xmm6
vfmadd231ss	%xmm0, %xmm2, %xmm6
vfmadd231ss	%xmm3, %xmm1, %xmm6
vmovss	%xmm6, -28(%rcx,%rdx,4)
vmulss	-28(%rax,%rdx,4), %xmm4, %xmm3
vfmadd231ss	-24(%rax,%rdx,4), %xmm5, %xmm3
vfmadd231ss	%xmm0, %xmm6, %xmm3
vfmadd231ss	%xmm2, %xmm1, %xmm3
vmovss	%xmm3, -24(%rcx,%rdx,4)
vmulss	-24(%rax,%rdx,4), %xmm4, %xmm2
vfmadd231ss	-20(%rax,%rdx,4), %xmm5, %xmm2
vfmadd231ss	%xmm0, %xmm3, %xmm2
vfmadd231ss	%xmm6, %xmm1, %xmm2
vmovss	%xmm2, -20(%rcx,%rdx,4)
vmulss	-20(%rax,%rdx,4), %xmm4, %xmm6
vfmadd231ss	-16(%rax,%rdx,4), %xmm5, %xmm6
vfmadd231ss	%xmm0, %xmm2, %xmm6
vfmadd231ss	%xmm3, %xmm1, %xmm6
vmovss	%xmm6, -16(%rcx,%rdx,4)
vmulss	-16(%rax,%rdx,4), %xmm4, %xmm7
vfmadd231ss	-12(%rax,%rdx,4), %xmm5, %xmm7
vfmadd231ss	%xmm0, %xmm6, %xmm7
vfmadd231ss	%xmm2, %xmm1, %xmm7
vmovss	%xmm7, -12(%rcx,%rdx,4)
vmulss	-12(%rax,%rdx,4), %xmm4, %xmm8
vfmadd231ss	-8(%rax,%rdx,4), %xmm5, %xmm8
vfmadd231ss	%xmm0, %xmm7, %xmm8
vfmadd231ss	%xmm6, %xmm1, %xmm8
vmovss	%xmm8, -8(%rcx,%rdx,4)
vmulss	-8(%rax,%rdx,4), %xmm4, %xmm3
vfmadd231ss	-4(%rax,%rdx,4), %xmm5, %xmm3
vfmadd231ss	%xmm0, %xmm8, %xmm3
vfmadd231ss	%xmm7, %xmm1, %xmm3
vmovss	%xmm3, -4(%rcx,%rdx,4)
vmulss	-4(%rax,%rdx,4), %xmm4, %xmm2
vfmadd231ss	(%rax,%rdx,4), %xmm5, %xmm2
vfmadd231ss	%xmm0, %xmm3, %xmm2
vfmadd231ss	%xmm8, %xmm1, %xmm2
vmovss	%xmm2, (%rcx,%rdx,4)
vmovd	(%rax,%rdx,4), %xmm6
addq	$8, %rdx
cmpq	$2160, %rdx
jne	LBB0_7

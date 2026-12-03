vmovdqa	%xmm6, %xmm7
vmulss	%xmm4, %xmm3, %xmm3
vfmadd231ss	(%rax,%rdx,4), %xmm5, %xmm3
vfmadd231ss	%xmm0, %xmm6, %xmm3
vfmadd132ss	%xmm1, %xmm3, %xmm2
vmovss	%xmm2, (%rcx,%rdx,4)
vmovss	(%rax,%rdx,4), %xmm3
incq	%rdx
vmovaps	%xmm2, %xmm6
vmovdqa	%xmm7, %xmm2
cmpq	$2160, %rdx
jne	LBB0_8

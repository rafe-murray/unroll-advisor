vmovaps	%xmm5, %xmm7
vmulss	%xmm2, %xmm6, %xmm5
vfmadd231ss	-4(%rax,%rdi,4), %xmm3, %xmm5
vfmadd231ss	%xmm0, %xmm7, %xmm5
vfmadd213ss	%xmm5, %xmm1, %xmm4
vmovss	%xmm4, -4(%rcx,%rdi,4)
vmulss	-4(%rax,%rdi,4), %xmm2, %xmm5
vfmadd231ss	(%rax,%rdi,4), %xmm3, %xmm5
vfmadd231ss	%xmm0, %xmm4, %xmm5
vfmadd231ss	%xmm7, %xmm1, %xmm5
vmovss	%xmm5, (%rcx,%rdi,4)
vmovss	(%rax,%rdi,4), %xmm6
addq	$2, %rdi
cmpq	$2160, %rdi
jne	LBB0_6

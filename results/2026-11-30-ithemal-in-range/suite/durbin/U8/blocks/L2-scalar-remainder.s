vmovsd	(%rdx), %xmm0
vfmadd213sd	(%r14,%rcx,8), %xmm5, %xmm0
vmovsd	%xmm0, -16048(%rbp,%rcx,8)
incq	%rcx
addq	$-8, %rdx
cmpq	%rcx, %r12
jne	LBB0_28

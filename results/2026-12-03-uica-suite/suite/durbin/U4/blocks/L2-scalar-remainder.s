vmovsd	(%rcx), %xmm0
vfmadd213sd	(%r14,%rdx,8), %xmm5, %xmm0
vmovsd	%xmm0, -16048(%rbp,%rdx,8)
incq	%rdx
addq	$-8, %rcx
cmpq	%rdx, %r12
jne	LBB0_28

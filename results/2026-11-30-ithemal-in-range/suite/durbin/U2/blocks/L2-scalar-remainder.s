vmovsd	(%rcx), %xmm0
vfmadd213sd	(%r14,%rax,8), %xmm5, %xmm0
vmovsd	%xmm0, -16048(%rbp,%rax,8)
incq	%rax
addq	$-8, %rcx
cmpq	%rax, %r13
jne	LBB0_26

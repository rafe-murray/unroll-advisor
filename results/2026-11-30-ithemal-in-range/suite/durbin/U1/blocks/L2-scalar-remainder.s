vmovsd	(%rax), %xmm0
vfmadd213sd	(%r14,%rcx,8), %xmm5, %xmm0
vmovsd	%xmm0, -16048(%rbp,%rcx,8)
incq	%rcx
addq	$-8, %rax
cmpq	%rcx, %r13
jne	LBB0_17

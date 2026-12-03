vmovsd	(%rax,%rcx,8), %xmm1
vfnmadd231sd	(%r14,%rcx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%r12,8)
incq	%rcx
cmpq	%rcx, %r12
jne	LBB0_18

vmovsd	(%rax,%rdx,8), %xmm1
vfnmadd231sd	%xmm1, %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%r12,8)
incq	%rdx
cmpq	%rdx, %r12
jne	LBB0_43

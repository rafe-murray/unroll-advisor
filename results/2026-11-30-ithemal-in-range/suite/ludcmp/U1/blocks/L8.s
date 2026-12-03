vmovsd	(%rcx,%rdx,8), %xmm1
vfnmadd231sd	(%r12,%rdx,8), %xmm1, %xmm0
incq	%rdx
cmpq	%rdx, %rax
jne	LBB0_49

vmovsd	(%rcx,%r9,8), %xmm1
vfnmadd231sd	(%rax,%r9,8), %xmm1, %xmm0
incq	%r9
cmpq	%r9, %r8
jne	LBB0_56
